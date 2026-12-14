///|
fn case_products() -> Array[Product] {
  [
    {
      slug: "moonrobo",
      name: "MoonRobo",
      role: bi("具身机器人控制", "Robotics Control"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonrobo",
      visual: "robo",
      philosophy: bi(
        "智能拥有实体之前，先给每次物理动作装上证据与安全边界。",
        "Before intelligence gets a body, give every motion evidence and hard bounds.",
      ),
      intro: bi(
        "受安全边界约束的机器人接入、遥测标定与操作控制产品，底层由 LunaKine 承接实时策略推理。",
        "Safety-governed robot integration, live telemetry, calibration, and operator control backed directly by the LunaKine actor runtime.",
      ),
      deep_dive: bi(
        "硬件链路、传感器遥测、安全门禁与人工复核在此收束成一条受控闭环。物理动作必须先过数字范围校验与授权闸门，之后才经由 LunaKine 发给关节执行器。读数一旦越界，停机指令毫秒级生效，完整现场数据立即落盘。",
        "Hardware links, live telemetry, calibration parameters, safety checks, and human review converge inside one governed loop. Every physical move clears digital bounds and explicit authorization before LunaKine dispatches a single joint command. Out-of-bounds readings trigger an instant halt. Full diagnostic traces stay on disk.",
      ),
      opc: bi(
        "单人照样管得住实体硬件。原本提心吊胆的手工调试退场后，机器人操控变成带着硬边界和黑匣子日志的标准日常流程。",
        "Solo operators deserve safe hardware control. MoonRobo replaces nervous manual debugging with a bounded, logged operating flow you can trust on real floor hardware.",
      ),
      strengths: [
        bi(
          "遥测、标定与安全闸门全链路受控", "End-to-end telemetry, calibration, and safety gates",
        ),
        bi(
          "直接引入 LunaKine、MoonPhys 与 MoonNum", "Built directly on LunaKine, MoonPhys, and MoonNum",
        ),
        bi(
          "异常即时停机并保留完整现场证据", "Immediate safe stop with full incident traces",
        ),
      ],
      interfaces: ["LunaKine", "MoonFlow", "MoonDesk", "MoonPhys", "MoonNum"],
      evidence: bi(
        "画面截自本地主机真实操作快照，实体硬件测试仍在明确限定的安全包线内推进。",
        "Captured from a live local host session while physical robot validation stays inside strict safety envelopes.",
      ),
    },
    {
      slug: "moonmoon",
      name: "MoonMoon",
      role: bi("月面任务仿真", "Lunar Simulation"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonmoon",
      visual: "lunar",
      philosophy: bi(
        "最极致的远程运营，是在月球表面开一座诚实运转的自治工厂。",
        "The boldest test of remote ops is an honest autonomous factory on the Moon.",
      ),
      intro: bi(
        "月面地形推演、路径规划以及机器人任务数字仿真产品，专门用来极限检验自主系统的诚实度与容错力。",
        "Lunar terrain analysis, traverse planning, and digital robot-mission simulation built to stress-test autonomy under unforgiving physical constraints.",
      ),
      deep_dive: bi(
        "高通信延迟、紧缺电力与极高失误代价，逼着月面系统依据实测坡度、电量余量与风险包线做出冷静决策。依托 MoonPhys 与 MoonNum 跑完完整数字仿真排演后，这套严苛环境里淬炼出的自治纪律直接反哺地球上的复杂业务。",
        "High signal delay, tight power budgets, and steep craters leave zero room for guesswork. Driven by MoonPhys and MoonNum, MoonMoon rehearses every traverse against measured slope, energy, and hazard limits so decisions stay reversible. Autonomy that stays honest on the Moon makes terrestrial businesses look calm.",
      ),
      opc: bi(
        "极限仿真场提前暴露脆性假设，替远程资产运营打磨出经得起考验的决策定力。",
        "Extreme simulation catches brittle logic early, forging decision discipline that carries straight back to earthbound operations.",
      ),
      strengths: [
        bi(
          "坡度、能量与风险三重硬约束推演", "Slope, power, and hazard envelope simulation",
        ),
        bi(
          "基于 MoonPhys 与 MoonNum 的原生物理仿真", "Native physics built on MoonPhys and MoonNum",
        ),
        bi(
          "全流程排演证据沉淀与回放", "Full rehearsal evidence capture and replay",
        ),
      ],
      interfaces: ["MoonPhys", "MoonNum", "MoonRobo", "Lepusa", "MoonBook"],
      evidence: bi(
        "页面画面来自真实月面任务排演截图，当前定位为数字物理仿真验证阶段。",
        "Live screenshot from an active lunar mission rehearsal, currently qualified as digital physics simulation.",
      ),
    },
    {
      slug: "moonmold",
      name: "MoonMold",
      role: bi("三维工程模型", "Spatial CAD Models"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonmold",
      visual: "mold",
      philosophy: bi(
        "漂亮渲染图绝无资格冒充工程真理，每次转换都要写明保留与损耗。",
        "Pretty renders never replace engineering truth. Every conversion declares what survived and what was lost.",
      ),
      intro: bi(
        "受治理的空间意图和三维数字模型工作包，明确追踪参数化源文件、仿真网格以及展示模型之间的谱系。",
        "A governed spatial-intent and 3D digital model pack tracking explicit lineage across editable CAD sources, simulation meshes, and display renders.",
      ),
      deep_dive: bi(
        "导出最容易丢精度。三维文件在不同设计软件之间反复流转时，公差与装配关系常常悄然消失，MoonMold 将空间意图、参数化源文件跟衍生网格拴在同一条证据链上，逼着每次格式转换交代清楚保留与损耗。",
        "3D assets quietly shed tolerances and assembly mates whenever files hop between design tools. MoonMold anchors spatial intent, editable CAD sources, and derived meshes along one unbroken lineage so nothing vanishes silently. Every format hop logs preserved geometry right beside known conversion loss.",
      ),
      opc: bi(
        "外观好看还不够，制造尺寸必须分毫不差。软硬件结合的小团队借此大幅减少昂贵的打样返工。",
        "Pretty visuals mean little if parts fail to fit. Hardware teams keep renders and manufacturing geometry locked together and skip expensive rework.",
      ),
      strengths: [
        bi(
          "源模型、仿真与展示三层谱系绑定", "Lineage across source, simulation, and display",
        ),
        bi(
          "每次格式转换显式登记已知损耗", "Explicit loss tracking on every representation change",
        ),
        bi(
          "支持受控模拟与条件式 Blender 路径", "Governed mock and conditional Blender adapters",
        ),
      ],
      interfaces: ["MoonFlow", "MoonLink", "MoonBook", "MoonDesk"],
      evidence: bi(
        "仓库处于早期公开阶段，具备确定性测试夹具与条件式外部三维软件桥接能力。",
        "Early public repository equipped with deterministic test fixtures and conditional Blender integration.",
      ),
    },
    {
      slug: "mooncast",
      name: "MoonCast",
      role: bi("受控剧集制片", "Governed Studio"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/mooncast",
      visual: "cast",
      philosophy: bi(
        "创意尽可自由驰骋，工业制片要让每一帧画面都有清楚来处。",
        "Creativity stays free while real production gives every single frame clear provenance.",
      ),
      intro: bi(
        "面向三至八分钟 AIGC 剧集生产的受控制片工坊，贯穿版权、预算、分镜、质检以及交付八道门禁。",
        "A governed studio pipeline for 3 to 8 minute AIGC episodes enforcing eight evidence gates across rights, budget, storyboards, quality control, and final delivery.",
      ),
      deep_dive: bi(
        "视频生成告别碰运气的盲目抽卡，进入有章法的制片流水线。选题、剧本、分镜、素材授权、单集预算与成片质检依次过关，每个镜头都附着来源记录与审片意见，个别瑕疵片段定点重做，无需整集推倒重来。",
        "Generative video stops being a slot machine and becomes a disciplined studio line. Scripts, storyboards, asset rights, episode budgets, and final QC clear sequential gates. Every shot carries full provenance and review notes. Weak frames get rebuilt cleanly without scrapping the episode.",
      ),
      opc: bi(
        "一人公司照样稳定出品系列影像，让品牌叙事成为成本可控的常规产能。",
        "Solo founders can ship recurring video series on a predictable budget with airtight rights tracking.",
      ),
      strengths: [
        bi(
          "版权、预算、镜头与质检八道证据门", "Eight evidence gates across rights, budget, and QC",
        ),
        bi(
          "分镜级溯源与定点返工机制", "Shot-level provenance and targeted rework",
        ),
        bi(
          "与 MoonFlow 确定性编排深度配合", "Driven by deterministic MoonFlow orchestration",
        ),
      ],
      interfaces: ["MoonFlow", "MoonClaw", "MoonGate", "MoonBook"],
      evidence: bi(
        "制片工坊截图取自真实编译的静态前端状态，确定性剧集流水线已在仓内跑通。",
        "Studio capture taken from the compiled frontend build. The deterministic episode pipeline runs end to end in tests.",
      ),
    },
    {
      slug: "moonfind",
      name: "MoonFind",
      role: bi("跨论文前沿研究", "Research Synthesis"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonfind",
      visual: "research",
      philosophy: bi(
        "好研究总能引出下一个更锋利的问题。", "Good research opens a sharper next question.",
      ),
      intro: bi(
        "面向跨论文综合及能力提案的研究工作包，内置 arXiv 文献拉取、主张核对以及反例追踪机制。",
        "An evidence-backed cross-paper research pack featuring arXiv intake, claim synthesis, and explicit counterexample tracking.",
      ),
      deep_dive: bi(
        "前沿技术每周都在变，这里帮团队始终贴着一手文献往前走。拉取公开论文原文后，系统拆解核心主张、实验边界和反例，再将未解缺口整理成提案送回 MoonBook 与 MoonFlow，让研发精力瞄准真问题。",
        "Technical frontiers move weekly. MoonFind keeps teams anchored to primary papers by pulling archives, extracting claims alongside experimental limits and counterexamples, and turning open gaps into reviewable capability proposals for MoonBook and MoonFlow.",
      ),
      opc: bi(
        "省下每天零散刷论文的碎片时间，换来每周自动更新、附带一手引文的研发雷达。",
        "Trade scattered paper skimming for a weekly cited research radar wired directly into product planning.",
      ),
      strengths: [
        bi(
          "公开论文拉取与跨文献主张比对", "Public archive intake and cross-paper synthesis",
        ),
        bi(
          "显式记录反例与缺失证据清单", "Explicit counterexamples and missing-evidence logs",
        ),
        bi(
          "研究结论直接转为评审能力提案", "Outputs structured, reviewable capability proposals",
        ),
      ],
      interfaces: ["MoonBook", "MoonFlow", "MoonClaw", "MoonLib"],
      evidence: bi(
        "通用研究契约、arXiv 传输层与人工评审结构均已落入公开仓库。",
        "General research contracts, arXiv transport modules, and human review schemas live in the public repository.",
      ),
    },
    {
      slug: "moonfish",
      name: "MoonFish",
      role: bi("影子投研工作包", "Shadow Research"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonfish",
      visual: "fish",
      philosophy: bi(
        "市场里最值钱的习惯是先在影子账本上凭证据自证。",
        "Prove every market thesis on a shadow ledger before risking capital.",
      ),
      intro: bi(
        "受治理的 A 股研究兼影子组合工作包，专注复盘清晰的投资主张、风控边界以及纸面跟踪。",
        "A governed A-share research and shadow-portfolio pack focused on auditable investment theses, risk walls, and disciplined paper tracking.",
      ),
      deep_dive: bi(
        "投研过程在此拆成彼此独立的证据环节：原始数据归档、核心假设、风控限额与影子持仓跟踪逐项留底。每条建议强制写明失效条件与回撤底线，当前严格运行在研究与影子模拟模式，将真实资金隔离在外。",
        "Market research splits into clean evidence stages: archived data, explicit hypotheses, risk limits, and shadow-portfolio logs. Every thesis states its invalidation trigger up front. Live capital stays strictly separated while shadow runs prove discipline first.",
      ),
      opc: bi(
        "独立研究者借此守住冷静复盘的纪律，将情绪波动与事后诸葛亮挡在账本之外。",
        "Independent analysts keep a calm, replayable research ledger free from hindsight bias.",
      ),
      strengths: [
        bi(
          "影子组合优先，严守研究与实盘隔离", "Shadow-only mode separating research from live funds",
        ),
        bi(
          "每条建议强制附带失效条件与风控边界", "Mandatory invalidation triggers and risk bounds",
        ),
        bi(
          "无缝沉淀至 MoonBook 长期复盘库", "Feeds directly into MoonBook review archives",
        ),
      ],
      interfaces: ["MoonBook", "MoonFlow", "MoonLib", "MoonDesk"],
      evidence: bi(
        "当前稳定运行于受治理研究与影子组合模式，商业实时行情待按需接入。",
        "Running cleanly in governed research and shadow-portfolio mode pending licensed live market feeds.",
      ),
    },
    {
      slug: "moonlink",
      name: "MoonLink",
      role: bi("实体硬件工程记录", "Hardware Build Record"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonlink",
      visual: "link",
      philosophy: bi(
        "造一台真实硬件，靠的是零件、接口与装配彼此咬合的工程实录。",
        "Real hardware depends on one interlocking record of parts, interfaces, and assembly.",
      ),
      intro: bi(
        "面向实体产品的工程协同兼构建记录库，管住需求基线、候选器件、机电接口以及装配工序。",
        "An engineering coordination and build record for physical products tracking requirements, part trade-offs, mechanical and electrical interfaces, and assembly steps.",
      ),
      deep_dive: bi(
        "数字图纸与工厂装配之间常隔着一堵高墙。每个子系统的需求出处、器件比选依据和装调清单全部结构化归档，工程师与智能体围绕同一份施工实录协作，告别散乱表格。",
        "Digital drawings and factory benches drift apart quickly. MoonLink closes that gap by recording subsystem requirements, part trade-offs, interface specs, and assembly checklists in one shared build truth that both engineers and agents inspect together.",
      ),
      opc: bi(
        "微型硬件团队也能像成熟工程部一样管好物料选型、接口变更与装配经验。",
        "Tiny hardware teams manage BOM trade-offs, interface revisions, and assembly lessons with big-company rigor.",
      ),
      strengths: [
        bi(
          "需求、选型、接口与装配全链追溯", "Traceability from requirements to assembly steps",
        ),
        bi(
          "与 MoonMold 三维模型谱系天然互补", "Pairs directly with MoonMold 3D lineage",
        ),
        bi(
          "维护态规划脚本通过零警告编译校验", "Maintained planning scripts pass strict compiler checks",
        ),
      ],
      interfaces: ["MoonMold", "MoonRobo", "MoonBook", "MoonWatt"],
      evidence: bi(
        "仓内维护的工程规划脚本已通过零警告编译器门禁检查。",
        "Maintained planning scripts pass warning-denied compiler verification in CI.",
      ),
    },
    {
      slug: "moonpoly",
      name: "MoonPoly",
      role: bi("公共政策推演", "Policy Appraisal"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonpoly",
      visual: "poly",
      philosophy: bi(
        "看懂政策如何形成、评估与落地，技术系统才能真正融入社会。",
        "Seeing how policy forms and lands keeps technical systems grounded in society.",
      ),
      intro: bi(
        "纯 MoonBit 编写的政策形成、评估、交付以及学习工作空间，贯通公共治理推演与活文档资产。",
        "A pure MoonBit workspace for policy formation, option appraisal, delivery tracking, and institutional learning.",
      ),
      deep_dive: bi(
        "公共议题往往牵涉多方权衡。MoonPoly 用清晰数据结构刻画议题边界、利益相关方影响、方案评估与执行回访，并借助 MoonLeaf 兼容标准办公文档，让政策研究与落地团队在同一套底稿上推演。",
        "Public decisions juggle competing constraints. MoonPoly models issue framing, stakeholder impact, option appraisal, and delivery feedback in clean MoonBit types. Paired with MoonLeaf for office formats, analysts and operators collaborate on one shared record.",
      ),
      opc: bi(
        "将政策研判与合规前瞻提前融入产品构思阶段，大幅减少后期方向偏差。",
        "Brings policy insight and regulatory foresight straight into early product design.",
      ),
      strengths: [
        bi(
          "纯 MoonBit 政策评估与交付学习模型", "Pure MoonBit policy appraisal and delivery model",
        ),
        bi(
          "原生集成 MoonLeaf 文档读写能力", "Native MoonLeaf document integration",
        ),
        bi(
          "面向公共治理与合规推演的结构化底稿", "Structured records for governance and compliance",
        ),
      ],
      interfaces: ["MoonLeaf", "MoonBook", "MoonFind", "MoonDesk"],
      evidence: bi(
        "纯 MoonBit 模块已在 MoonBit 1.0 RC1 工具链下完成检查与测试。",
        "Pure MoonBit module checked and tested on the MoonBit 1.0 RC1 toolchain.",
      ),
    },
    {
      slug: "moonwatt",
      name: "MoonWatt",
      role: bi("交互电路启蒙", "Electronics Workbench"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonwatt",
      visual: "watt",
      philosophy: bi(
        "亲手接通第一条电路，才算真正推开硬件世界的大门。",
        "Wiring your first circuit opens the real door to hardware.",
      ),
      intro: bi(
        "独立的 MoonBit 电子电路探索与机器人原理学习工作空间，通过实时交互模型直观理解电路与机电控制。",
        "An independent MoonBit workbench for exploring electronics, wiring interactive circuits, assembling study robots, and building hardware intuition.",
      ),
      deep_dive: bi(
        "抽象公式常让初学者望而却步。纯 MoonBit 跑起的交互电路和机电教学样机，让学习者在浏览器里亲手接元件、看信号跳变，轻松长出通往 MoonRobo 与 LunaChip 的物理直觉。",
        "Dry schematics scare newcomers off. MoonWatt runs interactive circuit and mechatronics study models in pure MoonBit straight inside the browser so learners wire components, watch live signals jump, and build physical intuition leading into MoonRobo and LunaChip.",
      ),
      opc: bi(
        "将晦涩的电路与机器人入门变成随时打开就能动手的交互实验台。",
        "Turns intimidating electronics basics into a hands-on workbench anyone can open immediately.",
      ),
      strengths: [
        bi(
          "纯 JS 目标 44 项核心仿真测试全部通过", "44 pure-JS simulation tests passing today",
        ),
        bi(
          "零外部硬件门槛的交互电路与样机学习", "Zero-hardware interactive circuit and bot models",
        ),
        bi(
          "衔接 MoonRobo 与 LunaChip 的启蒙入口", "Intuitive on-ramp to MoonRobo and LunaChip",
        ),
      ],
      interfaces: ["LunaChip", "MoonRobo", "MoonLink", "Rabbita"],
      evidence: bi(
        "纯 JS 仿真端 44 项核心测试均已全绿通过。", "All 44 pure-JS simulation unit tests pass cleanly.",
      ),
    },
    {
      slug: "moonbird",
      name: "MoonBird",
      role: bi("文档审阅工作空间", "Document Workspace"),
      kind: Case,
      stage: Alpha,
      github: "https://github.com/vectie/moonbird",
      visual: "bird",
      philosophy: bi(
        "审阅意见、复核轨迹与客户交付留在同一本工作空间里，每一步都有据可查。",
        "Review notes, second opinions, and client deliveries stay linked inside one auditable document workspace.",
      ),
      intro: bi(
        "由 MoonBit 构建的文档浏览与多轮智能体审阅工作空间，贯通议题梳理、意见交付、二次复核与客户归档。",
        "A MoonBit document browser and multi-pass agent workspace uniting issue tracking, opinion drafting, second-review checks, and client delivery.",
      ),
      deep_dive: bi(
        "复杂专业文档的难点往往出在版本分叉和口头修改丢失。MoonBird 将文档浏览、智能体辅助起草、二次复核回放文件以及正式交付打包收拢在同一套工作流里，每条修改都附带上下文与验收状态。",
        "Complex professional documents fail when versions fork and verbal feedback vanishes. MoonBird keeps document browsing, agent-assisted drafting, second-review replay files, and final client delivery in one cohesive MoonBit workflow where every edit carries context and acceptance state.",
      ),
      opc: bi(
        "咨询、法务与研究型一人公司借由 MoonBird 稳住初稿到客户交付的每一轮复核质量。",
        "Built for advisory, legal, and research one-person companies, MoonBird protects quality across every review cycle from rough draft to client handoff.",
      ),
      strengths: [
        bi(
          "浏览器界面、智能体审阅与测试全部由 MoonBit 构建", "Document browser, agent workflows, and tests all compiled from MoonBit",
        ),
        bi(
          "覆盖议题、意见、二次复核与客户交付全阶段", "Covers issue triage, opinion delivery, second review, and client handoff",
        ),
        bi(
          "附带可回放复核记录，审计边界清晰", "Produces replayable review artifacts with clear audit trails",
        ),
      ],
      interfaces: ["MoonBook", "MoonDesk", "MoonLeaf", "MoonFlow"],
      evidence: bi(
        "全套浏览器界面、智能体工作流与五阶段验收计划已入仓并在 MoonBit 工具链下构建验证。",
        "Document browser, agent workflows, and five-phase delivery acceptance specs are built and verified in MoonBit.",
      ),
    },
  ]
}

///|
fn foundations() -> Array[FoundationItem] {
  [
    {
      name: "MoonLib",
      category: bi("基础库", "Core Library"),
      role: bi(
        "全套件共享的确定性路径、能力契约以及通用基础工具。",
        "Shared deterministic paths, capability contracts, and utilities used across the suite.",
      ),
      github: "https://github.com/vectie/moonlib",
    },
    {
      name: "Lepusa",
      category: bi("桌面框架", "Desktop Host"),
      role: bi(
        "MoonBit 自主掌控的原生桌面应用宿主，驱动 MoonDesk、MoonGate 与 MoonProj。",
        "MoonBit-owned native desktop application framework powering MoonDesk, MoonGate, and MoonProj.",
      ),
      github: "https://github.com/vectie/lepusa",
    },
    {
      name: "Rabbita (rba)",
      category: bi("界面框架", "Web UI"),
      role: bi(
        "受 Elm 架构启发的声明式函数式 Web UI 框架，本网站与多数控制台均由其构建。",
        "Declarative functional MoonBit web UI framework powering this site and operator consoles.",
      ),
      github: "https://github.com/vectie/rba",
    },
    {
      name: "Bunnia",
      category: bi("小程序框架", "Mini-App UI"),
      role: bi(
        "延续 Rabbita 编写体验的多端小程序界面框架与平台适配层。",
        "Mini-app UI framework with Rabbita-style authoring and modular platform adapters.",
      ),
      github: "https://github.com/vectie/bunnia",
    },
    {
      name: "MoonLeaf",
      category: bi("文档内核", "OOXML"),
      role: bi(
        "稳健保守的 OOXML 办公文档预览与轻量编辑库，服务 MoonBook、MoonDesk 与 LunaNexa。",
        "Conservative OOXML document preview and lightweight editing library.",
      ),
      github: "https://github.com/vectie/moonleaf",
    },
    {
      name: "MoonEdit",
      category: bi("编辑内核", "Editor Core"),
      role: bi(
        "宿主无关的文本与代码编辑核心库。", "Host-independent text and code editing core.",
      ),
      github: "https://github.com/vectie/moonedit",
    },
    {
      name: "MoonStem",
      category: bi("排版引擎", "LaTeX PDF"),
      role: bi(
        "专为 MoonDesk 打造的原生 LaTeX 转 PDF 构建库，输出二进制与精准诊断。",
        "Native MoonBit LaTeX-to-PDF builder for MoonDesk returning PDF bytes or bounded diagnostics.",
      ),
      github: "https://github.com/vectie/moonstem",
    },
    {
      name: "MoonChat",
      category: bi("会话契约", "Contracts"),
      role: bi(
        "跨产品复用的对话与评审数据结构契约库。", "Portable conversation and review-contract library shared by Moontown and packs.",
      ),
      github: "https://github.com/vectie/moonchat",
    },
    {
      name: "MoonVis",
      category: bi("设计系统", "Design System"),
      role: bi(
        "统一的视觉语言、图标规范、主题层级与展示指导。",
        "Shared visual identity, icon language, themes, and showcase guidance.",
      ),
      github: "https://github.com/vectie/moonvis",
    },
    {
      name: "MoonPhys",
      category: bi("物理引擎", "Physics"),
      role: bi(
        "刚体积分、碰撞接触、多关节运动学以及地形场仿真模块。",
        "Rigid-body dynamics, collision contact, articulated kinematics, and heightfield worlds.",
      ),
      github: "https://github.com/vectie/moonphys",
    },
    {
      name: "MoonNum",
      category: bi("数值计算", "Numerics"),
      role: bi(
        "服务 MoonPhys、MoonRobo 与 MoonMoon 的共享数值计算基础库。",
        "Shared numerical computing library backing MoonPhys, MoonRobo, and MoonMoon.",
      ),
      github: "https://github.com/vectie/moonnum",
    },
    {
      name: "MoonProp",
      category: bi("地理活书", "Geo Book"),
      role: bi(
        "基于 MoonBook 与 Rabbita 的地理空间可执行书籍与地图应用。",
        "MoonBook-owned geospatial executable book and Rabbita map application.",
      ),
      github: "https://github.com/vectie/moonprop",
    },
    {
      name: "MoonRev",
      category: bi("接口分析", "API Audit"),
      role: bi(
        "将网站观测记录转为 API 清单与差异报告的原生分析核心。",
        "Turns website observations into reproducible API inventories and gap reports.",
      ),
      github: "https://github.com/vectie/moonrev",
    },
    {
      name: "MoonRend",
      category: bi("渲染内核", "3D Rendering"),
      role: bi(
        "共享矩阵、CPU 光栅帧缓冲与便携 WebGL 2 场景模块的原生图形渲染核心。",
        "Native MoonBit geometry, CPU framebuffer, and portable WebGL 2 scene rendering core.",
      ),
      github: "https://github.com/vectie/moonrend",
    },
  ]
}

///|
fn products() -> Array[Product] {
  core_products() + luna_products() + case_products()
}

///|
fn product_by_slug(slug : String) -> Product? {
  for product in products() {
    if product.slug == slug {
      return Some(product)
    }
  }
  None
}

///|
fn loop_steps() -> Array[LoopStep] {
  [
    {
      title: bi("感知现状", "Sense baseline"),
      copy: bi(
        "智能体读取当前已部署版本 research_brief@v12、历史运行日志与验收契约，立刻发现旧版只输出线性摘要，漏掉了客户之间的冲突观点。",
        "The agent inspects the live baseline research_brief@v12, past run logs, and acceptance rules. It spots the flaw right away: linear summaries bury conflicting customer opinions.",
      ),
      state: bi(
        "状态：基线评分 71 / 100，低于 85 分门槛，触发能力升级决策。",
        "State: baseline scores 71 / 100, below the 85 threshold, triggering a capability upgrade.",
      ),
      evidence: bi(
        "缺口定位：缺少矛盾账本与逐条引文校验", "Gap found: missing contradiction ledger and claim check",
      ),
      capability: "research_brief@v12",
    },
    {
      title: bi("抉择路径", "Decide path"),
      copy: bi(
        "常规任务直接复用旧工具。这次需求明显越过了 v12 的能力边界，MoonFlow 立刻登记升级任务并锁定回滚锚点，准备进入沙箱改写软件源码本身。",
        "Routine work reuses existing tools. Because this request exceeds v12's boundary, MoonFlow registers an upgrade task to rewrite the tool itself.",
      ),
      state: bi(
        "状态：MoonFlow 锁住依赖图与回滚点，准备在沙箱内修改。",
        "State: MoonFlow locks dependencies and a rollback checkpoint before any edit starts.",
      ),
      evidence: bi(
        "策略裁决：进入隔离工作区构建 v13 候选版本", "Decision: branch into isolated workspace for v13",
      ),
      capability: "research_brief@v12",
    },
    {
      title: bi("沙箱改写", "Rewrite in sandbox"),
      copy: bi(
        "MoonClaw 在 MoonFort 进程沙箱里新建候选分支，补齐矛盾对照表、引文核验逻辑与回归测试，全程不触碰线上基线。",
        "MoonClaw builds a candidate branch inside a MoonFort sandbox. It adds a contradiction table, citation checks, and regression tests while leaving the live baseline untouched.",
      ),
      state: bi(
        "状态：候选代码与新增测试已生成，等待独立验证。",
        "State: candidate code and fresh tests are ready for independent verification.",
      ),
      evidence: bi(
        "隔离候选：research_brief@v13-rc1（+3 项新测试）", "Isolated candidate: research_brief@v13-rc1 (+3 tests)",
      ),
      capability: "research_brief@v13-rc1",
    },
    {
      title: bi("证据验收", "Verify with evidence"),
      copy: bi(
        "MoonGate 记录本轮推理开销与延迟，测试套件重放真实访谈样本。候选版本拿到 91 分，所有引文与冲突条目全部对账通过。",
        "MoonGate meters inference cost and latency while the test suite replays real interview fixtures. The candidate hits 91 / 100 with every citation and conflict reconciled.",
      ),
      state: bi(
        "状态：91 分越过 85 分门槛，测试与权限核验全部亮绿灯。",
        "State: 91 clears the 85 bar with all tests and authority checks green.",
      ),
      evidence: bi(
        "验收通过：91 ≥ 85 · 零越权 · 成本在预算内", "Verified: 91 >= 85 · zero violations · within budget",
      ),
      capability: "research_brief@v13-rc1",
    },
    {
      title: bi("固化晋级", "Promote baseline"),
      copy: bi(
        "经过验证的改动连同测试和收据一起写入 MoonBook，正式晋级为 research_brief@v13。下周再跑同类任务时，系统直接从更高的起点出发。",
        "Verified code, tests, and receipts settle into MoonBook as the new baseline research_brief@v13. Next week, the same recurring goal starts from a genuinely stronger system.",
      ),
      state: bi(
        "状态：软件与组织记忆同步升级，旧版保留为随时可切的回滚点。",
        "State: software and organizational memory upgrade together while v12 remains a clean fallback.",
      ),
      evidence: bi(
        "下一轮基线：research_brief@v13", "Next-cycle baseline: research_brief@v13",
      ),
      capability: "research_brief@v13",
    },
  ]
}
