///|
fn luna_products() -> Array[Product] {
  [
    {
      slug: "lunanexa",
      name: "LunaNexa",
      role: bi("GPU 集群控制面", "Cluster Control Plane"),
      kind: Luna,
      stage: Open,
      github: "https://github.com/vectie/lunanexa",
      visual: "nexa",
      philosophy: bi(
        "算力集群应当像水电一样透明计量，稳稳托在开放契约之下。",
        "GPU clusters should run like metered utilities below one open contract.",
      ),
      intro: bi(
        "原生 GPU 模型服务兼集群控制面，统管节点登记、整机独占租约、滚动发布以及运维控制台。",
        "A MoonBit-native model-as-a-service and GPU-cluster control plane handling node enrollment, exclusive leases, rollouts, usage ledgers, and fleet operations.",
      ),
      deep_dive: bi(
        "LunaNexa 位于 MoonGate 路由之下、物理加速节点之上，让硬件集群保持独立纯粹的运行边界。它掌管模型制品登记与许可证溯源、受控推理准入、滚动发布回滚，以及带时限的整机独占租赁与退租清洗。配套 Rabbita 运维台将节点健康、配额、计费账本与告警清晰呈现。",
        "Positioned right below MoonGate and above physical GPU nodes, LunaNexa keeps cluster machinery cleanly decoupled from application workflows. It manages artifact provenance, licensing metadata, rollout and rollback, bounded inference admission, and time-limited exclusive machine leases with full sanitization on return. Operators monitor everything from one Rabbita console. Fleet health, quotas, usage ledgers, and alerts stay in one view.",
      ),
      opc: bi(
        "当业务需要私有模型或高密度算力时，LunaNexa 将几台物理 GPU 变成随取随用、账目透明的自有云。",
        "Need private models or dense compute? LunaNexa turns raw GPU servers into a self-owned cloud with clear unit economics.",
      ),
      strengths: [
        bi(
          "原生 HTTP 控制器与持久化调度状态", "Native HTTP controller with durable scheduling",
        ),
        bi(
          "共享推理与整机独占租约双模式并存", "Shared inference alongside exclusive node leases",
        ),
        bi(
          "内置配额、计量账本与 Rabbita 运维台", "Built-in quotas, usage ledger, and Rabbita console",
        ),
      ],
      interfaces: ["MoonGate", "LunaFlux", "LunaRein", "LunaCake", "Rabbita"],
      evidence: bi(
        "控制器、节点协调器、OCI 与 K8s 后端、命令行工具及 Rabbita 运维台均已落地，物理集群验收按分阶段档案推进。",
        "HTTP controller, node reconciler, OCI and Kubernetes backends, CLI, and Rabbita console are implemented in repo, with physical cluster qualification advancing by profile.",
      ),
    },
    {
      slug: "lunaflux",
      name: "LunaFlux",
      role: bi("原生 GPU 推理引擎", "BF16 Inference Engine"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunaflux",
      visual: "flux",
      philosophy: bi(
        "每毫秒延迟与每页显存，都值得用原生代码握在手里。",
        "Own every millisecond of latency and every page of VRAM natively.",
      ),
      intro: bi(
        "面向物理 GPU 的原生大模型推理引擎，具备单卡 BF16 实机执行、分页 KV 缓存以及 CUDA 运行时验证。",
        "A native GPU inference engine built in MoonBit with authenticated BF16 execution, paged KV caching, and qualified CUDA runtime paths.",
      ),
      deep_dive: bi(
        "权重直达加速卡。单卡 sm120 实机已完成封闭源码的物理执行验证，完整覆盖鉴权加载、分页 KV 显存管理以及核心 CUDA 计算路径，让在线低延迟推理和强化学习采样同跑在一条原生链路上。",
        "Registered model weights turn into live tokens on real silicon right here. On sm120 hardware, the single-GPU BF16 path holds sealed-source physical evidence covering authenticated loading, paged KV memory management, and required CUDA kernels. One engine handles both jobs. Scheduled by LunaNexa, it drives interactive serving and RL rollouts alike.",
      ),
      opc: bi(
        "摆脱第三方黑盒推理栈的束缚，自有 GPU 集群照样跑出透明、稳定、经得起核验的高吞吐表现，延迟曲线一目了然。",
        "Drop third-party black boxes. Your private GPUs deliver measurable throughput, transparent memory usage, and predictable tail latency under code you actually own and inspect.",
      ),
      strengths: [
        bi(
          "单卡 BF16 路径具备 sm120 实机物理证据", "Physical sm120 BF16 execution evidence",
        ),
        bi(
          "分页 KV 缓存与原生 CUDA 调度路径", "Paged KV cache and native CUDA execution",
        ),
        bi(
          "直接衔接 LunaNexa 准入与 LunaCake 传输", "Wired straight to LunaNexa and LunaCake",
        ),
      ],
      interfaces: ["LunaNexa", "LunaFlex", "LunaCake", "LunaRein"],
      evidence: bi(
        "单卡 BF16 实机验证记录已封存归档，多卡并行扩展与新架构支持正在持续推进。",
        "Sealed single-GPU BF16 physical evidence exists on sm120 while multi-GPU scaling continues in active engineering.",
      ),
    },
    {
      slug: "lunaflex",
      name: "LunaFlex",
      role: bi("精简推理核心库", "Core Inference Library"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunaflex",
      visual: "flex",
      philosophy: bi(
        "抽离出最精干的推理内核，让所有上层引擎共用一块坚硬基石。",
        "Isolate the leanest inference core so every runtime shares one solid base.",
      ),
      intro: bi(
        "从 LunaFlux 提炼而来的精简 MoonBit 推理核心库，剥离集群胶水代码，专注纯粹的前向计算。",
        "The narrow MoonBit-native inference library extracted from LunaFlux, stripped of cluster glue to stay laser-focused on pure model math.",
      ),
      deep_dive: bi(
        "胶水代码一多，推理栈立刻臃肿。将精简的张量与解码内核单独抽出来维护后，接口紧凑清晰，既能直接嵌进 LunaFlux 集群节点跑重负载，也能脱离网络和调度器在本地几秒钟跑完单元测试。",
        "Inference servers grow brittle fast whenever networking, cluster scheduling, and raw tensor math tangle inside one sprawling codebase. LunaFlex carves out the pure forward-pass core into a compact MoonBit library with tight types. Embed it anywhere. Standalone unit tests finish in seconds.",
      ),
      opc: bi(
        "精简核心大幅压低了新模型适配成本。哪怕只有两三个工程师的小团队，也能飞快验证前沿架构。",
        "Small cores move faster. A lean team can wire up and validate fresh model architectures in days instead of fighting cluster glue for months.",
      ),
      strengths: [
        bi(
          "零集群耦合的精简推理核心", "Compact inference core free of cluster glue",
        ),
        bi(
          "MoonBit 强类型接口，易于单元测试", "Strongly typed MoonBit APIs built for testing",
        ),
        bi(
          "直接支撑 LunaFlux 主干演进", "Directly backs LunaFlux serving evolution",
        ),
      ],
      interfaces: ["LunaFlux", "LunaCake", "LunaKine"],
      evidence: bi(
        "作为独立核心库随 LunaFlux 同步演进，已全面适配 MoonBit 1.0 RC1 工具链。",
        "Maintained as an independent core library alongside LunaFlux on the MoonBit 1.0 RC1 compiler.",
      ),
    },
    {
      slug: "lunacake",
      name: "LunaCake",
      role: bi("权重与 KV 状态传输", "Weight & KV Transfer"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunacake",
      visual: "cake",
      philosophy: bi(
        "在工作节点间干净搬运权重与注意力缓存，省下算力，守住正确性。",
        "Move weights and reusable KV state cleanly without wasting compute.",
      ),
      intro: bi(
        "原生 MoonBit 状态传输库，负责在推理与训练节点之间高效流转模型权重与复用前缀 KV 缓存。",
        "A native MoonBit transfer library moving model weights and reusable attention KV prefixes reliably across inference and training workers.",
      ),
      deep_dive: bi(
        "现代推理与强化学习流水线常常卡在节点间的巨量数据搬运。这里专注权重分发与前缀注意力缓存复用，将完整性校验、增量流转以及显存布局对齐收拢成一套原生库，让 LunaFlux 节点和 LunaRein 训练节点顺畅接力。",
        "Serving and RL fleets regularly stall while shuffling gigabytes between GPUs. LunaCake handles weight distribution and reusable KV prefix transfer in one native library with built-in checksums and memory-layout alignment. LunaFlux workers and LunaRein trainers hand off state without silent corruption.",
      ),
      opc: bi(
        "省去一次重复预填充，就是省下真金白银的电费与响应时间。几张自有卡也能跑出更高利用率。",
        "Skipping redundant prefill saves real power and cuts latency. Even a small private GPU rack works far harder.",
      ),
      strengths: [
        bi(
          "权重与复用注意力状态统一流转", "Unified weight and reusable KV state transfer",
        ),
        bi(
          "正确性优先的校验与显存对齐", "Correctness-first integrity and layout checks",
        ),
        bi(
          "贯通 LunaFlux 推理与 LunaRein 训练", "Bridges LunaFlux serving and LunaRein training",
        ),
      ],
      interfaces: ["LunaFlux", "LunaRein", "LunaNexa"],
      evidence: bi(
        "已完成运行模型平面与物理验收边界拆分，并在仓内文档详细记录了实测权衡指标。",
        "Runtime plane and physical qualification boundaries are cleanly split, with measured tradeoffs documented in repo.",
      ),
    },
    {
      slug: "lunarein",
      name: "LunaRein",
      role: bi("强化学习控制面", "RL Control Plane"),
      kind: Luna,
      stage: Building,
      github: "https://github.com/vectie/lunarein",
      visual: "rein",
      philosophy: bi(
        "让真实任务反馈驱动模型持续变强，强化学习同样纳入审计控制面。",
        "Turn real task outcomes into steady model gains inside an auditable RL loop.",
      ),
      intro: bi(
        "文档先行的 MoonBit 原生语言模型强化学习控制面，统筹采样、打分、权重更新以及安全回滚。",
        "A contract-first MoonBit control plane for language-model reinforcement learning coordinating rollouts, reward scoring, weight updates, and safe checkpoints.",
      ),
      deep_dive: bi(
        "在工作空间里沉淀知识归 MoonBook，让模型权重本身持续变强则靠 LunaRein。它调度 LunaFlux 产出采样轨迹，经由 LunaCake 同步更新后的权重，同时按严格契约归档奖励信号和回滚快照。没有盲目放行。",
        "MoonBook compounds knowledge in files while LunaRein pushes that same self-improvement loop straight into model weights. Coordinating rollouts on LunaFlux and weight sync over LunaCake, it logs every reward signal, benchmark score, and rollback checkpoint under explicit contracts. Nothing promotes blindly.",
      ),
      opc: bi(
        "长期运转的一人公司会攒下独一无二的领域反馈。这套控制面帮你稳妥地将实战经验炼进专属模型，同时守住人工闸门。",
        "Long-running OPCs gather rare domain feedback. LunaRein distills those real-world outcomes into sharper private models while keeping human approval gates firmly in place.",
      ),
      strengths: [
        bi(
          "文档与契约先行的 RL 控制架构", "Contract-first reinforcement learning control",
        ),
        bi(
          "联动 LunaFlux 采样与 LunaCake 同步", "Paired with LunaFlux rollouts and LunaCake sync",
        ),
        bi(
          "每轮更新绑定评估基准与回滚快照", "Every weight update tied to evals and rollback",
        ),
      ],
      interfaces: ["LunaNexa", "LunaFlux", "LunaCake", "MoonBook"],
      evidence: bi(
        "项目正处活跃建设期，以控制面契约规范开路，逐步贯通 LunaFlux 与 LunaCake 实机链路。",
        "Actively building from strict control-plane specs while wiring up live LunaFlux and LunaCake pipelines.",
      ),
    },
    {
      slug: "lunakine",
      name: "LunaKine",
      role: bi("具身策略运行时", "Actor Inference Runtime"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunakine",
      visual: "kine",
      philosophy: bi(
        "端侧机器人策略推理必须轻量、确定、低抖动。", "On-robot policy inference must stay lean, deterministic, and low-jitter.",
      ),
      intro: bi(
        "专为具身策略打造的 MoonBit 原生推理运行时，直接接住传感器观测并在实时控制周期内输出受控关节动作。",
        "A MoonBit-native actor inference runtime executing trained robot policies straight inside real-time MoonRobo control loops.",
      ),
      deep_dive: bi(
        "训练流水线、传感器采样和硬件 SDK 全部留给 MoonRobo 掌管。这里只干一件事：让训练完毕的策略模型低抖动地跑在实时控制回路里。作为正式模块被直接引入后，脆弱的跨语言桥接层彻底消失。",
        "Training pipelines, sensor ingestion, motion references, and hardware SDK wrappers stay inside MoonRobo. LunaKine does one job cleanly: running trained actor policies inside the real-time loop. Imported directly as a MoonBit module, it cuts out fragile cross-language shims and keeps control latency razor-tight.",
      ),
      opc: bi(
        "物理世界容不得卡顿。这套端侧运行时稳稳接住了策略权重到机械关节的最后一公里。",
        "Physical hardware hates jitter. LunaKine closes the final mile between trained policy weights and moving actuators with deterministic timing.",
      ),
      strengths: [
        bi(
          "纯 MoonBit 策略推理，无缝嵌入 MoonRobo", "Pure MoonBit actor inference embedded in MoonRobo",
        ),
        bi(
          "与训练和硬件 SDK 职责清晰分离", "Clean split from training and hardware SDKs",
        ),
        bi(
          "面向实时控制回路的低抖动设计", "Low-jitter design for real-time control loops",
        ),
      ],
      interfaces: ["MoonRobo", "LunaFlex", "MoonPhys", "MoonNum"],
      evidence: bi(
        "已作为正式 MoonBit 依赖模块接入 MoonRobo 主干依赖图，随套件工具链同步验证。",
        "Imported as a formal MoonBit dependency inside MoonRobo and checked alongside the full suite toolchain.",
      ),
    },
    {
      slug: "lunachip",
      name: "LunaChip",
      role: bi("单时钟芯片仿真", "Chip Construction & Sim"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunachip",
      visual: "chip",
      philosophy: bi(
        "让确定性一路向下，落进单时钟周期的电路与仿真。",
        "Carry determinism all the way down to single-clock silicon.",
      ),
      intro: bi(
        "MoonBit 原生硬件构造与单时钟确定性仿真底座，第 0 至第 5 阶段本地门禁验证已全数过关。",
        "A MoonBit-native single-clock chip construction and deterministic simulation foundation passing local gates across phases 0 through 5.",
      ),
      deep_dive: bi(
        "同一门强类型语言在这里用来描述数字电路结构、组合逻辑与时钟状态。第 0 至第 5 阶段均已跑通本地确定性仿真门禁，让硬件探索拥有与现代软件同等的模块组合能力与复现精度，为自主系统向定制芯片延伸打下根基。",
        "The same strongly typed language used for the desktop and cluster describes digital circuits, combinational logic, and clocked state here. Phases 0 through 5 clear deterministic local simulation gates, bringing software-grade composability and reproducible verification straight down to custom chip design.",
      ),
      opc: bi(
        "软件定义的未来终究要落在硅片上。LunaChip 让小团队也能以软件级节奏推演和验证底层硬件构想。",
        "Software ambitions eventually meet silicon. LunaChip lets tiny teams iterate on hardware ideas with software-grade verification speed.",
      ),
      strengths: [
        bi(
          "第 0 至第 5 阶段本地确定性门禁通过", "Phases 0 to 5 gated by deterministic local checks",
        ),
        bi(
          "单时钟周期构造与仿真原生底座", "Native single-clock construction and simulation",
        ),
        bi(
          "与全栈共用 MoonBit 1.0 工具链", "Shares the MoonBit 1.0 toolchain with the full stack",
        ),
      ],
      interfaces: ["LunaFlux", "LunaFlex", "MoonNum", "MoonWatt"],
      evidence: bi(
        "仓内 2300 余个源码文件已在 MoonBit 1.0 RC1 工具链下完成原生编译并跑通阶段 0 至 5 本地门禁。",
        "Over 2,300 source files build natively on MoonBit 1.0 RC1 and pass local deterministic gates through phase 5.",
      ),
    },
    {
      slug: "lunagrad",
      name: "LunaGrad",
      role: bi("原生可微训练引擎", "Native Training Engine"),
      kind: Luna,
      stage: Alpha,
      github: "https://github.com/vectie/lunagrad",
      visual: "grad",
      philosophy: bi(
        "从微分图、优化器状态到设备下沉全部原生掌控，彻底告别隐式胶水层。",
        "Own model semantics, differentiation, optimizer state, and device lowering cleanly with zero Torch glue.",
      ),
      intro: bi(
        "不依赖 Torch 的 MoonBit 原生可微训练引擎，清晰拆解模型语义、自动微分、数值策略、执行规划与设备下沉。",
        "A MoonBit-native differentiable training engine with zero Torch dependency, cleanly separating model semantics, autograd, optimizer state, numerical policy, and device lowering.",
      ),
      deep_dive: bi(
        "LunaNexus 各层职责在此彻底闭合：LunaGrad 专注可微训练，LunaFlux 专注推理服务，LunaKine 专注具身策略执行，而 MoonRobo 与 LunaRein 保留各自算法与应用状态。原生数据集准备、训练步进更新与参考校验已全部落地仓内。",
        "Every LunaNexus layer holds one crisp boundary: LunaGrad trains, LunaFlux serves language models, LunaKine executes actors, and MoonRobo and LunaRein own their algorithms and application state. Native dataset preparation, training step updates, and reference controls already live in the repository.",
      ),
      opc: bi(
        "当小团队需要针对自有数据微调或训练专用模型时，LunaGrad 去掉臃肿框架依赖，让训练栈透明可控。",
        "When a small team fine-tunes or trains specialized models on private data, LunaGrad removes heavy framework sprawl and keeps the entire training loop transparent.",
      ),
      strengths: [
        bi(
          "零 Torch 依赖的纯 MoonBit 可微训练引擎", "Zero-Torch differentiable training engine written natively in MoonBit",
        ),
        bi(
          "语义、微分、优化器、数值策略与下沉五层清晰解耦",
          "Clean separation across semantics, autograd, optimizers, numerics, and lowering",
        ),
        bi(
          "与 LunaFlux、LunaCake、LunaRein 原生协同闭环", "Composes natively with LunaFlux, LunaCake, and LunaRein",
        ),
      ],
      interfaces: ["LunaRein", "LunaCake", "LunaFlux", "MoonRobo"],
      evidence: bi(
        "仓内已完成数据集准备、训练步进更新、CUDA 后端与参考对照链路验证。",
        "Native dataset preparation, training step updates, CUDA lowering, and reference controls are implemented and verified in the repository.",
      ),
    },
  ]
}
