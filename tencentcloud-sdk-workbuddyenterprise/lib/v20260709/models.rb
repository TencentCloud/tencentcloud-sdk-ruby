# frozen_string_literal: true

# Copyright (c) 2017-2025 Tencent. All Rights Reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

module TencentCloud
  module Workbuddyenterprise
    module V20260709
      # Agent 的 A2A 对外互通配置与注册态
      class A2AConfig < TencentCloud::Common::AbstractModel
        # @param A2AEnabled: Agent 级唯一 A2A 开关
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AEnabled: Boolean
        # @param A2APublicRef: 对外 A2A handle（已注册时；仅 DescribeAgent / ModifyAgentA2AConfig 填充）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2APublicRef: String
        # @param A2AEndpoint: 对外 A2A card 发现地址（已注册时）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AEndpoint: String
        # @param A2AStatus: 注册状态：DRAFT / REGISTERED / DISABLED / NONE / UNKNOWN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AStatus: String

        attr_accessor :A2AEnabled, :A2APublicRef, :A2AEndpoint, :A2AStatus

        def initialize(a2aenabled=nil, a2apublicref=nil, a2aendpoint=nil, a2astatus=nil)
          @A2AEnabled = a2aenabled
          @A2APublicRef = a2apublicref
          @A2AEndpoint = a2aendpoint
          @A2AStatus = a2astatus
        end

        def deserialize(params)
          @A2AEnabled = params['A2AEnabled']
          @A2APublicRef = params['A2APublicRef']
          @A2AEndpoint = params['A2AEndpoint']
          @A2AStatus = params['A2AStatus']
        end
      end

      # A2A skill 录入项（注册外部 Agent 时传入）
      class A2ASkillInput < TencentCloud::Common::AbstractModel
        # @param A2ASkillId: <p>A2A skill ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2ASkillId: String
        # @param Name: <p>skill 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>skill 描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Tags: <p>标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param Examples: <p>示例</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Examples: Array

        attr_accessor :A2ASkillId, :Name, :Description, :Tags, :Examples

        def initialize(a2askillid=nil, name=nil, description=nil, tags=nil, examples=nil)
          @A2ASkillId = a2askillid
          @Name = name
          @Description = description
          @Tags = tags
          @Examples = examples
        end

        def deserialize(params)
          @A2ASkillId = params['A2ASkillId']
          @Name = params['Name']
          @Description = params['Description']
          @Tags = params['Tags']
          @Examples = params['Examples']
        end
      end

      # A2A skill 列表项（出参用，来自 A2A card 解析结果）
      class A2ASkillItem < TencentCloud::Common::AbstractModel
        # @param A2ASkillId: A2A skill ID（加 A2A 前缀与内部 SkillId 概念区分）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2ASkillId: String
        # @param Name: skill 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: skill 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String

        attr_accessor :A2ASkillId, :Name, :Description

        def initialize(a2askillid=nil, name=nil, description=nil)
          @A2ASkillId = a2askillid
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @A2ASkillId = params['A2ASkillId']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # 任务关联的 Agent 配置
      class AgentConfig < TencentCloud::Common::AbstractModel
        # @param Prompt: <p>执行 Prompt（必填）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Prompt: String
        # @param AgentId: <p>Agent 唯一标识（引用 CreateAgent 创建的 Managed Agent，必填）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String

        attr_accessor :Prompt, :AgentId

        def initialize(prompt=nil, agentid=nil)
          @Prompt = prompt
          @AgentId = agentid
        end

        def deserialize(params)
          @Prompt = params['Prompt']
          @AgentId = params['AgentId']
        end
      end

      # Agent 列表项（原 AgentSummary；Agent 级纯字段，不再内嵌版本信息）
      class AgentItem < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID（全局唯一，数字字符串形态）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String
        # @param AgentName: Agent 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentName: String
        # @param Description: Agent 描述；未填写时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param AvatarUrl: 头像 URL；未设置时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvatarUrl: String
        # @param CreatedTime: 创建时间，RFC3339 UTC 格式（如 2026-06-01T09:00:00Z）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间，RFC3339 UTC 格式（如 2026-09-10T15:20:00Z）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String
        # @param A2AEnabled: Agent 级 A2A 开关。false 恒输出（未开启不等于字段缺失）；A2AEndpoint / A2AStatus 由本接口在 A2A 开启时直接下发
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AEnabled: Boolean
        # @param SessionCount: 历史会话总数（t_managed_agent_sessions 未软删计数，含全部状态）。注意与 DescribeAgent.ActiveSessionCount（活跃会话数）口径不同
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionCount: Integer
        # @param Model: 最新版本的模型标识，取 latest_version_id 指向版本的 model；Agent 尚无版本时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: String
        # @param LatestVersionId: 最新版本 ID（latest_version_id 转字符串，19 位雪花数字形态）；Agent 尚无版本时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestVersionId: String
        # @param LatestVersionName: 最新版本名（可能为 default / test-N / prod-N 任意类型）；Agent 尚无版本时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestVersionName: String
        # @param A2AEndpoint: 对外 A2A card 发现地址（Agent Card JSON 地址），仅 A2AEnabled=true 的行下发；未注册 / registry 读失败时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AEndpoint: String
        # @param A2AStatus: A2A 注册态：DRAFT / REGISTERED / DISABLED / NONE / UNKNOWN，仅 A2AEnabled=true 的行下发，与 DescribeAgent.A2AConfig.A2AStatus 同枚举；用于「开关已开但地址尚未生成」的空态文案
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AStatus: String
        # @param PublicApiEnabled: 公网链接访问开关。false 恒输出（未开启不等于字段缺失）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicApiEnabled: Boolean
        # @param PublicApiUrl: 公网访问地址，仅 PublicApiEnabled=true 的行下发。固定拼法 https://{AgentId}-{region}.{endpoint_suffix}，与 DescribeAgentPublicAccess.Url 同规则；endpoint_suffix 未配置时为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublicApiUrl: String
        # @param CreatorUin: 创建人 UIN（建号时落库的 sub_account_uin；主账号自建时为主账号 uin）。注意语义为「实际操作建号的账号」
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorUin: String
        # @param AccountId: 绑定的 OneID 企业账号 ID（数字字符串形态，如 1438693592234206274）；空=未绑定（缺省）。与 DescribeAgent.AgentInfo.AccountId 同源同语义；创建时可选传入，之后不可变
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccountId: String
        # @param MemoryEnabled: 记忆开关。仅本企业自建的 Agent 下发，推送给本企业的 Agent 不下发；字段缺失 = 状态未知，不得当作关闭
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MemoryEnabled: Boolean

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :CreatedTime, :ModifiedTime, :A2AEnabled, :SessionCount, :Model, :LatestVersionId, :LatestVersionName, :A2AEndpoint, :A2AStatus, :PublicApiEnabled, :PublicApiUrl, :CreatorUin, :AccountId, :MemoryEnabled

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, createdtime=nil, modifiedtime=nil, a2aenabled=nil, sessioncount=nil, model=nil, latestversionid=nil, latestversionname=nil, a2aendpoint=nil, a2astatus=nil, publicapienabled=nil, publicapiurl=nil, creatoruin=nil, accountid=nil, memoryenabled=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @A2AEnabled = a2aenabled
          @SessionCount = sessioncount
          @Model = model
          @LatestVersionId = latestversionid
          @LatestVersionName = latestversionname
          @A2AEndpoint = a2aendpoint
          @A2AStatus = a2astatus
          @PublicApiEnabled = publicapienabled
          @PublicApiUrl = publicapiurl
          @CreatorUin = creatoruin
          @AccountId = accountid
          @MemoryEnabled = memoryenabled
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @A2AEnabled = params['A2AEnabled']
          @SessionCount = params['SessionCount']
          @Model = params['Model']
          @LatestVersionId = params['LatestVersionId']
          @LatestVersionName = params['LatestVersionName']
          @A2AEndpoint = params['A2AEndpoint']
          @A2AStatus = params['A2AStatus']
          @PublicApiEnabled = params['PublicApiEnabled']
          @PublicApiUrl = params['PublicApiUrl']
          @CreatorUin = params['CreatorUin']
          @AccountId = params['AccountId']
          @MemoryEnabled = params['MemoryEnabled']
        end
      end

      # Agent 版本列表项（原 AgentVersionSummary / AgentVersionBrief 合并，字段取并集）
      class AgentVersionItem < TencentCloud::Common::AbstractModel
        # @param VersionId: 版本 ID（雪花算法生成的数字字符串，唯一标识）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param VersionName: 版本名称，形如 default / test-N / prod-N（N 为同类型版本的自增序号）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionName: String
        # @param VersionType: 版本类型（服务端按 VersionName 派生）：DEFAULT（默认版本，可编辑）/ TEST（测试版本，可编辑）/ PROD（生产版本，内容冻结）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionType: String
        # @param Model: 版本绑定的模型标识；未设置时缺省
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: String
        # @param SandboxTemplateId: 版本运行时使用的沙箱模板业务 ID；空字符串表示使用默认沙箱
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SandboxTemplateId: String
        # @param Status: 版本状态：DRAFT（草稿）/ ENABLED（已启用）/ DISABLED（已停用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param SessionCount: <p>该版本累计承接的会话总数（历史累计值，只增不减）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionCount: Integer
        # @param CreatedTime: 创建时间，RFC3339 UTC 格式（如 2026-08-01T10:00:00Z）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间，RFC3339 UTC 格式（如 2026-08-10T15:30:00Z）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String
        # @param Description: <p>版本发布说明；未填写时不下发该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Operator: <p>版本发布人标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: String

        attr_accessor :VersionId, :VersionName, :VersionType, :Model, :SandboxTemplateId, :Status, :SessionCount, :CreatedTime, :ModifiedTime, :Description, :Operator

        def initialize(versionid=nil, versionname=nil, versiontype=nil, model=nil, sandboxtemplateid=nil, status=nil, sessioncount=nil, createdtime=nil, modifiedtime=nil, description=nil, operator=nil)
          @VersionId = versionid
          @VersionName = versionname
          @VersionType = versiontype
          @Model = model
          @SandboxTemplateId = sandboxtemplateid
          @Status = status
          @SessionCount = sessioncount
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @Description = description
          @Operator = operator
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @VersionName = params['VersionName']
          @VersionType = params['VersionType']
          @Model = params['Model']
          @SandboxTemplateId = params['SandboxTemplateId']
          @Status = params['Status']
          @SessionCount = params['SessionCount']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @Description = params['Description']
          @Operator = params['Operator']
        end
      end

      # BindExternalAgent请求参数结构体
      class BindExternalAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: TMA managed agent 业务 ID（CloudAgentID）
        # @type AgentId: String
        # @param A2AAgentId: 已注册的外部 A2A agent ID
        # @type A2AAgentId: String
        # @param VersionId: 版本 ID
        # @type VersionId: String

        attr_accessor :AgentId, :A2AAgentId, :VersionId

        def initialize(agentid=nil, a2aagentid=nil, versionid=nil)
          @AgentId = agentid
          @A2AAgentId = a2aagentid
          @VersionId = versionid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @A2AAgentId = params['A2AAgentId']
          @VersionId = params['VersionId']
        end
      end

      # BindExternalAgent返回参数结构体
      class BindExternalAgentResponse < TencentCloud::Common::AbstractModel
        # @param Status: 操作结果状态（大写枚举）：BOUND=已绑定 / UNBOUND=已解绑
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param BindingId: 绑定记录 ID（自增 ID 字符串）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :BindingId, :RequestId

        def initialize(status=nil, bindingid=nil, requestid=nil)
          @Status = status
          @BindingId = bindingid
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @BindingId = params['BindingId']
          @RequestId = params['RequestId']
        end
      end

      # 内置模型信息
      class BuiltinModel < TencentCloud::Common::AbstractModel
        # @param ModelId: 模型唯一标识
        # @type ModelId: String
        # @param Name: 模型名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Vendor: 供应商，如 TENCENT、OPENAI、ANTHROPIC、DEEPSEEK 等
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Vendor: String
        # @param MaxOutputTokens: 最大输出 Token 数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxOutputTokens: Integer
        # @param MaxInputTokens: 最大输入 Token 数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxInputTokens: Integer
        # @param SupportsToolCall: 是否支持函数调用（Tool Call）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportsToolCall: Boolean
        # @param SupportsImages: 是否支持视觉（图片输入）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportsImages: Boolean
        # @param SupportsThinking: 模型是否支持思考。仅用于展示；能否配置思考强度以 ThinkingLevels 和 CanDisableThinking 为准
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportsThinking: Boolean
        # @param ThinkingLevels: 可选的思考强度，取值：MINIMAL、LOW、MEDIUM、HIGH、XHIGH、MAX，数组顺序即展示顺序。不包含「关闭」，空数组表示不支持调整强度。在 Agent 版本 Manifest 中配置 thinking.level 时使用对应的小写值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThinkingLevels: Array
        # @param DefaultThinkingLevel: 模型默认的思考强度，取值同 ThinkingLevels；空字符串表示未声明。Agent 版本 Manifest 未配置 thinking 时按模型默认档位运行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultThinkingLevel: String
        # @param CanDisableThinking: 是否支持关闭思考。为 true 时，可在 Agent 版本 Manifest 中配置 thinking.level 为 disabled
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CanDisableThinking: Boolean
        # @param DescriptionZh: 模型中文描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DescriptionZh: String
        # @param DescriptionEn: 模型英文描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DescriptionEn: String
        # @param Tags: 模型标签列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param Clients: 支持的客户端列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Clients: Array
        # @param ServiceEndpoint: 服务接入地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceEndpoint: String
        # @param Status: 状态：ENABLED（已启用）/ DISABLED（已停用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param AgentCount: 本企业内绑定该模型的 Agent 数（过滤软删除 Agent/版本与调试 Agent）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentCount: Integer

        attr_accessor :ModelId, :Name, :Vendor, :MaxOutputTokens, :MaxInputTokens, :SupportsToolCall, :SupportsImages, :SupportsThinking, :ThinkingLevels, :DefaultThinkingLevel, :CanDisableThinking, :DescriptionZh, :DescriptionEn, :Tags, :Clients, :ServiceEndpoint, :Status, :AgentCount

        def initialize(modelid=nil, name=nil, vendor=nil, maxoutputtokens=nil, maxinputtokens=nil, supportstoolcall=nil, supportsimages=nil, supportsthinking=nil, thinkinglevels=nil, defaultthinkinglevel=nil, candisablethinking=nil, descriptionzh=nil, descriptionen=nil, tags=nil, clients=nil, serviceendpoint=nil, status=nil, agentcount=nil)
          @ModelId = modelid
          @Name = name
          @Vendor = vendor
          @MaxOutputTokens = maxoutputtokens
          @MaxInputTokens = maxinputtokens
          @SupportsToolCall = supportstoolcall
          @SupportsImages = supportsimages
          @SupportsThinking = supportsthinking
          @ThinkingLevels = thinkinglevels
          @DefaultThinkingLevel = defaultthinkinglevel
          @CanDisableThinking = candisablethinking
          @DescriptionZh = descriptionzh
          @DescriptionEn = descriptionen
          @Tags = tags
          @Clients = clients
          @ServiceEndpoint = serviceendpoint
          @Status = status
          @AgentCount = agentcount
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @Name = params['Name']
          @Vendor = params['Vendor']
          @MaxOutputTokens = params['MaxOutputTokens']
          @MaxInputTokens = params['MaxInputTokens']
          @SupportsToolCall = params['SupportsToolCall']
          @SupportsImages = params['SupportsImages']
          @SupportsThinking = params['SupportsThinking']
          @ThinkingLevels = params['ThinkingLevels']
          @DefaultThinkingLevel = params['DefaultThinkingLevel']
          @CanDisableThinking = params['CanDisableThinking']
          @DescriptionZh = params['DescriptionZh']
          @DescriptionEn = params['DescriptionEn']
          @Tags = params['Tags']
          @Clients = params['Clients']
          @ServiceEndpoint = params['ServiceEndpoint']
          @Status = params['Status']
          @AgentCount = params['AgentCount']
        end
      end

      # 能力介绍的内容块，按 Type 取用对应字段：text 用 Text；image 用 URL/Alt；video 用 URL/Poster/Alt/DurationSeconds
      class CapabilityBlock < TencentCloud::Common::AbstractModel
        # @param Type: <p>块类型：text / image / video，其他取值拒绝</p>
        # @type Type: String
        # @param Text: <p>文字块正文；Type=text 时必填，最多 2000 字符，不得携带 URL/Poster</p>
        # @type Text: String
        # @param Url: <p>Url</p>
        # @type Url: String
        # @param Alt: <p>图片替代文本 / 视频标题，最多 120 字符</p>
        # @type Alt: String
        # @param Poster: <p>视频封面；Type=video 时 URL 与 Poster 至少一个，只有 Poster 表示仅封面预览</p>
        # @type Poster: String
        # @param DurationSeconds: <p>视频时长（秒），仅展示用，0 表示未知，不能为负</p>
        # @type DurationSeconds: Integer

        attr_accessor :Type, :Text, :Url, :Alt, :Poster, :DurationSeconds

        def initialize(type=nil, text=nil, url=nil, alt=nil, poster=nil, durationseconds=nil)
          @Type = type
          @Text = text
          @Url = url
          @Alt = alt
          @Poster = poster
          @DurationSeconds = durationseconds
        end

        def deserialize(params)
          @Type = params['Type']
          @Text = params['Text']
          @Url = params['Url']
          @Alt = params['Alt']
          @Poster = params['Poster']
          @DurationSeconds = params['DurationSeconds']
        end
      end

      # Agent 的能力介绍，有序块数组；未配置时不返回该字段，客户端回退 Agent 的 Description
      class CapabilityIntro < TencentCloud::Common::AbstractModel
        # @param Blocks: <p>有序内容块，顺序即展示顺序；最多 8 块，图片块 ≤6，视频块 ≤1，序列化后不超过 32 KB</p>
        # @type Blocks: Array

        attr_accessor :Blocks

        def initialize(blocks=nil)
          @Blocks = blocks
        end

        def deserialize(params)
          unless params['Blocks'].nil?
            @Blocks = []
            params['Blocks'].each do |i|
              capabilityblock_tmp = CapabilityBlock.new
              capabilityblock_tmp.deserialize(i)
              @Blocks << capabilityblock_tmp
            end
          end
        end
      end

      # 聊天接入点。EndpointType 现在就引入枚举：当前仅返回一个 PUBLIC 元素，将来新增私网端点与 VPC 属性为纯增量。
      class ChatEndpoint < TencentCloud::Common::AbstractModel
        # @param EndpointType: 接入点类型：PUBLIC（公网）/ PRIVATE（私网，预留）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndpointType: String
        # @param Url: 接入点地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Url: String

        attr_accessor :EndpointType, :Url

        def initialize(endpointtype=nil, url=nil)
          @EndpointType = endpointtype
          @Url = url
        end

        def deserialize(params)
          @EndpointType = params['EndpointType']
          @Url = params['Url']
        end
      end

      # 连接器详情（主表 + 最新版本展开）。
      class ConnectorInfo < TencentCloud::Common::AbstractModel
        # @param ConnectorId: <p>连接器 ID</p>
        # @type ConnectorId: String
        # @param ConnectorSlug: <p>连接器短标识（终身不变，跨版本稳定）</p>
        # @type ConnectorSlug: String
        # @param ConnectorKey: <p>版本级连接器密钥</p>
        # @type ConnectorKey: String
        # @param Name: <p>连接器名称</p>
        # @type Name: String
        # @param Description: <p>连接器描述</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL</p>
        # @type AvatarUrl: String
        # @param Source: <p>连接器来源：ENTERPRISE_AGENT / ASSISTANT</p>
        # @type Source: String
        # @param EnterpriseId: <p>归属企业 ID</p>
        # @type EnterpriseId: String
        # @param Type: <p>连接器类型：MCP_SERVER / A2A / API_SERVICE / CUSTOM</p>
        # @type Type: String
        # @param ServiceUrl: <p>上游服务地址</p>
        # @type ServiceUrl: String
        # @param AuthModes: <p>授权方式列表：NONE / ONEID / OAUTH2_IDP / API_KEY / DYNAMIC_API_KEY。DYNAMIC_API_KEY 表示按每轮请求提供的动态字段，通过 HeaderMappings 注入出站 HTTP Header。</p>
        # @type AuthModes: Array
        # @param LatestVersionNo: <p>最新版本号</p>
        # @type LatestVersionNo: Integer
        # @param Status: <p>连接器状态：ACTIVE / DISABLED</p>
        # @type Status: String
        # @param CreatorId: <p>创建人 ID</p>
        # @type CreatorId: String
        # @param CreatedTime: <p>创建时间（ISO8601，UTC）</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>最后修改时间（ISO8601，UTC）</p>
        # @type ModifiedTime: String
        # @param VpcConfigId: <p>VPC 网络配置 ID。为空表示该连接器通过公网访问 ServiceUrl。仅绑定 VPC 网络配置时本字段有值。</p>
        # @type VpcConfigId: String
        # @param DisplayName: <p>展示名：console 老连接器目录（DescribeConsoleConnectorList）下发，取 registry data.display_name，老数据缺失时回落 Name；云上目录无独立展示名，省略不返回。Name 是存储名/选型回写键（含 scope 前缀），不承担展示职责。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String

        attr_accessor :ConnectorId, :ConnectorSlug, :ConnectorKey, :Name, :Description, :AvatarUrl, :Source, :EnterpriseId, :Type, :ServiceUrl, :AuthModes, :LatestVersionNo, :Status, :CreatorId, :CreatedTime, :ModifiedTime, :VpcConfigId, :DisplayName

        def initialize(connectorid=nil, connectorslug=nil, connectorkey=nil, name=nil, description=nil, avatarurl=nil, source=nil, enterpriseid=nil, type=nil, serviceurl=nil, authmodes=nil, latestversionno=nil, status=nil, creatorid=nil, createdtime=nil, modifiedtime=nil, vpcconfigid=nil, displayname=nil)
          @ConnectorId = connectorid
          @ConnectorSlug = connectorslug
          @ConnectorKey = connectorkey
          @Name = name
          @Description = description
          @AvatarUrl = avatarurl
          @Source = source
          @EnterpriseId = enterpriseid
          @Type = type
          @ServiceUrl = serviceurl
          @AuthModes = authmodes
          @LatestVersionNo = latestversionno
          @Status = status
          @CreatorId = creatorid
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @VpcConfigId = vpcconfigid
          @DisplayName = displayname
        end

        def deserialize(params)
          @ConnectorId = params['ConnectorId']
          @ConnectorSlug = params['ConnectorSlug']
          @ConnectorKey = params['ConnectorKey']
          @Name = params['Name']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @Source = params['Source']
          @EnterpriseId = params['EnterpriseId']
          @Type = params['Type']
          @ServiceUrl = params['ServiceUrl']
          @AuthModes = params['AuthModes']
          @LatestVersionNo = params['LatestVersionNo']
          @Status = params['Status']
          @CreatorId = params['CreatorId']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @VpcConfigId = params['VpcConfigId']
          @DisplayName = params['DisplayName']
        end
      end

      # 连接器引用入参
      class ConnectorRefInput < TencentCloud::Common::AbstractModel
        # @param ConnectorId: connector 主表 ID（雪花 ID 数字串）
        # @type ConnectorId: String

        attr_accessor :ConnectorId

        def initialize(connectorid=nil)
          @ConnectorId = connectorid
        end

        def deserialize(params)
          @ConnectorId = params['ConnectorId']
        end
      end

      # CreateAgentMemoryEdit请求参数结构体
      class CreateAgentMemoryEditRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离</p>
        # @type VersionId: String
        # @param Scope: <p>记忆作用域：AGENT（该版本的共享记忆，仅创建人与管理员）/ USER（调用者本人的个人记忆）</p>
        # @type Scope: String
        # @param Instruction: <p>自然语言指令。去除首尾空白后不能为空，且不超过 2000 个 Unicode 字符（按码点计）</p>
        # @type Instruction: String
        # @param ClientToken: <p>防重复点击令牌，最长 64 个字符。同一 Space 同一令牌只生成一条修改，之后返回首次的结果。可空</p>
        # @type ClientToken: String

        attr_accessor :AgentId, :VersionId, :Scope, :Instruction, :ClientToken

        def initialize(agentid=nil, versionid=nil, scope=nil, instruction=nil, clienttoken=nil)
          @AgentId = agentid
          @VersionId = versionid
          @Scope = scope
          @Instruction = instruction
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @Scope = params['Scope']
          @Instruction = params['Instruction']
          @ClientToken = params['ClientToken']
        end
      end

      # CreateAgentMemoryEdit返回参数结构体
      class CreateAgentMemoryEditResponse < TencentCloud::Common::AbstractModel
        # @param Scope: <p>回显</p>
        # @type Scope: String
        # @param Status: <p>受理状态：通常 QUEUED；Scope=USER 且本人尚无记忆时为 NO_CHANGE；提交平台失败为 FAILED</p>
        # @type Status: String
        # @param FailureReason: <p>Status=FAILED 时的失败原因</p>
        # @type FailureReason: String
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # @type CreatedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Scope, :Status, :FailureReason, :CreatedTime, :RequestId

        def initialize(scope=nil, status=nil, failurereason=nil, createdtime=nil, requestid=nil)
          @Scope = scope
          @Status = status
          @FailureReason = failurereason
          @CreatedTime = createdtime
          @RequestId = requestid
        end

        def deserialize(params)
          @Scope = params['Scope']
          @Status = params['Status']
          @FailureReason = params['FailureReason']
          @CreatedTime = params['CreatedTime']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentMemoryEvolutionReview请求参数结构体
      class CreateAgentMemoryEvolutionReviewRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param VersionId: Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离
        # @type VersionId: String
        # @param EvolutionId: 进化记录 ID（DescribeAgentMemoryEvolutionList / DescribeMemoryEvolutionReviewList 返回）
        # @type EvolutionId: String
        # @param Decision: 审批决定：APPROVE（发布所有未驳回的变更）/ REJECT（整轮驳回）
        # @type Decision: String
        # @param Reason: 审批理由，最长 512 个字符，可空
        # @type Reason: String
        # @param ClientToken: 防重复点击令牌，最长 64 个字符。同一轮同一令牌只产生一次审批，之后返回首次的结果（可能已是终态）。可空
        # @type ClientToken: String

        attr_accessor :AgentId, :VersionId, :EvolutionId, :Decision, :Reason, :ClientToken

        def initialize(agentid=nil, versionid=nil, evolutionid=nil, decision=nil, reason=nil, clienttoken=nil)
          @AgentId = agentid
          @VersionId = versionid
          @EvolutionId = evolutionid
          @Decision = decision
          @Reason = reason
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @EvolutionId = params['EvolutionId']
          @Decision = params['Decision']
          @Reason = params['Reason']
          @ClientToken = params['ClientToken']
        end
      end

      # CreateAgentMemoryEvolutionReview返回参数结构体
      class CreateAgentMemoryEvolutionReviewResponse < TencentCloud::Common::AbstractModel
        # @param EvolutionId: 进化记录 ID
        # @type EvolutionId: String
        # @param ReviewId: 审批 ID
        # @type ReviewId: String
        # @param Status: 审批状态：受理时恒为 SUBMITTING（整轮驳回也一样，后台首次跟踪后变为 REJECTED）；命中 ClientToken 时是首次审批当前的状态，可能已是终态
        # @type Status: String
        # @param AcceptedChangeCount: 发布的变更数，取自 kinfra 审批响应；响应没拿到时用最近一次拉全后的计数
        # @type AcceptedChangeCount: Integer
        # @param RejectedChangeCount: 未发布（被单条驳回）的变更数
        # @type RejectedChangeCount: Integer
        # @param Reviewer: 审批人
        # @type Reviewer: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemberRef`
        # @param CreatedTime: 审批时间（RFC3339，UTC）
        # @type CreatedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EvolutionId, :ReviewId, :Status, :AcceptedChangeCount, :RejectedChangeCount, :Reviewer, :CreatedTime, :RequestId

        def initialize(evolutionid=nil, reviewid=nil, status=nil, acceptedchangecount=nil, rejectedchangecount=nil, reviewer=nil, createdtime=nil, requestid=nil)
          @EvolutionId = evolutionid
          @ReviewId = reviewid
          @Status = status
          @AcceptedChangeCount = acceptedchangecount
          @RejectedChangeCount = rejectedchangecount
          @Reviewer = reviewer
          @CreatedTime = createdtime
          @RequestId = requestid
        end

        def deserialize(params)
          @EvolutionId = params['EvolutionId']
          @ReviewId = params['ReviewId']
          @Status = params['Status']
          @AcceptedChangeCount = params['AcceptedChangeCount']
          @RejectedChangeCount = params['RejectedChangeCount']
          unless params['Reviewer'].nil?
            @Reviewer = MemberRef.new
            @Reviewer.deserialize(params['Reviewer'])
          end
          @CreatedTime = params['CreatedTime']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentMemoryImport请求参数结构体
      class CreateAgentMemoryImportRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离</p>
        # @type VersionId: String
        # @param Scope: <p>记忆作用域：AGENT / USER</p>
        # @type Scope: String
        # @param Content: <p>纯文本或 Markdown，最多 100000 个 Unicode 字符（按码点计），切分后最多 50 段。文件导入由前端读取 txt / md 内容后放入此字段</p>
        # @type Content: String
        # @param ClientToken: <p>防重复点击令牌，最长 64 个字符。相同令牌返回首次导入的结果。可空</p>
        # @type ClientToken: String

        attr_accessor :AgentId, :VersionId, :Scope, :Content, :ClientToken

        def initialize(agentid=nil, versionid=nil, scope=nil, content=nil, clienttoken=nil)
          @AgentId = agentid
          @VersionId = versionid
          @Scope = scope
          @Content = content
          @ClientToken = clienttoken
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @Scope = params['Scope']
          @Content = params['Content']
          @ClientToken = params['ClientToken']
        end
      end

      # CreateAgentMemoryImport返回参数结构体
      class CreateAgentMemoryImportResponse < TencentCloud::Common::AbstractModel
        # @param ImportId: <p>导入 ID</p>
        # @type ImportId: String
        # @param Scope: <p>回显</p>
        # @type Scope: String
        # @param Status: <p>受理状态：全部段已提交为 RUNNING；只提交了一部分为 PARTIAL_FAILED；一段都没提交上为 FAILED</p>
        # @type Status: String
        # @param SegmentCount: <p>切分后的总段数</p>
        # @type SegmentCount: Integer
        # @param SubmittedCount: <p>已提交给平台的段数</p>
        # @type SubmittedCount: Integer
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # @type CreatedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ImportId, :Scope, :Status, :SegmentCount, :SubmittedCount, :CreatedTime, :RequestId

        def initialize(importid=nil, scope=nil, status=nil, segmentcount=nil, submittedcount=nil, createdtime=nil, requestid=nil)
          @ImportId = importid
          @Scope = scope
          @Status = status
          @SegmentCount = segmentcount
          @SubmittedCount = submittedcount
          @CreatedTime = createdtime
          @RequestId = requestid
        end

        def deserialize(params)
          @ImportId = params['ImportId']
          @Scope = params['Scope']
          @Status = params['Status']
          @SegmentCount = params['SegmentCount']
          @SubmittedCount = params['SubmittedCount']
          @CreatedTime = params['CreatedTime']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgent请求参数结构体
      class CreateAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentName: <p>Agent 名称</p>
        # @type AgentName: String
        # @param Description: <p>Agent 描述</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL</p>
        # @type AvatarUrl: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Manifest: <p>Manifest v2.0 原文（JSON 字符串），作为 default 版本初始内容。ConnectorSet 非空时 Manifest 不可为空，否则返回 InvalidParameter</p>
        # @type Manifest: String
        # @param ConnectorSet: <p>该 Agent 最终绑定的连接器集合（全量覆盖语义）：缺省 = 不绑定连接器；非空 = 物化为 manifest v2 mcp_servers 网关条目。ConnectorSet 非空时 Manifest 不可为空，否则返回 InvalidParameter</p>
        # @type ConnectorSet: Array
        # @param AccountId: <p>绑定的 OneID 企业账号 ID。非空时必须是当前主账号已在企业授权表（t_managed_agent_enterprise_authorization）中授权的租户，否则返回 UnauthorizedOperation.AccountNotAuthorized。绑定后不可修改。TrimSpace 后长度 1~64 字符</p>
        # @type AccountId: String
        # @param MemoryEnabled: <p>记忆开关</p>
        # @type MemoryEnabled: Boolean
        # @param CapabilityIntro: <p>能力介绍（Agent 级属性，不跟版本）。结构为有序块数组 {Blocks:[...]}；缺省 / null / Blocks 为空数组 = 未配置，读侧回退 Description。最多 8 块、图片块 ≤6、视频块 ≤1、序列化后 ≤32 KB；图片/视频地址必须是 DescribeUploadCredential（Kind=PUBLIC）返回的 PublicUrl 前缀下的 http(s) 地址，否则返回 InvalidParameter.CapabilityIntro</p>
        # @type CapabilityIntro: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.CapabilityIntro`

        attr_accessor :AgentName, :Description, :AvatarUrl, :Model, :Manifest, :ConnectorSet, :AccountId, :MemoryEnabled, :CapabilityIntro

        def initialize(agentname=nil, description=nil, avatarurl=nil, model=nil, manifest=nil, connectorset=nil, accountid=nil, memoryenabled=nil, capabilityintro=nil)
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @Model = model
          @Manifest = manifest
          @ConnectorSet = connectorset
          @AccountId = accountid
          @MemoryEnabled = memoryenabled
          @CapabilityIntro = capabilityintro
        end

        def deserialize(params)
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @Model = params['Model']
          @Manifest = params['Manifest']
          unless params['ConnectorSet'].nil?
            @ConnectorSet = []
            params['ConnectorSet'].each do |i|
              connectorrefinput_tmp = ConnectorRefInput.new
              connectorrefinput_tmp.deserialize(i)
              @ConnectorSet << connectorrefinput_tmp
            end
          end
          @AccountId = params['AccountId']
          @MemoryEnabled = params['MemoryEnabled']
          unless params['CapabilityIntro'].nil?
            @CapabilityIntro = CapabilityIntro.new
            @CapabilityIntro.deserialize(params['CapabilityIntro'])
          end
        end
      end

      # CreateAgent返回参数结构体
      class CreateAgentResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param AgentName: <p>Agent 名称</p>
        # @type AgentName: String
        # @param Description: <p>Agent 描述</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL</p>
        # @type AvatarUrl: String
        # @param IsDebug: <p>是否调试 Agent</p>
        # @type IsDebug: Boolean
        # @param CreatedTime: <p>创建时间（RFC3339）</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间（RFC3339）</p>
        # @type ModifiedTime: String
        # @param RoutingSet: <p>流量路由配置（VersionId 恒为字符串，防 JS 精度丢失）</p>
        # @type RoutingSet: Array
        # @param A2AConfig: <p>A2A 对外互通配置与注册态（只读回显；原四个平铺字段收进结构）</p>
        # @type A2AConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.A2AConfig`
        # @param AccountId: <p>绑定的 OneID 企业账号 ID。允许为空：未绑定的存量与新建 Agent 该字段缺省，绑定后回显绑定值</p>
        # @type AccountId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :IsDebug, :CreatedTime, :ModifiedTime, :RoutingSet, :A2AConfig, :AccountId, :RequestId

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, isdebug=nil, createdtime=nil, modifiedtime=nil, routingset=nil, a2aconfig=nil, accountid=nil, requestid=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @IsDebug = isdebug
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @RoutingSet = routingset
          @A2AConfig = a2aconfig
          @AccountId = accountid
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @IsDebug = params['IsDebug']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
          @AccountId = params['AccountId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentSession请求参数结构体
      class CreateAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>指定版本 ID（可选）。非空且合法时固定使用该版本，跳过 routing_config 权重挑选；指定版本需归属同一 Agent 且未被废弃</p>
        # @type VersionId: String
        # @param MetricEntry: <p>会话创建来源，仅用于监控统计，不参与鉴权。</p><p>page 表示页面端，adk 表示 ADK/API；不传或无法识别时统计为 unknown。</p>
        # @type MetricEntry: String
        # @param SessionConfig: 会话级临时配置（可选），六类：Skills / Experts / Mcp / SystemPrompt / Model / Envs；只叠加到当前会话，不改 Agent 发布版本、不影响其他会话。
        # @type SessionConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfig`

        attr_accessor :AgentId, :VersionId, :MetricEntry, :SessionConfig

        def initialize(agentid=nil, versionid=nil, metricentry=nil, sessionconfig=nil)
          @AgentId = agentid
          @VersionId = versionid
          @MetricEntry = metricentry
          @SessionConfig = sessionconfig
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @MetricEntry = params['MetricEntry']
          unless params['SessionConfig'].nil?
            @SessionConfig = SessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
        end
      end

      # CreateAgentSession返回参数结构体
      class CreateAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话 ID</p>
        # @type SessionId: String
        # @param EndpointSet: <p>可用的聊天接入点列表（当前仅含一个 PUBLIC 公网接入点；空数组 = 无可用接入点）</p>
        # @type EndpointSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :EndpointSet, :RequestId

        def initialize(sessionid=nil, endpointset=nil, requestid=nil)
          @SessionId = sessionid
          @EndpointSet = endpointset
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          unless params['EndpointSet'].nil?
            @EndpointSet = []
            params['EndpointSet'].each do |i|
              chatendpoint_tmp = ChatEndpoint.new
              chatendpoint_tmp.deserialize(i)
              @EndpointSet << chatendpoint_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentVersionFromSource请求参数结构体
      class CreateAgentVersionFromSourceRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param SourceVersionId: <p>源版本 ID，同 Agent 下未 DISABLED 的任意版本</p>
        # @type SourceVersionId: String
        # @param Model: <p>可选，覆盖源版本的 Model</p>
        # @type Model: String
        # @param Description: <p>可选，覆盖源版本的 Description</p>
        # @type Description: String
        # @param Manifest: <p>可选，完整 v2.0 manifest JSON 字符串；传入则整体覆盖源版本 manifest</p>
        # @type Manifest: String
        # @param SandboxTemplateId: <p>沙箱模板 ID。可选，patch 语义：null 沿用源版本绑定的模板；空串解绑（恢复系统默认模板）；非空时模板须属于当前企业且可用（未删除、状态正常）。</p>
        # @type SandboxTemplateId: String

        attr_accessor :AgentId, :SourceVersionId, :Model, :Description, :Manifest, :SandboxTemplateId

        def initialize(agentid=nil, sourceversionid=nil, model=nil, description=nil, manifest=nil, sandboxtemplateid=nil)
          @AgentId = agentid
          @SourceVersionId = sourceversionid
          @Model = model
          @Description = description
          @Manifest = manifest
          @SandboxTemplateId = sandboxtemplateid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @SourceVersionId = params['SourceVersionId']
          @Model = params['Model']
          @Description = params['Description']
          @Manifest = params['Manifest']
          @SandboxTemplateId = params['SandboxTemplateId']
        end
      end

      # CreateAgentVersionFromSource返回参数结构体
      class CreateAgentVersionFromSourceResponse < TencentCloud::Common::AbstractModel
        # @param VersionId: <p>版本 ID</p>
        # @type VersionId: String
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param VersionType: <p>版本类型：DEFAULT / TEST / PROD</p>
        # @type VersionType: String
        # @param Description: <p>版本变更说明</p>
        # @type Description: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Manifest: <p>Manifest v2.0 精简 manifest 原文（JSON 字符串）</p>
        # @type Manifest: String
        # @param Status: <p>版本状态：DRAFT / ENABLED / DISABLED</p>
        # @type Status: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间</p>
        # @type ModifiedTime: String
        # @param SandboxTemplateId: <p>绑定的沙箱模板 ID；未绑定时为空，创建会话沙箱使用系统默认模板。</p>
        # @type SandboxTemplateId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionId, :AgentId, :VersionName, :VersionType, :Description, :Model, :Manifest, :Status, :CreatedTime, :ModifiedTime, :SandboxTemplateId, :RequestId

        def initialize(versionid=nil, agentid=nil, versionname=nil, versiontype=nil, description=nil, model=nil, manifest=nil, status=nil, createdtime=nil, modifiedtime=nil, sandboxtemplateid=nil, requestid=nil)
          @VersionId = versionid
          @AgentId = agentid
          @VersionName = versionname
          @VersionType = versiontype
          @Description = description
          @Model = model
          @Manifest = manifest
          @Status = status
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @SandboxTemplateId = sandboxtemplateid
          @RequestId = requestid
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @AgentId = params['AgentId']
          @VersionName = params['VersionName']
          @VersionType = params['VersionType']
          @Description = params['Description']
          @Model = params['Model']
          @Manifest = params['Manifest']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @SandboxTemplateId = params['SandboxTemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAgentVersion请求参数结构体
      class CreateAgentVersionRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param Manifest: <p>Manifest v2.0 精简 manifest 原文（JSON 对象序列化后的字符串）</p>
        # @type Manifest: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Description: <p>版本变更说明</p>
        # @type Description: String
        # @param SandboxTemplateId: <p>沙箱模板 ID。可选；传入时模板须属于当前企业且可用（未删除、状态正常），绑定到新建的 test/prod 版本。</p>
        # @type SandboxTemplateId: String

        attr_accessor :AgentId, :Manifest, :Model, :Description, :SandboxTemplateId

        def initialize(agentid=nil, manifest=nil, model=nil, description=nil, sandboxtemplateid=nil)
          @AgentId = agentid
          @Manifest = manifest
          @Model = model
          @Description = description
          @SandboxTemplateId = sandboxtemplateid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @Manifest = params['Manifest']
          @Model = params['Model']
          @Description = params['Description']
          @SandboxTemplateId = params['SandboxTemplateId']
        end
      end

      # CreateAgentVersion返回参数结构体
      class CreateAgentVersionResponse < TencentCloud::Common::AbstractModel
        # @param VersionId: <p>版本 ID</p>
        # @type VersionId: String
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param VersionType: <p>版本类型：DEFAULT / TEST / PROD</p>
        # @type VersionType: String
        # @param Description: <p>版本变更说明</p>
        # @type Description: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Manifest: <p>Manifest v2.0 精简 manifest 原文（JSON 字符串）</p>
        # @type Manifest: String
        # @param Status: <p>版本状态：DRAFT / ENABLED / DISABLED</p>
        # @type Status: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间</p>
        # @type ModifiedTime: String
        # @param SandboxTemplateId: <p>绑定的沙箱模板 ID；未绑定时为空，创建会话沙箱使用系统默认模板。</p>
        # @type SandboxTemplateId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionId, :AgentId, :VersionName, :VersionType, :Description, :Model, :Manifest, :Status, :CreatedTime, :ModifiedTime, :SandboxTemplateId, :RequestId

        def initialize(versionid=nil, agentid=nil, versionname=nil, versiontype=nil, description=nil, model=nil, manifest=nil, status=nil, createdtime=nil, modifiedtime=nil, sandboxtemplateid=nil, requestid=nil)
          @VersionId = versionid
          @AgentId = agentid
          @VersionName = versionname
          @VersionType = versiontype
          @Description = description
          @Model = model
          @Manifest = manifest
          @Status = status
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @SandboxTemplateId = sandboxtemplateid
          @RequestId = requestid
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @AgentId = params['AgentId']
          @VersionName = params['VersionName']
          @VersionType = params['VersionType']
          @Description = params['Description']
          @Model = params['Model']
          @Manifest = params['Manifest']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @SandboxTemplateId = params['SandboxTemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateScheduledTask请求参数结构体
      class CreateScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param AgentConfig: <p>任务关联的 Agent 配置</p>
        # @type AgentConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.AgentConfig`
        # @param CronExpr: <p>Cron 表达式</p>
        # @type CronExpr: String
        # @param Description: <p>任务描述</p>
        # @type Description: String
        # @param FrequencyType: <p>调度类型：CRON（按 Cron 周期执行，默认）或 ONCE（单次执行）</p>
        # @type FrequencyType: String
        # @param EffectiveStart: <p>生效日期开始时间（YYYY-MM-DD 格式），可选，不传时不限制开始时间</p>
        # @type EffectiveStart: String
        # @param EffectiveEnd: <p>生效日期结束时间（YYYY-MM-DD 格式），可选，不传时不限制结束时间</p>
        # @type EffectiveEnd: String
        # @param DeliveryTargetSet: <p>投递目标集合（BOT_CHANNEL / WEBHOOK 可并存）</p>
        # @type DeliveryTargetSet: Array

        attr_accessor :TaskName, :AgentConfig, :CronExpr, :Description, :FrequencyType, :EffectiveStart, :EffectiveEnd, :DeliveryTargetSet

        def initialize(taskname=nil, agentconfig=nil, cronexpr=nil, description=nil, frequencytype=nil, effectivestart=nil, effectiveend=nil, deliverytargetset=nil)
          @TaskName = taskname
          @AgentConfig = agentconfig
          @CronExpr = cronexpr
          @Description = description
          @FrequencyType = frequencytype
          @EffectiveStart = effectivestart
          @EffectiveEnd = effectiveend
          @DeliveryTargetSet = deliverytargetset
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          unless params['AgentConfig'].nil?
            @AgentConfig = AgentConfig.new
            @AgentConfig.deserialize(params['AgentConfig'])
          end
          @CronExpr = params['CronExpr']
          @Description = params['Description']
          @FrequencyType = params['FrequencyType']
          @EffectiveStart = params['EffectiveStart']
          @EffectiveEnd = params['EffectiveEnd']
          unless params['DeliveryTargetSet'].nil?
            @DeliveryTargetSet = []
            params['DeliveryTargetSet'].each do |i|
              deliverytarget_tmp = DeliveryTarget.new
              deliverytarget_tmp.deserialize(i)
              @DeliveryTargetSet << deliverytarget_tmp
            end
          end
        end
      end

      # CreateScheduledTask返回参数结构体
      class CreateScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param TaskKey: <p>任务唯一标识</p>
        # @type TaskKey: String
        # @param Status: <p>任务状态：ACTIVE（启用）/ PAUSED（暂停）/ DISABLED（停用）</p>
        # @type Status: String
        # @param NextRunTime: <p>下次执行时间</p>
        # @type NextRunTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :TaskKey, :Status, :NextRunTime, :RequestId

        def initialize(taskid=nil, taskkey=nil, status=nil, nextruntime=nil, requestid=nil)
          @TaskId = taskid
          @TaskKey = taskkey
          @Status = status
          @NextRunTime = nextruntime
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskKey = params['TaskKey']
          @Status = params['Status']
          @NextRunTime = params['NextRunTime']
          @RequestId = params['RequestId']
        end
      end

      # DeleteAgent请求参数结构体
      class DeleteAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String

        attr_accessor :AgentId

        def initialize(agentid=nil)
          @AgentId = agentid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
        end
      end

      # DeleteAgent返回参数结构体
      class DeleteAgentResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteScheduledTask请求参数结构体
      class DeleteScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteScheduledTask返回参数结构体
      class DeleteScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # DeleteSessionArtifactList请求参数结构体
      class DeleteSessionArtifactListRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param ArtifactIds: <p>需要删除的物料ID集合</p>
        # @type ArtifactIds: Array

        attr_accessor :SessionId, :ArtifactIds

        def initialize(sessionid=nil, artifactids=nil)
          @SessionId = sessionid
          @ArtifactIds = artifactids
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @ArtifactIds = params['ArtifactIds']
        end
      end

      # DeleteSessionArtifactList返回参数结构体
      class DeleteSessionArtifactListResponse < TencentCloud::Common::AbstractModel
        # @param DeletedCount: <p>删除的物料数量</p>
        # @type DeletedCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DeletedCount, :RequestId

        def initialize(deletedcount=nil, requestid=nil)
          @DeletedCount = deletedcount
          @RequestId = requestid
        end

        def deserialize(params)
          @DeletedCount = params['DeletedCount']
          @RequestId = params['RequestId']
        end
      end

      # 投递目标
      class DeliveryTarget < TencentCloud::Common::AbstractModel
        # @param Type: <p>投递类型：BOT_CHANNEL（IM 渠道投递）或 WEBHOOK（自定义回调）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Enabled: <p>是否启用此投递目标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param Options: <p>投递配置，按 Type 不同</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Options: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.TargetOptions`

        attr_accessor :Type, :Enabled, :Options

        def initialize(type=nil, enabled=nil, options=nil)
          @Type = type
          @Enabled = enabled
          @Options = options
        end

        def deserialize(params)
          @Type = params['Type']
          @Enabled = params['Enabled']
          unless params['Options'].nil?
            @Options = TargetOptions.new
            @Options.deserialize(params['Options'])
          end
        end
      end

      # DescribeAgentList请求参数结构体
      class DescribeAgentListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，从 0 开始
        # @type Offset: Integer
        # @param Limit: 返回数量，缺省为 20，最大 100
        # @type Limit: Integer
        # @param Filters: 过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系。新增可取的 Name=MemoryEnabled：取值 true / false（不区分大小写，也接受 1 / 0），缺省不过滤；无法识别的值返回 InvalidParameterValue.InvalidMemoryEnabled，不会静默当作不过滤；false 包含功能上线前创建的存量 Agent
        # @type Filters: Array
        # @param SortBy: 排序字段
        # @type SortBy: String
        # @param SortDirection: 排序方向：ASC / DESC
        # @type SortDirection: String

        attr_accessor :Offset, :Limit, :Filters, :SortBy, :SortDirection

        def initialize(offset=nil, limit=nil, filters=nil, sortby=nil, sortdirection=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @SortBy = sortby
          @SortDirection = sortdirection
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @SortBy = params['SortBy']
          @SortDirection = params['SortDirection']
        end
      end

      # DescribeAgentList返回参数结构体
      class DescribeAgentListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的 Agent 总数
        # @type TotalCount: Integer
        # @param AgentSet: Agent 列表（分页后）；元素含 A2A / 公网 API 访问开关与地址、创建人 UIN、绑定的企业账号 ID
        # @type AgentSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AgentSet, :RequestId

        def initialize(totalcount=nil, agentset=nil, requestid=nil)
          @TotalCount = totalcount
          @AgentSet = agentset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AgentSet'].nil?
            @AgentSet = []
            params['AgentSet'].each do |i|
              agentitem_tmp = AgentItem.new
              agentitem_tmp.deserialize(i)
              @AgentSet << agentitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentMemoryEvolutionList请求参数结构体
      class DescribeAgentMemoryEvolutionListRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param VersionId: Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离
        # @type VersionId: String
        # @param Status: 按整体状态过滤：GENERATING / PENDING_REVIEW / SUBMITTING / SUCCEEDED / REJECTED / FAILED / EXPIRED；不传不过滤
        # @type Status: String
        # @param Offset: 偏移量，从 0 开始，缺省 0
        # @type Offset: Integer
        # @param Limit: 返回数量，缺省 20，最大 100
        # @type Limit: Integer

        attr_accessor :AgentId, :VersionId, :Status, :Offset, :Limit

        def initialize(agentid=nil, versionid=nil, status=nil, offset=nil, limit=nil)
          @AgentId = agentid
          @VersionId = versionid
          @Status = status
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @Status = params['Status']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAgentMemoryEvolutionList返回参数结构体
      class DescribeAgentMemoryEvolutionListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 满足过滤条件的进化记录总数
        # @type TotalCount: Integer
        # @param EvolutionSet: 进化记录列表（分页后），最近创建的在前；空为 []
        # @type EvolutionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :EvolutionSet, :RequestId

        def initialize(totalcount=nil, evolutionset=nil, requestid=nil)
          @TotalCount = totalcount
          @EvolutionSet = evolutionset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['EvolutionSet'].nil?
            @EvolutionSet = []
            params['EvolutionSet'].each do |i|
              memoryevolution_tmp = MemoryEvolution.new
              memoryevolution_tmp.deserialize(i)
              @EvolutionSet << memoryevolution_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentMemoryEvolution请求参数结构体
      class DescribeAgentMemoryEvolutionRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离</p>
        # @type VersionId: String
        # @param EvolutionId: <p>进化记录 ID（DescribeAgentMemoryEvolutionList / DescribeMemoryEvolutionReviewList 返回）</p>
        # @type EvolutionId: String
        # @param Offset: <p>偏移量，从 0 开始，缺省 0</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，缺省 20，最大 100</p>
        # @type Limit: Integer

        attr_accessor :AgentId, :VersionId, :EvolutionId, :Offset, :Limit

        def initialize(agentid=nil, versionid=nil, evolutionid=nil, offset=nil, limit=nil)
          @AgentId = agentid
          @VersionId = versionid
          @EvolutionId = evolutionid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @EvolutionId = params['EvolutionId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAgentMemoryEvolution返回参数结构体
      class DescribeAgentMemoryEvolutionResponse < TencentCloud::Common::AbstractModel
        # @param EvolutionId: <p>进化记录 ID</p>
        # @type EvolutionId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param Status: <p>整体状态，取值同 MemoryEvolution.Status</p>
        # @type Status: String
        # @param ReviewStatus: <p>审核状态，取值同 MemoryEvolution.ReviewStatus；不适用时不返回</p>
        # @type ReviewStatus: String
        # @param EffectStatus: <p>生效状态，取值同 MemoryEvolution.EffectStatus；不适用时不返回</p>
        # @type EffectStatus: String
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # @type CreatedTime: String
        # @param ExpiredTime: <p>到期时间（RFC3339，UTC），估算值：创建时间 + 72 小时</p>
        # @type ExpiredTime: String
        # @param UnconfirmedConflictGroupCount: <p>还没选边的冲突组数（被单条驳回的变更不计）</p>
        # @type UnconfirmedConflictGroupCount: Integer
        # @param RejectedChangeCount: <p>被单条驳回的变更数</p>
        # @type RejectedChangeCount: Integer
        # @param TotalCount: <p>变更总数</p>
        # @type TotalCount: Integer
        # @param ChangeSet: <p>变更列表（分页后）；有冲突组的变更排在最前</p>
        # @type ChangeSet: Array
        # @param ChangesUnavailable: <p>为 true 表示变更暂时读取失败（只会出现在已结束的记录上），不能当作“这一轮没有变更”</p>
        # @type ChangesUnavailable: Boolean
        # @param ReviewHistorySet: <p>审批历史，最近的在前；空为 []</p>
        # @type ReviewHistorySet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EvolutionId, :VersionName, :Status, :ReviewStatus, :EffectStatus, :CreatedTime, :ExpiredTime, :UnconfirmedConflictGroupCount, :RejectedChangeCount, :TotalCount, :ChangeSet, :ChangesUnavailable, :ReviewHistorySet, :RequestId

        def initialize(evolutionid=nil, versionname=nil, status=nil, reviewstatus=nil, effectstatus=nil, createdtime=nil, expiredtime=nil, unconfirmedconflictgroupcount=nil, rejectedchangecount=nil, totalcount=nil, changeset=nil, changesunavailable=nil, reviewhistoryset=nil, requestid=nil)
          @EvolutionId = evolutionid
          @VersionName = versionname
          @Status = status
          @ReviewStatus = reviewstatus
          @EffectStatus = effectstatus
          @CreatedTime = createdtime
          @ExpiredTime = expiredtime
          @UnconfirmedConflictGroupCount = unconfirmedconflictgroupcount
          @RejectedChangeCount = rejectedchangecount
          @TotalCount = totalcount
          @ChangeSet = changeset
          @ChangesUnavailable = changesunavailable
          @ReviewHistorySet = reviewhistoryset
          @RequestId = requestid
        end

        def deserialize(params)
          @EvolutionId = params['EvolutionId']
          @VersionName = params['VersionName']
          @Status = params['Status']
          @ReviewStatus = params['ReviewStatus']
          @EffectStatus = params['EffectStatus']
          @CreatedTime = params['CreatedTime']
          @ExpiredTime = params['ExpiredTime']
          @UnconfirmedConflictGroupCount = params['UnconfirmedConflictGroupCount']
          @RejectedChangeCount = params['RejectedChangeCount']
          @TotalCount = params['TotalCount']
          unless params['ChangeSet'].nil?
            @ChangeSet = []
            params['ChangeSet'].each do |i|
              memoryevolutionchange_tmp = MemoryEvolutionChange.new
              memoryevolutionchange_tmp.deserialize(i)
              @ChangeSet << memoryevolutionchange_tmp
            end
          end
          @ChangesUnavailable = params['ChangesUnavailable']
          unless params['ReviewHistorySet'].nil?
            @ReviewHistorySet = []
            params['ReviewHistorySet'].each do |i|
              memoryevolutionreview_tmp = MemoryEvolutionReview.new
              memoryevolutionreview_tmp.deserialize(i)
              @ReviewHistorySet << memoryevolutionreview_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentMemorySummary请求参数结构体
      class DescribeAgentMemorySummaryRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param VersionId: Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离
        # @type VersionId: String

        attr_accessor :AgentId, :VersionId

        def initialize(agentid=nil, versionid=nil)
          @AgentId = agentid
          @VersionId = versionid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
        end
      end

      # DescribeAgentMemorySummary返回参数结构体
      class DescribeAgentMemorySummaryResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: 回显
        # @type AgentId: String
        # @param VersionId: 回显
        # @type VersionId: String
        # @param MemoryEnabled: Agent 当前的记忆开关。关闭时已有概览照常返回
        # @type MemoryEnabled: Boolean
        # @param AgentMemory: 该版本的共享记忆（Agent 级）。仅创建人与管理员可见
        # @type AgentMemory: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemoryScopeSummary`
        # @param UserMemory: 调用者本人的个人记忆，Visible 恒为 true
        # @type UserMemory: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemoryScopeSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :VersionId, :MemoryEnabled, :AgentMemory, :UserMemory, :RequestId

        def initialize(agentid=nil, versionid=nil, memoryenabled=nil, agentmemory=nil, usermemory=nil, requestid=nil)
          @AgentId = agentid
          @VersionId = versionid
          @MemoryEnabled = memoryenabled
          @AgentMemory = agentmemory
          @UserMemory = usermemory
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @MemoryEnabled = params['MemoryEnabled']
          unless params['AgentMemory'].nil?
            @AgentMemory = MemoryScopeSummary.new
            @AgentMemory.deserialize(params['AgentMemory'])
          end
          unless params['UserMemory'].nil?
            @UserMemory = MemoryScopeSummary.new
            @UserMemory.deserialize(params['UserMemory'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgent请求参数结构体
      class DescribeAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String

        attr_accessor :AgentId

        def initialize(agentid=nil)
          @AgentId = agentid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
        end
      end

      # DescribeAgent返回参数结构体
      class DescribeAgentResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param AgentName: Agent 名称
        # @type AgentName: String
        # @param Description: Agent 描述
        # @type Description: String
        # @param AvatarUrl: 头像 URL
        # @type AvatarUrl: String
        # @param IsDebug: 是否调试 Agent
        # @type IsDebug: Boolean
        # @param CreatedTime: 创建时间（RFC3339）
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间（RFC3339）
        # @type ModifiedTime: String
        # @param ActiveSessionCount: 当前活跃 session 数（ACTIVE/CREATING/MIGRATING，未软删）；仅 DescribeAgent 读路径填充，写路径回显不下发
        # @type ActiveSessionCount: Integer
        # @param RoutingSet: 流量路由配置（VersionId 恒为字符串，防 JS 精度丢失）
        # @type RoutingSet: Array
        # @param A2AConfig: A2A 对外互通配置与注册态（只读回显；原四个平铺字段收进结构）
        # @type A2AConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.A2AConfig`
        # @param AccountId: 绑定的 OneID 企业账号 ID。允许为空：未绑定的存量与新建 Agent 该字段缺省，绑定后回显绑定值
        # @type AccountId: String
        # @param CreatorUin: 创建人 UIN（建号时落库的 SubAccountUin；主账号自建时为主账号 Uin）。未记录时缺省
        # @type CreatorUin: String
        # @param MemoryEnabled: 记忆开关。读路径恒下发（含 false）；字段缺失 = 状态未知，不得当作关闭。仅 DescribeAgent 读路径填充，CreateAgent / ModifyAgent 回显不下发
        # @type MemoryEnabled: Boolean
        # @param MemoryEvolutionEnabled: Agent 进化开关，口径同 MemoryEnabled。当前只存标志，不产生外部副作用
        # @type MemoryEvolutionEnabled: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :IsDebug, :CreatedTime, :ModifiedTime, :ActiveSessionCount, :RoutingSet, :A2AConfig, :AccountId, :CreatorUin, :MemoryEnabled, :MemoryEvolutionEnabled, :RequestId

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, isdebug=nil, createdtime=nil, modifiedtime=nil, activesessioncount=nil, routingset=nil, a2aconfig=nil, accountid=nil, creatoruin=nil, memoryenabled=nil, memoryevolutionenabled=nil, requestid=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @IsDebug = isdebug
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @ActiveSessionCount = activesessioncount
          @RoutingSet = routingset
          @A2AConfig = a2aconfig
          @AccountId = accountid
          @CreatorUin = creatoruin
          @MemoryEnabled = memoryenabled
          @MemoryEvolutionEnabled = memoryevolutionenabled
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @IsDebug = params['IsDebug']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @ActiveSessionCount = params['ActiveSessionCount']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
          @AccountId = params['AccountId']
          @CreatorUin = params['CreatorUin']
          @MemoryEnabled = params['MemoryEnabled']
          @MemoryEvolutionEnabled = params['MemoryEvolutionEnabled']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentSessionList请求参数结构体
      class DescribeAgentSessionListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，从 0 开始
        # @type Offset: Integer
        # @param Limit: 返回数量，缺省为 20，最大 100
        # @type Limit: Integer
        # @param SortBy: 排序字段
        # @type SortBy: String
        # @param SortDirection: 排序方向：ASC / DESC
        # @type SortDirection: String
        # @param Filters: 过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :SortBy, :SortDirection, :Filters

        def initialize(offset=nil, limit=nil, sortby=nil, sortdirection=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @SortBy = sortby
          @SortDirection = sortdirection
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @SortBy = params['SortBy']
          @SortDirection = params['SortDirection']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeAgentSessionList返回参数结构体
      class DescribeAgentSessionListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param SessionSet: 会话列表
        # @type SessionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SessionSet, :RequestId

        def initialize(totalcount=nil, sessionset=nil, requestid=nil)
          @TotalCount = totalcount
          @SessionSet = sessionset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SessionSet'].nil?
            @SessionSet = []
            params['SessionSet'].each do |i|
              sessionitem_tmp = SessionItem.new
              sessionitem_tmp.deserialize(i)
              @SessionSet << sessionitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentSession请求参数结构体
      class DescribeAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # @type SessionId: String

        attr_accessor :SessionId

        def initialize(sessionid=nil)
          @SessionId = sessionid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
        end
      end

      # DescribeAgentSession返回参数结构体
      class DescribeAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param SessionName: 会话名称（AgentOS 侧生成的 AI 标题 / 用户改名）；缺失时为空，调用方可兜底展示 SessionId 后缀
        # @type SessionName: String
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param AgentName: Agent 名称
        # @type AgentName: String
        # @param VersionId: 版本 ID
        # @type VersionId: String
        # @param VersionName: 会话使用的版本名称（与 VersionId 区分：此为版本名，非 ID）
        # @type VersionName: String
        # @param Status: 版本状态：DRAFT / ENABLED / DISABLED
        # @type Status: String
        # @param Creator: 创建者 Uin
        # @type Creator: String
        # @param Source: 连接器来源：ENTERPRISE_AGENT / ASSISTANT
        # @type Source: String
        # @param EndpointSet: 可用的聊天接入点列表（详情独有）
        # @type EndpointSet: Array
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间（RFC3339）
        # @type ModifiedTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :SessionName, :AgentId, :AgentName, :VersionId, :VersionName, :Status, :Creator, :Source, :EndpointSet, :CreatedTime, :ModifiedTime, :RequestId

        def initialize(sessionid=nil, sessionname=nil, agentid=nil, agentname=nil, versionid=nil, versionname=nil, status=nil, creator=nil, source=nil, endpointset=nil, createdtime=nil, modifiedtime=nil, requestid=nil)
          @SessionId = sessionid
          @SessionName = sessionname
          @AgentId = agentid
          @AgentName = agentname
          @VersionId = versionid
          @VersionName = versionname
          @Status = status
          @Creator = creator
          @Source = source
          @EndpointSet = endpointset
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SessionName = params['SessionName']
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @VersionId = params['VersionId']
          @VersionName = params['VersionName']
          @Status = params['Status']
          @Creator = params['Creator']
          @Source = params['Source']
          unless params['EndpointSet'].nil?
            @EndpointSet = []
            params['EndpointSet'].each do |i|
              chatendpoint_tmp = ChatEndpoint.new
              chatendpoint_tmp.deserialize(i)
              @EndpointSet << chatendpoint_tmp
            end
          end
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentVersionList请求参数结构体
      class DescribeAgentVersionListRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param Offset: <p>偏移量，从 0 开始</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，缺省为 20，最大 100</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系</p>
        # @type Filters: Array

        attr_accessor :AgentId, :Offset, :Limit, :Filters

        def initialize(agentid=nil, offset=nil, limit=nil, filters=nil)
          @AgentId = agentid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeAgentVersionList返回参数结构体
      class DescribeAgentVersionListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param AgentVersionSet: <p>版本列表（原 VersionSet；集合名带实体前缀以区分 Skill 版本接口的同名字段）</p>
        # @type AgentVersionSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AgentVersionSet, :RequestId

        def initialize(totalcount=nil, agentversionset=nil, requestid=nil)
          @TotalCount = totalcount
          @AgentVersionSet = agentversionset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AgentVersionSet'].nil?
            @AgentVersionSet = []
            params['AgentVersionSet'].each do |i|
              agentversionitem_tmp = AgentVersionItem.new
              agentversionitem_tmp.deserialize(i)
              @AgentVersionSet << agentversionitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentVersion请求参数结构体
      class DescribeAgentVersionRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>版本 ID</p>
        # @type VersionId: String

        attr_accessor :AgentId, :VersionId

        def initialize(agentid=nil, versionid=nil)
          @AgentId = agentid
          @VersionId = versionid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
        end
      end

      # DescribeAgentVersion返回参数结构体
      class DescribeAgentVersionResponse < TencentCloud::Common::AbstractModel
        # @param VersionId: <p>版本 ID</p>
        # @type VersionId: String
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param VersionType: <p>版本类型：DEFAULT / TEST / PROD</p>
        # @type VersionType: String
        # @param Description: <p>版本变更说明</p>
        # @type Description: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Manifest: <p>Manifest v2.0 精简 manifest 原文（JSON 字符串）</p>
        # @type Manifest: String
        # @param Status: <p>版本状态：DRAFT / ENABLED / DISABLED</p>
        # @type Status: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间</p>
        # @type ModifiedTime: String
        # @param SandboxTemplateId: <p>绑定的沙箱模板 ID；未绑定时为空，创建会话沙箱使用系统默认模板。</p>
        # @type SandboxTemplateId: String
        # @param SessionCount: <p>该版本累计承接的会话总数（历史累计值，只增不减）</p>
        # @type SessionCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionId, :AgentId, :VersionName, :VersionType, :Description, :Model, :Manifest, :Status, :CreatedTime, :ModifiedTime, :SandboxTemplateId, :SessionCount, :RequestId

        def initialize(versionid=nil, agentid=nil, versionname=nil, versiontype=nil, description=nil, model=nil, manifest=nil, status=nil, createdtime=nil, modifiedtime=nil, sandboxtemplateid=nil, sessioncount=nil, requestid=nil)
          @VersionId = versionid
          @AgentId = agentid
          @VersionName = versionname
          @VersionType = versiontype
          @Description = description
          @Model = model
          @Manifest = manifest
          @Status = status
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @SandboxTemplateId = sandboxtemplateid
          @SessionCount = sessioncount
          @RequestId = requestid
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @AgentId = params['AgentId']
          @VersionName = params['VersionName']
          @VersionType = params['VersionType']
          @Description = params['Description']
          @Model = params['Model']
          @Manifest = params['Manifest']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @SandboxTemplateId = params['SandboxTemplateId']
          @SessionCount = params['SessionCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeBuiltinModelList请求参数结构体
      class DescribeBuiltinModelListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 偏移量，从 0 开始
        # @type Offset: Integer
        # @param Limit: 返回数量，缺省为 20，最大 100
        # @type Limit: Integer
        # @param Filters: 过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系
        # @type Filters: Array
        # @param AccountId: OneID 企业账号 ID，可选。传入时拉取该账号对应企业的模型（要求当前主账号 UIN 已授权该账号），不传时使用服务配置的企业 ID
        # @type AccountId: String

        attr_accessor :Offset, :Limit, :Filters, :AccountId

        def initialize(offset=nil, limit=nil, filters=nil, accountid=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @AccountId = accountid
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @AccountId = params['AccountId']
        end
      end

      # DescribeBuiltinModelList返回参数结构体
      class DescribeBuiltinModelListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param BuiltinModelSet: 内置模型列表（分页后）
        # @type BuiltinModelSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :BuiltinModelSet, :RequestId

        def initialize(totalcount=nil, builtinmodelset=nil, requestid=nil)
          @TotalCount = totalcount
          @BuiltinModelSet = builtinmodelset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['BuiltinModelSet'].nil?
            @BuiltinModelSet = []
            params['BuiltinModelSet'].each do |i|
              builtinmodel_tmp = BuiltinModel.new
              builtinmodel_tmp.deserialize(i)
              @BuiltinModelSet << builtinmodel_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConnectorList请求参数结构体
      class DescribeConnectorListRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤条件数组，多个 Filter 之间为 AND 关系。支持 Name：Name（名称模糊匹配）/ Status（ACTIVE / DISABLED）/ Source（ENTERPRISE_AGENT / ASSISTANT）
        # @type Filters: Array
        # @param PageNumber: 已废弃：服务端不再读取，请使用 Offset/Limit。字段保留仅为过渡兼容，后续下线
        # @type PageNumber: Integer
        # @param PageSize: 已废弃：服务端不再读取，请使用 Offset/Limit。字段保留仅为过渡兼容，后续下线
        # @type PageSize: Integer
        # @param Offset: 偏移量，0 基准，缺省 0（标准 CAPI 分页参数）
        # @type Offset: Integer
        # @param Limit: 每页数量，取值 1-100，缺省 20（标准 CAPI 分页参数）
        # @type Limit: Integer

        attr_accessor :Filters, :PageNumber, :PageSize, :Offset, :Limit

        def initialize(filters=nil, pagenumber=nil, pagesize=nil, offset=nil, limit=nil)
          @Filters = filters
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeConnectorList返回参数结构体
      class DescribeConnectorListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的连接器总数
        # @type TotalCount: Integer
        # @param ConnectorSet: 连接器列表（分页后）；连接器挂调用方主账号 UIN 下，不挂 OneID 企业
        # @type ConnectorSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConnectorSet, :RequestId

        def initialize(totalcount=nil, connectorset=nil, requestid=nil)
          @TotalCount = totalcount
          @ConnectorSet = connectorset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConnectorSet'].nil?
            @ConnectorSet = []
            params['ConnectorSet'].each do |i|
              connectorinfo_tmp = ConnectorInfo.new
              connectorinfo_tmp.deserialize(i)
              @ConnectorSet << connectorinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeExpertList请求参数结构体
      class DescribeExpertListRequest < TencentCloud::Common::AbstractModel
        # @param Source: <p>专家来源，必填：BUILTIN（内置）/ CUSTOM（自建）</p>
        # @type Source: String
        # @param Filters: <p>标准过滤条件：ExpertId（精确，多值 OR，携带即按 ID 批量查询，忽略分页）/ Keyword（模糊）/ PublishStatus（DRAFT、PUBLISHED、ALL，仅 CUSTOM）/ ExpertType（AGENT 普通专家、TEAM 专家团）。ExpertType 只允许一个过滤条件且 Values 必须仅含一个值，不传则不增加形态过滤；可与 ExpertId 组合取交集，分页总数 TotalCount 为过滤后的匹配数。专家选择列表建议传 {&quot;Name&quot;:&quot;ExpertType&quot;,&quot;Values&quot;:[&quot;AGENT&quot;]}。CAPI 的 CUSTOM 目录仅有普通专家，按 TEAM 过滤返回空集。</p>
        # @type Filters: Array
        # @param Offset: <p>偏移量，从 0 开始，默认 0（按 ID 批量查询时忽略）</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，默认 20，最大 200（按 ID 批量查询时忽略）</p>
        # @type Limit: Integer

        attr_accessor :Source, :Filters, :Offset, :Limit

        def initialize(source=nil, filters=nil, offset=nil, limit=nil)
          @Source = source
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Source = params['Source']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeExpertList返回参数结构体
      class DescribeExpertListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的专家总数（按 ID 批量时为实际命中数）</p>
        # @type TotalCount: Integer
        # @param ExpertSet: <p>专家列表</p>
        # @type ExpertSet: Array
        # @param Counts: <p>全局计数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Counts: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.ExpertCounts`
        # @param MaxBindings: <p>Agent 可绑定的专家数量上限，当前默认值为 5。</p>
        # @type MaxBindings: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ExpertSet, :Counts, :MaxBindings, :RequestId

        def initialize(totalcount=nil, expertset=nil, counts=nil, maxbindings=nil, requestid=nil)
          @TotalCount = totalcount
          @ExpertSet = expertset
          @Counts = counts
          @MaxBindings = maxbindings
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ExpertSet'].nil?
            @ExpertSet = []
            params['ExpertSet'].each do |i|
              expertitem_tmp = ExpertItem.new
              expertitem_tmp.deserialize(i)
              @ExpertSet << expertitem_tmp
            end
          end
          unless params['Counts'].nil?
            @Counts = ExpertCounts.new
            @Counts.deserialize(params['Counts'])
          end
          @MaxBindings = params['MaxBindings']
          @RequestId = params['RequestId']
        end
      end

      # DescribeExternalAgentList请求参数结构体
      class DescribeExternalAgentListRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID（必填：绑定状态的归属主体）
        # @type AgentId: String
        # @param Filters: 标准过滤条件，支持的 Name：Bound（BOUND=仅已绑定 / UNBOUND=仅未绑定 / ALL=全部，缺省 ALL）
        # @type Filters: Array
        # @param Offset: 偏移量，从 0 开始，默认 0
        # @type Offset: Integer
        # @param Limit: 每页数量，默认 20，最大 200
        # @type Limit: Integer
        # @param DescribeExternalAgentList: 外部 Agent 列表查询关键字
        # @type DescribeExternalAgentList: String
        # @param VersionId: 版本 ID
        # @type VersionId: String

        attr_accessor :AgentId, :Filters, :Offset, :Limit, :DescribeExternalAgentList, :VersionId

        def initialize(agentid=nil, filters=nil, offset=nil, limit=nil, describeexternalagentlist=nil, versionid=nil)
          @AgentId = agentid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @DescribeExternalAgentList = describeexternalagentlist
          @VersionId = versionid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @DescribeExternalAgentList = params['DescribeExternalAgentList']
          @VersionId = params['VersionId']
        end
      end

      # DescribeExternalAgentList返回参数结构体
      class DescribeExternalAgentListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的外部 Agent 总数
        # @type TotalCount: Integer
        # @param ExternalAgentSet: 外部 Agent 集合（可见卡片全集 ∪ URL 直连型存量 binding 的合并视图）
        # @type ExternalAgentSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ExternalAgentSet, :RequestId

        def initialize(totalcount=nil, externalagentset=nil, requestid=nil)
          @TotalCount = totalcount
          @ExternalAgentSet = externalagentset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ExternalAgentSet'].nil?
            @ExternalAgentSet = []
            params['ExternalAgentSet'].each do |i|
              externalagentinfo_tmp = ExternalAgentInfo.new
              externalagentinfo_tmp.deserialize(i)
              @ExternalAgentSet << externalagentinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeExternalAgent请求参数结构体
      class DescribeExternalAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>TMA managed agent 业务 ID（CloudAgentID）</p>
        # @type AgentId: String
        # @param A2AAgentId: <p>已绑定的外部 A2A agent ID</p>
        # @type A2AAgentId: String

        attr_accessor :AgentId, :A2AAgentId

        def initialize(agentid=nil, a2aagentid=nil)
          @AgentId = agentid
          @A2AAgentId = a2aagentid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @A2AAgentId = params['A2AAgentId']
        end
      end

      # DescribeExternalAgent返回参数结构体
      class DescribeExternalAgentResponse < TencentCloud::Common::AbstractModel
        # @param A2AAgentId: <p>外部 A2A agent ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AAgentId: String
        # @param Name: <p>外部 Agent 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Endpoint: <p>外部 A2A Server URL</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoint: String
        # @param BindingId: <p>绑定记录 ID（已绑定时返回）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param Bound: <p>是否已绑定到当前 Agent</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bound: Boolean
        # @param IconUrl: <p>头像地址（取自 provider card 的 iconUrl；为空时前端回落首字母头像）</p>
        # @type IconUrl: String
        # @param A2AVersion: <p>外部 agent card 声明的版本号</p>
        # @type A2AVersion: String
        # @param A2ASkillSet: <p>A2A card skills 集合</p>
        # @type A2ASkillSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :A2AAgentId, :Name, :Description, :Endpoint, :BindingId, :Bound, :IconUrl, :A2AVersion, :A2ASkillSet, :RequestId

        def initialize(a2aagentid=nil, name=nil, description=nil, endpoint=nil, bindingid=nil, bound=nil, iconurl=nil, a2aversion=nil, a2askillset=nil, requestid=nil)
          @A2AAgentId = a2aagentid
          @Name = name
          @Description = description
          @Endpoint = endpoint
          @BindingId = bindingid
          @Bound = bound
          @IconUrl = iconurl
          @A2AVersion = a2aversion
          @A2ASkillSet = a2askillset
          @RequestId = requestid
        end

        def deserialize(params)
          @A2AAgentId = params['A2AAgentId']
          @Name = params['Name']
          @Description = params['Description']
          @Endpoint = params['Endpoint']
          @BindingId = params['BindingId']
          @Bound = params['Bound']
          @IconUrl = params['IconUrl']
          @A2AVersion = params['A2AVersion']
          unless params['A2ASkillSet'].nil?
            @A2ASkillSet = []
            params['A2ASkillSet'].each do |i|
              a2askillitem_tmp = A2ASkillItem.new
              a2askillitem_tmp.deserialize(i)
              @A2ASkillSet << a2askillitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMemoryEvolutionReviewList请求参数结构体
      class DescribeMemoryEvolutionReviewListRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤条件数组，多个 Filter 之间为 AND，同一 Filter 内多个 Values 为 OR。支持的 Name：Status（可多值，取值同整体状态，不传返回所有状态）、AgentId、EvolutionId
        # @type Filters: Array
        # @param Offset: 偏移量，从 0 开始，缺省 0
        # @type Offset: Integer
        # @param Limit: 返回数量，缺省 20，最大 100
        # @type Limit: Integer

        attr_accessor :Filters, :Offset, :Limit

        def initialize(filters=nil, offset=nil, limit=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeMemoryEvolutionReviewList返回参数结构体
      class DescribeMemoryEvolutionReviewListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 满足过滤条件的总数
        # @type TotalCount: Integer
        # @param ExpiringSoonCount: 待审中 48 小时内到期的数量
        # @type ExpiringSoonCount: Integer
        # @param ReviewSet: 待办列表（分页后），最近创建的在前；空为 []
        # @type ReviewSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ExpiringSoonCount, :ReviewSet, :RequestId

        def initialize(totalcount=nil, expiringsooncount=nil, reviewset=nil, requestid=nil)
          @TotalCount = totalcount
          @ExpiringSoonCount = expiringsooncount
          @ReviewSet = reviewset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @ExpiringSoonCount = params['ExpiringSoonCount']
          unless params['ReviewSet'].nil?
            @ReviewSet = []
            params['ReviewSet'].each do |i|
              memoryevolutiontodo_tmp = MemoryEvolutionTodo.new
              memoryevolutiontodo_tmp.deserialize(i)
              @ReviewSet << memoryevolutiontodo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMessageEventList请求参数结构体
      class DescribeMessageEventListRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>Session ID</p>
        # @type SessionId: String
        # @param AgentId: <p>Agent ID</p>
        # @type AgentId: String
        # @param Offset: <p>偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认 100，最大 100</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系</p>
        # @type Filters: Array
        # @param SubAgentId: 
        # @type SubAgentId: String

        attr_accessor :SessionId, :AgentId, :Offset, :Limit, :Filters, :SubAgentId

        def initialize(sessionid=nil, agentid=nil, offset=nil, limit=nil, filters=nil, subagentid=nil)
          @SessionId = sessionid
          @AgentId = agentid
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @SubAgentId = subagentid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @SubAgentId = params['SubAgentId']
        end
      end

      # DescribeMessageEventList返回参数结构体
      class DescribeMessageEventListResponse < TencentCloud::Common::AbstractModel
        # @param MessageEventSet: <p>消息事件列表</p>
        # @type MessageEventSet: Array
        # @param TotalCount: <p>符合过滤条件的事件总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MessageEventSet, :TotalCount, :RequestId

        def initialize(messageeventset=nil, totalcount=nil, requestid=nil)
          @MessageEventSet = messageeventset
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MessageEventSet'].nil?
            @MessageEventSet = []
            params['MessageEventSet'].each do |i|
              messageevent_tmp = MessageEvent.new
              messageevent_tmp.deserialize(i)
              @MessageEventSet << messageevent_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledTaskList请求参数结构体
      class DescribeScheduledTaskListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>偏移量，从 0 开始</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，缺省为 20，最大 100</p>
        # @type Limit: Integer
        # @param Filters: <p>过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系。支持的 Filter.Name：TaskName（模糊）、Status（精确 0/1）、AgentId（精确）</p>
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Filters

        def initialize(offset=nil, limit=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeScheduledTaskList返回参数结构体
      class DescribeScheduledTaskListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param ScheduledTaskSet: <p>任务列表（分页后）</p>
        # @type ScheduledTaskSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ScheduledTaskSet, :RequestId

        def initialize(totalcount=nil, scheduledtaskset=nil, requestid=nil)
          @TotalCount = totalcount
          @ScheduledTaskSet = scheduledtaskset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ScheduledTaskSet'].nil?
            @ScheduledTaskSet = []
            params['ScheduledTaskSet'].each do |i|
              scheduledtasksummary_tmp = ScheduledTaskSummary.new
              scheduledtasksummary_tmp.deserialize(i)
              @ScheduledTaskSet << scheduledtasksummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledTaskLogList请求参数结构体
      class DescribeScheduledTaskLogListRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param Offset: <p>偏移量，从 0 开始</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，缺省为 20，最大 100</p>
        # @type Limit: Integer
        # @param WithStats: <p>是否返回聚合统计（Stats）</p>
        # @type WithStats: Boolean
        # @param Filters: <p>过滤条件数组，多个 Filter 之间为 AND 关系，同一 Filter 内多个 Values 为 OR 关系</p>
        # @type Filters: Array

        attr_accessor :TaskId, :Offset, :Limit, :WithStats, :Filters

        def initialize(taskid=nil, offset=nil, limit=nil, withstats=nil, filters=nil)
          @TaskId = taskid
          @Offset = offset
          @Limit = limit
          @WithStats = withstats
          @Filters = filters
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @WithStats = params['WithStats']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeScheduledTaskLogList返回参数结构体
      class DescribeScheduledTaskLogListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param ScheduledTaskLogSet: <p>执行日志列表（分页后）</p>
        # @type ScheduledTaskLogSet: Array
        # @param Stats: <p>聚合统计（WithStats=true 时返回）</p>
        # @type Stats: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.ScheduledTaskLogStats`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ScheduledTaskLogSet, :Stats, :RequestId

        def initialize(totalcount=nil, scheduledtasklogset=nil, stats=nil, requestid=nil)
          @TotalCount = totalcount
          @ScheduledTaskLogSet = scheduledtasklogset
          @Stats = stats
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ScheduledTaskLogSet'].nil?
            @ScheduledTaskLogSet = []
            params['ScheduledTaskLogSet'].each do |i|
              scheduledtasklogsummary_tmp = ScheduledTaskLogSummary.new
              scheduledtasklogsummary_tmp.deserialize(i)
              @ScheduledTaskLogSet << scheduledtasklogsummary_tmp
            end
          end
          unless params['Stats'].nil?
            @Stats = ScheduledTaskLogStats.new
            @Stats.deserialize(params['Stats'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledTaskLog请求参数结构体
      class DescribeScheduledTaskLogRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param LogId: <p>执行日志 ID</p>
        # @type LogId: String

        attr_accessor :TaskId, :LogId

        def initialize(taskid=nil, logid=nil)
          @TaskId = taskid
          @LogId = logid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @LogId = params['LogId']
        end
      end

      # DescribeScheduledTaskLog返回参数结构体
      class DescribeScheduledTaskLogResponse < TencentCloud::Common::AbstractModel
        # @param LogId: <p>执行日志 ID</p>
        # @type LogId: String
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param TaskKey: <p>任务唯一标识</p>
        # @type TaskKey: String
        # @param SessionId: <p>关联会话 ID</p>
        # @type SessionId: String
        # @param TriggerType: <p>触发类型：MANUAL（手动）/ CRON（定时）</p>
        # @type TriggerType: String
        # @param Status: <p>执行状态</p>
        # @type Status: String
        # @param Prompt: <p>本次执行 Prompt</p>
        # @type Prompt: String
        # @param Result: <p>执行输出内容（完整结果；列表接口 DescribeScheduledTaskLogList 仅返回前 50 字符预览）</p>
        # @type Result: String
        # @param StartTime: <p>开始时间</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # @type EndTime: String
        # @param DurationMs: <p>执行时长（毫秒）</p>
        # @type DurationMs: Integer
        # @param DeliveryStatus: <p>投递状态</p>
        # @type DeliveryStatus: String
        # @param DeliveryError: <p>投递错误信息</p>
        # @type DeliveryError: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ErrorMessage: <p>失败原因</p>
        # @type ErrorMessage: String
        # @param SessionName: <p>会话名称（AgentOS 侧生成的 AI 标题 / 用户改名）；缺失时为空，调用方可兜底展示 SessionId 后缀</p>
        # @type SessionName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogId, :TaskId, :TaskKey, :SessionId, :TriggerType, :Status, :Prompt, :Result, :StartTime, :EndTime, :DurationMs, :DeliveryStatus, :DeliveryError, :CreatedTime, :ErrorMessage, :SessionName, :RequestId

        def initialize(logid=nil, taskid=nil, taskkey=nil, sessionid=nil, triggertype=nil, status=nil, prompt=nil, result=nil, starttime=nil, endtime=nil, durationms=nil, deliverystatus=nil, deliveryerror=nil, createdtime=nil, errormessage=nil, sessionname=nil, requestid=nil)
          @LogId = logid
          @TaskId = taskid
          @TaskKey = taskkey
          @SessionId = sessionid
          @TriggerType = triggertype
          @Status = status
          @Prompt = prompt
          @Result = result
          @StartTime = starttime
          @EndTime = endtime
          @DurationMs = durationms
          @DeliveryStatus = deliverystatus
          @DeliveryError = deliveryerror
          @CreatedTime = createdtime
          @ErrorMessage = errormessage
          @SessionName = sessionname
          @RequestId = requestid
        end

        def deserialize(params)
          @LogId = params['LogId']
          @TaskId = params['TaskId']
          @TaskKey = params['TaskKey']
          @SessionId = params['SessionId']
          @TriggerType = params['TriggerType']
          @Status = params['Status']
          @Prompt = params['Prompt']
          @Result = params['Result']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DurationMs = params['DurationMs']
          @DeliveryStatus = params['DeliveryStatus']
          @DeliveryError = params['DeliveryError']
          @CreatedTime = params['CreatedTime']
          @ErrorMessage = params['ErrorMessage']
          @SessionName = params['SessionName']
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledTask请求参数结构体
      class DescribeScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DescribeScheduledTask返回参数结构体
      class DescribeScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskKey: <p>任务唯一标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskKey: String
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param Description: <p>任务描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param AgentId: <p>关联 Agent ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String
        # @param CronExpr: <p>Cron 表达式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CronExpr: String
        # @param Status: <p>任务状态：ACTIVE（启用）/ PAUSED（暂停）/ DISABLED（停用）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param LastRunTime: <p>最近执行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastRunTime: String
        # @param NextRunTime: <p>下次执行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextRunTime: String
        # @param CreatedTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String
        # @param AgentConfig: <p>任务 Agent 配置（Prompt/Model/AgentId）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.AgentConfig`
        # @param EffectiveStart: <p>生效日期开始时间（YYYY-MM-DD 格式），不传时不限制开始时间</p>
        # @type EffectiveStart: String
        # @param EffectiveEnd: <p>生效日期结束时间（YYYY-MM-DD 格式），不传时不限制结束时间</p>
        # @type EffectiveEnd: String
        # @param DeliveryTargetSet: <p>投递目标集合（BOT_CHANNEL / WEBHOOK 可并存）</p>
        # @type DeliveryTargetSet: Array
        # @param FrequencyType: <p>调度类型：CRON（周期）/ ONCE（单次）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrequencyType: String
        # @param ScheduleDesc: <p>人类可读的调度描述，按请求语言本地化（如 每天 09:00 / Daily at 09:00）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduleDesc: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :TaskKey, :TaskName, :Description, :AgentId, :CronExpr, :Status, :LastRunTime, :NextRunTime, :CreatedTime, :ModifiedTime, :AgentConfig, :EffectiveStart, :EffectiveEnd, :DeliveryTargetSet, :FrequencyType, :ScheduleDesc, :RequestId

        def initialize(taskid=nil, taskkey=nil, taskname=nil, description=nil, agentid=nil, cronexpr=nil, status=nil, lastruntime=nil, nextruntime=nil, createdtime=nil, modifiedtime=nil, agentconfig=nil, effectivestart=nil, effectiveend=nil, deliverytargetset=nil, frequencytype=nil, scheduledesc=nil, requestid=nil)
          @TaskId = taskid
          @TaskKey = taskkey
          @TaskName = taskname
          @Description = description
          @AgentId = agentid
          @CronExpr = cronexpr
          @Status = status
          @LastRunTime = lastruntime
          @NextRunTime = nextruntime
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @AgentConfig = agentconfig
          @EffectiveStart = effectivestart
          @EffectiveEnd = effectiveend
          @DeliveryTargetSet = deliverytargetset
          @FrequencyType = frequencytype
          @ScheduleDesc = scheduledesc
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskKey = params['TaskKey']
          @TaskName = params['TaskName']
          @Description = params['Description']
          @AgentId = params['AgentId']
          @CronExpr = params['CronExpr']
          @Status = params['Status']
          @LastRunTime = params['LastRunTime']
          @NextRunTime = params['NextRunTime']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          unless params['AgentConfig'].nil?
            @AgentConfig = AgentConfig.new
            @AgentConfig.deserialize(params['AgentConfig'])
          end
          @EffectiveStart = params['EffectiveStart']
          @EffectiveEnd = params['EffectiveEnd']
          unless params['DeliveryTargetSet'].nil?
            @DeliveryTargetSet = []
            params['DeliveryTargetSet'].each do |i|
              deliverytarget_tmp = DeliveryTarget.new
              deliverytarget_tmp.deserialize(i)
              @DeliveryTargetSet << deliverytarget_tmp
            end
          end
          @FrequencyType = params['FrequencyType']
          @ScheduleDesc = params['ScheduleDesc']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionArtifactDownloadUrl请求参数结构体
      class DescribeSessionArtifactDownloadUrlRequest < TencentCloud::Common::AbstractModel
        # @param ArtifactId: <p>物料ID</p>
        # @type ArtifactId: String
        # @param ExpiredSeconds: <p>产物过期时间</p><p>单位：s</p>
        # @type ExpiredSeconds: Integer

        attr_accessor :ArtifactId, :ExpiredSeconds

        def initialize(artifactid=nil, expiredseconds=nil)
          @ArtifactId = artifactid
          @ExpiredSeconds = expiredseconds
        end

        def deserialize(params)
          @ArtifactId = params['ArtifactId']
          @ExpiredSeconds = params['ExpiredSeconds']
        end
      end

      # DescribeSessionArtifactDownloadUrl返回参数结构体
      class DescribeSessionArtifactDownloadUrlResponse < TencentCloud::Common::AbstractModel
        # @param DownloadUrl: <p>产物下载地址</p>
        # @type DownloadUrl: String
        # @param ExpiredTime: <p>产物过期时间</p>
        # @type ExpiredTime: String
        # @param FileName: <p>产物对应文件名</p>
        # @type FileName: String
        # @param FileSizeBytes: <p>产物文件大小</p>
        # @type FileSizeBytes: Integer
        # @param FileSha256: <p>文件摘要</p>
        # @type FileSha256: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DownloadUrl, :ExpiredTime, :FileName, :FileSizeBytes, :FileSha256, :RequestId

        def initialize(downloadurl=nil, expiredtime=nil, filename=nil, filesizebytes=nil, filesha256=nil, requestid=nil)
          @DownloadUrl = downloadurl
          @ExpiredTime = expiredtime
          @FileName = filename
          @FileSizeBytes = filesizebytes
          @FileSha256 = filesha256
          @RequestId = requestid
        end

        def deserialize(params)
          @DownloadUrl = params['DownloadUrl']
          @ExpiredTime = params['ExpiredTime']
          @FileName = params['FileName']
          @FileSizeBytes = params['FileSizeBytes']
          @FileSha256 = params['FileSha256']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSessionArtifactList请求参数结构体
      class DescribeSessionArtifactListRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param Offset: <p>偏移量，从 0 开始，默认 0（按 ID 批量查询时忽略）</p>
        # @type Offset: Integer
        # @param Limit: <p>每页数量，默认 20，最大 200（按 ID 批量查询时忽略）</p>
        # @type Limit: Integer
        # @param Filters: <p>标准过滤条件：ArtifactId（精确，多值 OR，携带即按 ID 批量查询，忽略分页）/ Keyword（模糊）</p>
        # @type Filters: Array

        attr_accessor :SessionId, :Offset, :Limit, :Filters

        def initialize(sessionid=nil, offset=nil, limit=nil, filters=nil)
          @SessionId = sessionid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
        end
      end

      # DescribeSessionArtifactList返回参数结构体
      class DescribeSessionArtifactListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的物料总数（按 ID 批量时为实际命中数）</p>
        # @type TotalCount: Integer
        # @param ArtifactSet: <p>返回的物料集合</p>
        # @type ArtifactSet: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ArtifactSet, :RequestId

        def initialize(totalcount=nil, artifactset=nil, requestid=nil)
          @TotalCount = totalcount
          @ArtifactSet = artifactset
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ArtifactSet'].nil?
            @ArtifactSet = []
            params['ArtifactSet'].each do |i|
              sessionartifactdetail_tmp = SessionArtifactDetail.new
              sessionartifactdetail_tmp.deserialize(i)
              @ArtifactSet << sessionartifactdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillList请求参数结构体
      class DescribeSkillListRequest < TencentCloud::Common::AbstractModel
        # @param Source: 技能来源，必填：BUILTIN（内置）/ CUSTOM（自建）/ AUTHORIZED（企业授权）。数据通路判别，非筛选条件
        # @type Source: String
        # @param Filters: 标准过滤条件：SkillId（精确，多值 OR ≤100，携带即按 ID 批量查询）/ Keyword（模糊）/ PublishStatus（DRAFT/PUBLISHED/ALL）/ Status（ENABLED/DISABLED/ALL）
        # @type Filters: Array
        # @param Offset: 偏移量，默认 0（按 ID 批量查询时忽略）
        # @type Offset: Integer
        # @param Limit: 每页数量，默认 20，最大 200（按 ID 批量查询时忽略）
        # @type Limit: Integer
        # @param AccountId: 授权方企业账号标识；仅 Source=AUTHORIZED 时生效。不传则由后端用 Uin 推导全部已授权范围；未携带 SkillId 的分页查询必传
        # @type AccountId: String
        # @param AgentId: 仅 Source=AUTHORIZED 时生效。Agent 绑定了 OneID 租户时，授权集合强制收窄到绑定租户；显式传入的 AccountId 必须等于绑定值，否则请求被拒绝。绑定 Agent 的分页查询可不传 AccountId（服务端按绑定值收窄到单一授权方）
        # @type AgentId: String

        attr_accessor :Source, :Filters, :Offset, :Limit, :AccountId, :AgentId

        def initialize(source=nil, filters=nil, offset=nil, limit=nil, accountid=nil, agentid=nil)
          @Source = source
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @AccountId = accountid
          @AgentId = agentid
        end

        def deserialize(params)
          @Source = params['Source']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @AccountId = params['AccountId']
          @AgentId = params['AgentId']
        end
      end

      # DescribeSkillList返回参数结构体
      class DescribeSkillListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的技能总数（按 ID 批量时为实际命中数）
        # @type TotalCount: Integer
        # @param SkillSet: 技能列表（仅列表展示所需字段，完整信息走 DescribeSkill）
        # @type SkillSet: Array
        # @param Counts: 全局计数（不受 keyword 影响）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Counts: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SkillCounts`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SkillSet, :Counts, :RequestId

        def initialize(totalcount=nil, skillset=nil, counts=nil, requestid=nil)
          @TotalCount = totalcount
          @SkillSet = skillset
          @Counts = counts
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SkillSet'].nil?
            @SkillSet = []
            params['SkillSet'].each do |i|
              skillitem_tmp = SkillItem.new
              skillitem_tmp.deserialize(i)
              @SkillSet << skillitem_tmp
            end
          end
          unless params['Counts'].nil?
            @Counts = SkillCounts.new
            @Counts.deserialize(params['Counts'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUserAccessToken请求参数结构体
      class DescribeUserAccessTokenRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeUserAccessToken返回参数结构体
      class DescribeUserAccessTokenResponse < TencentCloud::Common::AbstractModel
        # @param AccessToken: <p>OneID 颁发的用户级访问凭证</p>
        # @type AccessToken: String
        # @param TokenType: <p>凭证类型，目前固定 Bearer</p>
        # @type TokenType: String
        # @param ExpiresIn: <p>凭证有效期，单位：秒</p>
        # @type ExpiresIn: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AccessToken, :TokenType, :ExpiresIn, :RequestId

        def initialize(accesstoken=nil, tokentype=nil, expiresin=nil, requestid=nil)
          @AccessToken = accesstoken
          @TokenType = tokentype
          @ExpiresIn = expiresin
          @RequestId = requestid
        end

        def deserialize(params)
          @AccessToken = params['AccessToken']
          @TokenType = params['TokenType']
          @ExpiresIn = params['ExpiresIn']
          @RequestId = params['RequestId']
        end
      end

      # 全局专家计数
      class ExpertCounts < TencentCloud::Common::AbstractModel
        # @param Builtin: <p>内置专家数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Builtin: Integer
        # @param Custom: <p>自建专家数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Custom: Integer
        # @param Total: <p>总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer

        attr_accessor :Builtin, :Custom, :Total

        def initialize(builtin=nil, custom=nil, total=nil)
          @Builtin = builtin
          @Custom = custom
          @Total = total
        end

        def deserialize(params)
          @Builtin = params['Builtin']
          @Custom = params['Custom']
          @Total = params['Total']
        end
      end

      # 专家列表/详情项
      class ExpertItem < TencentCloud::Common::AbstractModel
        # @param Source: <p>专家来源：builtin、custom</p>
        # @type Source: String
        # @param DisplayName: <p>展示名</p>
        # @type DisplayName: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Icon: <p>图标 URL</p>
        # @type Icon: String
        # @param Enabled: <p>是否启用</p>
        # @type Enabled: Boolean
        # @param DownloadUrl: <p>下载 URL</p>
        # @type DownloadUrl: String
        # @param ModifiedTime: <p>更新时间</p>
        # @type ModifiedTime: String
        # @param Status: <p>启停状态：enabled、disabled</p>
        # @type Status: String
        # @param ExpertId: <p>专家标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpertId: String
        # @param ExpertVersion: <p>当前生效版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpertVersion: String

        attr_accessor :Source, :DisplayName, :Description, :Icon, :Enabled, :DownloadUrl, :ModifiedTime, :Status, :ExpertId, :ExpertVersion

        def initialize(source=nil, displayname=nil, description=nil, icon=nil, enabled=nil, downloadurl=nil, modifiedtime=nil, status=nil, expertid=nil, expertversion=nil)
          @Source = source
          @DisplayName = displayname
          @Description = description
          @Icon = icon
          @Enabled = enabled
          @DownloadUrl = downloadurl
          @ModifiedTime = modifiedtime
          @Status = status
          @ExpertId = expertid
          @ExpertVersion = expertversion
        end

        def deserialize(params)
          @Source = params['Source']
          @DisplayName = params['DisplayName']
          @Description = params['Description']
          @Icon = params['Icon']
          @Enabled = params['Enabled']
          @DownloadUrl = params['DownloadUrl']
          @ModifiedTime = params['ModifiedTime']
          @Status = params['Status']
          @ExpertId = params['ExpertId']
          @ExpertVersion = params['ExpertVersion']
        end
      end

      # 外部 Agent 列表/详情项
      class ExternalAgentInfo < TencentCloud::Common::AbstractModel
        # @param A2AAgentId: 外部 A2A agent ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AAgentId: String
        # @param Name: 外部 Agent 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Endpoint: 外部 A2A Server URL
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Endpoint: String
        # @param BindingId: 绑定记录 ID（已绑定时返回）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindingId: String
        # @param Bound: 是否已绑定到当前 Agent
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bound: Boolean
        # @param IconUrl: 头像地址（取自 provider card 的 iconUrl）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IconUrl: String
        # @param A2AVersion: 外部 agent card 声明的版本号
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AVersion: String
        # @param LatestVersionName: 子 Agent 的最新版本名，返回版本存储名（default / test-N / prod-N），非 V1/V2 展示名。取值规则：有正式版本（prod）时取最新 prod，否则取最新 test，再否则取 default。仅企业 Agent 来源返回（其 A2AVersion 恒为 default）；其他来源或查询失败时不返回。注意：不代表 A2A 调用时实际执行的版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestVersionName: String
        # @param A2ASkillSet: A2A card skills 集合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2ASkillSet: Array

        attr_accessor :A2AAgentId, :Name, :Description, :Endpoint, :BindingId, :Bound, :IconUrl, :A2AVersion, :LatestVersionName, :A2ASkillSet

        def initialize(a2aagentid=nil, name=nil, description=nil, endpoint=nil, bindingid=nil, bound=nil, iconurl=nil, a2aversion=nil, latestversionname=nil, a2askillset=nil)
          @A2AAgentId = a2aagentid
          @Name = name
          @Description = description
          @Endpoint = endpoint
          @BindingId = bindingid
          @Bound = bound
          @IconUrl = iconurl
          @A2AVersion = a2aversion
          @LatestVersionName = latestversionname
          @A2ASkillSet = a2askillset
        end

        def deserialize(params)
          @A2AAgentId = params['A2AAgentId']
          @Name = params['Name']
          @Description = params['Description']
          @Endpoint = params['Endpoint']
          @BindingId = params['BindingId']
          @Bound = params['Bound']
          @IconUrl = params['IconUrl']
          @A2AVersion = params['A2AVersion']
          @LatestVersionName = params['LatestVersionName']
          unless params['A2ASkillSet'].nil?
            @A2ASkillSet = []
            params['A2ASkillSet'].each do |i|
              a2askillitem_tmp = A2ASkillItem.new
              a2askillitem_tmp.deserialize(i)
              @A2ASkillSet << a2askillitem_tmp
            end
          end
        end
      end

      # 云 API 通用过滤结构。多个 Filter 之间为 AND 关系；同一 Filter 内多个 Values 为 OR 关系。
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤属性名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: 过滤值列表（同一 Filter 内多个值为 OR 关系）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array
        # @param ExactMatch: 是否精确匹配，默认 false（模糊匹配）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExactMatch: Boolean

        attr_accessor :Name, :Values, :ExactMatch

        def initialize(name=nil, values=nil, exactmatch=nil)
          @Name = name
          @Values = values
          @ExactMatch = exactmatch
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
          @ExactMatch = params['ExactMatch']
        end
      end

      # 自定义请求头键值对
      class Header < TencentCloud::Common::AbstractModel
        # @param Key: <p>请求头名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: <p>请求头值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
        end
      end

      # 记忆接口里的用户标识
      class MemberRef < TencentCloud::Common::AbstractModel
        # @param UserId: 用户 ID：云上为子账号 Uin，云下为 WB 用户 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserId: String
        # @param UserIdType: 用户 ID 类型：TENCENTCLOUD（云上子账号 Uin）/ UID（云下 WB 用户 ID）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserIdType: String
        # @param DisplayName: 展示名。仅云下 REST 返回（创建操作时快照）；云上不返回，由前端按用户 ID 反查
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayName: String

        attr_accessor :UserId, :UserIdType, :DisplayName

        def initialize(userid=nil, useridtype=nil, displayname=nil)
          @UserId = userid
          @UserIdType = useridtype
          @DisplayName = displayname
        end

        def deserialize(params)
          @UserId = params['UserId']
          @UserIdType = params['UserIdType']
          @DisplayName = params['DisplayName']
        end
      end

      # 对一个冲突组的选择
      class MemoryConflictDecision < TencentCloud::Common::AbstractModel
        # @param ConflictGroupId: 冲突组 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConflictGroupId: String
        # @param Candidate: 选择：SIDE_N（N 为正整数），或 REJECT（整组驳回，不发布任何一方）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Candidate: String

        attr_accessor :ConflictGroupId, :Candidate

        def initialize(conflictgroupid=nil, candidate=nil)
          @ConflictGroupId = conflictgroupid
          @Candidate = candidate
        end

        def deserialize(params)
          @ConflictGroupId = params['ConflictGroupId']
          @Candidate = params['Candidate']
        end
      end

      # 一次对话修改的状态
      class MemoryEditStatus < TencentCloud::Common::AbstractModel
        # @param Status: <p>对话修改状态：QUEUED（排队）/ RUNNING（处理中）/ SUCCEEDED（完成）/ NO_CHANGE（无需修改，合法结果而非失败）/ FAILED（失败）/ NEEDS_REVIEW（待核对）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param FailureReason: <p>失败原因，仅 FAILED / NEEDS_REVIEW 返回：DREAM_UNAVAILABLE / RATE_LIMITED / TASK_FAILED / RECEIPT_EXPIRED / SUBMIT_INTERRUPTED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureReason: String
        # @param EntriesWritten: <p>写入的条目数，仅 SUCCEEDED / NO_CHANGE 返回；0 是合法值（字段缺失与 0 含义不同）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EntriesWritten: Integer
        # @param InstructionDigest: <p>指令的前 100 个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstructionDigest: String
        # @param Operator: <p>操作人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemberRef`
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param FinishedTime: <p>结束时间（RFC3339，UTC），未结束不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinishedTime: String

        attr_accessor :Status, :FailureReason, :EntriesWritten, :InstructionDigest, :Operator, :CreatedTime, :FinishedTime

        def initialize(status=nil, failurereason=nil, entrieswritten=nil, instructiondigest=nil, operator=nil, createdtime=nil, finishedtime=nil)
          @Status = status
          @FailureReason = failurereason
          @EntriesWritten = entrieswritten
          @InstructionDigest = instructiondigest
          @Operator = operator
          @CreatedTime = createdtime
          @FinishedTime = finishedtime
        end

        def deserialize(params)
          @Status = params['Status']
          @FailureReason = params['FailureReason']
          @EntriesWritten = params['EntriesWritten']
          @InstructionDigest = params['InstructionDigest']
          unless params['Operator'].nil?
            @Operator = MemberRef.new
            @Operator.deserialize(params['Operator'])
          end
          @CreatedTime = params['CreatedTime']
          @FinishedTime = params['FinishedTime']
        end
      end

      # 一轮进化的概要
      class MemoryEvolution < TencentCloud::Common::AbstractModel
        # @param EvolutionId: <p>进化记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EvolutionId: String
        # @param Status: <p>整体状态：GENERATING（生成中）/ PENDING_REVIEW（待审）/ SUBMITTING（提交中）/ SUCCEEDED（成功）/ REJECTED（已驳回）/ FAILED（失败）/ EXPIRED（已过期）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param ReviewStatus: <p>审核状态：PENDING（待审核）/ APPROVED（已通过）/ PARTIALLY_APPROVED（部分通过）/ REJECTED（已驳回）/ INVALID（已失效）。由 Status 与审批记录派生，不适用时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReviewStatus: String
        # @param EffectStatus: <p>生效状态：APPLYING（生效中）/ EFFECTIVE（已生效）/ PARTIALLY_EFFECTIVE（部分生效，暂无数据来源，现阶段不会出现）/ FAILED（生效失败）。不适用时不返回；调用方对未知取值需兜底</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EffectStatus: String
        # @param ChangeCount: <p>这一轮的变更总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChangeCount: Integer
        # @param RejectedChangeCount: <p>被单条驳回（本轮不发布）的变更数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RejectedChangeCount: Integer
        # @param UnconfirmedConflictGroupCount: <p>还没选边的冲突组数（被单条驳回的变更不计）。大于 0 时不能批准</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnconfirmedConflictGroupCount: Integer
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ExpiredTime: <p>到期时间（RFC3339，UTC），估算值：创建时间 + 72 小时</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiredTime: String

        attr_accessor :EvolutionId, :Status, :ReviewStatus, :EffectStatus, :ChangeCount, :RejectedChangeCount, :UnconfirmedConflictGroupCount, :CreatedTime, :ExpiredTime

        def initialize(evolutionid=nil, status=nil, reviewstatus=nil, effectstatus=nil, changecount=nil, rejectedchangecount=nil, unconfirmedconflictgroupcount=nil, createdtime=nil, expiredtime=nil)
          @EvolutionId = evolutionid
          @Status = status
          @ReviewStatus = reviewstatus
          @EffectStatus = effectstatus
          @ChangeCount = changecount
          @RejectedChangeCount = rejectedchangecount
          @UnconfirmedConflictGroupCount = unconfirmedconflictgroupcount
          @CreatedTime = createdtime
          @ExpiredTime = expiredtime
        end

        def deserialize(params)
          @EvolutionId = params['EvolutionId']
          @Status = params['Status']
          @ReviewStatus = params['ReviewStatus']
          @EffectStatus = params['EffectStatus']
          @ChangeCount = params['ChangeCount']
          @RejectedChangeCount = params['RejectedChangeCount']
          @UnconfirmedConflictGroupCount = params['UnconfirmedConflictGroupCount']
          @CreatedTime = params['CreatedTime']
          @ExpiredTime = params['ExpiredTime']
        end
      end

      # 一条待审变更
      class MemoryEvolutionChange < TencentCloud::Common::AbstractModel
        # @param ChangeId: <p>变更 ID，使用 kinfra 返回的 ID，只在所属进化记录下有效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChangeId: String
        # @param Operation: <p>变更操作：ADD / UPDATE / DELETE。UPDATE / DELETE 暂无目标条目 ID 与修改前正文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operation: String
        # @param Domain: <p>领域标识（平台 kebab-case 标识，中文展示名的映射待定）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Topic: <p>主题标识（平台 kebab-case 标识）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param Title: <p>标题</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Title: String
        # @param Body: <p>正文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Body: String
        # @param Rationale: <p>变更理由</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rationale: String
        # @param SupportCount: <p>支持这条变更的人数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportCount: Integer
        # @param Rejected: <p>true 表示本条在本轮不发布</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rejected: Boolean
        # @param RejectReason: <p>驳回原因，Rejected 为 true 时有值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RejectReason: String
        # @param SourceSet: <p>脱敏来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceSet: Array
        # @param ConflictGroupSet: <p>冲突组；一条变更可以有多个</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConflictGroupSet: Array

        attr_accessor :ChangeId, :Operation, :Domain, :Topic, :Title, :Body, :Rationale, :SupportCount, :Rejected, :RejectReason, :SourceSet, :ConflictGroupSet

        def initialize(changeid=nil, operation=nil, domain=nil, topic=nil, title=nil, body=nil, rationale=nil, supportcount=nil, rejected=nil, rejectreason=nil, sourceset=nil, conflictgroupset=nil)
          @ChangeId = changeid
          @Operation = operation
          @Domain = domain
          @Topic = topic
          @Title = title
          @Body = body
          @Rationale = rationale
          @SupportCount = supportcount
          @Rejected = rejected
          @RejectReason = rejectreason
          @SourceSet = sourceset
          @ConflictGroupSet = conflictgroupset
        end

        def deserialize(params)
          @ChangeId = params['ChangeId']
          @Operation = params['Operation']
          @Domain = params['Domain']
          @Topic = params['Topic']
          @Title = params['Title']
          @Body = params['Body']
          @Rationale = params['Rationale']
          @SupportCount = params['SupportCount']
          @Rejected = params['Rejected']
          @RejectReason = params['RejectReason']
          unless params['SourceSet'].nil?
            @SourceSet = []
            params['SourceSet'].each do |i|
              memoryevolutionsource_tmp = MemoryEvolutionSource.new
              memoryevolutionsource_tmp.deserialize(i)
              @SourceSet << memoryevolutionsource_tmp
            end
          end
          unless params['ConflictGroupSet'].nil?
            @ConflictGroupSet = []
            params['ConflictGroupSet'].each do |i|
              memoryevolutionconflict_tmp = MemoryEvolutionConflict.new
              memoryevolutionconflict_tmp.deserialize(i)
              @ConflictGroupSet << memoryevolutionconflict_tmp
            end
          end
        end
      end

      # 一个冲突组
      class MemoryEvolutionConflict < TencentCloud::Common::AbstractModel
        # @param ConflictGroupId: <p>冲突组 ID，只在所属进化记录下有效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConflictGroupId: String
        # @param Point: <p>冲突点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Point: String
        # @param SideSet: <p>冲突的各方</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SideSet: Array
        # @param DefaultCandidate: <p>默认候选：SIDE_N 或 REJECT</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCandidate: String
        # @param ChosenCandidate: <p>已选候选：SIDE_N，或 REJECT（整组驳回，不发布任何一方）；空串表示还没选</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChosenCandidate: String
        # @param Confirmed: <p>是否已确认。批准前所有未被驳回的变更下的冲突组都必须已确认</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Confirmed: Boolean

        attr_accessor :ConflictGroupId, :Point, :SideSet, :DefaultCandidate, :ChosenCandidate, :Confirmed

        def initialize(conflictgroupid=nil, point=nil, sideset=nil, defaultcandidate=nil, chosencandidate=nil, confirmed=nil)
          @ConflictGroupId = conflictgroupid
          @Point = point
          @SideSet = sideset
          @DefaultCandidate = defaultcandidate
          @ChosenCandidate = chosencandidate
          @Confirmed = confirmed
        end

        def deserialize(params)
          @ConflictGroupId = params['ConflictGroupId']
          @Point = params['Point']
          unless params['SideSet'].nil?
            @SideSet = []
            params['SideSet'].each do |i|
              memoryevolutionside_tmp = MemoryEvolutionSide.new
              memoryevolutionside_tmp.deserialize(i)
              @SideSet << memoryevolutionside_tmp
            end
          end
          @DefaultCandidate = params['DefaultCandidate']
          @ChosenCandidate = params['ChosenCandidate']
          @Confirmed = params['Confirmed']
        end
      end

      # 一次审批的历史记录
      class MemoryEvolutionReview < TencentCloud::Common::AbstractModel
        # @param ReviewId: 审批 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReviewId: String
        # @param Decision: 审批决定：APPROVE / REJECT
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Decision: String
        # @param Reason: 审批理由
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String
        # @param Reviewer: 审批人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reviewer: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemberRef`
        # @param Result: 这次审批的最终结果：SUCCEEDED / REJECTED / FAILED / NEEDS_REVIEW；跟踪中为空串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: String
        # @param CreatedTime: 审批时间（RFC3339，UTC）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String

        attr_accessor :ReviewId, :Decision, :Reason, :Reviewer, :Result, :CreatedTime

        def initialize(reviewid=nil, decision=nil, reason=nil, reviewer=nil, result=nil, createdtime=nil)
          @ReviewId = reviewid
          @Decision = decision
          @Reason = reason
          @Reviewer = reviewer
          @Result = result
          @CreatedTime = createdtime
        end

        def deserialize(params)
          @ReviewId = params['ReviewId']
          @Decision = params['Decision']
          @Reason = params['Reason']
          unless params['Reviewer'].nil?
            @Reviewer = MemberRef.new
            @Reviewer.deserialize(params['Reviewer'])
          end
          @Result = params['Result']
          @CreatedTime = params['CreatedTime']
        end
      end

      # 冲突的一方
      class MemoryEvolutionSide < TencentCloud::Common::AbstractModel
        # @param Candidate: 候选值：SIDE_1 / SIDE_2 / …
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Candidate: String
        # @param Statement: 这一方的陈述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Statement: String
        # @param SupportCount: 支持这一方的人数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportCount: Integer

        attr_accessor :Candidate, :Statement, :SupportCount

        def initialize(candidate=nil, statement=nil, supportcount=nil)
          @Candidate = candidate
          @Statement = statement
          @SupportCount = supportcount
        end

        def deserialize(params)
          @Candidate = params['Candidate']
          @Statement = params['Statement']
          @SupportCount = params['SupportCount']
        end
      end

      # 变更的脱敏来源。不返回来源 Space（能反查到具体用户）
      class MemoryEvolutionSource < TencentCloud::Common::AbstractModel
        # @param Domain: 来源的领域标识（脱敏）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param Topic: 来源的主题标识（脱敏）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String

        attr_accessor :Domain, :Topic

        def initialize(domain=nil, topic=nil)
          @Domain = domain
          @Topic = topic
        end

        def deserialize(params)
          @Domain = params['Domain']
          @Topic = params['Topic']
        end
      end

      # 跨 Agent 待办里的一轮进化：MemoryEvolution 的字段加上所属 Agent 与版本
      class MemoryEvolutionTodo < TencentCloud::Common::AbstractModel
        # @param EvolutionId: <p>进化记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EvolutionId: String
        # @param Status: <p>整体状态：GENERATING（生成中）/ PENDING_REVIEW（待审）/ SUBMITTING（提交中）/ SUCCEEDED（成功）/ REJECTED（已驳回）/ FAILED（失败）/ EXPIRED（已过期）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param ReviewStatus: <p>审核状态：PENDING（待审核）/ APPROVED（已通过）/ PARTIALLY_APPROVED（部分通过）/ REJECTED（已驳回）/ INVALID（已失效）。由 Status 与审批记录派生，不适用时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReviewStatus: String
        # @param EffectStatus: <p>生效状态：APPLYING（生效中）/ EFFECTIVE（已生效）/ PARTIALLY_EFFECTIVE（部分生效，暂无数据来源，现阶段不会出现）/ FAILED（生效失败）。不适用时不返回；调用方对未知取值需兜底</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EffectStatus: String
        # @param ChangeCount: <p>这一轮的变更总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChangeCount: Integer
        # @param RejectedChangeCount: <p>被单条驳回（本轮不发布）的变更数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RejectedChangeCount: Integer
        # @param UnconfirmedConflictGroupCount: <p>还没选边的冲突组数（被单条驳回的变更不计）。大于 0 时不能批准</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnconfirmedConflictGroupCount: Integer
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ExpiredTime: <p>到期时间（RFC3339，UTC），估算值：创建时间 + 72 小时</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiredTime: String
        # @param AgentId: <p>Agent 业务 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String
        # @param AgentName: <p>Agent 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentName: String
        # @param VersionId: <p>Agent 版本 ID（十进制字符串）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param VersionName: <p>版本名称，如 prod-3</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionName: String

        attr_accessor :EvolutionId, :Status, :ReviewStatus, :EffectStatus, :ChangeCount, :RejectedChangeCount, :UnconfirmedConflictGroupCount, :CreatedTime, :ExpiredTime, :AgentId, :AgentName, :VersionId, :VersionName

        def initialize(evolutionid=nil, status=nil, reviewstatus=nil, effectstatus=nil, changecount=nil, rejectedchangecount=nil, unconfirmedconflictgroupcount=nil, createdtime=nil, expiredtime=nil, agentid=nil, agentname=nil, versionid=nil, versionname=nil)
          @EvolutionId = evolutionid
          @Status = status
          @ReviewStatus = reviewstatus
          @EffectStatus = effectstatus
          @ChangeCount = changecount
          @RejectedChangeCount = rejectedchangecount
          @UnconfirmedConflictGroupCount = unconfirmedconflictgroupcount
          @CreatedTime = createdtime
          @ExpiredTime = expiredtime
          @AgentId = agentid
          @AgentName = agentname
          @VersionId = versionid
          @VersionName = versionname
        end

        def deserialize(params)
          @EvolutionId = params['EvolutionId']
          @Status = params['Status']
          @ReviewStatus = params['ReviewStatus']
          @EffectStatus = params['EffectStatus']
          @ChangeCount = params['ChangeCount']
          @RejectedChangeCount = params['RejectedChangeCount']
          @UnconfirmedConflictGroupCount = params['UnconfirmedConflictGroupCount']
          @CreatedTime = params['CreatedTime']
          @ExpiredTime = params['ExpiredTime']
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @VersionId = params['VersionId']
          @VersionName = params['VersionName']
        end
      end

      # 一次导入的状态
      class MemoryImportStatus < TencentCloud::Common::AbstractModel
        # @param ImportId: <p>导入 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImportId: String
        # @param Status: <p>导入状态：RUNNING（处理中）/ SUCCEEDED（全部成功）/ PARTIAL_FAILED（部分段失败或未提交）/ FAILED（全部失败）/ NEEDS_REVIEW（待核对）。进入终态时概览已刷新（刷新重试用尽的情况除外）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param SegmentCount: <p>切分后的总段数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SegmentCount: Integer
        # @param SubmittedCount: <p>已提交给平台的段数；小于 SegmentCount 说明提交中途失败</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubmittedCount: Integer
        # @param SucceededCount: <p>平台处理成功的段数。不等于写入的条目数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SucceededCount: Integer
        # @param FailedCount: <p>平台处理失败的段数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedCount: Integer
        # @param Operator: <p>操作人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemberRef`
        # @param CreatedTime: <p>创建时间（RFC3339，UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param FinishedTime: <p>结束时间（RFC3339，UTC），未结束不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinishedTime: String

        attr_accessor :ImportId, :Status, :SegmentCount, :SubmittedCount, :SucceededCount, :FailedCount, :Operator, :CreatedTime, :FinishedTime

        def initialize(importid=nil, status=nil, segmentcount=nil, submittedcount=nil, succeededcount=nil, failedcount=nil, operator=nil, createdtime=nil, finishedtime=nil)
          @ImportId = importid
          @Status = status
          @SegmentCount = segmentcount
          @SubmittedCount = submittedcount
          @SucceededCount = succeededcount
          @FailedCount = failedcount
          @Operator = operator
          @CreatedTime = createdtime
          @FinishedTime = finishedtime
        end

        def deserialize(params)
          @ImportId = params['ImportId']
          @Status = params['Status']
          @SegmentCount = params['SegmentCount']
          @SubmittedCount = params['SubmittedCount']
          @SucceededCount = params['SucceededCount']
          @FailedCount = params['FailedCount']
          unless params['Operator'].nil?
            @Operator = MemberRef.new
            @Operator.deserialize(params['Operator'])
          end
          @CreatedTime = params['CreatedTime']
          @FinishedTime = params['FinishedTime']
        end
      end

      # 一级记忆（Agent 级或个人级）的概览与最近一次修改 / 导入
      class MemoryScopeSummary < TencentCloud::Common::AbstractModel
        # @param Visible: 调用者是否可见该级记忆。Agent 级仅创建人与管理员可见，其他人为 false 且不含任何内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Visible: Boolean
        # @param Summary: 平台已保存的概览，空串表示尚未生成或还没有记忆。只读已保存的，不触发重新生成，可能落后于最新写入
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Summary: String
        # @param GeneratedTime: 概览的生成时间（RFC3339，UTC）；没有概览时不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GeneratedTime: String
        # @param SummaryUnavailable: 为 true 表示读取概览失败（平台暂时不可用），应提示稍后重试，不能当作“尚无概览”；最近一次修改 / 导入来自本地记录，不受影响
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SummaryUnavailable: Boolean
        # @param LatestEdit: 最近一次对话修改；没修改过不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestEdit: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemoryEditStatus`
        # @param LatestImport: 最近一次导入；没导入过不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestImport: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemoryImportStatus`

        attr_accessor :Visible, :Summary, :GeneratedTime, :SummaryUnavailable, :LatestEdit, :LatestImport

        def initialize(visible=nil, summary=nil, generatedtime=nil, summaryunavailable=nil, latestedit=nil, latestimport=nil)
          @Visible = visible
          @Summary = summary
          @GeneratedTime = generatedtime
          @SummaryUnavailable = summaryunavailable
          @LatestEdit = latestedit
          @LatestImport = latestimport
        end

        def deserialize(params)
          @Visible = params['Visible']
          @Summary = params['Summary']
          @GeneratedTime = params['GeneratedTime']
          @SummaryUnavailable = params['SummaryUnavailable']
          unless params['LatestEdit'].nil?
            @LatestEdit = MemoryEditStatus.new
            @LatestEdit.deserialize(params['LatestEdit'])
          end
          unless params['LatestImport'].nil?
            @LatestImport = MemoryImportStatus.new
            @LatestImport.deserialize(params['LatestImport'])
          end
        end
      end

      # 消息事件
      class MessageEvent < TencentCloud::Common::AbstractModel
        # @param Sequence: <p>序号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Sequence: Integer
        # @param EventType: <p>类型 USER/TOOL/ASSISTANT</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EventType: String
        # @param OccurredAt: <p>发生时间 ISO8601</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OccurredAt: String
        # @param Message: <p>消息内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MessageEventMessage`
        # @param ToolCall: <p>工具调用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolCall: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MessageEventToolCall`

        attr_accessor :Sequence, :EventType, :OccurredAt, :Message, :ToolCall

        def initialize(sequence=nil, eventtype=nil, occurredat=nil, message=nil, toolcall=nil)
          @Sequence = sequence
          @EventType = eventtype
          @OccurredAt = occurredat
          @Message = message
          @ToolCall = toolcall
        end

        def deserialize(params)
          @Sequence = params['Sequence']
          @EventType = params['EventType']
          @OccurredAt = params['OccurredAt']
          unless params['Message'].nil?
            @Message = MessageEventMessage.new
            @Message.deserialize(params['Message'])
          end
          unless params['ToolCall'].nil?
            @ToolCall = MessageEventToolCall.new
            @ToolCall.deserialize(params['ToolCall'])
          end
        end
      end

      # 消息中的文本片段或附件引用，按顺序组成用户可见内容。
      class MessageEventContentBlock < TencentCloud::Common::AbstractModel
        # @param Type: <p>内容块类型，用于区分文本和附件。</p><p>枚举值：</p><ul><li>TEXT： 文本内容块，使用 Text 字段。</li><li>ATTACHMENT： 附件内容块，使用 ArtifactId 和 FileName 字段。</li></ul>
        # @type Type: String
        # @param Text: <p>文本内容块的文本；Type 为 TEXT 时用于按顺序展示用户输入。</p>
        # @type Text: String
        # @param ArtifactId: <p>附件对应的会话物料 ID，Type 为 ATTACHMENT 时用于识别附件并获取下载链接。</p>
        # @type ArtifactId: String
        # @param FileName: <p>附件展示文件名，Type 为 ATTACHMENT 时可用于展示文件控件。</p>
        # @type FileName: String

        attr_accessor :Type, :Text, :ArtifactId, :FileName

        def initialize(type=nil, text=nil, artifactid=nil, filename=nil)
          @Type = type
          @Text = text
          @ArtifactId = artifactid
          @FileName = filename
        end

        def deserialize(params)
          @Type = params['Type']
          @Text = params['Text']
          @ArtifactId = params['ArtifactId']
          @FileName = params['FileName']
        end
      end

      # 消息内容
      class MessageEventMessage < TencentCloud::Common::AbstractModel
        # @param Content: <p>文本内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String
        # @param TokenUsage: <p>Token用量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenUsage: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.TokenUsage`
        # @param ContentBlockSet: <p>用户消息的有序内容块列表，包含文本和附件。</p><p>按顺序渲染各内容块；Type 为 TEXT 时显示 Text，为 ATTACHMENT 时可根据 FileName 和 ArtifactId 显示附件控件。有内容块时避免重复渲染 Content；内容块缺省时回退显示 Content。旧消息只有文件名时不能从文本推断附件 ID。</p>
        # @type ContentBlockSet: Array

        attr_accessor :Content, :TokenUsage, :ContentBlockSet

        def initialize(content=nil, tokenusage=nil, contentblockset=nil)
          @Content = content
          @TokenUsage = tokenusage
          @ContentBlockSet = contentblockset
        end

        def deserialize(params)
          @Content = params['Content']
          unless params['TokenUsage'].nil?
            @TokenUsage = TokenUsage.new
            @TokenUsage.deserialize(params['TokenUsage'])
          end
          unless params['ContentBlockSet'].nil?
            @ContentBlockSet = []
            params['ContentBlockSet'].each do |i|
              messageeventcontentblock_tmp = MessageEventContentBlock.new
              messageeventcontentblock_tmp.deserialize(i)
              @ContentBlockSet << messageeventcontentblock_tmp
            end
          end
        end
      end

      # 工具调用
      class MessageEventToolCall < TencentCloud::Common::AbstractModel
        # @param ToolCallId: <p>调用ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolCallId: String
        # @param ToolName: <p>工具名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolName: String
        # @param Status: <p>状态 PENDING/IN_PROGRESS/SUCCEEDED/FAILED</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Input: <p>工具调用Input（已递归脱敏，JSON 字符串）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Input: String
        # @param Output: <p>工具调用Output（已递归脱敏，JSON 字符串）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Output: String
        # @param EndedAt: <p>结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndedAt: String
        # @param DurationMs: <p>耗时毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DurationMs: Integer
        # @param StartedAt: <p>调用开始时间（RFC3339 格式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartedAt: String
        # @param ExpertId: 本次调用对应的业务专家 ID。
        # @type ExpertId: String
        # @param ExpertName: 本次调用对应的专家名称。
        # @type ExpertName: String
        # @param ExpertVersion: 执行时解析到的专家资源版本。
        # @type ExpertVersion: String
        # @param SubAgentId: CBC 子代理执行实例 ID，可用于查询该次专家调用的消息事件。
        # @type SubAgentId: String
        # @param SubAgentName: CBC 子代理定义名称。
        # @type SubAgentName: String
        # @param ParentToolCallId: 父会话中触发本次子代理执行的工具调用 ID。
        # @type ParentToolCallId: String

        attr_accessor :ToolCallId, :ToolName, :Status, :Input, :Output, :EndedAt, :DurationMs, :StartedAt, :ExpertId, :ExpertName, :ExpertVersion, :SubAgentId, :SubAgentName, :ParentToolCallId

        def initialize(toolcallid=nil, toolname=nil, status=nil, input=nil, output=nil, endedat=nil, durationms=nil, startedat=nil, expertid=nil, expertname=nil, expertversion=nil, subagentid=nil, subagentname=nil, parenttoolcallid=nil)
          @ToolCallId = toolcallid
          @ToolName = toolname
          @Status = status
          @Input = input
          @Output = output
          @EndedAt = endedat
          @DurationMs = durationms
          @StartedAt = startedat
          @ExpertId = expertid
          @ExpertName = expertname
          @ExpertVersion = expertversion
          @SubAgentId = subagentid
          @SubAgentName = subagentname
          @ParentToolCallId = parenttoolcallid
        end

        def deserialize(params)
          @ToolCallId = params['ToolCallId']
          @ToolName = params['ToolName']
          @Status = params['Status']
          @Input = params['Input']
          @Output = params['Output']
          @EndedAt = params['EndedAt']
          @DurationMs = params['DurationMs']
          @StartedAt = params['StartedAt']
          @ExpertId = params['ExpertId']
          @ExpertName = params['ExpertName']
          @ExpertVersion = params['ExpertVersion']
          @SubAgentId = params['SubAgentId']
          @SubAgentName = params['SubAgentName']
          @ParentToolCallId = params['ParentToolCallId']
        end
      end

      # MigrateAgentSession请求参数结构体
      class MigrateAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>待迁移的会话 ID（必填）</p>
        # @type SessionId: String
        # @param AgentId: <p>目标 Agent 业务 ID（必填），必须与 Session 原 Agent 相同</p>
        # @type AgentId: String
        # @param TargetVersionId: <p>目标版本 ID（必填，字符串形式）。需归属同一 Agent 且未被废弃</p>
        # @type TargetVersionId: String

        attr_accessor :SessionId, :AgentId, :TargetVersionId

        def initialize(sessionid=nil, agentid=nil, targetversionid=nil)
          @SessionId = sessionid
          @AgentId = agentid
          @TargetVersionId = targetversionid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @TargetVersionId = params['TargetVersionId']
        end
      end

      # MigrateAgentSession返回参数结构体
      class MigrateAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>会话 ID（回显原值，保持不变）</p>
        # @type SessionId: String
        # @param Status: <p>迁移后的会话状态</p>
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :Status, :RequestId

        def initialize(sessionid=nil, status=nil, requestid=nil)
          @SessionId = sessionid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgentA2AConfig请求参数结构体
      class ModifyAgentA2AConfigRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param A2AEnabled: <p>Agent 级唯一 A2A 开关</p>
        # @type A2AEnabled: Boolean
        # @param A2ASkillSet: <p>A2A 技能集合（原 A2ASkills）</p>
        # @type A2ASkillSet: Array

        attr_accessor :AgentId, :A2AEnabled, :A2ASkillSet

        def initialize(agentid=nil, a2aenabled=nil, a2askillset=nil)
          @AgentId = agentid
          @A2AEnabled = a2aenabled
          @A2ASkillSet = a2askillset
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @A2AEnabled = params['A2AEnabled']
          unless params['A2ASkillSet'].nil?
            @A2ASkillSet = []
            params['A2ASkillSet'].each do |i|
              a2askillinput_tmp = A2ASkillInput.new
              a2askillinput_tmp.deserialize(i)
              @A2ASkillSet << a2askillinput_tmp
            end
          end
        end
      end

      # ModifyAgentA2AConfig返回参数结构体
      class ModifyAgentA2AConfigResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param AgentName: <p>Agent 名称</p>
        # @type AgentName: String
        # @param Description: <p>Agent 描述</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL</p>
        # @type AvatarUrl: String
        # @param IsDebug: <p>是否调试 Agent</p>
        # @type IsDebug: Boolean
        # @param CreatedTime: <p>创建时间（RFC3339）</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间（RFC3339）</p>
        # @type ModifiedTime: String
        # @param RoutingSet: <p>流量路由配置（VersionId 恒为字符串，防 JS 精度丢失）</p>
        # @type RoutingSet: Array
        # @param A2AConfig: <p>A2A 对外互通配置与注册态（只读回显；原四个平铺字段收进结构）</p>
        # @type A2AConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.A2AConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :IsDebug, :CreatedTime, :ModifiedTime, :RoutingSet, :A2AConfig, :RequestId

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, isdebug=nil, createdtime=nil, modifiedtime=nil, routingset=nil, a2aconfig=nil, requestid=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @IsDebug = isdebug
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @RoutingSet = routingset
          @A2AConfig = a2aconfig
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @IsDebug = params['IsDebug']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgentMemoryEvolutionChange请求参数结构体
      class ModifyAgentMemoryEvolutionChangeRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param VersionId: Agent 版本 ID（十进制字符串，与 DescribeAgentVersionList 返回的一致）。必须属于该 Agent；记忆按版本隔离
        # @type VersionId: String
        # @param EvolutionId: 进化记录 ID（DescribeAgentMemoryEvolutionList / DescribeMemoryEvolutionReviewList 返回）
        # @type EvolutionId: String
        # @param ChangeId: 变更 ID（DescribeAgentMemoryEvolution 返回的 ChangeSet[].ChangeId）
        # @type ChangeId: String
        # @param Title: 新标题；未传不改；去除首尾空白后不能为空，最长 200 个字符
        # @type Title: String
        # @param Body: 新正文；未传不改；不能为空，最长 10000 个字符
        # @type Body: String
        # @param Rejected: true 驳回本条（本轮不发布）；false 取消驳回；未传不改
        # @type Rejected: Boolean
        # @param RejectReason: 驳回原因，只在 Rejected=true 时使用，最长 512 个字符（超出截断）
        # @type RejectReason: String
        # @param ConflictDecisionSet: 给本条变更下的冲突组选边；同一冲突组不能重复
        # @type ConflictDecisionSet: Array

        attr_accessor :AgentId, :VersionId, :EvolutionId, :ChangeId, :Title, :Body, :Rejected, :RejectReason, :ConflictDecisionSet

        def initialize(agentid=nil, versionid=nil, evolutionid=nil, changeid=nil, title=nil, body=nil, rejected=nil, rejectreason=nil, conflictdecisionset=nil)
          @AgentId = agentid
          @VersionId = versionid
          @EvolutionId = evolutionid
          @ChangeId = changeid
          @Title = title
          @Body = body
          @Rejected = rejected
          @RejectReason = rejectreason
          @ConflictDecisionSet = conflictdecisionset
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @EvolutionId = params['EvolutionId']
          @ChangeId = params['ChangeId']
          @Title = params['Title']
          @Body = params['Body']
          @Rejected = params['Rejected']
          @RejectReason = params['RejectReason']
          unless params['ConflictDecisionSet'].nil?
            @ConflictDecisionSet = []
            params['ConflictDecisionSet'].each do |i|
              memoryconflictdecision_tmp = MemoryConflictDecision.new
              memoryconflictdecision_tmp.deserialize(i)
              @ConflictDecisionSet << memoryconflictdecision_tmp
            end
          end
        end
      end

      # ModifyAgentMemoryEvolutionChange返回参数结构体
      class ModifyAgentMemoryEvolutionChangeResponse < TencentCloud::Common::AbstractModel
        # @param Change: 修正后的该条变更
        # @type Change: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.MemoryEvolutionChange`
        # @param UnconfirmedConflictGroupCount: 修正后这一轮仍未确认的冲突组数
        # @type UnconfirmedConflictGroupCount: Integer
        # @param RejectedChangeCount: 修正后这一轮被单条驳回的变更数
        # @type RejectedChangeCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Change, :UnconfirmedConflictGroupCount, :RejectedChangeCount, :RequestId

        def initialize(change=nil, unconfirmedconflictgroupcount=nil, rejectedchangecount=nil, requestid=nil)
          @Change = change
          @UnconfirmedConflictGroupCount = unconfirmedconflictgroupcount
          @RejectedChangeCount = rejectedchangecount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Change'].nil?
            @Change = MemoryEvolutionChange.new
            @Change.deserialize(params['Change'])
          end
          @UnconfirmedConflictGroupCount = params['UnconfirmedConflictGroupCount']
          @RejectedChangeCount = params['RejectedChangeCount']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgent请求参数结构体
      class ModifyAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param AgentName: <p>Agent 名称（可选，仅传递需要更新的字段）</p>
        # @type AgentName: String
        # @param Description: <p>Agent 描述（可选）</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL（可选）</p>
        # @type AvatarUrl: String
        # @param MemoryEnabled: <p>agent记忆功能开关</p>
        # @type MemoryEnabled: Boolean
        # @param MemoryEvolutionEnabled: <p>agent记忆进化开关</p>
        # @type MemoryEvolutionEnabled: Boolean

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :MemoryEnabled, :MemoryEvolutionEnabled

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, memoryenabled=nil, memoryevolutionenabled=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @MemoryEnabled = memoryenabled
          @MemoryEvolutionEnabled = memoryevolutionenabled
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @MemoryEnabled = params['MemoryEnabled']
          @MemoryEvolutionEnabled = params['MemoryEvolutionEnabled']
        end
      end

      # ModifyAgent返回参数结构体
      class ModifyAgentResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param AgentName: <p>Agent 名称</p>
        # @type AgentName: String
        # @param Description: <p>Agent 描述</p>
        # @type Description: String
        # @param AvatarUrl: <p>头像 URL</p>
        # @type AvatarUrl: String
        # @param IsDebug: <p>是否调试 Agent</p>
        # @type IsDebug: Boolean
        # @param CreatedTime: <p>创建时间（RFC3339）</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间（RFC3339）</p>
        # @type ModifiedTime: String
        # @param RoutingSet: <p>流量路由配置（VersionId 恒为字符串，防 JS 精度丢失）</p>
        # @type RoutingSet: Array
        # @param A2AConfig: <p>A2A 对外互通配置与注册态（只读回显；原四个平铺字段收进结构）</p>
        # @type A2AConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.A2AConfig`
        # @param AccountId: <p>绑定的 OneID 企业账号 ID。允许为空：未绑定的存量与新建 Agent 该字段缺省，绑定后回显绑定值</p>
        # @type AccountId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :IsDebug, :CreatedTime, :ModifiedTime, :RoutingSet, :A2AConfig, :AccountId, :RequestId

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, isdebug=nil, createdtime=nil, modifiedtime=nil, routingset=nil, a2aconfig=nil, accountid=nil, requestid=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @IsDebug = isdebug
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @RoutingSet = routingset
          @A2AConfig = a2aconfig
          @AccountId = accountid
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @IsDebug = params['IsDebug']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
          @AccountId = params['AccountId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgentRouting请求参数结构体
      class ModifyAgentRoutingRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param RoutingSet: 路由配置，覆盖式写入（与出参 AgentInfo.RoutingSet 命名对齐）
        # @type RoutingSet: Array

        attr_accessor :AgentId, :RoutingSet

        def initialize(agentid=nil, routingset=nil)
          @AgentId = agentid
          @RoutingSet = routingset
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
        end
      end

      # ModifyAgentRouting返回参数结构体
      class ModifyAgentRoutingResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: Agent 业务 ID
        # @type AgentId: String
        # @param AgentName: Agent 名称
        # @type AgentName: String
        # @param Description: Agent 描述
        # @type Description: String
        # @param AvatarUrl: 头像 URL
        # @type AvatarUrl: String
        # @param IsDebug: 是否调试 Agent
        # @type IsDebug: Boolean
        # @param CreatedTime: 创建时间（RFC3339）
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间（RFC3339）
        # @type ModifiedTime: String
        # @param RoutingSet: 流量路由配置（VersionId 恒为字符串，防 JS 精度丢失）
        # @type RoutingSet: Array
        # @param A2AConfig: A2A 对外互通配置与注册态（只读回显；原四个平铺字段收进结构）
        # @type A2AConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.A2AConfig`
        # @param AccountId: 绑定的 OneID 企业账号 ID。允许为空：未绑定的存量与新建 Agent 该字段缺省，绑定后回显绑定值
        # @type AccountId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :AgentName, :Description, :AvatarUrl, :IsDebug, :CreatedTime, :ModifiedTime, :RoutingSet, :A2AConfig, :AccountId, :RequestId

        def initialize(agentid=nil, agentname=nil, description=nil, avatarurl=nil, isdebug=nil, createdtime=nil, modifiedtime=nil, routingset=nil, a2aconfig=nil, accountid=nil, requestid=nil)
          @AgentId = agentid
          @AgentName = agentname
          @Description = description
          @AvatarUrl = avatarurl
          @IsDebug = isdebug
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @RoutingSet = routingset
          @A2AConfig = a2aconfig
          @AccountId = accountid
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @Description = params['Description']
          @AvatarUrl = params['AvatarUrl']
          @IsDebug = params['IsDebug']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          unless params['RoutingSet'].nil?
            @RoutingSet = []
            params['RoutingSet'].each do |i|
              routingitem_tmp = RoutingItem.new
              routingitem_tmp.deserialize(i)
              @RoutingSet << routingitem_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
          @AccountId = params['AccountId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgentSession请求参数结构体
      class ModifyAgentSessionRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID（必填）
        # @type SessionId: String
        # @param AgentId: Agent 业务 ID（必填），用于归属校验，必须与会话原绑定的 Agent 一致
        # @type AgentId: String
        # @param SessionName: 新的会话名称（可选）。去除首尾空白后需同时满足不超过 60 个字符且不超过 128 字节（约 42 个汉字），不允许纯空白；只在 SessionConfig 不传时必填
        # @type SessionName: String
        # @param SessionConfig: 会话级临时配置（可选），六类：Skills / Experts / Mcp / SystemPrompt / Model / Envs。
        # @type SessionConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfig`

        attr_accessor :SessionId, :AgentId, :SessionName, :SessionConfig

        def initialize(sessionid=nil, agentid=nil, sessionname=nil, sessionconfig=nil)
          @SessionId = sessionid
          @AgentId = agentid
          @SessionName = sessionname
          @SessionConfig = sessionconfig
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @SessionName = params['SessionName']
          unless params['SessionConfig'].nil?
            @SessionConfig = SessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
        end
      end

      # ModifyAgentSession返回参数结构体
      class ModifyAgentSessionResponse < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # @type SessionId: String
        # @param SessionName: 修改后的会话名称（已去除首尾空白）；只改配置时回显会话当前名称
        # @type SessionName: String
        # @param SessionConfigProcessed: 本次请求的 SessionConfig 是否已被服务端处理；请求带了配置且处理成功时为 true，未携带配置时缺省
        # @type SessionConfigProcessed: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SessionId, :SessionName, :SessionConfigProcessed, :RequestId

        def initialize(sessionid=nil, sessionname=nil, sessionconfigprocessed=nil, requestid=nil)
          @SessionId = sessionid
          @SessionName = sessionname
          @SessionConfigProcessed = sessionconfigprocessed
          @RequestId = requestid
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SessionName = params['SessionName']
          @SessionConfigProcessed = params['SessionConfigProcessed']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAgentVersion请求参数结构体
      class ModifyAgentVersionRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionId: <p>版本 ID（仅 default 或 test 版本可原地更新，prod 拒绝）</p>
        # @type VersionId: String
        # @param Manifest: <p>Manifest v2.0 原文（可选；Manifest / Model / Description / SandboxTemplateId / ConnectorSet 五个可选字段至少提供一个）</p>
        # @type Manifest: String
        # @param Model: <p>模型标识（可选）</p>
        # @type Model: String
        # @param Description: <p>版本变更说明（可选）</p>
        # @type Description: String
        # @param SandboxTemplateId: <p>沙箱模板 ID。可选，patch 语义：null 不修改；空串解绑（恢复系统默认模板）；非空时模板须属于当前企业且可用（未删除、状态正常）。</p>
        # @type SandboxTemplateId: String
        # @param ConnectorSet: <p>该版本最终绑定的连接器集合（全量覆盖语义）：缺省 = 本次不改动连接器绑定；空数组 = 解绑全部连接器；非空 = 物化为 manifest v2 mcp_servers 网关条目，manifest 中不在本集合内的连接器条目会被移除（解绑在服务端闭环，无需调用方改写 Manifest）</p>
        # @type ConnectorSet: Array

        attr_accessor :AgentId, :VersionId, :Manifest, :Model, :Description, :SandboxTemplateId, :ConnectorSet

        def initialize(agentid=nil, versionid=nil, manifest=nil, model=nil, description=nil, sandboxtemplateid=nil, connectorset=nil)
          @AgentId = agentid
          @VersionId = versionid
          @Manifest = manifest
          @Model = model
          @Description = description
          @SandboxTemplateId = sandboxtemplateid
          @ConnectorSet = connectorset
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @VersionId = params['VersionId']
          @Manifest = params['Manifest']
          @Model = params['Model']
          @Description = params['Description']
          @SandboxTemplateId = params['SandboxTemplateId']
          unless params['ConnectorSet'].nil?
            @ConnectorSet = []
            params['ConnectorSet'].each do |i|
              connectorrefinput_tmp = ConnectorRefInput.new
              connectorrefinput_tmp.deserialize(i)
              @ConnectorSet << connectorrefinput_tmp
            end
          end
        end
      end

      # ModifyAgentVersion返回参数结构体
      class ModifyAgentVersionResponse < TencentCloud::Common::AbstractModel
        # @param VersionId: <p>版本 ID</p>
        # @type VersionId: String
        # @param AgentId: <p>Agent 业务 ID</p>
        # @type AgentId: String
        # @param VersionName: <p>版本名称</p>
        # @type VersionName: String
        # @param VersionType: <p>版本类型：DEFAULT / TEST / PROD</p>
        # @type VersionType: String
        # @param Description: <p>版本变更说明</p>
        # @type Description: String
        # @param Model: <p>模型标识</p>
        # @type Model: String
        # @param Manifest: <p>Manifest v2.0 精简 manifest 原文（JSON 字符串）</p>
        # @type Manifest: String
        # @param Status: <p>版本状态：DRAFT / ENABLED / DISABLED</p>
        # @type Status: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ModifiedTime: <p>更新时间</p>
        # @type ModifiedTime: String
        # @param SandboxTemplateId: <p>绑定的沙箱模板 ID；未绑定时为空，创建会话沙箱使用系统默认模板。</p>
        # @type SandboxTemplateId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VersionId, :AgentId, :VersionName, :VersionType, :Description, :Model, :Manifest, :Status, :CreatedTime, :ModifiedTime, :SandboxTemplateId, :RequestId

        def initialize(versionid=nil, agentid=nil, versionname=nil, versiontype=nil, description=nil, model=nil, manifest=nil, status=nil, createdtime=nil, modifiedtime=nil, sandboxtemplateid=nil, requestid=nil)
          @VersionId = versionid
          @AgentId = agentid
          @VersionName = versionname
          @VersionType = versiontype
          @Description = description
          @Model = model
          @Manifest = manifest
          @Status = status
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @SandboxTemplateId = sandboxtemplateid
          @RequestId = requestid
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @AgentId = params['AgentId']
          @VersionName = params['VersionName']
          @VersionType = params['VersionType']
          @Description = params['Description']
          @Model = params['Model']
          @Manifest = params['Manifest']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @SandboxTemplateId = params['SandboxTemplateId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyScheduledTask请求参数结构体
      class ModifyScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param Description: <p>任务描述</p>
        # @type Description: String
        # @param AgentConfig: <p>任务关联的 Agent 配置</p>
        # @type AgentConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.AgentConfig`
        # @param CronExpr: <p>Cron 表达式</p>
        # @type CronExpr: String
        # @param Status: <p>任务状态：ACTIVE（启用）/ PAUSED（暂停）/ DISABLED（停用）</p>
        # @type Status: String
        # @param EffectiveStart: <p>生效日期开始时间（YYYY-MM-DD 格式），传空串清除，不传保持原值</p>
        # @type EffectiveStart: String
        # @param EffectiveEnd: <p>生效日期结束时间（YYYY-MM-DD 格式），传空串清除，不传保持原值</p>
        # @type EffectiveEnd: String
        # @param DeliveryTargetSet: <p>投递目标集合（部分更新时整体替换）</p>
        # @type DeliveryTargetSet: Array

        attr_accessor :TaskId, :TaskName, :Description, :AgentConfig, :CronExpr, :Status, :EffectiveStart, :EffectiveEnd, :DeliveryTargetSet

        def initialize(taskid=nil, taskname=nil, description=nil, agentconfig=nil, cronexpr=nil, status=nil, effectivestart=nil, effectiveend=nil, deliverytargetset=nil)
          @TaskId = taskid
          @TaskName = taskname
          @Description = description
          @AgentConfig = agentconfig
          @CronExpr = cronexpr
          @Status = status
          @EffectiveStart = effectivestart
          @EffectiveEnd = effectiveend
          @DeliveryTargetSet = deliverytargetset
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @Description = params['Description']
          unless params['AgentConfig'].nil?
            @AgentConfig = AgentConfig.new
            @AgentConfig.deserialize(params['AgentConfig'])
          end
          @CronExpr = params['CronExpr']
          @Status = params['Status']
          @EffectiveStart = params['EffectiveStart']
          @EffectiveEnd = params['EffectiveEnd']
          unless params['DeliveryTargetSet'].nil?
            @DeliveryTargetSet = []
            params['DeliveryTargetSet'].each do |i|
              deliverytarget_tmp = DeliveryTarget.new
              deliverytarget_tmp.deserialize(i)
              @DeliveryTargetSet << deliverytarget_tmp
            end
          end
        end
      end

      # ModifyScheduledTask返回参数结构体
      class ModifyScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RequestId

        def initialize(requestid=nil)
          @RequestId = requestid
        end

        def deserialize(params)
          @RequestId = params['RequestId']
        end
      end

      # 路由项
      class RoutingItem < TencentCloud::Common::AbstractModel
        # @param VersionId: 版本 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param Weight: 权重，(0, 1] 之间的浮点百分比
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Weight: Float

        attr_accessor :VersionId, :Weight

        def initialize(versionid=nil, weight=nil)
          @VersionId = versionid
          @Weight = weight
        end

        def deserialize(params)
          @VersionId = params['VersionId']
          @Weight = params['Weight']
        end
      end

      # 定时任务执行聚合统计
      class ScheduledTaskLogStats < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总执行次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param SuccessCount: <p>成功次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessCount: Integer
        # @param FailedCount: <p>失败次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedCount: Integer
        # @param AvgDurationMs: <p>平均执行时长（毫秒）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvgDurationMs: Integer

        attr_accessor :TotalCount, :SuccessCount, :FailedCount, :AvgDurationMs

        def initialize(totalcount=nil, successcount=nil, failedcount=nil, avgdurationms=nil)
          @TotalCount = totalcount
          @SuccessCount = successcount
          @FailedCount = failedcount
          @AvgDurationMs = avgdurationms
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @SuccessCount = params['SuccessCount']
          @FailedCount = params['FailedCount']
          @AvgDurationMs = params['AvgDurationMs']
        end
      end

      # 定时任务执行日志列表项
      class ScheduledTaskLogSummary < TencentCloud::Common::AbstractModel
        # @param LogId: <p>执行日志 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogId: String
        # @param TaskKey: <p>任务唯一标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskKey: String
        # @param TriggerType: <p>触发类型：MANUAL（手动）/ CRON（定时）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerType: String
        # @param Status: <p>执行状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param StartTime: <p>开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param DurationMs: <p>执行时长（毫秒）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DurationMs: Integer
        # @param DeliveryStatus: <p>投递状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeliveryStatus: String
        # @param SessionId: <p>关联会话 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionId: String
        # @param ErrorMessage: <p>失败原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param SessionName: <p>会话名称（AgentOS 侧生成的 AI 标题 / 用户改名）；缺失时为空，调用方可兜底展示 SessionId 后缀</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionName: String
        # @param Result: <p>执行结果预览（前 50 字符），仅用于列表页展示；完整结果请调用 DescribeScheduledTaskLog</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: String
        # @param Creator: <p>日志所属任务的创建者（内部用户 UUID，与过滤条件 UserId 同源）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String

        attr_accessor :LogId, :TaskKey, :TriggerType, :Status, :StartTime, :EndTime, :DurationMs, :DeliveryStatus, :SessionId, :ErrorMessage, :SessionName, :Result, :Creator

        def initialize(logid=nil, taskkey=nil, triggertype=nil, status=nil, starttime=nil, endtime=nil, durationms=nil, deliverystatus=nil, sessionid=nil, errormessage=nil, sessionname=nil, result=nil, creator=nil)
          @LogId = logid
          @TaskKey = taskkey
          @TriggerType = triggertype
          @Status = status
          @StartTime = starttime
          @EndTime = endtime
          @DurationMs = durationms
          @DeliveryStatus = deliverystatus
          @SessionId = sessionid
          @ErrorMessage = errormessage
          @SessionName = sessionname
          @Result = result
          @Creator = creator
        end

        def deserialize(params)
          @LogId = params['LogId']
          @TaskKey = params['TaskKey']
          @TriggerType = params['TriggerType']
          @Status = params['Status']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @DurationMs = params['DurationMs']
          @DeliveryStatus = params['DeliveryStatus']
          @SessionId = params['SessionId']
          @ErrorMessage = params['ErrorMessage']
          @SessionName = params['SessionName']
          @Result = params['Result']
          @Creator = params['Creator']
        end
      end

      # 定时任务列表项
      class ScheduledTaskSummary < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskKey: <p>任务唯一标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskKey: String
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param AgentId: <p>关联 Agent ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String
        # @param CronExpr: <p>Cron 表达式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CronExpr: String
        # @param Status: <p>任务状态：ACTIVE（启用）/ PAUSED（暂停）/ DISABLED（停用）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param LastRunTime: <p>最近执行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastRunTime: String
        # @param NextRunTime: <p>下次执行时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextRunTime: String
        # @param CreatedTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param AgentConfig: <p>任务 Agent 配置（Prompt/Model/AgentId）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentConfig: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.AgentConfig`
        # @param Description: <p>任务描述，与 DescribeScheduledTask 详情同源；有描述返回原文，无描述返回空字符串并保留该键，最长 2000 字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param FrequencyType: <p>调度类型：CRON（周期）/ ONCE（单次）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrequencyType: String
        # @param ScheduleDesc: <p>人类可读的调度描述，按请求语言本地化（如 每天 09:00 / Daily at 09:00）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduleDesc: String
        # @param Creator: <p>任务创建者（内部用户 UUID，与过滤条件 UserId 同源）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String

        attr_accessor :TaskId, :TaskKey, :TaskName, :AgentId, :CronExpr, :Status, :LastRunTime, :NextRunTime, :CreatedTime, :AgentConfig, :Description, :FrequencyType, :ScheduleDesc, :Creator

        def initialize(taskid=nil, taskkey=nil, taskname=nil, agentid=nil, cronexpr=nil, status=nil, lastruntime=nil, nextruntime=nil, createdtime=nil, agentconfig=nil, description=nil, frequencytype=nil, scheduledesc=nil, creator=nil)
          @TaskId = taskid
          @TaskKey = taskkey
          @TaskName = taskname
          @AgentId = agentid
          @CronExpr = cronexpr
          @Status = status
          @LastRunTime = lastruntime
          @NextRunTime = nextruntime
          @CreatedTime = createdtime
          @AgentConfig = agentconfig
          @Description = description
          @FrequencyType = frequencytype
          @ScheduleDesc = scheduledesc
          @Creator = creator
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskKey = params['TaskKey']
          @TaskName = params['TaskName']
          @AgentId = params['AgentId']
          @CronExpr = params['CronExpr']
          @Status = params['Status']
          @LastRunTime = params['LastRunTime']
          @NextRunTime = params['NextRunTime']
          @CreatedTime = params['CreatedTime']
          unless params['AgentConfig'].nil?
            @AgentConfig = AgentConfig.new
            @AgentConfig.deserialize(params['AgentConfig'])
          end
          @Description = params['Description']
          @FrequencyType = params['FrequencyType']
          @ScheduleDesc = params['ScheduleDesc']
          @Creator = params['Creator']
        end
      end

      # 会话物料结构
      class SessionArtifactDetail < TencentCloud::Common::AbstractModel
        # @param ArtifactId: <p>物料ID</p>
        # @type ArtifactId: String
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param AgentId: <p>AgentID</p>
        # @type AgentId: String
        # @param FileName: <p>文件名</p>
        # @type FileName: String
        # @param FilePath: <p>文件沙箱内路径</p>
        # @type FilePath: String
        # @param FileSizeBytes: <p>文件字节数</p>
        # @type FileSizeBytes: Integer
        # @param FileSha256: <p>文件摘要值(Sha256)</p>
        # @type FileSha256: String
        # @param Status: <p>物料状态</p><p>枚举值：</p><ul><li>PENDING： 处理中</li><li>READY： 准备完毕</li><li>FAILED： 失败</li></ul>
        # @type Status: String
        # @param CreatedTime: <p>创建时间</p><p>参数格式：RFC3339 UTC</p>
        # @type CreatedTime: String
        # @param UploadedTime: <p>更新时间</p><p>参数格式：RFC3339 UTC</p>
        # @type UploadedTime: String
        # @param ExpiredTime: <p>过期时间</p><p>参数格式：RFC3339 UTC</p>
        # @type ExpiredTime: String

        attr_accessor :ArtifactId, :SessionId, :AgentId, :FileName, :FilePath, :FileSizeBytes, :FileSha256, :Status, :CreatedTime, :UploadedTime, :ExpiredTime

        def initialize(artifactid=nil, sessionid=nil, agentid=nil, filename=nil, filepath=nil, filesizebytes=nil, filesha256=nil, status=nil, createdtime=nil, uploadedtime=nil, expiredtime=nil)
          @ArtifactId = artifactid
          @SessionId = sessionid
          @AgentId = agentid
          @FileName = filename
          @FilePath = filepath
          @FileSizeBytes = filesizebytes
          @FileSha256 = filesha256
          @Status = status
          @CreatedTime = createdtime
          @UploadedTime = uploadedtime
          @ExpiredTime = expiredtime
        end

        def deserialize(params)
          @ArtifactId = params['ArtifactId']
          @SessionId = params['SessionId']
          @AgentId = params['AgentId']
          @FileName = params['FileName']
          @FilePath = params['FilePath']
          @FileSizeBytes = params['FileSizeBytes']
          @FileSha256 = params['FileSha256']
          @Status = params['Status']
          @CreatedTime = params['CreatedTime']
          @UploadedTime = params['UploadedTime']
          @ExpiredTime = params['ExpiredTime']
        end
      end

      # 会话级临时配置（可选），六类：Skills / Experts / Mcp / SystemPrompt / Model / Envs；只叠加到当前会话，不改 Agent 发布版本、不影响其他会话。
      class SessionConfig < TencentCloud::Common::AbstractModel
        # @param Skills: 会话级 Skill 声明集合；不传=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Skills: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigSkillSet`
        # @param Experts: 会话级专家声明集合；不传=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Experts: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigExpertSet`
        # @param Mcp: 会话级 MCP 声明集合（connectorId 简写或自定义 mcpJson）；不传=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mcp: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigMCPSet`
        # @param SystemPrompt: 会话级系统提示词调整；不传=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SystemPrompt: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigSystemPrompt`
        # @param Model: 会话级临时模型覆盖（单值，只有覆盖语义）；空串=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: String
        # @param Envs: 会话级环境变量集合；不传=不动
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Envs: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigEnvSet`

        attr_accessor :Skills, :Experts, :Mcp, :SystemPrompt, :Model, :Envs

        def initialize(skills=nil, experts=nil, mcp=nil, systemprompt=nil, model=nil, envs=nil)
          @Skills = skills
          @Experts = experts
          @Mcp = mcp
          @SystemPrompt = systemprompt
          @Model = model
          @Envs = envs
        end

        def deserialize(params)
          unless params['Skills'].nil?
            @Skills = SessionConfigSkillSet.new
            @Skills.deserialize(params['Skills'])
          end
          unless params['Experts'].nil?
            @Experts = SessionConfigExpertSet.new
            @Experts.deserialize(params['Experts'])
          end
          unless params['Mcp'].nil?
            @Mcp = SessionConfigMCPSet.new
            @Mcp.deserialize(params['Mcp'])
          end
          unless params['SystemPrompt'].nil?
            @SystemPrompt = SessionConfigSystemPrompt.new
            @SystemPrompt.deserialize(params['SystemPrompt'])
          end
          @Model = params['Model']
          unless params['Envs'].nil?
            @Envs = SessionConfigEnvSet.new
            @Envs.deserialize(params['Envs'])
          end
        end
      end

      # 一条会话级环境变量
      class SessionConfigEnv < TencentCloud::Common::AbstractModel
        # @param Key: 环境变量名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 环境变量值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
        end
      end

      # 会话级环境变量集合
      class SessionConfigEnvSet < TencentCloud::Common::AbstractModel
        # @param Mode: append（默认）| override；env 仅同 key 覆盖
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: String
        # @param Items: 环境变量条目列表；缺省=不动，[]=按 mode 执行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Mode, :Items

        def initialize(mode=nil, items=nil)
          @Mode = mode
          @Items = items
        end

        def deserialize(params)
          @Mode = params['Mode']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionconfigenv_tmp = SessionConfigEnv.new
              sessionconfigenv_tmp.deserialize(i)
              @Items << sessionconfigenv_tmp
            end
          end
        end
      end

      # 一条会话级专家声明
      class SessionConfigExpert < TencentCloud::Common::AbstractModel
        # @param Id: 专家标识（必填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Source: 专家来源：market（市场/内置）| custom（本企业自建），空=market
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: String

        attr_accessor :Id, :Source

        def initialize(id=nil, source=nil)
          @Id = id
          @Source = source
        end

        def deserialize(params)
          @Id = params['Id']
          @Source = params['Source']
        end
      end

      # 会话级专家声明集合
      class SessionConfigExpertSet < TencentCloud::Common::AbstractModel
        # @param Mode: append（默认）追加 | override 覆盖
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: String
        # @param Items: 专家条目列表；缺省=不动，[]=按 mode 执行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Mode, :Items

        def initialize(mode=nil, items=nil)
          @Mode = mode
          @Items = items
        end

        def deserialize(params)
          @Mode = params['Mode']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionconfigexpert_tmp = SessionConfigExpert.new
              sessionconfigexpert_tmp.deserialize(i)
              @Items << sessionconfigexpert_tmp
            end
          end
        end
      end

      # 一条会话级 MCP 声明，connectorId 与 name+mcpJson 二选一
      class SessionConfigMCP < TencentCloud::Common::AbstractModel
        # @param ConnectorId: 连接器 id（简写形态必填，与 mcpJson 互斥）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectorId: String
        # @param Name: 条目名（自定义形态必填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param McpJson: 自定义 MCP 配置原文（对象形态，≤64KB，{"mcpServers":{...}}）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type McpJson: :class:`Tencentcloud::Workbuddyenterprise.v20260709.models.SessionConfigMCPJson`

        attr_accessor :ConnectorId, :Name, :McpJson

        def initialize(connectorid=nil, name=nil, mcpjson=nil)
          @ConnectorId = connectorid
          @Name = name
          @McpJson = mcpjson
        end

        def deserialize(params)
          @ConnectorId = params['ConnectorId']
          @Name = params['Name']
          unless params['McpJson'].nil?
            @McpJson = SessionConfigMCPJson.new
            @McpJson.deserialize(params['McpJson'])
          end
        end
      end

      # 自定义 MCP 配置原文（JSON 对象，仅允许 mcpServers，形如 {"mcpServers":{...}}）
      class SessionConfigMCPJson < TencentCloud::Common::AbstractModel
        # @param McpServers: mcpServers 映射（JSON Map：key 为 server 名，value 为 {type,url,headers} 对象）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type McpServers: String

        attr_accessor :McpServers

        def initialize(mcpservers=nil)
          @McpServers = mcpservers
        end

        def deserialize(params)
          @McpServers = params['McpServers']
        end
      end

      # 会话级 MCP 声明集合
      class SessionConfigMCPSet < TencentCloud::Common::AbstractModel
        # @param Mode: append（默认）追加 | override 覆盖
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: String
        # @param Items: MCP 条目列表；缺省=不动，[]=按 mode 执行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Mode, :Items

        def initialize(mode=nil, items=nil)
          @Mode = mode
          @Items = items
        end

        def deserialize(params)
          @Mode = params['Mode']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionconfigmcp_tmp = SessionConfigMCP.new
              sessionconfigmcp_tmp.deserialize(i)
              @Items << sessionconfigmcp_tmp
            end
          end
        end
      end

      # 一条会话级 Skill 声明
      class SessionConfigSkill < TencentCloud::Common::AbstractModel
        # @param Type: 资源来源：builtin（平台内置/市场）| custom（本企业自建）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Id: 资源标识（必填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Version: 期望版本（可选，空=最新可用）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param AuthEnterpriseId: 授权方企业 ID（仅 authorized 使用，本期保留字段）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthEnterpriseId: String

        attr_accessor :Type, :Id, :Version, :AuthEnterpriseId

        def initialize(type=nil, id=nil, version=nil, authenterpriseid=nil)
          @Type = type
          @Id = id
          @Version = version
          @AuthEnterpriseId = authenterpriseid
        end

        def deserialize(params)
          @Type = params['Type']
          @Id = params['Id']
          @Version = params['Version']
          @AuthEnterpriseId = params['AuthEnterpriseId']
        end
      end

      # 会话级 Skill 声明集合
      class SessionConfigSkillSet < TencentCloud::Common::AbstractModel
        # @param Mode: append（默认）追加 | override 覆盖
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: String
        # @param Items: Skill 条目列表；缺省=不动，[]=按 mode 执行
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Mode, :Items

        def initialize(mode=nil, items=nil)
          @Mode = mode
          @Items = items
        end

        def deserialize(params)
          @Mode = params['Mode']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionconfigskill_tmp = SessionConfigSkill.new
              sessionconfigskill_tmp.deserialize(i)
              @Items << sessionconfigskill_tmp
            end
          end
        end
      end

      # 会话级系统提示词调整
      class SessionConfigSystemPrompt < TencentCloud::Common::AbstractModel
        # @param Mode: append（默认，拼在基础 SP 之后）| replace（整体替换基础 SP）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: String
        # @param Content: 追加或替换的内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String

        attr_accessor :Mode, :Content

        def initialize(mode=nil, content=nil)
          @Mode = mode
          @Content = content
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Content = params['Content']
        end
      end

      # 会话列表项
      class SessionItem < TencentCloud::Common::AbstractModel
        # @param SessionId: 会话 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionId: String
        # @param SessionName: 会话名称（AI 生成标题或用户改名；缺失时为空）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionName: String
        # @param AgentId: Agent 业务 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentId: String
        # @param AgentName: Agent 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentName: String
        # @param VersionName: 会话使用的版本名称（与 VersionId 区分：此为版本名，非 ID；原 AgentVersion）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionName: String
        # @param VersionId: 会话使用的 Agent 版本 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String
        # @param Status: 会话状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Creator: 创建者 Uin
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String
        # @param Source: 会话来源
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: String
        # @param CreatedTime: 创建时间（RFC3339）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedTime: String
        # @param ModifiedTime: 更新时间（RFC3339）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String

        attr_accessor :SessionId, :SessionName, :AgentId, :AgentName, :VersionName, :VersionId, :Status, :Creator, :Source, :CreatedTime, :ModifiedTime

        def initialize(sessionid=nil, sessionname=nil, agentid=nil, agentname=nil, versionname=nil, versionid=nil, status=nil, creator=nil, source=nil, createdtime=nil, modifiedtime=nil)
          @SessionId = sessionid
          @SessionName = sessionname
          @AgentId = agentid
          @AgentName = agentname
          @VersionName = versionname
          @VersionId = versionid
          @Status = status
          @Creator = creator
          @Source = source
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @SessionName = params['SessionName']
          @AgentId = params['AgentId']
          @AgentName = params['AgentName']
          @VersionName = params['VersionName']
          @VersionId = params['VersionId']
          @Status = params['Status']
          @Creator = params['Creator']
          @Source = params['Source']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
        end
      end

      # 全局技能计数
      class SkillCounts < TencentCloud::Common::AbstractModel
        # @param Builtin: 内置技能数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Builtin: Integer
        # @param Custom: 自建技能数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Custom: Integer
        # @param Total: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer

        attr_accessor :Builtin, :Custom, :Total

        def initialize(builtin=nil, custom=nil, total=nil)
          @Builtin = builtin
          @Custom = custom
          @Total = total
        end

        def deserialize(params)
          @Builtin = params['Builtin']
          @Custom = params['Custom']
          @Total = params['Total']
        end
      end

      # Skill 列表项（按列表页展示裁剪：名称/版本/描述/状态/操作五列 + 编排所需的 Source 与 DownloadUrl）
      class SkillItem < TencentCloud::Common::AbstractModel
        # @param Source: <p>技能来源：builtin、custom</p>
        # @type Source: String
        # @param Name: <p>slug（仅 custom 返回）</p>
        # @type Name: String
        # @param DisplayName: <p>展示名</p>
        # @type DisplayName: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Icon: <p>图标 URL</p>
        # @type Icon: String
        # @param Enabled: <p>是否启用</p>
        # @type Enabled: Boolean
        # @param DownloadUrl: <p>下载 URL</p>
        # @type DownloadUrl: String
        # @param SkillId: <p>技能标识</p>
        # @type SkillId: String
        # @param SkillVersion: <p>当前生效版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SkillVersion: String
        # @param CreateTime: <p>创建时间</p><p>参数格式：YYYY-mm-dd HH:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：YYYY-mm-dd HH:mm:ss</p>
        # @type UpdateTime: String
        # @param Status: <p>启停状态：enabled、disabled</p>
        # @type Status: String
        # @param ScanStatus: <p>扫描状态</p><p>枚举值：</p><ul><li>CHECKING： 检查中</li><li>INVALID： 失效</li><li>READY： 已准备</li></ul>
        # @type ScanStatus: String

        attr_accessor :Source, :Name, :DisplayName, :Description, :Icon, :Enabled, :DownloadUrl, :SkillId, :SkillVersion, :CreateTime, :UpdateTime, :Status, :ScanStatus

        def initialize(source=nil, name=nil, displayname=nil, description=nil, icon=nil, enabled=nil, downloadurl=nil, skillid=nil, skillversion=nil, createtime=nil, updatetime=nil, status=nil, scanstatus=nil)
          @Source = source
          @Name = name
          @DisplayName = displayname
          @Description = description
          @Icon = icon
          @Enabled = enabled
          @DownloadUrl = downloadurl
          @SkillId = skillid
          @SkillVersion = skillversion
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @ScanStatus = scanstatus
        end

        def deserialize(params)
          @Source = params['Source']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Description = params['Description']
          @Icon = params['Icon']
          @Enabled = params['Enabled']
          @DownloadUrl = params['DownloadUrl']
          @SkillId = params['SkillId']
          @SkillVersion = params['SkillVersion']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @ScanStatus = params['ScanStatus']
        end
      end

      # 投递目标配置，按 Type 选用不同字段组
      class TargetOptions < TencentCloud::Common::AbstractModel
        # @param ChannelType: <p>渠道类型（BOT_CHANNEL 必填）：FEISHU / DINGTALK / QQ / WECOM_NEW / WECOM_AIBOT / WECHAT_KF</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelType: String
        # @param ChannelId: <p>渠道标识（BOT_CHANNEL 必填）：飞书 appId / 钉钉 appKey / QQ appId / 企微 corpId:agentId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelId: String
        # @param Url: <p>回调 URL（WEBHOOK 必填）：仅允许 http/https，禁止内网地址（SSRF 防护）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Url: String
        # @param Headers: <p>自定义请求头列表，与默认 Content-Type: application/json 合并</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Headers: Array
        # @param Secret: <p>HMAC-SHA256 签名密钥（WEBHOOK 可选）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Secret: String
        # @param RecipientIdSet: <p>接收目标 ID 集合（群 ID / 用户 ID / 频道 ID），BOT_CHANNEL 模式必填，至少一个</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecipientIdSet: Array

        attr_accessor :ChannelType, :ChannelId, :Url, :Headers, :Secret, :RecipientIdSet

        def initialize(channeltype=nil, channelid=nil, url=nil, headers=nil, secret=nil, recipientidset=nil)
          @ChannelType = channeltype
          @ChannelId = channelid
          @Url = url
          @Headers = headers
          @Secret = secret
          @RecipientIdSet = recipientidset
        end

        def deserialize(params)
          @ChannelType = params['ChannelType']
          @ChannelId = params['ChannelId']
          @Url = params['Url']
          unless params['Headers'].nil?
            @Headers = []
            params['Headers'].each do |i|
              header_tmp = Header.new
              header_tmp.deserialize(i)
              @Headers << header_tmp
            end
          end
          @Secret = params['Secret']
          @RecipientIdSet = params['RecipientIdSet']
        end
      end

      # Token用量
      class TokenUsage < TencentCloud::Common::AbstractModel
        # @param InputTokens: <p>输入Token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputTokens: Integer
        # @param OutputTokens: <p>输出Token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputTokens: Integer
        # @param TotalTokens: <p>总Token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalTokens: Integer
        # @param Scope: <p>统计口径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scope: String

        attr_accessor :InputTokens, :OutputTokens, :TotalTokens, :Scope

        def initialize(inputtokens=nil, outputtokens=nil, totaltokens=nil, scope=nil)
          @InputTokens = inputtokens
          @OutputTokens = outputtokens
          @TotalTokens = totaltokens
          @Scope = scope
        end

        def deserialize(params)
          @InputTokens = params['InputTokens']
          @OutputTokens = params['OutputTokens']
          @TotalTokens = params['TotalTokens']
          @Scope = params['Scope']
        end
      end

      # TriggerScheduledTask请求参数结构体
      class TriggerScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务 ID</p>
        # @type TaskId: String
        # @param OverridePrompt: <p>覆盖 Prompt，为空则使用任务原 Prompt</p>
        # @type OverridePrompt: String

        attr_accessor :TaskId, :OverridePrompt

        def initialize(taskid=nil, overrideprompt=nil)
          @TaskId = taskid
          @OverridePrompt = overrideprompt
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @OverridePrompt = params['OverridePrompt']
        end
      end

      # TriggerScheduledTask返回参数结构体
      class TriggerScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param LogId: <p>本次触发产生的执行日志 ID</p>
        # @type LogId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogId, :RequestId

        def initialize(logid=nil, requestid=nil)
          @LogId = logid
          @RequestId = requestid
        end

        def deserialize(params)
          @LogId = params['LogId']
          @RequestId = params['RequestId']
        end
      end

      # UnbindExternalAgent请求参数结构体
      class UnbindExternalAgentRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: TMA managed agent 业务 ID
        # @type AgentId: String
        # @param A2AAgentId: 已绑定的外部 A2A agent ID
        # @type A2AAgentId: String
        # @param BindingId: 绑定记录 ID（自增 ID 字符串）
        # @type BindingId: String
        # @param VersionId: 版本 ID
        # @type VersionId: String

        attr_accessor :AgentId, :A2AAgentId, :BindingId, :VersionId

        def initialize(agentid=nil, a2aagentid=nil, bindingid=nil, versionid=nil)
          @AgentId = agentid
          @A2AAgentId = a2aagentid
          @BindingId = bindingid
          @VersionId = versionid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @A2AAgentId = params['A2AAgentId']
          @BindingId = params['BindingId']
          @VersionId = params['VersionId']
        end
      end

      # UnbindExternalAgent返回参数结构体
      class UnbindExternalAgentResponse < TencentCloud::Common::AbstractModel
        # @param Status: 操作结果状态（大写枚举）：BOUND=已绑定 / UNBOUND=已解绑
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :RequestId

        def initialize(status=nil, requestid=nil)
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # 直传 PUT 需要原样携带的请求头
      class UploadHeader < TencentCloud::Common::AbstractModel
        # @param Name: <p>请求头名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: <p>请求头取值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String

        attr_accessor :Name, :Value

        def initialize(name=nil, value=nil)
          @Name = name
          @Value = value
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
        end
      end

      # UploadSessionAttachment请求参数结构体
      class UploadSessionAttachmentRequest < TencentCloud::Common::AbstractModel
        # @param SessionId: <p>目标会话 ID。内容、登记、确认三种模式都必须传。</p>
        # @type SessionId: String
        # @param FileName: <p>文件名，含扩展名；服务端只取 basename，会剥掉路径。内容模式与登记模式必填，确认模式可省略。</p>
        # @type FileName: String
        # @param FileContent: <p>文件原始字节的标准 Base64（去掉 data:...;base64, 前缀），空字符串表示空文件。仅内容模式使用：与 FileSize、ArtifactId 三者互斥。受云 API 请求包 10 MB 限制，原文件约 7.5 MB 以内；更大的文件改用 FileSize 登记直传。</p>
        # @type FileContent: String
        # @param FileSize: <p>登记模式必填：声明的文件字节数，必须与实际上传的字节数一致，也是直传 PUT 的长度约束。与 FileContent、ArtifactId 互斥。超过服务端上限返回 InvalidParameterValue.AttachmentTooLarge。</p>
        # @type FileSize: Integer
        # @param ArtifactId: <p>确认模式必填：登记步骤返回的产物 ID。确认成功后该 ID 才能随 ACP session/prompt 引用。与 FileContent、FileSize 互斥；同一 ID 可重复确认（幂等）。</p>
        # @type ArtifactId: String
        # @param ContentType: <p>文件 MIME 类型，未知时可省略，省略时按扩展名推断。登记模式下该值写入直传签名，PUT 时必须原样带上同一个值，否则存储拒绝。</p>
        # @type ContentType: String

        attr_accessor :SessionId, :FileName, :FileContent, :FileSize, :ArtifactId, :ContentType

        def initialize(sessionid=nil, filename=nil, filecontent=nil, filesize=nil, artifactid=nil, contenttype=nil)
          @SessionId = sessionid
          @FileName = filename
          @FileContent = filecontent
          @FileSize = filesize
          @ArtifactId = artifactid
          @ContentType = contenttype
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @FileName = params['FileName']
          @FileContent = params['FileContent']
          @FileSize = params['FileSize']
          @ArtifactId = params['ArtifactId']
          @ContentType = params['ContentType']
        end
      end

      # UploadSessionAttachment返回参数结构体
      class UploadSessionAttachmentResponse < TencentCloud::Common::AbstractModel
        # @param ArtifactId: <p>会话产物 ID，随 ACP session/prompt 的 _meta[&quot;codebuddy.ai&quot;].artifactIds 下发；三种模式都会返回。</p>
        # @type ArtifactId: String
        # @param UploadUrl: <p>仅登记模式返回：COS 预签名上传地址。含签名凭据，禁止写日志或持久化。前端对该地址发 PUT，body 为文件本身。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UploadUrl: String
        # @param UploadHeaders: <p>仅登记模式返回：PUT 必须原样携带的请求头。当前只含 Content-Type；Content-Length 由浏览器自动生成，其值必须等于登记时的 FileSize。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UploadHeaders: Array
        # @param UploadExpiredTime: <p>仅登记模式返回：UploadUrl 的失效时间，RFC3339 UTC，默认登记后 30 分钟。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UploadExpiredTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ArtifactId, :UploadUrl, :UploadHeaders, :UploadExpiredTime, :RequestId

        def initialize(artifactid=nil, uploadurl=nil, uploadheaders=nil, uploadexpiredtime=nil, requestid=nil)
          @ArtifactId = artifactid
          @UploadUrl = uploadurl
          @UploadHeaders = uploadheaders
          @UploadExpiredTime = uploadexpiredtime
          @RequestId = requestid
        end

        def deserialize(params)
          @ArtifactId = params['ArtifactId']
          @UploadUrl = params['UploadUrl']
          unless params['UploadHeaders'].nil?
            @UploadHeaders = []
            params['UploadHeaders'].each do |i|
              uploadheader_tmp = UploadHeader.new
              uploadheader_tmp.deserialize(i)
              @UploadHeaders << uploadheader_tmp
            end
          end
          @UploadExpiredTime = params['UploadExpiredTime']
          @RequestId = params['RequestId']
        end
      end

    end
  end
end

