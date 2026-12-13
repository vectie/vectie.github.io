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
  a(
    href=repo_doc_url(item.github, lang),
    class="foundation-tile",
    escape=true,
    [
      div(class="fnd-head", [b(item.name), span(item.category.get(lang))]),
      p(item.role.get(lang)),
    ],
  )
}

///|
fn matches_query(haystack : String, query : String) -> Bool {
  if query == "" {
    true
  } else {
    haystack.to_lower().contains(query)
  }
}

///|
fn product_matches(product : Product, query : String, lang : Lang) -> Bool {
  if query == "" {
    true
  } else {
    matches_query(product.name, query) ||
    matches_query(product.slug, query) ||
    matches_query(product.role.get(lang), query) ||
    matches_query(product.intro.get(lang), query) ||
    matches_query(product.philosophy.get(lang), query)
  }
}

///|
fn foundation_matches(
  item : FoundationItem,
  query : String,
  lang : Lang,
) -> Bool {
  if query == "" {
    true
  } else {
    matches_query(item.name, query) ||
    matches_query(item.category.get(lang), query) ||
    matches_query(item.role.get(lang), query)
  }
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

  let query = model.search_query.trim().to_owned().to_lower()
  let base_products : Array[Product] = match model.active_tab {
    All => products()
    CoreTab => core_products()
    LunaTab => luna_products()
    WorldsTab => case_products()
    FoundationsTab => []
  }

  let bento_views : Array[@rabbita.Html] = []
  for product in base_products {
    if product_matches(product, query, lang) {
      bento_views.push(bento_product_card(product, lang))
    }
  }

  let fnd_views : Array[@rabbita.Html] = []
  for item in fnds {
    if foundation_matches(item, query, lang) {
      fnd_views.push(foundation_tile(item, lang))
    }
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

  let show_foundations = (
      model.active_tab == All || model.active_tab == FoundationsTab
    ) &&
    fnd_views.length() > 0
  let catalog_empty = bento_views.length() == 0 && !show_foundations

  main_([
    nav_view(dispatch, model),
    section(id="top", class="hero", [
      div(class="hero-bg", attrs=@html.Attrs::build().aria_hidden("true"), [
        div(class="hero-grid-dots", ""),
        div(class="aurora aurora-route", ""),
        div(class="aurora aurora-luna", ""),
        div(class="aurora aurora-signal", ""),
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
              span(class="orbit-pill pill-route p-claw", "MoonClaw"),
              span(class="orbit-pill pill-route p-book", "MoonBook"),
              span(class="orbit-pill pill-route p-flow", "MoonFlow"),
              span(class="orbit-pill pill-signal p-gate", "MoonGate"),
              span(class="orbit-pill pill-luna p-nexa", "LunaNexa"),
              span(class="orbit-pill pill-luna p-flux", "LunaFlux"),
              span(class="orbit-pill pill-luna p-chip", "LunaChip"),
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
        div(class="catalog-controls", [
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
          div(class="search-wrap", [
            input(
              id="catalog-search",
              name="catalog-search",
              class="search-input",
              value=model.search_query,
              placeholder=if lang == Zh {
                "按名称或能力筛选模块，例如 LunaFlux、沙箱"
              } else {
                "Filter modules by name or role, e.g. LunaFlux"
              },
              on_input=fn(v) { dispatch(SearchCatalog(v)) },
              attrs=@html.Attrs::build().aria_label(
                if lang == Zh {
                  "筛选全部 37 个模块"
                } else {
                  "Filter all 37 modules"
                },
              ),
            ),
            if model.search_query != "" {
              button(
                class="search-clear",
                type_="button",
                on_click=dispatch(SearchCatalog("")),
                if lang == Zh {
                  "清空"
                } else {
                  "Clear"
                },
              )
            } else {
              span("")
            },
          ]),
        ]),
        if catalog_empty {
          div(class="empty-state", [
            b(
              if lang == Zh {
                "当前条件下没有匹配的模块"
              } else {
                "No modules match this filter"
              },
            ),
            p(
              if lang == Zh {
                "试试清空关键词，或者切回全部 37 个模块。"
              } else {
                "Clear the search text or switch back to all 37 modules."
              },
            ),
            button(
              class="btn btn-primary",
              type_="button",
              on_click=dispatch(SearchCatalog("")),
              if lang == Zh {
                "重置筛选"
              } else {
                "Reset search"
              },
            ),
          ])
        } else {
          div("")
        },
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
    evidence_section(lang),
    arch_flow_section(dispatch, model),
    china_section(lang),
    zpc_section(lang),
    footer_view(lang),
  ])
}

///|
fn evidence_card(
  repo : String,
  tag : String,
  metric : String,
  copy : String,
  href : String,
  lang : Lang,
) -> @rabbita.Html {
  a(href~, class="evidence-card", escape=true, [
    div(class="ev-top", [span(tag), span(repo)]),
    b(metric),
    p(copy),
    span(
      class="ev-link",
      if lang == Zh {
        "查看仓库实证 ↗"
      } else {
        "Inspect repo evidence ↗"
      },
    ),
  ])
}

///|
fn evidence_section(lang : Lang) -> @rabbita.Html {
  section(id="evidence", class="section evidence-band", [
    div(class="container", [
      div(class="section-header", [
        div([
          p(class="eyebrow eyebrow-signal", "03.5 / MEASURED EVIDENCE"),
          h2(
            if lang == Zh {
              [span("每一层边界，"), em("都有实测数字背书。")]
            } else {
              [span("Every layer backed by "), em("verifiable numbers.")]
            },
          ),
        ]),
        p(
          if lang == Zh {
            "下方数字直接来自各开源仓库的硬件基准与测试套件，点击即可跳转对应仓库核验原始记录。"
          } else {
            "Every figure below comes straight from repository benchmarks and live test suites. Open any card to inspect the source record on GitHub."
          },
        ),
      ]),
      div(class="evidence-grid", [
        evidence_card(
          "LunaCake",
          "KV RESTORE P95",
          "4.14–4.89 ms",
          if lang == Zh {
            "DGX Spark GB10 实测热点前缀 KV 恢复 P95 延迟，跨步保持端到端校验一致。"
          } else {
            "Measured hot prefix KV restore P95 latency on DGX Spark GB10 with end-to-end checksum verification."
          },
          repo_doc_url("https://github.com/vectie/lunacake", lang),
          lang,
        ),
        evidence_card(
          "LunaFlux",
          "SM120 NATIVE BF16",
          "GB10 / sm120",
          if lang == Zh {
            "全原生 BF16 推理与分页 KV 路径完成 sm120 硬件实测验证，无胶水层中转。"
          } else {
            "Native BF16 inference and paged KV path qualified directly on sm120 hardware with zero Python glue."
          },
          repo_doc_url("https://github.com/vectie/lunaflux", lang),
          lang,
        ),
        evidence_card(
          "MoonGate",
          "CONTROL PLANE SUITE",
          "1,369 / 1,369",
          if lang == Zh {
            "多模型网关、成本核算、凭证隔离与故障切换全套测试全部通过。"
          } else {
            "Full test suite passing across provider routing, spend metering, credential isolation, and failover."
          },
          repo_doc_url("https://github.com/vectie/moongate", lang),
          lang,
        ),
        evidence_card(
          "LunaFlex",
          "INFERENCE CORE",
          "819 / 819",
          if lang == Zh {
            "纯 MoonBit 张量算子与注意力核心通过 819 项单元测试，接口清晰可组合。"
          } else {
            "Pure MoonBit tensor operators and attention primitives verified across 819 deterministic unit tests."
          },
          repo_doc_url("https://github.com/vectie/lunaflex", lang),
          lang,
        ),
        evidence_card(
          "MoonBook",
          "NATIVE + WASM",
          "721 + 448",
          if lang == Zh {
            "三差记忆账本与校验引擎在原生后端和 WebAssembly 端同步通过 1,169 项验证。"
          } else {
            "Three-gap memory ledger and claim verifier passing 721 native tests and 448 WebAssembly tests."
          },
          repo_doc_url("https://github.com/vectie/moonbook", lang),
          lang,
        ),
        evidence_card(
          "MoonPoly & MoonEdit",
          "DOMAIN + EDITOR",
          "789 + 693",
          if lang == Zh {
            "公共政策研判引擎与本地结构化文档编辑器合计 1,482 项自动化测试稳定绿灯。"
          } else {
            "Policy appraisal engine and structured document kernel green across 1,482 combined automated tests."
          },
          repo_doc_url("https://github.com/vectie/moonpoly", lang),
          lang,
        ),
      ]),
    ]),
  ])
}

///|
fn arch_neighbors(slug : String) -> Array[String] {
  match slug {
    "moondesk" => ["moonflow", "moonbook", "moonproj"]
    "moonflow" => ["moondesk", "moonclaw", "moonbook"]
    "moonclaw" => ["moonflow", "moonfort", "moongate", "moonbook"]
    "moonfort" => ["moonclaw", "moongate"]
    "moonbook" => ["moondesk", "moonflow", "moonclaw", "moonproj"]
    "moongate" => ["moonclaw", "moonfort", "lunanexa", "lunaflux"]
    "moonrobo" => ["moonclaw", "lunakine", "moonbook"]
    "moonproj" => ["moondesk", "moonbook", "moongate"]
    "lunanexa" => ["moongate", "lunaflux", "lunarein", "lunacake"]
    "lunaflux" => ["moongate", "lunanexa", "lunaflex", "lunacake", "lunarein"]
    "lunaflex" => ["lunaflux", "lunachip"]
    "lunacake" => ["lunanexa", "lunaflux", "lunarein"]
    "lunarein" => ["lunanexa", "lunaflux", "lunacake", "lunakine"]
    "lunakine" => ["moonrobo", "lunarein", "lunaflex"]
    "lunachip" => ["lunaflex", "lunaflux"]
    _ => ["moonclaw", "lunanexa"]
  }
}

///|
fn contains_slug(list : Array[String], target : String) -> Bool {
  for item in list {
    if item == target {
      return true
    }
  }
  false
}

///|
fn arch_node_button(
  dispatch : Dispatch[Msg],
  slug : String,
  label : String,
  sub : String,
  active : String,
  neighbors : Array[String],
) -> @rabbita.Html {
  let cls = if slug == active {
    "arch-node-btn is-active"
  } else if contains_slug(neighbors, slug) {
    "arch-node-btn is-neighbor"
  } else {
    "arch-node-btn is-dimmed"
  }
  button(
    class=cls,
    type_="button",
    on_click=dispatch(SelectArchNode(slug)),
    attrs=@html.Attrs::build().aria_pressed(
      if slug == active {
        "true"
      } else {
        "false"
      },
    ),
    [b(label), span(sub)],
  )
}

///|
fn arch_flow_section(dispatch : Dispatch[Msg], model : Model) -> @rabbita.Html {
  let lang = model.lang
  let suffix = if lang == Zh { "zh" } else { "en" }
  let active_slug = model.active_arch
  let neighbors = arch_neighbors(active_slug)
  let selected = match product_by_slug(active_slug) {
    Some(p) => p
    None => products()[0]
  }

  let suite_nodes : Array[(String, String, String, String)] = [
    ("moondesk", "MoonDesk", "意图桌面", "Intent desktop"),
    ("moonflow", "MoonFlow", "证据工作图", "Work graph"),
    ("moonclaw", "MoonClaw", "自改写运行时", "Agent runtime"),
    ("moonfort", "MoonFort", "硬隔离沙箱", "Hard sandbox"),
    ("moonbook", "MoonBook", "三差记忆账本", "Memory ledger"),
    ("moongate", "MoonGate", "模型与成本网关", "Provider gate"),
    ("moonrobo", "MoonRobo", "物理安全闭环", "Robotics loop"),
    ("moonproj", "MoonProj", "组织治理账本", "Org ledger"),
  ]
  let luna_nodes : Array[(String, String, String, String)] = [
    ("lunanexa", "LunaNexa", "GPU 集群控制", "Cluster control"),
    ("lunaflux", "LunaFlux", "原生 BF16 推理", "Native inference"),
    ("lunaflex", "LunaFlex", "窄内核算子", "Inference core"),
    ("lunacake", "LunaCake", "权重与 KV 传输", "Weight & KV xfer"),
    ("lunarein", "LunaRein", "RL 闭环训练", "RL control plane"),
    ("lunakine", "LunaKine", "具身策略执行", "Embodied actor"),
    ("lunachip", "LunaChip", "单时钟芯片仿真", "Silicon sim"),
  ]

  let suite_btns : Array[@rabbita.Html] = []
  for item in suite_nodes {
    let (slug, label, zh_sub, en_sub) = item
    suite_btns.push(
      arch_node_button(
        dispatch,
        slug,
        label,
        if lang == Zh {
          zh_sub
        } else {
          en_sub
        },
        active_slug,
        neighbors,
      ),
    )
  }

  let luna_btns : Array[@rabbita.Html] = []
  for item in luna_nodes {
    let (slug, label, zh_sub, en_sub) = item
    luna_btns.push(
      arch_node_button(
        dispatch,
        slug,
        label,
        if lang == Zh {
          zh_sub
        } else {
          en_sub
        },
        active_slug,
        neighbors,
      ),
    )
  }

  let neighbor_chips : Array[@rabbita.Html] = []
  for nb in neighbors {
    let nb_name = match product_by_slug(nb) {
      Some(p) => p.name
      None => nb
    }
    neighbor_chips.push(
      button(
        class="arch-chip-btn",
        type_="button",
        on_click=dispatch(SelectArchNode(nb)),
        "↔ \{nb_name}",
      ),
    )
  }

  section(id="flow", class="section flow-section", [
    div(class="container", [
      div(class="section-header", [
        div([
          p(class="eyebrow", "04 / INTERACTIVE ARCHITECTURE MAP"),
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
            "点击任意节点，右侧面板即时高亮它的上下游契约邻接模块，清晰查看 MoonSuite 与 LunaNexus 如何衔接。"
          } else {
            "Click any node to highlight its direct contract neighbors across MoonSuite and LunaNexus, then jump straight into its module spec or repository."
          },
        ),
      ]),
      div(class="arch-workspace", [
        div(class="arch-canvas", [
          div(class="arch-plane", [
            div(class="arch-plane-label", [
              span("MOONSUITE PLANE"),
              span("AGENT OS & GOVERNANCE"),
            ]),
            div(class="arch-nodes-grid", suite_btns),
          ]),
          div(class="arch-plane arch-plane-luna", [
            div(class="arch-plane-label", [
              span("LUNANEXUS PLANE"),
              span("SOVEREIGN COMPUTE & SILICON"),
            ]),
            div(class="arch-nodes-grid", luna_btns),
          ]),
        ]),
        aside(class="arch-inspector", [
          div(class="arch-insp-head", [
            product_logo(selected, "bento-mark"),
            div([h3(selected.name), span(selected.role.get(lang))]),
          ]),
          p(class="arch-insp-quote", "“\{selected.philosophy.get(lang)}”"),
          p(class="arch-insp-desc", selected.intro.get(lang)),
          div([
            p(
              class="eyebrow",
              if lang == Zh {
                "直接协作契约"
              } else {
                "DIRECT CONTRACT NEIGHBORS"
              },
            ),
            div(class="arch-insp-links", neighbor_chips),
          ]),
          div(class="hero-actions", [
            a(
              href="/products/\{selected.slug}/?lang=\{suffix}",
              class=if selected.kind == Luna {
                "btn btn-luna"
              } else {
                "btn btn-primary"
              },
              escape=true,
              [
                span(
                  if lang == Zh {
                    "查看模块详情"
                  } else {
                    "Open module"
                  },
                ),
                span("↗"),
              ],
            ),
            a(
              href=repo_doc_url(selected.github, lang),
              class="btn btn-ghost",
              escape=true,
              [
                span(if lang == Zh { "中文文档" } else { "GitHub" }),
                span("↗"),
              ],
            ),
          ]),
        ]),
      ]),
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
