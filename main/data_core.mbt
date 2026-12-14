///|
fn core_products() -> Array[Product] {
  [
    {
      slug: "moonclaw",
      name: "MoonClaw",
      role: bi("智能体运行时", "Agent Runtime"),
      kind: Core,
      stage: Open,
      github: "https://github.com/vectie/moonclaw",
      visual: "runtime",
      philosophy: bi(
        "智能落于行动，留下凭证，接受纠偏。", "Intelligence lives in action that leaves proof.",
      ),
      intro: bi(
        "这套 MoonBit 原生运行时收拢了长周期作业、本地工具调用、远程协作代理以及独立工作目录，使每一次自动执行都有清晰的边界与现场记录。",
        "This MoonBit-native agent runtime brings long-running jobs, local tool invocations, remote collaborators, and isolated workspaces inside one inspectable execution wall where every step stays auditable.",
      ),
      deep_dive: bi(
        "整套体系唯一的执行内核就在这里。任务提案进入后先编排成有序步骤，在隔离目录中改写源码并跑完测试，随后的补丁、构建产物及人工批复全部落盘记账。长耗时任务照样稳当。异步队列配合 ACP 协议支持断点续跑，创始人随时能进场核查并接管。",
        "Every automated action in the suite runs through one single execution kernel. Proposals compile into ordered runs inside isolated workspaces where tools execute, patches land on disk, and automated tests check every line before anything moves forward. Multi-hour jobs never stall out. Async queues paired with ACP keep remote handoffs resumable while logging every artifact and human approval into one unbroken journal.",
      ),
      opc: bi(
        "创始人定好目标与红线。接下来 MoonClaw 像一支全天候值守的工程小队，默默消化多轮交接与出错重试，让每次跑通的经验沉淀成后续直接复用的能力。",
        "Set the goal and the boundaries. MoonClaw then runs like an always-on engineering crew, absorbing handoffs and retry noise while turning every finished job into a tool the company owns tomorrow.",
      ),
      strengths: [
        bi(
          "MoonCode 队列、补丁与测试闭环", "MoonCode queues, patches, and test loops",
        ),
        bi(
          "本地与 ACP 远程代理统一调度", "Unified local and ACP agent dispatch",
        ),
        bi(
          "飞书、微信、Web 与 CLI 多端入口", "Feishu, Weixin, web, and CLI entry points",
        ),
      ],
      interfaces: [
        "MoonBook", "MoonFlow", "MoonDesk", "MoonGate", "MoonFort", "Moontown",
      ],
      evidence: bi(
        "代码已公开，画面截自真实编译的操作台静态状态。运行时主体、本地网关、作业队列及证据日志均已在仓内落地。",
        "Public repo with a live compiled UI capture. Core runtime, local gateway, async queues, and evidence logging all run in code today.",
      ),
    },
    {
      slug: "moonbook",
      name: "MoonBook",
      role: bi("活知识工作空间", "Living Knowledge"),
      kind: Core,
      stage: Open,
      github: "https://github.com/vectie/moonbook",
      visual: "memory",
      philosophy: bi(
        "记忆用来校准下一次行动。", "Memory calibrates the next move.",
      ),
      intro: bi(
        "持久化知识工作空间将原始素材、百科词条、评审队列与实用工具编织成一本随业务生长的活书，让团队沉淀不再随对话结束而消散。",
        "A persistent knowledge workspace weaving raw sources, wiki notes, review queues, and working tools into a living book that keeps growing across every project cycle.",
      ),
      deep_dive: bi(
        "文档、百科、活动记忆跟脚本工具共处同一套版本目录。原始资料先整理成实体和主张页，Keeper 维护有界短期记忆，Bookkeeper 则紧盯信息差和认知差，推算下一轮最该补齐哪块证据。对外发布的站点或课程全部由这份底稿直接投影，绝不跑偏。",
        "Documents, wiki pages, working memory, and tools live inside one versioned directory. Raw evidence matures into structured claims while Keeper maintains bounded active memory and Bookkeeper tracks information, cognition, and execution gaps to decide what needs investigation next. One source drives everything outward. Published sites, courses, and knowledge graphs stay in sync automatically.",
      ),
      opc: bi(
        "对话窗口一关，普通助手就失忆。MoonBook 替一人公司留住客户脉络、决策理由与踩坑复盘，让组织经验随季度产生复利。",
        "Chats vanish fast. MoonBook keeps customer context, decision rationale, and hard-won playbooks alive inside versioned files so solo founders build compounding institutional memory over time.",
      ),
      strengths: [
        bi(
          "三差驱动的 Bookkeeper 评审循环", "Three-gap Bookkeeper review loop",
        ),
        bi(
          "原始素材到综合主张的完整谱系", "Raw evidence to synthesis claim lineage",
        ),
        bi(
          "站点、课程与知识图谱一键投影", "Site, course, and graph projections",
        ),
      ],
      interfaces: ["MoonClaw", "Moontown", "MoonDesk", "MoonFlow", "MoonProp"],
      evidence: bi(
        "仓库现已开源，页面展示真实工作区生成的书籍站点投影，版本化词条与 Keeper 记忆均已跑通。",
        "Source code is open and the capture shows a real projected book site. Versioned wiki entries and Keeper memory run out of the box.",
      ),
    },
    {
      slug: "moontown",
      name: "Moontown",
      role: bi("自治智能体城镇", "Agent Society"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moontown",
      visual: "town",
      philosophy: bi(
        "组织秩序从角色、记忆与规则的长期互动中自然长出。",
        "Real order grows when roles, memory, and rules interact.",
      ),
      intro: bi(
        "自下而上的智能体社会控制面，协调多本 MoonBook、多个运行时与常驻居民角色围绕长期目标平稳运转。",
        "A bottom-up agent society control plane coordinating multiple living books, worker runtimes, and resident roles around standing long-term goals.",
      ),
      deep_dive: bi(
        "常驻目标、周期节奏以及跨书路由全部归这里统筹，同时严守职责分界。事实归 MoonBook。代码执行归 MoonClaw，城镇只决定每个周期由哪位居民接手哪项任务，随后将运转状态映在直观的城镇地图上，建筑、路线和能量读数一眼看穿。",
        "Standing goals, cadences, cross-book routing, health patrols, and Mayor oversight meet here under strict ownership rules. Truth stays in MoonBook. Hands-on execution stays in MoonClaw, while the town assigns work on schedule and turns background multi-agent traffic into an observable scene of buildings, residents, and live energy states.",
      ),
      opc: bi(
        "零散定时脚本很快就会失控。这里带来有节奏、出异常会自愈的自治城镇，创始人只需站在 Mayor 位置定下制度，告别疲于奔命。",
        "Loose scripts fail fast. Moontown upgrades scattered automation into a paced, self-healing town where the founder governs policy as Mayor instead of chasing individual tasks all day.",
      ),
      strengths: [
        bi(
          "常驻目标、周期节奏与 Mayor 监督", "Standing goals, cadence, and Mayor oversight",
        ),
        bi(
          "跨书路由与严格领域隔离", "Cross-book routing with domain isolation",
        ),
        bi(
          "居民状态、城镇场景与异常恢复", "Resident states, town map, and recovery",
        ),
      ],
      interfaces: ["MoonBook", "MoonClaw", "MoonDesk", "MoonFlow", "MoonChat"],
      evidence: bi(
        "当前处于公开 Alpha 阶段，本地守护进程与城镇场景界面已经成型，多日生产备份与鉴权加固仍在推进。",
        "Currently in public Alpha. The local supervisor daemon and scene UI work now while multi-day backup and auth hardening continue.",
      ),
    },
    {
      slug: "moonflow",
      name: "MoonFlow",
      role: bi("确定性编排引擎", "Deterministic Flow"),
      kind: Core,
      stage: Open,
      github: "https://github.com/vectie/moonflow",
      visual: "flow",
      philosophy: bi(
        "成熟的编排直面失败，保证中断之后工作照样接续。",
        "Good orchestration expects failure and keeps work moving.",
      ),
      intro: bi(
        "自上而下的声明式任务编排引擎，将既定意图转为依赖图、幂等尝试、策略裁决与持久化执行状态。",
        "A top-down orchestration engine converting declared intent into explicit dependency graphs, idempotent attempts, policy records, and durable state that survives crashes.",
      ),
      deep_dive: bi(
        "纯确定性是这里的第一准则，内部既无人格设定，也无模型推理循环。源意图来自 MoonBook，动手改写交给 MoonClaw，引擎只顺着依赖边、幂等键和验收口径稳步推进。某轮尝试失手后旧记录分毫不动，新尝试另起一行并附上凭证。",
        "Pure determinism rules this layer, with zero persona and zero hidden model loop. MoonBook supplies declared intent while MoonClaw handles reasoning and hands-on execution, leaving MoonFlow to walk dependency graphs using idempotency keys, versioned revisions, and hard acceptance checks. Failed runs freeze intact. Fresh attempts pick up cleanly with new receipts.",
      ),
      opc: bi(
        "并发推进多条战线，最缺交付纪律。就算中途断电重启，这套工作图也能从准确断点接上，不丢一步。",
        "Parallel work stalls without discipline. MoonFlow holds your entire work graph steady across retries, concurrency, and sudden restarts so nothing slips through the cracks.",
      ),
      strengths: [
        bi(
          "依赖图、幂等尝试与断点续跑", "Dependency graphs and idempotent retries",
        ),
        bi(
          "验收标准与证据编号强绑定", "Acceptance rules bound to evidence IDs",
        ),
        bi(
          "意图、推理与编排彻底分层", "Clean split of intent, reasoning, and flow",
        ),
      ],
      interfaces: ["MoonBook", "MoonClaw", "MoonDesk", "MoonMold", "MoonCast"],
      evidence: bi(
        "开源核心引擎已就绪，事件流、适配器、版本修订与证据谱系均经测试覆盖。",
        "Core engine is open and tested across event streams, adapters, revisions, and full evidence lineage.",
      ),
    },
    {
      slug: "moondesk",
      name: "MoonDesk",
      role: bi("原生桌面工作台", "Desktop Workspace"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moondesk",
      visual: "desk",
      philosophy: bi(
        "好软件从活文档里生长出来，每步思考都摊在眼前。",
        "Great software grows from living documents you can inspect.",
      ),
      intro: bi(
        "这套全栈桌面工作台基于 Lepusa 打造，在同一扇窗口里整合产品界面、活文档阅读、评审队列以及能力组合画布。",
        "A native desktop shell built on Lepusa that unites product screens, living documents, review queues, and a verified capability canvas inside one fast window.",
      ),
      deep_dive: bi(
        "知识阅读、源码审阅、权限放行和行业工具都在这扇桌面窗口里汇合。打开一本活书，顺藤摸瓜查到原始素材，将已验收的能力拖进画布拼出新流程，顺手对智能体提交的补丁签字放行。需要正式文稿时，搭配原生排版库 MoonStem 直接编成 PDF。",
        "Reading, code review, sign-off queues, and domain tools converge inside one native app. Open any living book to inspect primary sources, wire verified capabilities onto the canvas, or approve agent patches before they ship. Need a clean PDF manuscript? Paired with MoonStem, technical reports compile straight on your machine.",
      ),
      opc: bi(
        "创始人每天面对的指挥台就在这里。意图在这里落笔，机器推演过程在这里公开，关键业务动作在这里拍板。",
        "Your daily command deck lives here. Write intent clearly, inspect every machine step in daylight, and sign off on actions that matter.",
      ),
      strengths: [
        bi(
          "Lepusa 原生桌面宿主，启动轻快", "Native Lepusa desktop shell with fast startup",
        ),
        bi(
          "真实能力清单驱动的组合画布", "Canvas wired to verified capability manifests",
        ),
        bi(
          "集成 MoonWiki、MoonCode 与 MoonStem", "Integrated MoonWiki, MoonCode, and MoonStem",
        ),
      ],
      interfaces: [
        "MoonClaw", "MoonBook", "MoonFlow", "MoonGate", "MoonStem", "Lepusa",
      ],
      evidence: bi(
        "桌面端截图取自本地实机运行画面，单用户工作流、文档预览与画布编排均已投入日常使用。",
        "Captured directly from the local native desktop app. Single-user workflows, document previews, and canvas wiring run daily.",
      ),
    },
    {
      slug: "moongate",
      name: "MoonGate",
      role: bi("权限与模型网关", "Authority Gateway"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moongate",
      visual: "gate",
      philosophy: bi(
        "看清每一笔流量，才算掌握智能的真实代价。", "See every request to know what intelligence really costs.",
      ),
      intro: bi(
        "全套件统一的权限网关兼模型路由器，统筹流量观测、费用核算、策略登记以及上游算力故障切换。",
        "The suite authority gateway and model router managing live traffic telemetry, token accounting, policy registries, and automatic upstream failover.",
      ),
      deep_dive: bi(
        "无论调用外部大模型接口还是自有算力集群，所有流量都要穿过这道关卡。网关按统一供应契约向下对接 LunaNexa 集群及公有云厂商，逐笔登记延迟、费用和放行记录。主通道一旦抖动或触及预算红线，流量立刻切去备用节点。",
        "Every call to an external LLM API or private GPU cluster flows through this single gate. Speaking one open provider contract to LunaNexa clusters and commercial vendors alike, it logs latency, token spend, error codes, and policy decisions per request. Upstream hiccups stay invisible. Traffic fails over automatically the second a provider slows down or hits its budget cap.",
      ),
      opc: bi(
        "算力账单与权限开关必须握在自己手里。MoonGate 让一人公司看清每分钱花在何处，随时在公有云和自有 GPU 之间自由切换。",
        "Compute bills belong under your own eyes. MoonGate keeps every token accountable and lets an OPC shift smoothly between public APIs and private LunaNexa hardware.",
      ),
      strengths: [
        bi(
          "通用供应契约无缝衔接 LunaNexa", "Generic provider contract bridging to LunaNexa",
        ),
        bi(
          "实时费用核算、限流与自动降级", "Live cost metering, quotas, and failover",
        ),
        bi(
          "全套件能力健康度统一观测", "Suite-wide capability health observation",
        ),
      ],
      interfaces: ["MoonClaw", "MoonDesk", "LunaNexa", "Lepusa", "MoonLib"],
      evidence: bi(
        "控制台画面来自真实本地运行实例，代理路由、用量统计及健康观测均已通过自动化测试。",
        "Live operator console capture from a local instance. Proxy routing, usage metering, and health checks pass automated test suites.",
      ),
    },
    {
      slug: "moonproj",
      name: "MoonProj",
      role: bi("一人公司经营系统", "OPC Operating System"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moonproj",
      visual: "erp",
      philosophy: bi(
        "经营事实从日常执行里自然沉淀，告别手工录表。", "Operating truth settles from execution without manual re-entry.",
      ),
      intro: bi(
        "面向一人公司的基础经营系统，覆盖项目立项、预算控制、采购销售流转与企业级财务账本。",
        "A one-person company operating system covering project tracking, budgets, procurement, sales workflows, and institutional accounting ledgers.",
      ),
      deep_dive: bi(
        "传统 ERP 总逼着人伺候软件，这里彻底反过来。智能体负责草拟单据、核对票据并跟踪项目节点，资金权限与正式过账则牢牢守在公司账本之内。每条财务分录都附着来源收据和责任人签字，账实自然相符。",
        "Classic ERPs force humans to feed endless forms. MoonProj flips that workflow around: agents draft purchase orders, match invoices, and update project milestones while financial authority, segregation-of-duties review, and final ledger postings remain locked under company control. Every line links back to a receipt. Accountability stays human.",
      ),
      opc: bi(
        "小公司同样需要经得起审计的账目。MoonProj 让经营数据随业务自动落账，创始人腾出双手专注客户与产品。",
        "Tiny companies still need audit-grade books. MoonProj lets financial truth settle straight from real work so founders stay with customers.",
      ),
      strengths: [
        bi(
          "项目、预算、采销与账本一体化", "Unified projects, budgets, orders, and ledgers",
        ),
        bi(
          "智能体起草、人工签字过账机制", "Agent drafting paired with human posting authority",
        ),
        bi(
          "每笔凭证绑定原始执行收据", "Every ledger line linked to execution receipts",
        ),
      ],
      interfaces: ["MoonDesk", "MoonClaw", "MoonBook", "MoonFlow", "Lepusa"],
      evidence: bi(
        "界面截图取自真实 Rabbita 企业控制台，核心账本、审批流与多端视图正处于迁移预览阶段。",
        "Real capture of the Rabbita ERP shell. Core ledgers, approval gates, and operator views are live in active migration preview.",
      ),
    },
    {
      slug: "moonfort",
      name: "MoonFort",
      role: bi("进程执行沙箱", "Process Sandbox"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moonfort",
      visual: "fort",
      philosophy: bi(
        "自主行动的安全靠硬隔离兜底，进程权限写死在边界里。",
        "Safe autonomy relies on hard OS walls around every process.",
      ),
      intro: bi(
        "独立的进程执行沙箱，在 macOS、Linux 以及 Firecracker 上对智能体子进程施加失败闭合约束。",
        "A dedicated execution sandbox enforcing fail-closed process boundaries across macOS, Linux, and Firecracker microVMs.",
      ),
      deep_dive: bi(
        "桌面虚拟文件系统只管路径视图，硬隔离沙箱才管得住操作系统进程。它直接划死子进程能读哪块目录、能跑哪条命令、能连哪个端口以及占用多少内存。一次性执行器只认单次签发的审批令牌，消费瞬间作废，从内核层掐断越权风险。",
        "Workspace path views never stop a rogue child process. MoonFort governs the actual OS boundary: which directories a binary may read, which commands it may spawn, which network sockets it may open, and how much memory it may consume before termination. Single-use tokens vanish on consumption. Privilege creep dies at the kernel wall.",
      ),
      opc: bi(
        "敢让智能体在真实机器上替你干活，前提是关得住风险。MoonFort 替每次高危操作套上硬壳。",
        "Letting agents touch real machines demands a cage that holds. MoonFort wraps every sensitive command in a fail-closed shell.",
      ),
      strengths: [
        bi(
          "后端无关契约，覆盖 macOS、Linux 与 Firecracker", "Backend-neutral contract for macOS, Linux, and Firecracker",
        ),
        bi(
          "单次审批令牌原子消费，杜绝重放", "Single-use approval tokens consumed atomically",
        ),
        bi(
          "读、写、执行、联网四维硬限制", "Strict walls on reads, writes, exec, and network",
        ),
      ],
      interfaces: ["MoonClaw", "MoonDesk", "MoonFlow", "MoonGate"],
      evidence: bi(
        "后端无关契约、本地监督后端及 Firecracker 适配层均已入仓并通过本地测试。",
        "The backend-neutral contract, supervised local macOS and Linux runners, and Firecracker adapter are implemented and tested.",
      ),
    },
    {
      slug: "moonos",
      name: "MoonOS",
      role: bi("移动端自主操作系统", "Arm64 Agentic OS"),
      kind: Core,
      stage: Alpha,
      github: "https://github.com/vectie/moonos",
      visual: "os",
      philosophy: bi(
        "设备断电、进程重启、网络中断之后，任务草稿和收据依然完好接续。",
        "After power loss, worker crashes, or network drops, the task draft and receipt resume intact.",
      ),
      intro: bi(
        "专为移动自主终端打造的 Arm64 操作系统原型，以持久任务为主干，受限工作进程在明确授权下可随时替换。",
        "An Arm64 operating system prototype for mobile agentic devices where durable tasks outlive replaceable workers under scoped grants.",
      ),
      deep_dive: bi(
        "六次重启演练沿着同一份任务依次走过锁屏、接管、工作进程失效、网络服务重启、应用包更新与回滚，重启后仍打开原草稿并向接收端交付唯一收据。核心流程已在签名 QEMU 启动与 ELF 2 实机 1024×600 全屏点亮上验证落地。",
        "The six-boot rehearsal walks one live task through lock, takeover, worker loss, network restart, app pack swap, and rollback, reopening the exact draft while the receiver sees a single delivery. Core flows run on signed QEMU images and real ELF 2 hardware with 1024x600 scanout.",
      ),
      opc: bi(
        "单人创业者离不开随时随地可信赖的个人终端。MoonOS 将持久任务与可恢复记忆直接写进移动设备底层。",
        "A one-person company needs a pocket device that never loses state mid-flight. MoonOS builds durable tasks and recoverable memory straight into mobile Arm64 hardware.",
      ),
      strengths: [
        bi(
          "六次重启全链路演练验证草稿与收据唯一性", "Six-boot continuity rehearsal verifying exact draft and receipt recovery",
        ),
        bi(
          "签名 QEMU 映像与 ELF 2 实机 1024×600 扫描输出跑通", "Signed QEMU boot images plus real ELF 2 1024x600 hardware scanout",
        ),
        bi(
          "直接对接 MoonBook 记忆与 MoonDesk 任务入口", "Native integration with MoonBook memory and MoonDesk task workspaces",
        ),
      ],
      interfaces: ["MoonBook", "MoonDesk", "MoonCast", "MoonFort"],
      evidence: bi(
        "签名 QEMU 映像与 ELF 2 实机串口点亮、1024×600 全屏输出及可移动介质草稿恢复均已实测通过。",
        "Signed QEMU boots, ELF 2 serial bring-up, 1024x600 scanout, and removable workspace draft recovery all verified on hardware.",
      ),
    },
  ]
}
