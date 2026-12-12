///|
struct MarketPhase {
  days : String
  title : Bilingual
  copy : Bilingual
}

///|
fn market_phases() -> Array[MarketPhase] {
  [
    {
      days: "0–30",
      title: bi("可信基础", "Trust foundation"),
      copy: bi(
        "统一公开仓库及开源协议，补齐中文文档、本地安装路径以及架构白皮书，完成 Qwen、DeepSeek、Kimi、GLM 及 LunaNexa 私有集群适配。",
        "Unify public repositories and licenses, publish Chinese guides and installers, and verify adapters for Qwen, DeepSeek, Kimi, GLM, and private LunaNexa clusters.",
      ),
    },
    {
      days: "31–60",
      title: bi("窄口样板", "Focused wedge"),
      copy: bi(
        "聚焦 OPC Research OS 单一入口，用 MoonDesk、MoonBook、MoonClaw 与 Moontown 跑通每周情报更新与创始人简报，公开完整成本与复现步骤。",
        "Focus on one clear wedge: OPC Research OS. Combine MoonDesk, MoonBook, MoonClaw, and Moontown to run weekly cited intelligence briefs with published cost profiles.",
      ),
    },
    {
      days: "61–90",
      title: bi("设计伙伴", "Design partners"),
      copy: bi(
        "邀请 10 位中国独立开发者与小微企业创始人每周共创，深耕两个垂直行业，跑出 3 个连续运行满 30 天的真实案例与首批付费部署。",
        "Partner with 10 Chinese indie builders and small-business founders across two verticals, targeting three continuous 30-day runs and the first paid deployments.",
      ),
    },
    {
      days: "91–180",
      title: bi("复制合规", "Scale & govern"),
      copy: bi(
        "补全 Gitee 镜像、微信与飞书入口、国内包镜像源与私有化交付形态，同步完成 ICP 路径研判、隐私评估与内容标识治理。",
        "Ship Gitee mirrors, Weixin and Feishu entry points, domestic package mirrors, and on-prem images alongside ICP, privacy, and content-labeling readiness.",
      ),
    },
  ]
}

///|
fn plan_view(dispatch : Dispatch[Msg], model : Model) -> @rabbita.Html {
  let lang = model.lang
  let roadmap : Array[@rabbita.Html] = []
  for index, phase in market_phases() {
    roadmap.push(
      article(class="roadmap-row", [
        div([span("PHASE \{two_digit(index + 1)}"), b("\{phase.days} DAYS")]),
        h3(phase.title.get(lang)),
        p(phase.copy.get(lang)),
      ]),
    )
  }
  let workstreams = [
    (
      "01",
      bi("产品定位", "Positioning"),
      bi(
        "面向一人公司的全自主 Agent OS。首发聚焦明确结果：让单人创始人拥有一套持续运转、账目清晰、随实战进化的软件组织。",
        "An autonomous Agent OS built for one-person companies. Launch around one tangible promise: a solo founder running a durable, auditable, self-improving software organization.",
      ),
    ),
    (
      "02",
      bi("本地适配", "Localization"),
      bi(
        "原生适配国内主流模型与 LunaNexa 自建集群，配齐中文评测集、顺畅安装体验、Gitee 镜像以及离线私有部署能力。",
        "Native domestic model adapters paired with LunaNexa private clusters, Chinese evaluation benchmarks, smooth local installs, Gitee mirrors, and offline on-prem modes.",
      ),
    ),
    (
      "03",
      bi("透明证据", "Trust & evidence"),
      bi(
        "如实公开成熟度标签、演示案例、签名发布包、威胁模型、基准收据以及回滚录像，让工程师用事实做判断。",
        "Publish honest maturity labels, reproducible demos, signed releases, threat models, benchmark receipts, and rollback recordings so engineers judge by evidence.",
      ),
    ),
    (
      "04",
      bi("增长通道", "Go-to-market"),
      bi(
        "代码扎根 GitHub 与 Gitee，叙事通过公众号与视频号沉淀，试点伙伴来自飞书社群、V2EX、掘金与创始人社区。",
        "Publish code on GitHub and Gitee, share engineering stories on WeChat and video channels, and recruit pilot founders through Feishu groups and developer communities.",
      ),
    ),
    (
      "05",
      bi("商业路径", "Business model"),
      bi(
        "核心开源保持友好许可，商业收入来自私有化部署、企业支持、私有算力集成以及行业活文档套件。",
        "Keep the core open and permissive while earning revenue from private deployments, support, LunaNexa cluster integration, governance packs, and domain operating books.",
      ),
    ),
    (
      "06",
      bi("治理前置", "Governance"),
      bi(
        "坚持 B2B 与自托管优先，默认数据留存本地与中国区，面向公众开放前将备案、标识、实名与申诉机制设计到位。",
        "Lead with B2B and self-hosted setups where data stays local in China, mapping filing, labeling, identity, and complaint controls before any public-facing launch.",
      ),
    ),
  ]
  let stream_views : Array[@rabbita.Html] = []
  for item in workstreams {
    let (number, title, copy) = item
    stream_views.push(
      article(class="plan-card", [
        span(number),
        h3(title.get(lang)),
        p(copy.get(lang)),
      ]),
    )
  }
  main_(class="subpage", [
    nav_view(dispatch, model),
    section(class="section", [
      div(class="container plan-hero-inner", [
        p(class="eyebrow", "CHINA MARKET ENTRY · 180-DAY PLAN"),
        h1(
          if lang == Zh {
            "扎根中国市场，成为本地可用、可信的自主操作系统。"
          } else {
            "Built locally for China's builders and one-person companies."
          },
        ),
        p(
          if lang == Zh {
            "我们将 MoonSuite 与 LunaNexus 做成中国开发者拿来就能跑、敢放核心业务、符合本地治理要求的完整体系。以下是一份以 180 天为周期、每步带止损门禁的执行路线。"
          } else {
            "Making MoonSuite and LunaNexus genuinely runnable, trustworthy, and governable for Chinese builders takes real local engineering. Below is our 180-day roadmap with explicit stop gates at every phase."
          },
        ),
        div(class="plan-north-pill", [
          span("NORTH STAR"),
          b(
            if lang == Zh {
              "10 位设计伙伴 · 3 个连续运行案例 · 1 个付费复制入口"
            } else {
              "10 design partners · 3 continuous 30-day cases · 1 paid repeatable wedge"
            },
          ),
        ]),
      ]),
    ]),
    section(class="paper-detail", [
      div(class="container", [
        p(class="eyebrow eyebrow-paper", "01 / CORE PRINCIPLES"),
        h2(
          if lang == Zh {
            "三条底线，从第一天守到底。"
          } else {
            "Three guardrails held from day one."
          },
        ),
        div(class="plan-cards-3", [
          article(class="plan-card plan-card-paper", [
            span("01"),
            h3(
              if lang == Zh {
                "B2B 与自托管优先"
              } else {
                "B2B and self-hosted first"
              },
            ),
            p(
              if lang == Zh {
                "避开过早面对公众服务的复杂监管负担，从本地优先、企业自有数据与清晰责任人切入。"
              } else {
                "Avoid premature public-service overhead by starting with local-first runs, customer-owned data, and a clear operator."
              },
            ),
          ]),
          article(class="plan-card plan-card-paper", [
            span("02"),
            h3(
              if lang == Zh {
                "先交付窄结果"
              } else {
                "Ship one narrow outcome first"
              },
            ),
            p(
              if lang == Zh {
                "完整双栈体系是长期壁垒，首发产品必须在一个月内帮具体用户拿到肉眼可见的收益。"
              } else {
                "The full stack is the long-term moat, yet the first launch must deliver one clear win inside 30 days."
              },
            ),
          ]),
          article(class="plan-card plan-card-paper", [
            span("03"),
            h3(
              if lang == Zh {
                "用实证换信任"
              } else {
                "Earn trust through receipts"
              },
            ),
            p(
              if lang == Zh {
                "公开真实运行日志、成本账单、回滚演练与已知局限，远比宏大口号更能打动同行。"
              } else {
                "Public run logs, real cost numbers, rollback videos, and candid limits win far more respect than loud promises."
              },
            ),
          ]),
        ]),
      ]),
    ]),
    section(class="section", [
      div(class="container", [
        div(class="section-header", [
          div([
            p(class="eyebrow", "02 / 180 DAYS"),
            h2(
              if lang == Zh {
                "四个阶段，每一步都设验收闸门。"
              } else {
                "Four phases, each guarded by a stop gate."
              },
            ),
          ]),
        ]),
        div(class="roadmap-list", roadmap),
      ]),
    ]),
    section(class="section section-tight", [
      div(class="container", [
        div(class="section-header", [
          div([
            p(class="eyebrow", "03 / WORKSTREAMS"),
            h2(
              if lang == Zh {
                "六条战线并行推进。"
              } else {
                "Six parallel workstreams moving together."
              },
            ),
          ]),
        ]),
        div(class="plan-cards-2", stream_views),
      ]),
    ]),
    section(class="paper-detail", [
      div(class="container", [
        p(class="eyebrow eyebrow-paper", "04 / EXIT METRICS"),
        h2(
          if lang == Zh {
            "用硬指标检验半年成果。"
          } else {
            "Hard metrics that judge the first 180 days."
          },
        ),
        div(class="plan-cards-3", [
          div(class="plan-card plan-card-paper score-tile", [
            span("PARTNERS"),
            b("10"),
            p(
              if lang == Zh {
                "位深度共创的中国设计伙伴"
              } else {
                "active Chinese design partners"
              },
            ),
          ]),
          div(class="plan-card plan-card-paper score-tile", [
            span("CONTINUITY"),
            b("30d"),
            p(
              if lang == Zh {
                "至少 3 个连续稳定运行案例"
              } else {
                "continuous runs across 3 cases"
              },
            ),
          ]),
          div(class="plan-card plan-card-paper score-tile", [
            span("EVIDENCE"),
            b("100%"),
            p(
              if lang == Zh {
                "公开能力均附带实证与回滚路径"
              } else {
                "public claims backed by evidence"
              },
            ),
          ]),
        ]),
      ]),
    ]),
    footer_view(lang),
  ])
}
