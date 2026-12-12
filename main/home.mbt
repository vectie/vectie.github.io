///|
fn kind_class(kind : ProductKind) -> String {
  match kind {
    Core => "kind-core"
    Luna => "kind-luna"
    Case => "kind-case"
  }
}

///|
fn bento_product_card(product : Product, lang : Lang) -> @rabbita.Html {
  let suffix = if lang == Zh { "zh" } else { "en" }
  a(
    href="/products/\{product.slug}/?lang=\{suffix}",
    class="bento-card \{kind_class(product.kind)}",
    escape=true,
    [
      product_media(product),
      div(class="bento-body", [
        div(class="bento-top", [
          div(class="bento-id", [
            product_logo(product, "bento-mark"),
            div([
              h3(product.name),
              span(class="bento-role", product.role.get(lang)),
            ]),
          ]),
          stage_view(product, lang),
        ]),
        p(class="bento-quote", "“\{product.philosophy.get(lang)}”"),
        p(class="bento-desc", product.intro.get(lang)),
        div(class="bento-foot", [
          span(if lang == Zh { "进入详情" } else { "Inspect module" }),
          span("↗"),
        ]),
      ]),
    ],
  )
}

///|
fn luna_tier_card(
  product : Product,
  index : Int32,
  lang : Lang,
) -> @rabbita.Html {
  let suffix = if lang == Zh { "zh" } else { "en" }
  let span_cls = if index == 0 || index == 6 { " span-2" } else { "" }
  a(
    href="/products/\{product.slug}/?lang=\{suffix}",
    class="luna-tier-card\{span_cls}",
    escape=true,
    [
      div(class="luna-tier-top", [
        span(class="luna-num", two_digit(index + 1)),
        stage_view(product, lang),
      ]),
      div(class="luna-tier-head", [
        product_logo(product, "bento-mark"),
        div([h3(product.name), span(product.role.get(lang))]),
      ]),
      p(class="luna-tier-quote", "“\{product.philosophy.get(lang)}”"),
      p(class="luna-tier-desc", product.intro.get(lang)),
      div(class="luna-tier-foot", [
        span(
          if lang == Zh {
            "查看架构细节"
          } else {
            "Explore architecture"
          },
        ),
        span("↗"),
      ]),
    ],
  )
}

///|
fn foundation_tile(item : FoundationItem, lang : Lang) -> @rabbita.Html {
  a(href=item.github, class="foundation-tile", escape=true, [
    div(class="fnd-head", [b(item.name), span(item.category.get(lang))]),
    p(item.role.get(lang)),
  ])
}

///|
fn tab_button(
  dispatch : Dispatch[Msg],
  current : CatalogTab,
  target : CatalogTab,
  label : String,
  count : String,
  is_luna~ : Bool = false,
) -> @rabbita.Html {
  let cls = if current == target {
    if is_luna {
      "filter-tab active-luna"
    } else {
      "filter-tab active"
    }
  } else {
    "filter-tab"
  }
  button(class=cls, type_="button", on_click=dispatch(SelectTab(target)), [
    b(label),
    span(count),
  ])
}

///|
fn home_view(dispatch : Dispatch[Msg], model : Model) -> @rabbita.Html {
  let lang = model.lang
  let steps = loop_steps()
  let active = steps[model.active_step]
  let lunas = luna_products()
  let fnds = foundations()

  let filtered_products : Array[Product] = match model.active_tab {
    All => products()
    CoreTab => core_products()
    LunaTab => luna_products()
    WorldsTab => case_products()
    FoundationsTab => []
  }

  let bento_views : Array[@rabbita.Html] = []
  for product in filtered_products {
    bento_views.push(bento_product_card(product, lang))
  }

  let fnd_views : Array[@rabbita.Html] = []
  for item in fnds {
    fnd_views.push(foundation_tile(item, lang))
  }

  let luna_views : Array[@rabbita.Html] = []
  for index, product in lunas {
    luna_views.push(luna_tier_card(product, index, lang))
  }

  let step_tabs : Array[@rabbita.Html] = []
  for index, step in steps {
    step_tabs.push(
      button(
        class=if model.active_step == index { "active" } else { "" },
        type_="button",
        on_click=dispatch(SelectStep(index)),
        attrs=@html.Attrs::build()
          .role("tab")
          .aria_selected(
            if model.active_step == index {
              "true"
            } else {
              "false"
            },
          ),
        [span(two_digit(index + 1)), b(step.title.get(lang))],
      ),
    )
  }

  let show_foundations = model.active_tab == All ||
    model.active_tab == FoundationsTab

  main_([
    nav_view(dispatch, model),
    section(id="top", class="hero", [
      div(class="hero-bg", attrs=@html.Attrs::build().aria_hidden("true"), [
        div(class="hero-grid-dots", ""),
        div(class="aurora aurora-gold", ""),
        div(class="aurora aurora-iris", ""),
        div(class="aurora aurora-mint", ""),
      ]),
      div(class="container hero-inner", [
        div(class="hero-copy", [
          div(class="hero-badge", [
            i(""),
            span("MOONSUITE × LUNANEXUS · MOONBIT 1.0"),
          ]),
          h1(
            if lang == Zh {
              [
                span("全自主智能体系统，"),
                em("持续创新，建造真实未来。"),
              ]
            } else {
              [
                span("Autonomous agents that innovate"),
                em("and build real futures."),
              ]
            },
          ),
          p(
            class="hero-lead",
            if lang == Zh {
              "Vectie 用 MoonBit 构建 MoonSuite 与 LunaNexus 双层全栈体系。上层让一人公司与未来组织拥有会行动、会记账、凭证据自我改写的智能体操作系统，下层将 GPU 集群、原生推理、强化学习与芯片仿真全部握在自有代码里。"
            } else {
              "Vectie builds MoonSuite and LunaNexus together in MoonBit. MoonSuite gives one-person companies and modern teams an autonomous Agent OS that executes, remembers, and rewrites its own tools under hard evidence. Below the gate, LunaNexus owns the GPU cluster, native inference, RL training, and chip simulation stack."
            },
          ),
          div(class="hero-actions", [
            a(href="#catalog", class="btn btn-primary", escape=true, [
              span(
                if lang == Zh {
                  "浏览全部 37 个模块"
                } else {
                  "Explore all 37 modules"
                },
              ),
              span("↘"),
            ]),
            a(href="#lunanexus", class="btn btn-luna", escape=true, [
              span("LunaNexus"),
              span("↓"),
            ]),
            a(
              href="https://github.com/vectie",
              class="btn btn-ghost",
              escape=true,
              [span("GitHub"), span("↗")],
            ),
          ]),
          div(class="hero-metrics", [
            div(class="hero-metric", [
              b("37"),
              span(
                if lang == Zh {
                  "MoonBit 全栈产品与基础库"
                } else {
                  "MoonBit products & libraries"
                },
              ),
            ]),
            div(class="hero-metric", [b("02"), span("MoonSuite × LunaNexus")]),
            div(class="hero-metric", [
              b("01"),
              span(
                if lang == Zh {
                  "从桌面一路落到硅片的统一语言"
                } else {
                  "One language from UI to silicon"
                },
              ),
            ]),
          ]),
        ]),
        div(
          class="hero-visual",
          attrs=@html.Attrs::build().aria_hidden("true"),
          [
            div(class="constellation-card", [
              div(class="constellation-footer", [
                span("MOONSUITE OS"),
                span("LUNANEXUS SILICON"),
              ]),
              div(class="constellation-ring ring-outer", ""),
              div(class="constellation-ring ring-mid", ""),
              div(class="constellation-ring ring-inner", ""),
              div(class="constellation-core", [b("VECTIE"), span("OPC · ZPC")]),
              span(class="orbit-pill pill-gold p-claw", "MoonClaw"),
              span(class="orbit-pill pill-gold p-book", "MoonBook"),
              span(class="orbit-pill pill-gold p-flow", "MoonFlow"),
              span(class="orbit-pill pill-mint p-gate", "MoonGate"),
              span(class="orbit-pill pill-iris p-nexa", "LunaNexa"),
              span(class="orbit-pill pill-iris p-flux", "LunaFlux"),
              span(class="orbit-pill pill-iris p-chip", "LunaChip"),
            ]),
          ],
        ),
      ]),
    ]),
    section(class="thesis-band", [
      div(class="container thesis-grid", [
        p(class="eyebrow eyebrow-paper", "00 / THESIS"),
        div([
          blockquote(
            class="thesis-quote",
            if lang == Zh {
              "让软件长成会感知、会动手、会记账、凭证据自我改写的组织，同时将底层的算力与芯片同样握在自己手里。"
            } else {
              "Turn software into a living organization that senses, acts, remembers, and upgrades itself under verified evidence, backed by sovereign compute down to the chip."
            },
          ),
          p(
            class="thesis-sub",
            if lang == Zh {
              "一人公司需要清晰的所有权边界。知识留在 MoonBook，执行留在 MoonClaw，权限留在 MoonGate，算力留在 LunaNexus，每一次升级都附带实证与回滚点。"
            } else {
              "A one-person company thrives on clean ownership lines. Knowledge stays in MoonBook, execution runs inside MoonClaw, authority clears MoonGate, compute runs on LunaNexus, and every upgrade lands with proof and rollback."
            },
          ),
        ]),
      ]),
    ]),
    section(id="loop", class="section loop-section", [
      div(class="container", [
        div(class="section-header", [
          div([
            p(class="eyebrow", "01 / SELF-EVOLVING LOOP"),
            h2(
              if lang == Zh {
                [
                  span("一轮任务收官，"),
                  em("下一轮起点已经抬高。"),
                ]
              } else {
                [span("One cycle ends. "), em("The next starts stronger.")]
              },
            ),
          ]),
          p(
            if lang == Zh {
              "经过测试验证的新能力会直接沉淀进软件基线和组织记忆，下一次面对同类目标时，系统自然站上更高台阶。"
            } else {
              "Verified improvements settle straight into the software baseline and shared memory. When a recurring goal arrives next week, the system starts from a higher capability floor."
            },
          ),
        ]),
        div(class="loop-shell", [
          div(class="loop-top-bar", [
            div(class="loop-top-cell loop-tag-cell", [
              span("CONCEPT DEMO"),
              b("OPC TASK 042"),
            ]),
            div(class="loop-top-cell", [
              small(if lang == Zh { "创始人目标" } else { "FOUNDER GOAL" }),
              p(
                if lang == Zh {
                  "每周汇总新客户访谈并产出带引用的市场简报，只有证据置信度达到 0.85 以上才自动发出。"
                } else {
                  "Turn weekly customer interviews into a cited market brief, sending automatically only when evidence confidence clears 0.85."
                },
              ),
            ]),
            div(class="loop-top-cell", [
              small(
                if lang == Zh {
                  "验收契约"
                } else {
                  "ACCEPTANCE CONTRACT"
                },
              ),
              p(
                if lang == Zh {
                  "引文齐全 · 冲突显式标出 · 权限合规 · 评分达到 85"
                } else {
                  "Citations complete · conflicts flagged · authority valid · score >= 85"
                },
              ),
            ]),
          ]),
          div(
            class="loop-tabs",
            attrs=@html.Attrs::build()
              .role("tablist")
              .aria_label("Agent software loop"),
            step_tabs,
          ),
          div(class="loop-body", [
            div(class="loop-diagram", [
              div(class="version-row", [
                div(class="version-box", [
                  small(
                    if lang == Zh {
                      "本轮基线"
                    } else {
                      "CYCLE BASELINE"
                    },
                  ),
                  b("research_brief@v12"),
                  span(
                    if lang == Zh {
                      "已验证 · 随时回滚"
                    } else {
                      "verified · rollback ready"
                    },
                  ),
                ]),
                div(class="version-arrow", [
                  span("→"),
                  small(
                    if model.active_step < 2 {
                      if lang == Zh {
                        "定位缺口"
                      } else {
                        "gap found"
                      }
                    } else if model.active_step < 4 {
                      if lang == Zh {
                        "沙箱候选"
                      } else {
                        "sandbox edit"
                      }
                    } else if lang == Zh {
                      "验证晋级"
                    } else {
                      "promoted"
                    },
                  ),
                ]),
                div(
                  class="version-box\{if model.active_step == 4 { " is-promoted" } else { " is-candidate" }}",
                  [
                    small(
                      if model.active_step < 2 {
                        if lang == Zh {
                          "能力缺口"
                        } else {
                          "CAPABILITY GAP"
                        }
                      } else if model.active_step < 4 {
                        if lang == Zh {
                          "隔离候选"
                        } else {
                          "ISOLATED CANDIDATE"
                        }
                      } else if lang == Zh {
                        "下一轮基线"
                      } else {
                        "NEXT BASELINE"
                      },
                    ),
                    b(active.capability),
                    span(active.evidence.get(lang)),
                  ],
                ),
              ]),
              div(class="diff-strip", [
                div(class="diff-old", [
                  small("− v12"),
                  span(
                    if lang == Zh {
                      "线性摘要"
                    } else {
                      "linear summary"
                    },
                  ),
                ]),
                div(class="diff-new", [
                  small("+ v13"),
                  span(
                    if lang == Zh {
                      "矛盾账本 · 证据校验器 · 回归测试"
                    } else {
                      "contradiction ledger · citation checker · regression tests"
                    },
                  ),
                ]),
              ]),
              div(class="score-bar", [
                span(if lang == Zh { "验收得分" } else { "EVAL SCORE" }),
                b("71 → 91"),
                small(
                  if lang == Zh {
                    "示例评分 / 100"
                  } else {
                    "illustrative score / 100"
                  },
                ),
              ]),
            ]),
            div(class="loop-explain", [
              p(
                class="eyebrow",
                "PHASE \{two_digit(model.active_step + 1)} / 05",
              ),
              h3(active.title.get(lang)),
              p(active.copy.get(lang)),
              div(class="loop-state-box", active.state.get(lang)),
              div(class="loop-evidence-chip", [
                small(
                  if lang == Zh {
                    "当前证据"
                  } else {
                    "CURRENT EVIDENCE"
                  },
                ),
                b(active.evidence.get(lang)),
              ]),
            ]),
          ]),
          div(class="loop-outcomes", [
            div(class="outcome-cell outcome-pass", [
              div(class="outcome-head", [
                span(class="outcome-pill", "PASS"),
                b(if lang == Zh { "强化晋级" } else { "REWARD / PROMOTE" }),
              ]),
              p(
                if lang == Zh {
                  "得分达到 91 分后，新代码、回归测试、运行收据与记忆更新打包晋级为 research_brief@v13。"
                } else {
                  "At 91 / 100, the new code, regression tests, execution receipts, and memory updates promote together as research_brief@v13."
                },
              ),
            ]),
            div(class="outcome-cell outcome-fail", [
              div(class="outcome-head", [
                span(class="outcome-pill", "FAIL"),
                b(
                  if lang == Zh {
                    "回滚留痕"
                  } else {
                    "REVERT / RETAIN GAP"
                  },
                ),
              ]),
              p(
                if lang == Zh {
                  "分数低于 85 时立刻恢复 v12 基线，完整保留失败现场与缺口记录，拒绝未经验证的代码进入主干。"
                } else {
                  "Below 85, the system restores v12 right away. Failure logs and the open gap stay on record while unverified code stays out of production."
                },
              ),
            ]),
          ]),
          div(class="loop-banner", [
            span("WHY SELF-EVOLVING"),
            p(
              if lang == Zh {
                "每一次闭环都会抬高系统下一次的起跑线。下周同一个目标到来时，v13 已经就位，创始人省去重复教导。"
              } else {
                "Every closed loop lifts what the organization can handle tomorrow. Next week, v13 stands ready as the default baseline so the founder never teaches the same lesson twice."
              },
            ),
            b("v12 → v13 → v14 → …"),
          ]),
        ]),
        div(class="compare-strip", [
          div(class="compare-card", [
            span("01 / AUTOMATION"),
            b(
              if lang == Zh {
                "重复固定脚本"
              } else {
                "Repeats fixed scripts"
              },
            ),
            p(
              if lang == Zh {
                "跑一百遍，能力边界原地踏步。"
              } else {
                "Run it a hundred times and its capability stays flat."
              },
            ),
          ]),
          div(class="compare-card", [
            span("02 / CHAT AGENT"),
            b(
              if lang == Zh {
                "单次会话临场发挥"
              } else {
                "Improvises inside one chat"
              },
            ),
            p(
              if lang == Zh {
                "窗口一关，刚摸索出的经验随之消散。"
              } else {
                "Close the thread and the hard-won lesson disappears."
              },
            ),
          ]),
          div(class="compare-card is-highlight", [
            span("03 / MOONSUITE LOOP"),
            b(
              if lang == Zh {
                "持续抬高未来能力上限"
              } else {
                "Raises tomorrow's capability floor"
              },
            ),
            p(
              if lang == Zh {
                "验证通过的变更固化成版本资产，失手的尝试干净回滚并留下教训。"
              } else {
                "Verified edits become versioned assets while failed runs roll back cleanly with full receipts."
              },
            ),
          ]),
        ]),
      ]),
    ]),
    section(id="catalog", class="section catalog-section", [
      div(class="container", [
        div(class="section-header", [
          div([
            p(class="eyebrow", "02 / COMPLETE ECOSYSTEM"),
            h2(
              if lang == Zh {
                [span("全部 37 个模块，"), em("按层自由探索。")]
              } else {
                [span("All 37 modules, "), em("built to compose cleanly.")]
              },
            ),
          ]),
          p(
            if lang == Zh {
              "从核心操作系统 MoonSuite、自主算力硬件栈 LunaNexus，到九大真实世界领域产品与十三块共享 MoonBit 基础积木，全部开源在同一套工程纪律下。"
            } else {
              "Filter across MoonSuite Core OS, the LunaNexus compute and silicon stack, nine real-world domain products, and thirteen shared MoonBit foundations."
            },
          ),
        ]),
        div(class="filter-bar", [
          tab_button(
            dispatch,
            model.active_tab,
            All,
            if lang == Zh {
              "全部"
            } else {
              "All"
            },
            "37",
          ),
          tab_button(
            dispatch,
            model.active_tab,
            CoreTab,
            "MoonSuite Core",
            "08",
          ),
          tab_button(
            dispatch,
            model.active_tab,
            LunaTab,
            "LunaNexus",
            "07",
            is_luna=true,
          ),
          tab_button(
            dispatch,
            model.active_tab,
            WorldsTab,
            if lang == Zh {
              "真实世界"
            } else {
              "Worlds"
            },
            "09",
          ),
          tab_button(
            dispatch,
            model.active_tab,
            FoundationsTab,
            if lang == Zh {
              "共享基础库"
            } else {
              "Foundations"
            },
            "13",
          ),
        ]),
        if bento_views.length() > 0 {
          div(class="bento-grid", bento_views)
        } else {
          div("")
        },
        if show_foundations {
          div(
            class=if model.active_tab == FoundationsTab {
              "foundations-wrap standalone"
            } else {
              "foundations-wrap"
            },
            [
              div(class="foundations-title", [
                h3(
                  if lang == Zh {
                    "Shared MoonBit Foundations · 13 块共享基础积木"
                  } else {
                    "Shared MoonBit Foundations"
                  },
                ),
                span(
                  if lang == Zh {
                    "桌面框架、Web UI、物理引擎、文档与排版内核"
                  } else {
                    "Desktop host, web UI, physics, numerics, and document kernels"
                  },
                ),
              ]),
              div(class="foundations-grid", fnd_views),
            ],
          )
        } else {
          div("")
        },
      ]),
    ]),
    section(id="lunanexus", class="section luna-stage", [
      div(class="container", [
        div(class="section-header section-header-luna", [
          div([
            p(class="eyebrow eyebrow-luna", "03 / LUNANEXUS"),
            h2(
              if lang == Zh {
                [
                  span("自主算力底座，"),
                  em("从 GPU 集群一路落到芯片。"),
                ]
              } else {
                [
                  span("Sovereign compute "),
                  em("from GPU clusters to silicon."),
                ]
              },
            ),
          ]),
          p(
            if lang == Zh {
              "LunaNexus 稳稳落在 MoonGate 通用供应契约之下，用同一套 MoonBit 工程纪律掌管集群调度、原生推理、权重与 KV 流转、强化学习、具身策略执行与单时钟芯片仿真。"
            } else {
              "LunaNexus sits cleanly below MoonGate's generic provider contract. Built in MoonBit, it owns cluster scheduling, native BF16 inference, weight and KV transfer, RL control, robotics actor execution, and deterministic chip simulation."
            },
          ),
        ]),
        div(class="bridge-strip", [
          div(class="bridge-end", [
            suite_logo("bento-mark"),
            div([small("MOONSUITE"), b("MoonGate / MoonRobo")]),
          ]),
          div(class="bridge-mid", [
            span(
              if lang == Zh {
                "通用供应契约 · 端侧策略接口"
              } else {
                "GENERIC PROVIDER CONTRACT · ACTOR RUNTIME"
              },
            ),
            div(class="bridge-beam", ""),
          ]),
          div(class="bridge-end right", [
            div([small("LUNANEXUS"), b("LunaNexa / LunaKine")]),
            nexus_logo("bento-mark"),
          ]),
        ]),
        div(class="luna-tiers", luna_views),
      ]),
    ]),
    arch_flow_section(lang),
    china_section(lang),
    zpc_section(lang),
    footer_view(lang),
  ])
}

///|
fn arch_flow_section(lang : Lang) -> @rabbita.Html {
  let names = [
    "MoonDesk", "MoonFlow", "MoonClaw", "MoonFort", "MoonGate", "LunaNexa", "LunaFlux",
    "MoonBook",
  ]
  let zh = [
    "写下可执行意图", "生成依赖工作图", "调度工具与改写", "进程级硬沙箱",
    "核算费用与路由", "调度 GPU 集群", "执行原生推理", "沉淀证据与三差",
  ]
  let en = [
    "Write executable intent", "Build durable work graph", "Run tools and patches",
    "Enforce process sandbox", "Meter spend and route", "Govern GPU cluster", "Serve native BF16",
    "Store evidence and gaps",
  ]
  let items : Array[@rabbita.Html] = []
  for index, name in names {
    items.push(
      div(
        class=if name.has_prefix("Luna") {
          "arch-step is-luna"
        } else {
          "arch-step"
        },
        [
          span(two_digit(index + 1)),
          b(name),
          small(if lang == Zh { zh[index] } else { en[index] }),
        ],
      ),
    )
  }
  section(id="flow", class="section flow-section", [
    div(class="container", [
      div(class="section-header", [
        div([
          p(class="eyebrow", "04 / FULL-STACK FLOW"),
          h2(
            if lang == Zh {
              [
                span("意图进入桌面，"),
                em("算力落到硅片，能力留在组织。"),
              ]
            } else {
              [span("Intent enters the desktop. "), em("Capability stays.")]
            },
          ),
        ]),
        p(
          if lang == Zh {
            "从创始人写下目标到硬件执行并返回实证，整条链路由八个边界分明的环节串联，任何故障都能精准定位。"
          } else {
            "Eight clear stages carry a founder's goal from the native desktop down to owned GPUs and back into living organizational memory."
          },
        ),
      ]),
      div(class="arch-rail", items),
    ]),
  ])
}

///|
fn china_section(lang : Lang) -> @rabbita.Html {
  let suffix = if lang == Zh { "zh" } else { "en" }
  section(class="section china-band", [
    div(class="container china-grid", [
      div([
        p(class="eyebrow", "05 / CHINA MARKET"),
        h2(
          if lang == Zh {
            "率先服务中国一人公司，扎根本地技术生态。"
          } else {
            "Rooted first in China's one-person companies."
          },
        ),
        p(
          if lang == Zh {
            "从国产大模型适配、本地化部署、飞书与微信入口、合规边界到真实案例，我们用 180 天分阶段验证技术信任，陪伴首批付费设计伙伴跑通长期运转。"
          } else {
            "True localization means native domestic model support, local deployment, Weixin and Feishu entry points, clear compliance boundaries, and real partner cases. Our 180-day roadmap moves step by step from open trust to paid design partners."
          },
        ),
        a(href="/plan/?lang=\{suffix}", class="btn btn-primary", escape=true, [
          span(
            if lang == Zh {
              "阅读 180 天进入计划"
            } else {
              "Read the 180-day plan"
            },
          ),
          span("↗"),
        ]),
      ]),
      div(class="phase-cards", [
        div(class="phase-row", [
          b("0–30d"),
          span(
            if lang == Zh {
              "可信开源基础与国产模型适配"
            } else {
              "Open trust base & local model adapters"
            },
          ),
        ]),
        div(class="phase-row", [
          b("31–90d"),
          span(
            if lang == Zh {
              "10 位设计伙伴与 3 个连续运行案例"
            } else {
              "10 design partners & 3 continuous cases"
            },
          ),
        ]),
        div(class="phase-row", [
          b("91–180d"),
          span(
            if lang == Zh {
              "私有化交付、镜像与合规复制"
            } else {
              "On-prem delivery, mirrors & repeatable growth"
            },
          ),
        ]),
      ]),
    ]),
  ])
}

///|
fn zpc_section(lang : Lang) -> @rabbita.Html {
  section(id="zpc", class="zpc-band", [
    div(class="container zpc-grid", [
      div(class="zpc-zero", "0"),
      div(class="zpc-copy", [
        p(class="eyebrow", "06 / ZPC HORIZON"),
        h2(
          if lang == Zh {
            "零人运行，责任依然清晰归位。"
          } else {
            "Zero-person operation with unmistakable human accountability."
          },
        ),
        p(
          if lang == Zh {
            "ZPC 代表一人公司的远期渐近线。当稳态目标、清晰权限、回滚机制与连续证据写进系统，组织就能在日常里自主运转，人类创始人专心制定宪法、持有资产并对最终结果担责。"
          } else {
            "ZPC marks the long-term horizon of a one-person company. Once steady goals, strict permissions, reversible actions, and continuous evidence live inside the system, daily execution runs autonomously while human founders write the constitution, own the assets, and hold final accountability."
          },
        ),
        div(class="zpc-formula", [
          span("STEADY STATE"),
          b("Goal × Authority × Evidence × Reversibility"),
        ]),
      ]),
    ]),
  ])
}
