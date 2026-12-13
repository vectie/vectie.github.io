///|
fn product_page(
  dispatch : Dispatch[Msg],
  model : Model,
  product : Product,
) -> @rabbita.Html {
  let lang = model.lang
  let suffix = if lang == Zh { "zh" } else { "en" }
  let strengths : Array[@rabbita.Html] = []
  for index, strength in product.strengths {
    strengths.push(
      article(class="strength-card", [
        span(two_digit(index + 1)),
        h3(strength.get(lang)),
      ]),
    )
  }
  let iface_chips : Array[@rabbita.Html] = []
  for name in product.interfaces {
    iface_chips.push(span(class="iface-chip", name))
  }
  let back_hash = match product.kind {
    Luna => "lunanexus"
    _ => "catalog"
  }
  let kind_eyebrow = match product.kind {
    Core => "MOONSUITE CORE"
    Luna => "LUNANEXUS STACK"
    Case => "REAL-WORLD DOMAIN"
  }
  let capture = product_capture(product)
  let visual_node : @rabbita.Html = if capture != "" {
    div(class="large-visual", [
      img(src=capture, alt="\{product.name} interface capture"),
    ])
  } else {
    let (tag, subtitle, lanes) = visual_copy(product.visual)
    let pills : Array[@rabbita.Html] = []
    for lane in lanes {
      pills.push(div(class="schem-pill", lane))
    }
    div(class="large-visual \{kind_class(product.kind)}", [
      div(class="bento-schematic", [
        div(class="schem-head", [span(tag), span(subtitle)]),
        div(class="schem-lanes", pills),
      ]),
    ])
  }
  main_(
    class="subpage\{if product.kind == Luna { " subpage-luna" } else { "" }}",
    [
      nav_view(dispatch, model),
      section(class="product-hero", [
        div(class="container", [
          div(class="crumb-row", [
            a(
              class="crumb-back",
              href="/?lang=\{suffix}#\{back_hash}",
              escape=true,
              if lang == Zh {
                "← 返回全景"
              } else {
                "← Back to overview"
              },
            ),
            stage_view(product, lang),
          ]),
          div(class="product-hero-grid", [
            div([
              p(
                class=if product.kind == Luna {
                  "eyebrow eyebrow-luna"
                } else {
                  "eyebrow"
                },
                "\{kind_eyebrow} · \{product.role.get(lang)}",
              ),
              div(class="title-lockup", [
                product_logo(product, "bento-mark"),
                h1(product.name),
              ]),
              blockquote(
                class="product-quote",
                "“\{product.philosophy.get(lang)}”",
              ),
              p(class="product-lead", product.intro.get(lang)),
              div(class="hero-actions", [
                a(
                  href=repo_doc_url(product.github, lang),
                  class=if product.kind == Luna {
                    "btn btn-luna"
                  } else {
                    "btn btn-primary"
                  },
                  escape=true,
                  [
                    span(
                      if lang == Zh {
                        "中文文档 README_CN"
                      } else {
                        "Open repository"
                      },
                    ),
                    span("↗"),
                  ],
                ),
                if lang == Zh {
                  a(href=product.github, class="btn btn-ghost", escape=true, [
                    span("GitHub 源码"),
                    span("↗"),
                  ])
                } else {
                  a(href="#opc", class="btn btn-ghost", escape=true, [
                    span("OPC role"),
                    span("↓"),
                  ])
                },
              ]),
            ]),
            visual_node,
          ]),
        ]),
      ]),
      section(class="paper-detail", [
        div(class="container paper-detail-grid", [
          div([
            p(class="eyebrow eyebrow-paper", "01 / OWNERSHIP"),
            h2(
              if lang == Zh {
                "它所守护的清晰边界"
              } else {
                "The boundary it owns"
              },
            ),
          ]),
          div([
            p(class="paper-body-p", product.deep_dive.get(lang)),
            div(class="evidence-box", [
              span(
                if lang == Zh {
                  "实证状态"
                } else {
                  "EVIDENCE & MATURITY"
                },
              ),
              p(product.evidence.get(lang)),
            ]),
          ]),
        ]),
      ]),
      section(class="section", [
        div(class="container", [
          div(class="section-header", [
            div([
              p(
                class=if product.kind == Luna {
                  "eyebrow eyebrow-luna"
                } else {
                  "eyebrow"
                },
                "02 / DESIGN STANCE",
              ),
              h2(
                if lang == Zh {
                  "落进代码里的工程立场。"
                } else {
                  "Engineering convictions written into code."
                },
              ),
            ]),
          ]),
          div(class="strengths-grid", strengths),
        ]),
      ]),
      section(id="opc", class="section section-tight opc-band", [
        div(class="container opc-grid", [
          div(class="opc-circle", [b("1"), span("FOUNDER")]),
          div([
            p(class="eyebrow", "AUTONOMOUS LEVERAGE"),
            h2(
              if lang == Zh {
                "\{product.name} 怎样放大一人公司？"
              } else {
                "How \{product.name} amplifies a one-person company"
              },
            ),
            p(product.opc.get(lang)),
          ]),
          div(class="opc-eq", [
            span(
              if lang == Zh {
                "创始人判断"
              } else {
                "Founder judgment"
              },
            ),
            b("×"),
            span(product.name),
            b("="),
            span(
              if lang == Zh {
                "持续复利产能"
              } else {
                "Compounding output"
              },
            ),
          ]),
        ]),
      ]),
      section(class="section", [
        div(class="container interfaces-grid", [
          div([
            p(class="eyebrow", "03 / INTERFACES"),
            h2(
              if lang == Zh {
                "各守边界，合则成势。"
              } else {
                "Strict borders make composition strong."
              },
            ),
            p(
              if lang == Zh {
                "每一层只管自己该管的事，协作接口写进契约里，出问题时一眼定位根因。"
              } else {
                "Each layer holds one explicit responsibility so modules compose cleanly and failures point straight to their source."
              },
            ),
          ]),
          div(class="iface-chips", iface_chips),
        ]),
      ]),
      footer_view(lang),
    ],
  )
}

///|
fn not_found_page(dispatch : Dispatch[Msg], model : Model) -> @rabbita.Html {
  main_(class="subpage", [
    nav_view(dispatch, model),
    section(class="section", [
      div(class="container", [
        p(class="eyebrow", "404 / UNKNOWN ROUTE"),
        h1("Not found"),
        p(
          class="product-lead",
          if model.lang == Zh {
            "这条产品轨道暂不存在。"
          } else {
            "This product route does not exist."
          },
        ),
        a(
          href="/",
          class="btn btn-primary",
          escape=true,
          if model.lang == Zh {
            "返回主页"
          } else {
            "Back home"
          },
        ),
      ]),
    ]),
  ])
}
