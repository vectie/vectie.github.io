///|
fn two_digit(n : Int32) -> String {
  if n < 10 {
    "0\{n}"
  } else {
    "\{n}"
  }
}

///|
fn stage_class(stage : Stage) -> String {
  match stage {
    Open => "open"
    Alpha => "alpha"
    Building => "building"
  }
}

///|
fn stage_label(stage : Stage, lang : Lang) -> String {
  match (stage, lang) {
    (Open, Zh) => "开源运行"
    (Open, En) => "Open & live"
    (Alpha, _) => "Alpha"
    (Building, Zh) => "建设中"
    (Building, En) => "Building"
  }
}

///|
fn stage_view(product : Product, lang : Lang) -> @rabbita.Html {
  span(class="stage-pill stage-\{stage_class(product.stage)}", [
    i(""),
    span(stage_label(product.stage, lang)),
  ])
}

///|
fn brand(lang : Lang) -> @rabbita.Html {
  a(
    href="/?lang=\{if lang == Zh { "zh" } else { "en" }}",
    class="brand",
    attrs=@html.Attrs::build().aria_label("Vectie home"),
    escape=true,
    [
      suite_logo("brand-logo"),
      span([span("VECTIE"), small("MoonSuite · LunaNexus")]),
    ],
  )
}

///|
fn repo_doc_url(github : String, lang : Lang) -> String {
  if lang == Zh {
    "\{github}/blob/main/README_CN.md"
  } else {
    github
  }
}

///|
fn nav_view(dispatch : Dispatch[Msg], model : Model) -> @rabbita.Html {
  let lang = model.lang
  let suffix = if lang == Zh { "zh" } else { "en" }
  let q = if model.theme == Light {
    "lang=\{suffix}&theme=light"
  } else {
    "lang=\{suffix}"
  }
  div(class="nav-wrap", [
    header(class="nav", [
      brand(lang),
      nav(
        class="nav-links",
        attrs=@html.Attrs::build().aria_label(
          if lang == Zh {
            "主导航"
          } else {
            "Main navigation"
          },
        ),
        [
          a(
            href="/?\{q}#loop",
            escape=true,
            if lang == Zh {
              "自进化"
            } else {
              "Loop"
            },
          ),
          a(
            href="/?\{q}#catalog",
            escape=true,
            if lang == Zh {
              "全系 41 模块"
            } else {
              "All 41"
            },
          ),
          a(href="/?\{q}#lunanexus", escape=true, "LunaNexus"),
          a(
            href="/?\{q}#evidence",
            escape=true,
            if lang == Zh {
              "实测证据"
            } else {
              "Evidence"
            },
          ),
          a(
            href="/?\{q}#flow",
            escape=true,
            if lang == Zh {
              "全栈架构"
            } else {
              "Architecture"
            },
          ),
          a(
            href="/plan/?\{q}",
            escape=true,
            if lang == Zh {
              "中国计划"
            } else {
              "China Plan"
            },
          ),
        ],
      ),
      div(class="nav-right", [
        button(
          class="theme-btn",
          type_="button",
          on_click=dispatch(ToggleTheme),
          attrs=@html.Attrs::build().aria_label(
            if model.theme == Light {
              if lang == Zh {
                "切换至深色模式"
              } else {
                "Switch to dark mode"
              }
            } else if lang == Zh {
              "切换至浅色模式"
            } else {
              "Switch to light mode"
            },
          ),
          if model.theme == Light {
            "☾"
          } else {
            "☀"
          },
        ),
        button(
          class="lang-btn",
          type_="button",
          on_click=dispatch(ToggleLang),
          attrs=@html.Attrs::build().aria_label(
            if lang == Zh {
              "Switch to English"
            } else {
              "切换至中文"
            },
          ),
          if lang == Zh {
            "EN"
          } else {
            "中文"
          },
        ),
        button(
          class="menu-btn",
          type_="button",
          on_click=dispatch(ToggleMenu),
          attrs=@html.Attrs::build()
            .aria_label(
              if lang == Zh {
                "打开导航菜单"
              } else {
                "Toggle navigation menu"
              },
            )
            .aria_expanded(if model.menu_open { "true" } else { "false" }),
          if model.menu_open {
            "×"
          } else {
            "≡"
          },
        ),
      ]),
    ]),
    if model.menu_open {
      div(on_click=dispatch(CloseMenu), [
        nav(
          class="mobile-drawer",
          attrs=@html.Attrs::build().aria_label(
            if lang == Zh {
              "移动导航"
            } else {
              "Mobile navigation"
            },
          ),
          [
            a(href="/?lang=\{suffix}#loop", escape=true, [
              span(
                if lang == Zh {
                  "自进化闭环"
                } else {
                  "Self-Evolving Loop"
                },
              ),
              span("01"),
            ]),
            a(href="/?\{q}#catalog", escape=true, [
              span(
                if lang == Zh {
                  "全系 41 模块"
                } else {
                  "All 41 Modules"
                },
              ),
              span("02"),
            ]),
            a(href="/?lang=\{suffix}#lunanexus", escape=true, [
              span("LunaNexus"),
              span("03"),
            ]),
            a(href="/?lang=\{suffix}#evidence", escape=true, [
              span(
                if lang == Zh {
                  "实测证据"
                } else {
                  "Measured Evidence"
                },
              ),
              span("03.5"),
            ]),
            a(href="/?lang=\{suffix}#flow", escape=true, [
              span(
                if lang == Zh {
                  "交互全栈架构图"
                } else {
                  "Architecture Map"
                },
              ),
              span("04"),
            ]),
            a(href="/plan/?lang=\{suffix}", escape=true, [
              span(if lang == Zh { "中国计划" } else { "China Plan" }),
              span("05"),
            ]),
          ],
        ),
      ])
    } else {
      div("")
    },
  ])
}

///|
fn visual_copy(visual : String) -> (String, String, Array[String]) {
  match visual {
    "runtime" =>
      (
        "RUN / 04A7",
        "Bounded agent runtime",
        ["tool_call", "patch_applied", "test_passed", "receipt.accept"],
      )
    "memory" =>
      (
        "BOOK / KEEPER",
        "Three-gap memory",
        ["info_gap · 2", "cognition_gap · 1", "exec_gap · 3", "verify_claim"],
      )
    "town" =>
      (
        "TOWN / 24H",
        "Resident field",
        [
          "Mayor · active", "Keeper · writing", "Builder · running", "Patrol · ok",
        ],
      )
    "flow" =>
      (
        "FLOW / R17",
        "Evidence work graph",
        ["intent", "attempt · 03", "acceptance", "artifact"],
      )
    "desk" =>
      (
        "DESK / BOOK 08",
        "Executable document",
        ["MoonWiki", "MoonCode", "Review", "MoonStem PDF"],
      )
    "gate" =>
      (
        "GATE / LIVE",
        "Provider control plane",
        [
          "LunaNexa · 18ms", "Qwen · 32ms", "DeepSeek · ok", "failover · armed",
        ],
      )
    "erp" =>
      (
        "COMPANY / AUTH",
        "Institutional ledger",
        ["proposal", "authority check", "SoD review", "local posting"],
      )
    "fort" =>
      (
        "FORT / ISOLATE",
        "Fail-closed sandbox",
        ["token · one-shot", "fs · confined", "net · blocked", "firecracker"],
      )
    "os" =>
      (
        "OS / ARM64",
        "Six-boot continuity",
        [
          "elf2 · 1024x600", "qemu · signed", "draft · resumed", "receipt · 1x",
        ],
      )
    "grad" =>
      (
        "GRAD / AUTOGRAD",
        "Zero-Torch training",
        [
          "semantics · pure", "autograd · native", "cuda · lowered", "step · verified",
        ],
      )
    "bird" =>
      (
        "BIRD / REVIEW",
        "Document workspace",
        [
          "issues · tracked", "opinion · draft", "2nd review · ok", "client · handoff",
        ],
      )
    "nexa" =>
      (
        "NEXA / CLUSTER",
        "GPU & MaaS control",
        [
          "nodes · enrolled", "lease · exclusive", "quota · metered", "console · live",
        ],
      )
    "flux" =>
      (
        "FLUX / SM120",
        "Native BF16 inference",
        [
          "bf16 · verified", "paged-kv · on", "cuda · qualified", "weights · signed",
        ],
      )
    "flex" =>
      (
        "FLEX / CORE",
        "Narrow inference core",
        ["tensor · native", "attention · pure", "zero-glue", "unit-tested"],
      )
    "cake" =>
      (
        "CAKE / XFER",
        "Weight & KV transfer",
        ["prefix-kv · reuse", "checksum · ok", "worker sync", "aligned"],
      )
    "rein" =>
      (
        "REIN / RL",
        "RL control plane",
        ["rollout · flux", "reward · logged", "sync · cake", "checkpoint"],
      )
    "kine" =>
      (
        "KINE / ACTOR",
        "Embodied runtime",
        ["obs · 100Hz", "policy · native", "jitter · low", "MoonRobo link"],
      )
    "chip" =>
      (
        "CHIP / CLK1",
        "Single-clock sim",
        ["phase 0..5 · pass", "rtl · typed", "clock · sync", "native build"],
      )
    "robo" =>
      (
        "ROBO / E1",
        "Physical safety loop",
        ["telemetry", "calibration", "safety gate", "LunaKine"],
      )
    "lunar" =>
      (
        "LUNAR / SITE 01",
        "Traverse evidence",
        ["slope · 8.4°", "energy · 72%", "hazard · safe", "hold"],
      )
    "mold" =>
      (
        "MOLD / REV 12",
        "Representation lineage",
        ["editable CAD", "simulation", "render", "known loss · 02"],
      )
    "cast" =>
      (
        "CAST / G5",
        "Production rail",
        ["rights · locked", "shots · 18/24", "QC · review", "budget · 63%"],
      )
    "fish" =>
      (
        "FISH / SHADOW",
        "Governed research",
        ["thesis · logged", "invalidation", "shadow · only", "weekly review"],
      )
    "link" =>
      (
        "LINK / BOM",
        "Physical build record",
        ["requirements", "part select", "interfaces", "assembly"],
      )
    "poly" =>
      (
        "POLY / BRIEF",
        "Policy appraisal",
        ["framing", "stakeholders", "appraisal", "delivery"],
      )
    "watt" =>
      (
        "WATT / LAB",
        "Interactive circuits",
        ["circuit · wired", "signal · live", "study bot", "44 tests · ok"],
      )
    _ =>
      (
        "FIND / R&D",
        "Question frontier",
        ["claim", "counterexample", "open gap", "next test"],
      )
  }
}

///|
fn product_capture(product : Product) -> String {
  match product.slug {
    "moonclaw" => "/shots/moonclaw.png"
    "moonbook" => "/shots/moonbook.png"
    "moontown" => "/shots/moontown.png"
    "moondesk" => "/shots/moondesk.png"
    "moongate" => "/shots/moongate.png"
    "moonproj" => "/shots/moonproj.png"
    "moonrobo" => "/shots/moonrobo.png"
    "moonmoon" => "/shots/moonmoon.png"
    "mooncast" => "/shots/mooncast.png"
    _ => ""
  }
}

///|
fn product_media(product : Product) -> @rabbita.Html {
  let capture = product_capture(product)
  if capture != "" {
    div(class="bento-media", [
      img(class="shot", src=capture, alt="\{product.name} interface capture"),
    ])
  } else {
    let (tag, subtitle, lanes) = visual_copy(product.visual)
    let pills : Array[@rabbita.Html] = []
    for lane in lanes {
      pills.push(div(class="schem-pill", lane))
    }
    div(class="bento-media", [
      div(class="bento-schematic", [
        div(class="schem-head", [span(tag), span(subtitle)]),
        div(class="schem-lanes", pills),
      ]),
    ])
  }
}

///|
fn footer_view(lang : Lang) -> @rabbita.Html {
  footer(class="footer", [
    div(class="container footer-inner", [
      brand(lang),
      p(
        if lang == Zh {
          "Vectie 用 MoonBit 构建 MoonSuite 与 LunaNexus，面向持续创新并建造真实未来的全自主智能体组织。"
        } else {
          "Vectie builds MoonSuite and LunaNexus in MoonBit for autonomous agent organizations that innovate and ship real futures."
        },
      ),
      div(class="footer-links", [
        a(
          class="footer-link",
          href=repo_doc_url("https://github.com/vectie/moonvis", lang),
          escape=true,
          "MoonVis Design System ↗",
        ),
        a(
          class="footer-link",
          href="https://github.com/vectie",
          escape=true,
          "github.com/vectie ↗",
        ),
      ]),
    ]),
  ])
}
