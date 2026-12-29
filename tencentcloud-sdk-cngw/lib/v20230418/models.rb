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
  module Cngw
    module V20230418
      # AI 网关 ACL 授权主体（Consumer / ConsumerGroup 共用结构），用于响应中回显 Id + Name，减少前端多次查询调用
      class AIGWACLSubject < TencentCloud::Common::AbstractModel
        # @param Id: <p>鉴权主体ID</p>
        # @type Id: String
        # @param Name: <p>鉴权主体名称</p>
        # @type Name: String

        attr_accessor :Id, :Name

        def initialize(id=nil, name=nil)
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # 数据库探测信息
      class AIGWAISourceProbeInfo < TencentCloud::Common::AbstractModel
        # @param Version: <p>探测到的数据库服务端版本</p>
        # @type Version: String
        # @param LatencyMs: <p>本次探测的连接耗时（毫秒）</p>
        # @type LatencyMs: Integer

        attr_accessor :Version, :LatencyMs

        def initialize(version=nil, latencyms=nil)
          @Version = version
          @LatencyMs = latencyms
        end

        def deserialize(params)
          @Version = params['Version']
          @LatencyMs = params['LatencyMs']
        end
      end

      # aksk类型密钥
      class AIGWAKSKCredentialConfig < TencentCloud::Common::AbstractModel
        # @param AccessKeyId: <p>AccessKeyId</p>
        # @type AccessKeyId: String
        # @param SecretAccessKey: <p>SecretAccessKey</p>
        # @type SecretAccessKey: String

        attr_accessor :AccessKeyId, :SecretAccessKey

        def initialize(accesskeyid=nil, secretaccesskey=nil)
          @AccessKeyId = accesskeyid
          @SecretAccessKey = secretaccesskey
        end

        def deserialize(params)
          @AccessKeyId = params['AccessKeyId']
          @SecretAccessKey = params['SecretAccessKey']
        end
      end

      # 模型和供应商明细
      class AIGWAllowedModel < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型名称。</p>
        # @type Model: String
        # @param Provider: <p>模型供应商标识；请求按所属接口要求填写，历史响应可能省略。</p>
        # @type Provider: String

        attr_accessor :Model, :Provider

        def initialize(model=nil, provider=nil)
          @Model = model
          @Provider = provider
        end

        def deserialize(params)
          @Model = params['Model']
          @Provider = params['Provider']
        end
      end

      # AI网关授权模型访问范围
      class AIGWAuthModelScopeItem < TencentCloud::Common::AbstractModel
        # @param PrincipalId: <p>授权主体 ID，如消费者组、消费者</p>
        # @type PrincipalId: String
        # @param PrincipalName: <p>授权主体名称，如消费者组、消费者</p>
        # @type PrincipalName: String
        # @param ModelScope: <p>模型范围原始配置</p>
        # @type ModelScope: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelScope`
        # @param EffectiveModelNames: <p>MAG 已展开、保序去重后的可用模型名称列表</p>
        # @type EffectiveModelNames: Array
        # @param EffectiveAllowedModels: <p>最终生效的模型与供应商明细。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EffectiveAllowedModels: Array

        attr_accessor :PrincipalId, :PrincipalName, :ModelScope, :EffectiveModelNames, :EffectiveAllowedModels

        def initialize(principalid=nil, principalname=nil, modelscope=nil, effectivemodelnames=nil, effectiveallowedmodels=nil)
          @PrincipalId = principalid
          @PrincipalName = principalname
          @ModelScope = modelscope
          @EffectiveModelNames = effectivemodelnames
          @EffectiveAllowedModels = effectiveallowedmodels
        end

        def deserialize(params)
          @PrincipalId = params['PrincipalId']
          @PrincipalName = params['PrincipalName']
          unless params['ModelScope'].nil?
            @ModelScope = AIGWModelScope.new
            @ModelScope.deserialize(params['ModelScope'])
          end
          @EffectiveModelNames = params['EffectiveModelNames']
          unless params['EffectiveAllowedModels'].nil?
            @EffectiveAllowedModels = []
            params['EffectiveAllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @EffectiveAllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # AI 网关 AUTO 智能路由配置
      class AIGWAutoRouteConfig < TencentCloud::Common::AbstractModel
        # @param DefaultModelServiceId: <p>默认模型服务 ID，属于该实例。意图未命中、低于置信度阈值或识别失败时转发到这里。</p>
        # @type DefaultModelServiceId: String
        # @param IntentModelServiceId: <p>运行时意图识别使用的模型服务 ID，须属于当前网关。</p>
        # @type IntentModelServiceId: String
        # @param Rules: <p>至少 2 条，意图不能重复，目标至少覆盖 2 个不同的模型服务。规则条数上限按网关实例的 AutoRouteRuleCount 配额校验。</p>
        # @type Rules: Array
        # @param ConfidenceThreshold: <p>创建和修改必填，0～1。</p>
        # @type ConfidenceThreshold: Float
        # @param DefaultModelServiceName: <p>默认模型服务名称。仅查询返回，保存时忽略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultModelServiceName: String
        # @param IntentModelServiceName: <p>意图识别模型服务名称。仅查询返回，保存时忽略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentModelServiceName: String
        # @param CompressionEnabled: <p>是否开启智能压缩，缺省 false。开启后平台按内置配置压缩工具结果内容，按内容形态自动选择压缩器，CCR 可找回原文；要求实例具备上下文压缩资格，不满足时返回 OperationDenied.OperationDenied。修改模型 API 时按完整替换，不传等同关闭；路由策略改为非 AUTO 时自动关闭。查询返回当前开关，生效进度见 CompressionStatus。</p>
        # @type CompressionEnabled: Boolean
        # @param CompressionStatus: <p>智能压缩状态，只读，仅查询返回，提交时忽略。取值：Disabled 未开启；Enabling 开启中（资源准备与配置下发进行中）；Enabled 已生效；Disabling 关闭中；Failed 失败（原因见 CompressionError）。</p>
        # @type CompressionStatus: String
        # @param CompressionError: <p>智能压缩失败原因，只读，仅查询返回，提交时忽略。CompressionStatus 为 Failed 时为脱敏后的失败原因，最长 256 字符；其他状态为空字符串。</p>
        # @type CompressionError: String

        attr_accessor :DefaultModelServiceId, :IntentModelServiceId, :Rules, :ConfidenceThreshold, :DefaultModelServiceName, :IntentModelServiceName, :CompressionEnabled, :CompressionStatus, :CompressionError

        def initialize(defaultmodelserviceid=nil, intentmodelserviceid=nil, rules=nil, confidencethreshold=nil, defaultmodelservicename=nil, intentmodelservicename=nil, compressionenabled=nil, compressionstatus=nil, compressionerror=nil)
          @DefaultModelServiceId = defaultmodelserviceid
          @IntentModelServiceId = intentmodelserviceid
          @Rules = rules
          @ConfidenceThreshold = confidencethreshold
          @DefaultModelServiceName = defaultmodelservicename
          @IntentModelServiceName = intentmodelservicename
          @CompressionEnabled = compressionenabled
          @CompressionStatus = compressionstatus
          @CompressionError = compressionerror
        end

        def deserialize(params)
          @DefaultModelServiceId = params['DefaultModelServiceId']
          @IntentModelServiceId = params['IntentModelServiceId']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwautorouterule_tmp = AIGWAutoRouteRule.new
              aigwautorouterule_tmp.deserialize(i)
              @Rules << aigwautorouterule_tmp
            end
          end
          @ConfidenceThreshold = params['ConfidenceThreshold']
          @DefaultModelServiceName = params['DefaultModelServiceName']
          @IntentModelServiceName = params['IntentModelServiceName']
          @CompressionEnabled = params['CompressionEnabled']
          @CompressionStatus = params['CompressionStatus']
          @CompressionError = params['CompressionError']
        end
      end

      # AI 网关 AUTO 智能路由规则
      class AIGWAutoRouteRule < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>目标模型服务 ID，必须属于该模型 API 的 ListModelServiceId。</p>
        # @type ModelServiceId: String
        # @param IntentCode: <p>内置意图代码，与 IntentId 二选一。</p><p>枚举值：</p><ul><li>Coder： 代码编写</li><li>Math： 数学计算</li><li>Translation： 翻译</li><li>Flash： 快速问答</li><li>Complex： 复杂推理</li></ul>
        # @type IntentCode: String
        # @param IntentId: <p>自定义意图 ID，与 IntentCode 二选一。</p>
        # @type IntentId: String
        # @param IntentName: <p>意图展示名。仅查询返回，保存时忽略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntentName: String
        # @param ModelServiceName: <p>目标模型服务名称。仅查询返回，保存时忽略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelServiceName: String
        # @param ModelName: <p>目标服务当前的指定模型名。仅查询返回，保存时忽略。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelName: String
        # @param Source: <p>规则来源。不传时保存 Manual。枚举值：Recommend 智能推荐，Manual 手动添加。</p>
        # @type Source: String

        attr_accessor :ModelServiceId, :IntentCode, :IntentId, :IntentName, :ModelServiceName, :ModelName, :Source

        def initialize(modelserviceid=nil, intentcode=nil, intentid=nil, intentname=nil, modelservicename=nil, modelname=nil, source=nil)
          @ModelServiceId = modelserviceid
          @IntentCode = intentcode
          @IntentId = intentid
          @IntentName = intentname
          @ModelServiceName = modelservicename
          @ModelName = modelname
          @Source = source
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
          @IntentCode = params['IntentCode']
          @IntentId = params['IntentId']
          @IntentName = params['IntentName']
          @ModelServiceName = params['ModelServiceName']
          @ModelName = params['ModelName']
          @Source = params['Source']
        end
      end

      # AI网关 Basic Auth 凭证物料配置
      class AIGWBasicCredentialConfig < TencentCloud::Common::AbstractModel
        # @param Password: <p>密码</p>
        # @type Password: String
        # @param Username: <p>用户名</p>
        # @type Username: String

        attr_accessor :Password, :Username

        def initialize(password=nil, username=nil)
          @Password = password
          @Username = username
        end

        def deserialize(params)
          @Password = params['Password']
          @Username = params['Username']
        end
      end

      # AI网关 Bearer Token 凭证配置
      class AIGWBearerTokenCredentialConfig < TencentCloud::Common::AbstractModel
        # @param Token: <p>Token凭证</p>
        # @type Token: String

        attr_accessor :Token

        def initialize(token=nil)
          @Token = token
        end

        def deserialize(params)
          @Token = params['Token']
        end
      end

      # CAM类型密钥
      class AIGWCAMCredentialConfig < TencentCloud::Common::AbstractModel
        # @param SecretId: <p>SecretId</p>
        # @type SecretId: String
        # @param SecretKey: <p>SecretKey</p>
        # @type SecretKey: String

        attr_accessor :SecretId, :SecretKey

        def initialize(secretid=nil, secretkey=nil)
          @SecretId = secretid
          @SecretKey = secretkey
        end

        def deserialize(params)
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
        end
      end

      # 缓存感知路由候选模型服务
      class AIGWCacheAwareRouteCandidate < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>模型服务ID</p>
        # @type ModelServiceId: String
        # @param ModelServiceName: <p>模型服务名称</p>
        # @type ModelServiceName: String

        attr_accessor :ModelServiceId, :ModelServiceName

        def initialize(modelserviceid=nil, modelservicename=nil)
          @ModelServiceId = modelserviceid
          @ModelServiceName = modelservicename
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
          @ModelServiceName = params['ModelServiceName']
        end
      end

      # 缓存感知路由
      class AIGWCacheAwareRouteConfig < TencentCloud::Common::AbstractModel
        # @param Candidates: <p>前缀缓存感知路由模型服务列表</p>
        # @type Candidates: Array

        attr_accessor :Candidates

        def initialize(candidates=nil)
          @Candidates = candidates
        end

        def deserialize(params)
          unless params['Candidates'].nil?
            @Candidates = []
            params['Candidates'].each do |i|
              aigwcacheawareroutecandidate_tmp = AIGWCacheAwareRouteCandidate.new
              aigwcacheawareroutecandidate_tmp.deserialize(i)
              @Candidates << aigwcacheawareroutecandidate_tmp
            end
          end
        end
      end

      # 版本变更的兼容变更，破坏变更数
      class AIGWChangeSummary < TencentCloud::Common::AbstractModel
        # @param Breaking: <p>破坏性变更数</p>
        # @type Breaking: Integer
        # @param Compatible: <p>兼容性变更数</p>
        # @type Compatible: Integer

        attr_accessor :Breaking, :Compatible

        def initialize(breaking=nil, compatible=nil)
          @Breaking = breaking
          @Compatible = compatible
        end

        def deserialize(params)
          @Breaking = params['Breaking']
          @Compatible = params['Compatible']
        end
      end

      # 通用返回结果
      class AIGWCommonResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>是否成功</p>
        # @type Success: Boolean

        attr_accessor :Success

        def initialize(success=nil)
          @Success = success
        end

        def deserialize(params)
          @Success = params['Success']
        end
      end

      # AI 网关消费者组配额配置参考，仅为建议，不阻止保存。
      class AIGWConsumerGroupAIQuotaAllocationResult < TencentCloud::Common::AbstractModel
        # @param AllocatedQuota: <p>下级分支有效组织配额及本组全部直属成员的已启用配额配置合计。自定义和同步组织均不按 IsPrimary 筛选；按各分支第一层有效预算边界累计，中间节点无有效配额时继续向下展开，同一资源规则只计一次。不包含本组自身规则，不是实际用量。</p>
        # @type AllocatedQuota: Integer
        # @param SuggestedQuotaLimit: <p>建议可配置总限额。自定义和同步组织均按全部父路径寻找同类型、同周期的最近有效配额祖先，扣除各祖先其他分支和直属成员的有效分配后，取各路径建议值的最小值。排除当前子树原占用，仍能从其他分支到达的共享资源继续计入并去重。所有父路径均无有效祖先配额时省略，表示无上级限额约束；0 表示建议空间耗尽。不是可追加量，不作为保存校验。</p>
        # @type SuggestedQuotaLimit: Integer

        attr_accessor :AllocatedQuota, :SuggestedQuotaLimit

        def initialize(allocatedquota=nil, suggestedquotalimit=nil)
          @AllocatedQuota = allocatedquota
          @SuggestedQuotaLimit = suggestedquotalimit
        end

        def deserialize(params)
          @AllocatedQuota = params['AllocatedQuota']
          @SuggestedQuotaLimit = params['SuggestedQuotaLimit']
        end
      end

      # AI 网关消费者组关联配额列表及完整关系范围的告警统计。
      class AIGWConsumerGroupAIQuotaListResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>筛选后、分页前的规则总数。</p>
        # @type TotalCount: Integer
        # @param DataList: <p>分页配额明细，空结果为 []。</p>
        # @type DataList: Array
        # @param AlarmStatistics: <p>关系范围及 QuotaType / PeriodUnit 筛选后的告警统计，不受 AlarmLevels 或分页影响。</p>
        # @type AlarmStatistics: :class:`Tencentcloud::Cngw.v20230418.models.AIGWQuotaAlarmStatistics`
        # @param OrganizationRevision: <p>当前组织目录版本的不透明摘要，仅用于诊断，不是保存参数或并发锁。</p>
        # @type OrganizationRevision: String

        attr_accessor :TotalCount, :DataList, :AlarmStatistics, :OrganizationRevision

        def initialize(totalcount=nil, datalist=nil, alarmstatistics=nil, organizationrevision=nil)
          @TotalCount = totalcount
          @DataList = datalist
          @AlarmStatistics = alarmstatistics
          @OrganizationRevision = organizationrevision
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwquotarelationlistitem_tmp = AIGWQuotaRelationListItem.new
              aigwquotarelationlistitem_tmp.deserialize(i)
              @DataList << aigwquotarelationlistitem_tmp
            end
          end
          unless params['AlarmStatistics'].nil?
            @AlarmStatistics = AIGWQuotaAlarmStatistics.new
            @AlarmStatistics.deserialize(params['AlarmStatistics'])
          end
          @OrganizationRevision = params['OrganizationRevision']
        end
      end

      # AI 网关中消费者组简要信息
      class AIGWConsumerGroupBrief < TencentCloud::Common::AbstractModel
        # @param Name: <p>消费者组名称</p>
        # @type Name: String
        # @param ConsumerGroupId: <p>消费者组Id</p>
        # @type ConsumerGroupId: String
        # @param ConsumerGroupPath: <p>消费者组（组织节点）的当前展示路径，可选。TokenUsageList 在网关版本不低于 3.9.8 时，从 Kong CP 当前目录补齐，用于展示当前直接所属组的位置；多父节点使用确定性路径。更早版本、无可用路径或未补齐此元数据的接口可省略；前端缺省时回退 Name。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerGroupPath: String

        attr_accessor :Name, :ConsumerGroupId, :ConsumerGroupPath

        def initialize(name=nil, consumergroupid=nil, consumergrouppath=nil)
          @Name = name
          @ConsumerGroupId = consumergroupid
          @ConsumerGroupPath = consumergrouppath
        end

        def deserialize(params)
          @Name = params['Name']
          @ConsumerGroupId = params['ConsumerGroupId']
          @ConsumerGroupPath = params['ConsumerGroupPath']
        end
      end

      # AI网关消费者模型范围
      class AIGWConsumerModelScope < TencentCloud::Common::AbstractModel
        # @param ScopeType: <p>消费者模型生效范围类型</p><p>枚举值：</p><ul><li>INHERIT： 继承所在消费者组的生效模型范围</li><li>ALLOWLIST： 自定义白名单，必须 ⊆ 所在组针对该资源的生效模型集合</li></ul>
        # @type ScopeType: String
        # @param AllowList: <p>模型授权白名单列表</p>
        # @type AllowList: Array
        # @param AllowedModels: <p>模型和供应商明细</p>
        # @type AllowedModels: Array

        attr_accessor :ScopeType, :AllowList, :AllowedModels

        def initialize(scopetype=nil, allowlist=nil, allowedmodels=nil)
          @ScopeType = scopetype
          @AllowList = allowlist
          @AllowedModels = allowedmodels
        end

        def deserialize(params)
          @ScopeType = params['ScopeType']
          @AllowList = params['AllowList']
          unless params['AllowedModels'].nil?
            @AllowedModels = []
            params['AllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @AllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # 新建MCP路由结果
      class AIGWCreateMCPRouteResult < TencentCloud::Common::AbstractModel
        # @param RouteId: <p>路由ID</p>
        # @type RouteId: String
        # @param Success: <p>结果</p>
        # @type Success: Boolean

        attr_accessor :RouteId, :Success

        def initialize(routeid=nil, success=nil)
          @RouteId = routeid
          @Success = success
        end

        def deserialize(params)
          @RouteId = params['RouteId']
          @Success = params['Success']
        end
      end

      # 跨服务降级配置
      class AIGWCrossServiceFallbackConfig < TencentCloud::Common::AbstractModel
        # @param TriggerConditions: <p>触发条件</p><p>枚举值：</p><ul><li>ServiceUnavailable： 服务不可用</li><li>ConnectionTimeout： 连接超时</li><li>RateLimited： 限流</li></ul>
        # @type TriggerConditions: Array
        # @param FallbackServiceChain: <p>fallback 服务链</p>
        # @type FallbackServiceChain: Array
        # @param QuotaFallbackTrigger: <p>额度降级触发配置</p>
        # @type QuotaFallbackTrigger: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMQuotaFallbackTrigger`

        attr_accessor :TriggerConditions, :FallbackServiceChain, :QuotaFallbackTrigger

        def initialize(triggerconditions=nil, fallbackservicechain=nil, quotafallbacktrigger=nil)
          @TriggerConditions = triggerconditions
          @FallbackServiceChain = fallbackservicechain
          @QuotaFallbackTrigger = quotafallbacktrigger
        end

        def deserialize(params)
          @TriggerConditions = params['TriggerConditions']
          unless params['FallbackServiceChain'].nil?
            @FallbackServiceChain = []
            params['FallbackServiceChain'].each do |i|
              aigwfallbackserviceitem_tmp = AIGWFallbackServiceItem.new
              aigwfallbackserviceitem_tmp.deserialize(i)
              @FallbackServiceChain << aigwfallbackserviceitem_tmp
            end
          end
          unless params['QuotaFallbackTrigger'].nil?
            @QuotaFallbackTrigger = AIGWLLMQuotaFallbackTrigger.new
            @QuotaFallbackTrigger.deserialize(params['QuotaFallbackTrigger'])
          end
        end
      end

      # AI 网关自定义脱敏规则
      class AIGWCustomDesensitizeRule < TencentCloud::Common::AbstractModel
        # @param Name: <p>规则名称，同一配置内唯一，最长 64</p>
        # @type Name: String
        # @param Pattern: <p>RE2 兼容的正则表达式</p>
        # @type Pattern: String
        # @param MaskFormat: <p>日志场景为掩码格式，转发场景为占位符；最长 64</p>
        # @type MaskFormat: String
        # @param Enabled: <p>单条自定义规则是否启用</p>
        # @type Enabled: Boolean

        attr_accessor :Name, :Pattern, :MaskFormat, :Enabled

        def initialize(name=nil, pattern=nil, maskformat=nil, enabled=nil)
          @Name = name
          @Pattern = pattern
          @MaskFormat = maskformat
          @Enabled = enabled
        end

        def deserialize(params)
          @Name = params['Name']
          @Pattern = params['Pattern']
          @MaskFormat = params['MaskFormat']
          @Enabled = params['Enabled']
        end
      end

      # AI网关自定义 Header 凭证配置
      class AIGWCustomHeaderCredentialConfig < TencentCloud::Common::AbstractModel
        # @param HeaderName: <p>Header名</p>
        # @type HeaderName: String
        # @param HeaderValue: <p>Header值</p>
        # @type HeaderValue: String

        attr_accessor :HeaderName, :HeaderValue

        def initialize(headername=nil, headervalue=nil)
          @HeaderName = headername
          @HeaderValue = headervalue
        end

        def deserialize(params)
          @HeaderName = params['HeaderName']
          @HeaderValue = params['HeaderValue']
        end
      end

      # 数据库映射配置
      class AIGWDBMappingConfig < TencentCloud::Common::AbstractModel
        # @param Mode: <p>映射模式</p><p>枚举值：</p><ul><li>table： 表级</li><li>database： 库级</li></ul>
        # @type Mode: String
        # @param SourceId: <p>数据库服务来源 ID</p>
        # @type SourceId: String
        # @param Database: <p>绑定的库名</p>
        # @type Database: String
        # @param SourceName: <p>来源显示名</p>
        # @type SourceName: String

        attr_accessor :Mode, :SourceId, :Database, :SourceName

        def initialize(mode=nil, sourceid=nil, database=nil, sourcename=nil)
          @Mode = mode
          @SourceId = sourceid
          @Database = database
          @SourceName = sourcename
        end

        def deserialize(params)
          @Mode = params['Mode']
          @SourceId = params['SourceId']
          @Database = params['Database']
          @SourceName = params['SourceName']
        end
      end

      # ES的配置
      class AIGWESConfig < TencentCloud::Common::AbstractModel
        # @param Host: <p>ip地址</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param Username: <p>ES用户名</p>
        # @type Username: String
        # @param Password: <p>ES密码</p>
        # @type Password: String
        # @param ModelId: <p>ES推理模型Id</p>
        # @type ModelId: String
        # @param ESConfigId: <p>ES 配置ID</p>
        # @type ESConfigId: String
        # @param ESConfigName: <p>ES 配置名称</p>
        # @type ESConfigName: String

        attr_accessor :Host, :Port, :Username, :Password, :ModelId, :ESConfigId, :ESConfigName

        def initialize(host=nil, port=nil, username=nil, password=nil, modelid=nil, esconfigid=nil, esconfigname=nil)
          @Host = host
          @Port = port
          @Username = username
          @Password = password
          @ModelId = modelid
          @ESConfigId = esconfigid
          @ESConfigName = esconfigname
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @Username = params['Username']
          @Password = params['Password']
          @ModelId = params['ModelId']
          @ESConfigId = params['ESConfigId']
          @ESConfigName = params['ESConfigName']
        end
      end

      # 精确缓存配置
      class AIGWExactCacheConfig < TencentCloud::Common::AbstractModel
        # @param Enable: <p>开启精确缓存</p>
        # @type Enable: Boolean
        # @param TTL: <p>缓存超时时间</p>
        # @type TTL: Integer
        # @param CacheKeyStrategy: <p>缓存策略</p>
        # @type CacheKeyStrategy: String
        # @param CacheKeyDimension: <p>缓存维度</p><p>枚举值：</p><ul><li>OnlyMessage： 仅消息</li><li>MessageWithTool： 消息和工具</li></ul>
        # @type CacheKeyDimension: String
        # @param MaxChainDepth: <p>最大对话深度</p>
        # @type MaxChainDepth: Integer
        # @param RedisConfig: <p>redis配置</p>
        # @type RedisConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRedisConfig`

        attr_accessor :Enable, :TTL, :CacheKeyStrategy, :CacheKeyDimension, :MaxChainDepth, :RedisConfig

        def initialize(enable=nil, ttl=nil, cachekeystrategy=nil, cachekeydimension=nil, maxchaindepth=nil, redisconfig=nil)
          @Enable = enable
          @TTL = ttl
          @CacheKeyStrategy = cachekeystrategy
          @CacheKeyDimension = cachekeydimension
          @MaxChainDepth = maxchaindepth
          @RedisConfig = redisconfig
        end

        def deserialize(params)
          @Enable = params['Enable']
          @TTL = params['TTL']
          @CacheKeyStrategy = params['CacheKeyStrategy']
          @CacheKeyDimension = params['CacheKeyDimension']
          @MaxChainDepth = params['MaxChainDepth']
          unless params['RedisConfig'].nil?
            @RedisConfig = AIGWRedisConfig.new
            @RedisConfig.deserialize(params['RedisConfig'])
          end
        end
      end

      # 降级服务元素
      class AIGWFallbackServiceItem < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>模型服务 Id</p>
        # @type ModelServiceId: String
        # @param ModelServiceName: <p>模型服务名</p>
        # @type ModelServiceName: String

        attr_accessor :ModelServiceId, :ModelServiceName

        def initialize(modelserviceid=nil, modelservicename=nil)
          @ModelServiceId = modelserviceid
          @ModelServiceName = modelservicename
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
          @ModelServiceName = params['ModelServiceName']
        end
      end

      # AI 网关转发脱敏配置
      class AIGWForwardDesensitizeConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>转发脱敏配置总开关</p>
        # @type Enabled: Boolean
        # @param PredefinedRuleTypes: <p>内置规则类型：Phone、IdCard、BankCard、Email、IP、Name</p>
        # @type PredefinedRuleTypes: Array
        # @param CustomRules: <p>自定义规则，最多 20 条</p>
        # @type CustomRules: Array
        # @param PlaceholderFormat: <p>内置规则占位符格式，最长 32；为空时默认 [{type}]</p>
        # @type PlaceholderFormat: String
        # @param OnFailure: <p>脱敏失败处理：Reject（拒绝请求）或 Skip（跳过脱敏并转发）</p>
        # @type OnFailure: String

        attr_accessor :Enabled, :PredefinedRuleTypes, :CustomRules, :PlaceholderFormat, :OnFailure

        def initialize(enabled=nil, predefinedruletypes=nil, customrules=nil, placeholderformat=nil, onfailure=nil)
          @Enabled = enabled
          @PredefinedRuleTypes = predefinedruletypes
          @CustomRules = customrules
          @PlaceholderFormat = placeholderformat
          @OnFailure = onfailure
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @PredefinedRuleTypes = params['PredefinedRuleTypes']
          unless params['CustomRules'].nil?
            @CustomRules = []
            params['CustomRules'].each do |i|
              aigwcustomdesensitizerule_tmp = AIGWCustomDesensitizeRule.new
              aigwcustomdesensitizerule_tmp.deserialize(i)
              @CustomRules << aigwcustomdesensitizerule_tmp
            end
          end
          @PlaceholderFormat = params['PlaceholderFormat']
          @OnFailure = params['OnFailure']
        end
      end

      # AI 网关 MCP Server 网关验签配置
      class AIGWGatewayVerifyConfig < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启网关验签</p>
        # @type Enable: Boolean
        # @param VerifyType: <p>网关验签类型</p><p>枚举值：</p><ul><li>OAuth： OAuth2</li></ul>
        # @type VerifyType: String
        # @param OAuthConfig: <p>OAuth2验签配置</p>
        # @type OAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWGatewayVerifyOAuthConfig`

        attr_accessor :Enable, :VerifyType, :OAuthConfig

        def initialize(enable=nil, verifytype=nil, oauthconfig=nil)
          @Enable = enable
          @VerifyType = verifytype
          @OAuthConfig = oauthconfig
        end

        def deserialize(params)
          @Enable = params['Enable']
          @VerifyType = params['VerifyType']
          unless params['OAuthConfig'].nil?
            @OAuthConfig = AIGWGatewayVerifyOAuthConfig.new
            @OAuthConfig.deserialize(params['OAuthConfig'])
          end
        end
      end

      # AI 网关 MCP Server OAuth2 验签配置
      class AIGWGatewayVerifyOAuthConfig < TencentCloud::Common::AbstractModel
        # @param VerifyMethod: <p>令牌校验方式</p><p>枚举值：</p><ul><li>JWTJWKS： JWTJWKS</li><li>Introspection： Introspection</li></ul><p>切换方式后另一方式专属字段不生效</p>
        # @type VerifyMethod: String
        # @param Issuer: <p>令牌签发者，校验 iss；VerifyMethod=JWTJWKS 时必填</p>
        # @type Issuer: String
        # @param JwksUri: <p>JWKS 地址</p><p>入参限制：VerifyMethod=JWTJWKS 时必填</p>
        # @type JwksUri: String
        # @param Audience: <p>校验 aud</p>
        # @type Audience: String
        # @param JwksCacheTtl: <p>JWKS 缓存秒数，默认 3600，必须大于 0</p><p>默认值：3600</p>
        # @type JwksCacheTtl: Integer
        # @param IntrospectionEndpoint: <p>令牌内省端点</p><p>入参限制：VerifyMethod=Introspection 时必填</p>
        # @type IntrospectionEndpoint: String
        # @param IntrospectionClientId: <p>调用内省端点的 Client ID</p><p>入参限制：VerifyMethod=Introspection 时必填</p>
        # @type IntrospectionClientId: String
        # @param IntrospectionClientSecret: <p>调用内省端点的 Client Secret</p><p>入参限制：VerifyMethod=Introspection 时必填</p><p>加密落库，查询时无论 Enable 状态均脱敏</p>
        # @type IntrospectionClientSecret: String
        # @param IntrospectionCacheTtl: <p>内省结果缓存秒数</p><p>默认值：60</p><p>0 表示不缓存</p>
        # @type IntrospectionCacheTtl: Integer
        # @param ScopeWhitelist: <p>逗号分隔的 scope 白名单；令牌需命中其一，否则 401</p>
        # @type ScopeWhitelist: String
        # @param TokenHeader: <p>读取调用方令牌的 Header 名</p><p>默认值：Authorization</p>
        # @type TokenHeader: String

        attr_accessor :VerifyMethod, :Issuer, :JwksUri, :Audience, :JwksCacheTtl, :IntrospectionEndpoint, :IntrospectionClientId, :IntrospectionClientSecret, :IntrospectionCacheTtl, :ScopeWhitelist, :TokenHeader

        def initialize(verifymethod=nil, issuer=nil, jwksuri=nil, audience=nil, jwkscachettl=nil, introspectionendpoint=nil, introspectionclientid=nil, introspectionclientsecret=nil, introspectioncachettl=nil, scopewhitelist=nil, tokenheader=nil)
          @VerifyMethod = verifymethod
          @Issuer = issuer
          @JwksUri = jwksuri
          @Audience = audience
          @JwksCacheTtl = jwkscachettl
          @IntrospectionEndpoint = introspectionendpoint
          @IntrospectionClientId = introspectionclientid
          @IntrospectionClientSecret = introspectionclientsecret
          @IntrospectionCacheTtl = introspectioncachettl
          @ScopeWhitelist = scopewhitelist
          @TokenHeader = tokenheader
        end

        def deserialize(params)
          @VerifyMethod = params['VerifyMethod']
          @Issuer = params['Issuer']
          @JwksUri = params['JwksUri']
          @Audience = params['Audience']
          @JwksCacheTtl = params['JwksCacheTtl']
          @IntrospectionEndpoint = params['IntrospectionEndpoint']
          @IntrospectionClientId = params['IntrospectionClientId']
          @IntrospectionClientSecret = params['IntrospectionClientSecret']
          @IntrospectionCacheTtl = params['IntrospectionCacheTtl']
          @ScopeWhitelist = params['ScopeWhitelist']
          @TokenHeader = params['TokenHeader']
        end
      end

      # MCP Tool分组的Tool信息
      class AIGWGroupToolItem < TencentCloud::Common::AbstractModel
        # @param ServerId: <p>MCP Tool所属的MCP Server的ID</p>
        # @type ServerId: String
        # @param ToolId: <p>MCP Tool的ID</p>
        # @type ToolId: String
        # @param AliasName: <p>MCP Tool在分组内的名称</p>
        # @type AliasName: String
        # @param CreateTime: <p>MCP Tool在分组里的添加时间</p><p>参数格式：YYYY-MM-DD HH:mm:ss</p>
        # @type CreateTime: String
        # @param Description: <p>MCP Tool的描述</p>
        # @type Description: String
        # @param ServerName: <p>MCP Tool所属的MCP Server的名称</p>
        # @type ServerName: String
        # @param Status: <p>MCP Tool的状态</p><p>枚举值：</p><ul><li>Enable： 启用</li><li>Disable： 禁用</li></ul>
        # @type Status: String
        # @param ToolName: <p>MCP Tool的名称</p>
        # @type ToolName: String

        attr_accessor :ServerId, :ToolId, :AliasName, :CreateTime, :Description, :ServerName, :Status, :ToolName

        def initialize(serverid=nil, toolid=nil, aliasname=nil, createtime=nil, description=nil, servername=nil, status=nil, toolname=nil)
          @ServerId = serverid
          @ToolId = toolid
          @AliasName = aliasname
          @CreateTime = createtime
          @Description = description
          @ServerName = servername
          @Status = status
          @ToolName = toolname
        end

        def deserialize(params)
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @AliasName = params['AliasName']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @ServerName = params['ServerName']
          @Status = params['Status']
          @ToolName = params['ToolName']
        end
      end

      # MCP路由 Header规则对象
      class AIGWHeaderRule < TencentCloud::Common::AbstractModel
        # @param Key: <p>Header的Key</p>
        # @type Key: String
        # @param MatchType: <p>Header匹配规则</p><p>枚举值：</p><ul><li>Exact： 精确</li><li>Prefix： 前缀</li><li>Regex： 正则</li></ul>
        # @type MatchType: String
        # @param Value: <p>Header匹配的值</p>
        # @type Value: String

        attr_accessor :Key, :MatchType, :Value

        def initialize(key=nil, matchtype=nil, value=nil)
          @Key = key
          @MatchType = matchtype
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @MatchType = params['MatchType']
          @Value = params['Value']
        end
      end

      # 用于定义kong插件自定义健康检查的配置
      class AIGWHealthCheckSetting < TencentCloud::Common::AbstractModel
        # @param HealthCheckType: <p>健康检查类型</p><p>枚举值：</p><ul><li>MCP： 标准mcp</li><li>HTTP： http</li></ul>
        # @type HealthCheckType: String
        # @param HealthCheckIntervalSecond: <p>检查间隔</p>
        # @type HealthCheckIntervalSecond: Integer
        # @param HealthCheckTimeout: <p>检查超时时间</p>
        # @type HealthCheckTimeout: Integer
        # @param HealthCheckFailThreshold: <p>检查失败阈值</p>
        # @type HealthCheckFailThreshold: Integer
        # @param HealthCheckRecoverThreshold: <p>检查恢复阈值</p>
        # @type HealthCheckRecoverThreshold: Integer
        # @param HealthCheckPath: <p>检查路径</p>
        # @type HealthCheckPath: String
        # @param HealthCheckMethod: <p>检查方法</p>
        # @type HealthCheckMethod: String
        # @param HealthyHttpStatusRanges: <p>健康检查自定义范围状态码，每项格式 ^\d{3}-\d{3}$；200 ≤ start ≤ end ≤ 599；最多 10 个</p>
        # @type HealthyHttpStatusRanges: Array
        # @param HealthyHttpStatuses: <p>健康检查自定义状态码数组，200 ≤ code ≤ 599；最多 20 个；</p>
        # @type HealthyHttpStatuses: Array
        # @param HealthyStatusMode: <p>状态码模式</p><p>枚举值：</p><ul><li>default： 内置默认判定（2xx），不接受非空集合</li><li>custom： 自定义集合，集合为空表示全部不命中。不传=沿用存量</li></ul>
        # @type HealthyStatusMode: String

        attr_accessor :HealthCheckType, :HealthCheckIntervalSecond, :HealthCheckTimeout, :HealthCheckFailThreshold, :HealthCheckRecoverThreshold, :HealthCheckPath, :HealthCheckMethod, :HealthyHttpStatusRanges, :HealthyHttpStatuses, :HealthyStatusMode

        def initialize(healthchecktype=nil, healthcheckintervalsecond=nil, healthchecktimeout=nil, healthcheckfailthreshold=nil, healthcheckrecoverthreshold=nil, healthcheckpath=nil, healthcheckmethod=nil, healthyhttpstatusranges=nil, healthyhttpstatuses=nil, healthystatusmode=nil)
          @HealthCheckType = healthchecktype
          @HealthCheckIntervalSecond = healthcheckintervalsecond
          @HealthCheckTimeout = healthchecktimeout
          @HealthCheckFailThreshold = healthcheckfailthreshold
          @HealthCheckRecoverThreshold = healthcheckrecoverthreshold
          @HealthCheckPath = healthcheckpath
          @HealthCheckMethod = healthcheckmethod
          @HealthyHttpStatusRanges = healthyhttpstatusranges
          @HealthyHttpStatuses = healthyhttpstatuses
          @HealthyStatusMode = healthystatusmode
        end

        def deserialize(params)
          @HealthCheckType = params['HealthCheckType']
          @HealthCheckIntervalSecond = params['HealthCheckIntervalSecond']
          @HealthCheckTimeout = params['HealthCheckTimeout']
          @HealthCheckFailThreshold = params['HealthCheckFailThreshold']
          @HealthCheckRecoverThreshold = params['HealthCheckRecoverThreshold']
          @HealthCheckPath = params['HealthCheckPath']
          @HealthCheckMethod = params['HealthCheckMethod']
          @HealthyHttpStatusRanges = params['HealthyHttpStatusRanges']
          @HealthyHttpStatuses = params['HealthyHttpStatuses']
          @HealthyStatusMode = params['HealthyStatusMode']
        end
      end

      # AI 网关意图路由配置
      class AIGWIntentRoute < TencentCloud::Common::AbstractModel
        # @param IntentModelServiceId: <p>意图识别模型id</p>
        # @type IntentModelServiceId: String
        # @param ConfidenceThreshold: <p>置信度</p>
        # @type ConfidenceThreshold: Float
        # @param DefaultModelServiceId: <p>默认服务id</p>
        # @type DefaultModelServiceId: String
        # @param Rules: <p>规则</p>
        # @type Rules: Array
        # @param DefaultStandardModelName: <p>默认路由目标 DefaultModelServiceId 对应的标准模型名称；为空表示未配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type DefaultStandardModelName: String
        # @param IntentStandardModelName: <p>执行意图识别的 IntentModelServiceId 对应的标准模型名称；为空表示未配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type IntentStandardModelName: String

        attr_accessor :IntentModelServiceId, :ConfidenceThreshold, :DefaultModelServiceId, :Rules, :DefaultStandardModelName, :IntentStandardModelName

        def initialize(intentmodelserviceid=nil, confidencethreshold=nil, defaultmodelserviceid=nil, rules=nil, defaultstandardmodelname=nil, intentstandardmodelname=nil)
          @IntentModelServiceId = intentmodelserviceid
          @ConfidenceThreshold = confidencethreshold
          @DefaultModelServiceId = defaultmodelserviceid
          @Rules = rules
          @DefaultStandardModelName = defaultstandardmodelname
          @IntentStandardModelName = intentstandardmodelname
        end

        def deserialize(params)
          @IntentModelServiceId = params['IntentModelServiceId']
          @ConfidenceThreshold = params['ConfidenceThreshold']
          @DefaultModelServiceId = params['DefaultModelServiceId']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwintentrouterule_tmp = AIGWIntentRouteRule.new
              aigwintentrouterule_tmp.deserialize(i)
              @Rules << aigwintentrouterule_tmp
            end
          end
          @DefaultStandardModelName = params['DefaultStandardModelName']
          @IntentStandardModelName = params['IntentStandardModelName']
        end
      end

      # AI 网关意图路由规则
      class AIGWIntentRouteRule < TencentCloud::Common::AbstractModel
        # @param IntentCode: <p>意图编码</p><p>枚举值：</p><ul><li>Coder： 代码编写</li><li>Math： 数学计算</li><li>Translation： 翻译</li><li>Flash： 快速问答</li><li>Complex： 复杂推理</li></ul>
        # @type IntentCode: String
        # @param ModelServiceId: <p>模型服务id</p>
        # @type ModelServiceId: String
        # @param IntentId: <p>意图ID</p>
        # @type IntentId: String
        # @param IntentName: <p>意图名称</p>
        # @type IntentName: String
        # @param StandardModelName: <p>当前意图路由规则中目标 ModelServiceId 对应的标准模型名称；为空表示未配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String
        # @param Target: <p>意图路由的二级路由配置</p>
        # @type Target: :class:`Tencentcloud::Cngw.v20230418.models.AIGWIntentRouteTarget`

        attr_accessor :IntentCode, :ModelServiceId, :IntentId, :IntentName, :StandardModelName, :Target

        def initialize(intentcode=nil, modelserviceid=nil, intentid=nil, intentname=nil, standardmodelname=nil, target=nil)
          @IntentCode = intentcode
          @ModelServiceId = modelserviceid
          @IntentId = intentid
          @IntentName = intentname
          @StandardModelName = standardmodelname
          @Target = target
        end

        def deserialize(params)
          @IntentCode = params['IntentCode']
          @ModelServiceId = params['ModelServiceId']
          @IntentId = params['IntentId']
          @IntentName = params['IntentName']
          @StandardModelName = params['StandardModelName']
          unless params['Target'].nil?
            @Target = AIGWIntentRouteTarget.new
            @Target.deserialize(params['Target'])
          end
        end
      end

      # AI网关意图二级路由配置
      class AIGWIntentRouteTarget < TencentCloud::Common::AbstractModel
        # @param SelectedTypes: <p>二级路由的策略</p>
        # @type SelectedTypes: Array
        # @param WeightedConfig: <p>权重路由配置</p>
        # @type WeightedConfig: Array
        # @param LatencyPriorityConfig: <p>延迟路由配置</p>
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLatencyPriorityConfig`

        attr_accessor :SelectedTypes, :WeightedConfig, :LatencyPriorityConfig

        def initialize(selectedtypes=nil, weightedconfig=nil, latencypriorityconfig=nil)
          @SelectedTypes = selectedtypes
          @WeightedConfig = weightedconfig
          @LatencyPriorityConfig = latencypriorityconfig
        end

        def deserialize(params)
          @SelectedTypes = params['SelectedTypes']
          unless params['WeightedConfig'].nil?
            @WeightedConfig = []
            params['WeightedConfig'].each do |i|
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteWeightedStrategy.new
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp.deserialize(i)
              @WeightedConfig << cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp
            end
          end
          unless params['LatencyPriorityConfig'].nil?
            @LatencyPriorityConfig = AIGWLatencyPriorityConfig.new
            @LatencyPriorityConfig.deserialize(params['LatencyPriorityConfig'])
          end
        end
      end

      # JWT 认证插件配置
      class AIGWJWTAuthPluginConfig < TencentCloud::Common::AbstractModel
        # @param HeaderNames: <p>签名的header名称列表</p>
        # @type HeaderNames: Array
        # @param CookieNames: <p>签名的cookie名称列表</p>
        # @type CookieNames: Array
        # @param URIParamNames: <p>签名的URL参数名称列表</p>
        # @type URIParamNames: Array
        # @param KeyClaimName: <p>消费者标识</p>
        # @type KeyClaimName: String
        # @param ClaimsToVerify: <p>标准消费者校验</p><p>枚举值：</p><ul><li>exp： exp</li><li>nbf： nbf</li></ul>
        # @type ClaimsToVerify: Array
        # @param MaximumExpiration: <p>最大有效期</p>
        # @type MaximumExpiration: Integer
        # @param SecretIsBase64: <p>是否Base64编码</p>
        # @type SecretIsBase64: Boolean
        # @param RunOnPreFlight: <p>CORS预检验证</p>
        # @type RunOnPreFlight: Boolean

        attr_accessor :HeaderNames, :CookieNames, :URIParamNames, :KeyClaimName, :ClaimsToVerify, :MaximumExpiration, :SecretIsBase64, :RunOnPreFlight

        def initialize(headernames=nil, cookienames=nil, uriparamnames=nil, keyclaimname=nil, claimstoverify=nil, maximumexpiration=nil, secretisbase64=nil, runonpreflight=nil)
          @HeaderNames = headernames
          @CookieNames = cookienames
          @URIParamNames = uriparamnames
          @KeyClaimName = keyclaimname
          @ClaimsToVerify = claimstoverify
          @MaximumExpiration = maximumexpiration
          @SecretIsBase64 = secretisbase64
          @RunOnPreFlight = runonpreflight
        end

        def deserialize(params)
          @HeaderNames = params['HeaderNames']
          @CookieNames = params['CookieNames']
          @URIParamNames = params['URIParamNames']
          @KeyClaimName = params['KeyClaimName']
          @ClaimsToVerify = params['ClaimsToVerify']
          @MaximumExpiration = params['MaximumExpiration']
          @SecretIsBase64 = params['SecretIsBase64']
          @RunOnPreFlight = params['RunOnPreFlight']
        end
      end

      # AI网关 JWT 凭证物料配置
      class AIGWJWTCredentialConfig < TencentCloud::Common::AbstractModel
        # @param Algorithm: <p>签名算法，取值：HS256 HS384 HS512 RS256 RS384 RS512 ES256 ES384 ES512</p>
        # @type Algorithm: String
        # @param Key: <p>JWT 消费者标识，iss claim</p>
        # @type Key: String
        # @param RSAPublicKey: <p>RS/ES PEM 格式公钥，仅 Algorithm 为 RS256/RS384/RS512/ES256/ES384/ES512 时必填；HS* 时留空</p>
        # @type RSAPublicKey: String
        # @param Secret: <p>HS 对称密钥，仅 Algorithm 为 HS256/HS384/HS512 时必填；RS/ES* 时留空</p>
        # @type Secret: String

        attr_accessor :Algorithm, :Key, :RSAPublicKey, :Secret

        def initialize(algorithm=nil, key=nil, rsapublickey=nil, secret=nil)
          @Algorithm = algorithm
          @Key = key
          @RSAPublicKey = rsapublickey
          @Secret = secret
        end

        def deserialize(params)
          @Algorithm = params['Algorithm']
          @Key = params['Key']
          @RSAPublicKey = params['RSAPublicKey']
          @Secret = params['Secret']
        end
      end

      # 路由匹配规则
      class AIGWKVMatch < TencentCloud::Common::AbstractModel
        # @param Key: <p>键</p>
        # @type Key: String
        # @param Value: <p>值</p>
        # @type Value: String
        # @param Operator: <p>操作类型</p>
        # @type Operator: String

        attr_accessor :Key, :Value, :Operator

        def initialize(key=nil, value=nil, operator=nil)
          @Key = key
          @Value = value
          @Operator = operator
        end

        def deserialize(params)
          @Key = params['Key']
          @Value = params['Value']
          @Operator = params['Operator']
        end
      end

      # 模型API 缓存配置
      class AIGWLLMCacheConfig < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceName: <p>资源名称</p>
        # @type ResourceName: String
        # @param Enable: <p>是否启用</p>
        # @type Enable: Boolean
        # @param ExactCache: <p>精确缓存配置</p>
        # @type ExactCache: :class:`Tencentcloud::Cngw.v20230418.models.AIGWExactCacheConfig`
        # @param SemanticCache: <p>语义缓存配置</p>
        # @type SemanticCache: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSemanticCacheConfig`
        # @param EnableCacheIsolation: <p>开启缓存隔离</p>
        # @type EnableCacheIsolation: Boolean
        # @param CacheIsolationDimension: <p>缓存隔离维度</p>
        # @type CacheIsolationDimension: String
        # @param CacheOnlySuccess: <p>仅缓存成功请求</p>
        # @type CacheOnlySuccess: Boolean
        # @param CacheHeaderIndicator: <p>缓存header标识</p>
        # @type CacheHeaderIndicator: Boolean
        # @param CacheTypes: <p>缓存类型列表</p>
        # @type CacheTypes: Array
        # @param CreateTime: <p>创建时间</p><p>参数格式：yyyy-MM-dd HH-mm-ss</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>修改时间</p><p>参数格式：yyyy-MM-dd HH-mm-ss</p>
        # @type ModifyTime: String

        attr_accessor :GatewayId, :ResourceType, :ResourceId, :ResourceName, :Enable, :ExactCache, :SemanticCache, :EnableCacheIsolation, :CacheIsolationDimension, :CacheOnlySuccess, :CacheHeaderIndicator, :CacheTypes, :CreateTime, :ModifyTime

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil, resourcename=nil, enable=nil, exactcache=nil, semanticcache=nil, enablecacheisolation=nil, cacheisolationdimension=nil, cacheonlysuccess=nil, cacheheaderindicator=nil, cachetypes=nil, createtime=nil, modifytime=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @Enable = enable
          @ExactCache = exactcache
          @SemanticCache = semanticcache
          @EnableCacheIsolation = enablecacheisolation
          @CacheIsolationDimension = cacheisolationdimension
          @CacheOnlySuccess = cacheonlysuccess
          @CacheHeaderIndicator = cacheheaderindicator
          @CacheTypes = cachetypes
          @CreateTime = createtime
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @Enable = params['Enable']
          unless params['ExactCache'].nil?
            @ExactCache = AIGWExactCacheConfig.new
            @ExactCache.deserialize(params['ExactCache'])
          end
          unless params['SemanticCache'].nil?
            @SemanticCache = AIGWSemanticCacheConfig.new
            @SemanticCache.deserialize(params['SemanticCache'])
          end
          @EnableCacheIsolation = params['EnableCacheIsolation']
          @CacheIsolationDimension = params['CacheIsolationDimension']
          @CacheOnlySuccess = params['CacheOnlySuccess']
          @CacheHeaderIndicator = params['CacheHeaderIndicator']
          @CacheTypes = params['CacheTypes']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 分页返回缓存测试配置
      class AIGWLLMCacheConfigList < TencentCloud::Common::AbstractModel
        # @param DataList: <p>数据列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwllmcacheconfig_tmp = AIGWLLMCacheConfig.new
              aigwllmcacheconfig_tmp.deserialize(i)
              @DataList << aigwllmcacheconfig_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 缓存配置信息汇总
      class AIGWLLMCacheConfigStatistics < TencentCloud::Common::AbstractModel
        # @param EnabledCount: <p>启用的总数</p>
        # @type EnabledCount: Integer
        # @param ExactCacheCount: <p>精确缓存数量</p>
        # @type ExactCacheCount: Integer
        # @param SemanticCacheCount: <p>语义缓存数量</p>
        # @type SemanticCacheCount: Integer
        # @param TotalCount: <p>缓存配置总数</p>
        # @type TotalCount: Integer

        attr_accessor :EnabledCount, :ExactCacheCount, :SemanticCacheCount, :TotalCount

        def initialize(enabledcount=nil, exactcachecount=nil, semanticcachecount=nil, totalcount=nil)
          @EnabledCount = enabledcount
          @ExactCacheCount = exactcachecount
          @SemanticCacheCount = semanticcachecount
          @TotalCount = totalcount
        end

        def deserialize(params)
          @EnabledCount = params['EnabledCount']
          @ExactCacheCount = params['ExactCacheCount']
          @SemanticCacheCount = params['SemanticCacheCount']
          @TotalCount = params['TotalCount']
        end
      end

      # AI网关LLM健康检查配置
      class AIGWLLMHealthCheckSetting < TencentCloud::Common::AbstractModel
        # @param HealthCheckFailThreshold: <p>检查失败阈值</p>
        # @type HealthCheckFailThreshold: Integer
        # @param HealthCheckIntervalSecond: <p>检查间隔</p>
        # @type HealthCheckIntervalSecond: Integer
        # @param HealthCheckRecoverThreshold: <p>检查恢复阈值</p>
        # @type HealthCheckRecoverThreshold: Integer
        # @param HealthCheckTimeout: <p>检查超时时间</p>
        # @type HealthCheckTimeout: Integer
        # @param HealthCheckPath: <p>检查路径</p>
        # @type HealthCheckPath: String

        attr_accessor :HealthCheckFailThreshold, :HealthCheckIntervalSecond, :HealthCheckRecoverThreshold, :HealthCheckTimeout, :HealthCheckPath

        def initialize(healthcheckfailthreshold=nil, healthcheckintervalsecond=nil, healthcheckrecoverthreshold=nil, healthchecktimeout=nil, healthcheckpath=nil)
          @HealthCheckFailThreshold = healthcheckfailthreshold
          @HealthCheckIntervalSecond = healthcheckintervalsecond
          @HealthCheckRecoverThreshold = healthcheckrecoverthreshold
          @HealthCheckTimeout = healthchecktimeout
          @HealthCheckPath = healthcheckpath
        end

        def deserialize(params)
          @HealthCheckFailThreshold = params['HealthCheckFailThreshold']
          @HealthCheckIntervalSecond = params['HealthCheckIntervalSecond']
          @HealthCheckRecoverThreshold = params['HealthCheckRecoverThreshold']
          @HealthCheckTimeout = params['HealthCheckTimeout']
          @HealthCheckPath = params['HealthCheckPath']
        end
      end

      # IP 黑白名单配置。
      class AIGWLLMIPRestrictionResult < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启</p>
        # @type Enable: Boolean
        # @param RestrictionType: <p>限制类型</p><p>枚举值：</p><ul><li>whiteList： 白名单</li><li>blackList： 黑名单</li></ul>
        # @type RestrictionType: String
        # @param AddressList: <p>IP 或 CIDR 列表，每项须为合法 IP/CIDR（支持 IPv4/IPv6）</p>
        # @type AddressList: Array

        attr_accessor :Enable, :RestrictionType, :AddressList

        def initialize(enable=nil, restrictiontype=nil, addresslist=nil)
          @Enable = enable
          @RestrictionType = restrictiontype
          @AddressList = addresslist
        end

        def deserialize(params)
          @Enable = params['Enable']
          @RestrictionType = params['RestrictionType']
          @AddressList = params['AddressList']
        end
      end

      # 已启用且当前网关版本支持的多模态模型计费目录。
      class AIGWLLMModelBillingCatalog < TencentCloud::Common::AbstractModel
        # @param CatalogId: 目录稳定ID，新ID为32位无连字符UUID，客户端使用返回值。
        # @type CatalogId: String
        # @param CatalogVersion: 目录版本，保存单价时原样提交。
        # @type CatalogVersion: Integer
        # @param Provider: 供应商type标识。
        # @type Provider: String
        # @param ModelName: 模型ID。
        # @type ModelName: String
        # @param DisplayName: 目录模型展示名。
        # @type DisplayName: String
        # @param SceneType: 非Chat场景：Embedding / Rerank / Video / ASR / TTS / Image。
        # @type SceneType: String
        # @param PriceUnits: 可选计价单位数组，非空且不重复，仅包含同量纲已适配单位；创建单价选择一个PriceUnit提交。
        # @type PriceUnits: Array
        # @param SupportedOperations: 操作展示信息，不参与计费选择。
        # @type SupportedOperations: Array
        # @param PriceItemDefinitions: 固定计费项定义，不返回Unit、Metric或Conditions。
        # @type PriceItemDefinitions: Array
        # @param MinGatewayVersion: 最低网关版本，本期多模态计价至少为3.9.9。
        # @type MinGatewayVersion: String
        # @param Available: 目录是否可用，当前只返回可用项。
        # @type Available: Boolean
        # @param UnavailableReason: 不可用原因；当前会过滤不可用目录，此字段通常省略。
        # @type UnavailableReason: String

        attr_accessor :CatalogId, :CatalogVersion, :Provider, :ModelName, :DisplayName, :SceneType, :PriceUnits, :SupportedOperations, :PriceItemDefinitions, :MinGatewayVersion, :Available, :UnavailableReason

        def initialize(catalogid=nil, catalogversion=nil, provider=nil, modelname=nil, displayname=nil, scenetype=nil, priceunits=nil, supportedoperations=nil, priceitemdefinitions=nil, mingatewayversion=nil, available=nil, unavailablereason=nil)
          @CatalogId = catalogid
          @CatalogVersion = catalogversion
          @Provider = provider
          @ModelName = modelname
          @DisplayName = displayname
          @SceneType = scenetype
          @PriceUnits = priceunits
          @SupportedOperations = supportedoperations
          @PriceItemDefinitions = priceitemdefinitions
          @MinGatewayVersion = mingatewayversion
          @Available = available
          @UnavailableReason = unavailablereason
        end

        def deserialize(params)
          @CatalogId = params['CatalogId']
          @CatalogVersion = params['CatalogVersion']
          @Provider = params['Provider']
          @ModelName = params['ModelName']
          @DisplayName = params['DisplayName']
          @SceneType = params['SceneType']
          @PriceUnits = params['PriceUnits']
          @SupportedOperations = params['SupportedOperations']
          unless params['PriceItemDefinitions'].nil?
            @PriceItemDefinitions = []
            params['PriceItemDefinitions'].each do |i|
              aigwllmmodelbillingitemdefinition_tmp = AIGWLLMModelBillingItemDefinition.new
              aigwllmmodelbillingitemdefinition_tmp.deserialize(i)
              @PriceItemDefinitions << aigwllmmodelbillingitemdefinition_tmp
            end
          end
          @MinGatewayVersion = params['MinGatewayVersion']
          @Available = params['Available']
          @UnavailableReason = params['UnavailableReason']
        end
      end

      # 多模态模型计费目录查询结果。
      class AIGWLLMModelBillingCatalogsResult < TencentCloud::Common::AbstractModel
        # @param Items: 分页后的可用目录列表。
        # @type Items: Array
        # @param TotalCount: 分页前目录总数。
        # @type TotalCount: Integer

        attr_accessor :Items, :TotalCount

        def initialize(items=nil, totalcount=nil)
          @Items = items
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              aigwllmmodelbillingcatalog_tmp = AIGWLLMModelBillingCatalog.new
              aigwllmmodelbillingcatalog_tmp.deserialize(i)
              @Items << aigwllmmodelbillingcatalog_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 模型支持的固定计费项定义。
      class AIGWLLMModelBillingItemDefinition < TencentCloud::Common::AbstractModel
        # @param ItemCode: 固定计费项编码。
        # @type ItemCode: String
        # @param DisplayName: 计费项或固定档位的展示说明。
        # @type DisplayName: String

        attr_accessor :ItemCode, :DisplayName

        def initialize(itemcode=nil, displayname=nil)
          @ItemCode = itemcode
          @DisplayName = displayname
        end

        def deserialize(params)
          @ItemCode = params['ItemCode']
          @DisplayName = params['DisplayName']
        end
      end

      # AI网关模型单价
      class AIGWLLMModelPrice < TencentCloud::Common::AbstractModel
        # @param ModelPriceId: <p>模型单价UUID</p>
        # @type ModelPriceId: String
        # @param ProviderName: <p>模型供应商名称</p>
        # @type ProviderName: String
        # @param CustomProviderName: <p>自定义模型供应商名称</p>
        # @type CustomProviderName: String
        # @param CustomProviderId: <p>绑定的自定义供应商 ID。未绑定时不返回。</p>
        # @type CustomProviderId: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param Currency: <p>模型单价货币单位</p><p>枚举值：</p><ul><li>CNY： 人民币</li></ul><p>当前仅支持CNY</p>
        # @type Currency: String
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param PriceUnit: <p>计价单位支持 Per1KTokens、Per1MTokens、PerSecond、PerMinute、Per1KCharacters、Per10KCharacters、PerImage、PerRequest、PerCredit（按积分），新格式的所有计费项共用目录 PriceUnits 中的一个单位。</p>
        # @type PriceUnit: String
        # @param PriceType: <p>单价类型支持 Fixed、Tiered、TimeBased，多模态计价为 Fixed。</p>
        # @type PriceType: String
        # @param CachedInputPrice: <p>模型命中缓存输入单价</p>
        # @type CachedInputPrice: String
        # @param CreateTime: <p>模型单价配置创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>模型单价配置更新时间</p>
        # @type UpdateTime: String
        # @param Tiers: <p>模型阶梯价配置</p>
        # @type Tiers: Array
        # @param OfficialPriceStatus: <p>官方当前价格状态</p>
        # @type OfficialPriceStatus: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOfficialModelPriceItem`
        # @param ExtParams: <p>额外参数</p>
        # @type ExtParams: Array
        # @param Provider: <p>模型供应商</p>
        # @type Provider: String
        # @param TimePeriods: <p>分时段计费单价配置</p>
        # @type TimePeriods: Array
        # @param DefaultPrice: <p>分时段计价未命中任何时段时使用的默认价格</p>
        # @type DefaultPrice: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelPriceDefaultPrice`
        # @param SceneType: <p>模型计价场景为 Chat、Embedding、Rerank、Video、ASR、TTS 或 Image。</p>
        # @type SceneType: String
        # @param CatalogId: <p>模型单价绑定的计费目录 ID。</p>
        # @type CatalogId: String
        # @param CatalogVersion: <p>模型单价绑定的计费目录版本。</p>
        # @type CatalogVersion: Integer
        # @param PriceItems: <p>已配置的计费项及单价，所有计费项共用 PriceUnit。</p>
        # @type PriceItems: Array
        # @param ProviderId: <p>供应商 ID，优先返回绑定的自定义供应商 ID，否则返回目录 ID（查不到时省略）。</p>
        # @type ProviderId: String

        attr_accessor :ModelPriceId, :ProviderName, :CustomProviderName, :CustomProviderId, :ModelName, :Currency, :InputPrice, :OutputPrice, :PriceUnit, :PriceType, :CachedInputPrice, :CreateTime, :UpdateTime, :Tiers, :OfficialPriceStatus, :ExtParams, :Provider, :TimePeriods, :DefaultPrice, :SceneType, :CatalogId, :CatalogVersion, :PriceItems, :ProviderId

        def initialize(modelpriceid=nil, providername=nil, customprovidername=nil, customproviderid=nil, modelname=nil, currency=nil, inputprice=nil, outputprice=nil, priceunit=nil, pricetype=nil, cachedinputprice=nil, createtime=nil, updatetime=nil, tiers=nil, officialpricestatus=nil, extparams=nil, provider=nil, timeperiods=nil, defaultprice=nil, scenetype=nil, catalogid=nil, catalogversion=nil, priceitems=nil, providerid=nil)
          @ModelPriceId = modelpriceid
          @ProviderName = providername
          @CustomProviderName = customprovidername
          @CustomProviderId = customproviderid
          @ModelName = modelname
          @Currency = currency
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @PriceUnit = priceunit
          @PriceType = pricetype
          @CachedInputPrice = cachedinputprice
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Tiers = tiers
          @OfficialPriceStatus = officialpricestatus
          @ExtParams = extparams
          @Provider = provider
          @TimePeriods = timeperiods
          @DefaultPrice = defaultprice
          @SceneType = scenetype
          @CatalogId = catalogid
          @CatalogVersion = catalogversion
          @PriceItems = priceitems
          @ProviderId = providerid
        end

        def deserialize(params)
          @ModelPriceId = params['ModelPriceId']
          @ProviderName = params['ProviderName']
          @CustomProviderName = params['CustomProviderName']
          @CustomProviderId = params['CustomProviderId']
          @ModelName = params['ModelName']
          @Currency = params['Currency']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @PriceUnit = params['PriceUnit']
          @PriceType = params['PriceType']
          @CachedInputPrice = params['CachedInputPrice']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['Tiers'].nil?
            @Tiers = []
            params['Tiers'].each do |i|
              aigwllmmodelpricetier_tmp = AIGWLLMModelPriceTier.new
              aigwllmmodelpricetier_tmp.deserialize(i)
              @Tiers << aigwllmmodelpricetier_tmp
            end
          end
          unless params['OfficialPriceStatus'].nil?
            @OfficialPriceStatus = AIGWOfficialModelPriceItem.new
            @OfficialPriceStatus.deserialize(params['OfficialPriceStatus'])
          end
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          @Provider = params['Provider']
          unless params['TimePeriods'].nil?
            @TimePeriods = []
            params['TimePeriods'].each do |i|
              aigwmodelpricetimeperioditem_tmp = AIGWModelPriceTimePeriodItem.new
              aigwmodelpricetimeperioditem_tmp.deserialize(i)
              @TimePeriods << aigwmodelpricetimeperioditem_tmp
            end
          end
          unless params['DefaultPrice'].nil?
            @DefaultPrice = AIGWModelPriceDefaultPrice.new
            @DefaultPrice.deserialize(params['DefaultPrice'])
          end
          @SceneType = params['SceneType']
          @CatalogId = params['CatalogId']
          @CatalogVersion = params['CatalogVersion']
          unless params['PriceItems'].nil?
            @PriceItems = []
            params['PriceItems'].each do |i|
              aigwllmmodelpricebillingitem_tmp = AIGWLLMModelPriceBillingItem.new
              aigwllmmodelpricebillingitem_tmp.deserialize(i)
              @PriceItems << aigwllmmodelpricebillingitem_tmp
            end
          end
          @ProviderId = params['ProviderId']
        end
      end

      # 模型单价固定计费项，共用顶层PriceUnit。
      class AIGWLLMModelPriceBillingItem < TencentCloud::Common::AbstractModel
        # @param ItemCode: 目录返回的固定计费项编码，不支持自定义条件表达式。
        # @type ItemCode: String
        # @param Price: 非负十进制人民币单价字符串，最多8位整数和8位小数，允许零价，不支持科学计数法。
        # @type Price: String

        attr_accessor :ItemCode, :Price

        def initialize(itemcode=nil, price=nil)
          @ItemCode = itemcode
          @Price = price
        end

        def deserialize(params)
          @ItemCode = params['ItemCode']
          @Price = params['Price']
        end
      end

      # AI网关创建模型服务单价响应结果
      class AIGWLLMModelPriceCreationResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>创建模型单价配置是否成功</p><p>枚举值：</p><ul><li>true： 创建成功</li><li>false： 创建失败</li></ul>
        # @type Success: Boolean
        # @param ModelPriceId: <p>模型单价Id</p>
        # @type ModelPriceId: String

        attr_accessor :Success, :ModelPriceId

        def initialize(success=nil, modelpriceid=nil)
          @Success = success
          @ModelPriceId = modelpriceid
        end

        def deserialize(params)
          @Success = params['Success']
          @ModelPriceId = params['ModelPriceId']
        end
      end

      # AI网关查询模型单价列表响应结果
      class AIGWLLMModelPriceListResult < TencentCloud::Common::AbstractModel
        # @param DataList: <p>模型单价配置列表</p>
        # @type DataList: Array
        # @param ProviderList: <p>当前筛选条件下分页前的供应商列表，按供应商类型升序。</p>
        # @type ProviderList: Array
        # @param TotalCount: <p>记录总数</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :ProviderList, :TotalCount

        def initialize(datalist=nil, providerlist=nil, totalcount=nil)
          @DataList = datalist
          @ProviderList = providerlist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwllmmodelprice_tmp = AIGWLLMModelPrice.new
              aigwllmmodelprice_tmp.deserialize(i)
              @DataList << aigwllmmodelprice_tmp
            end
          end
          unless params['ProviderList'].nil?
            @ProviderList = []
            params['ProviderList'].each do |i|
              aigwllmmodelpriceprovider_tmp = AIGWLLMModelPriceProvider.new
              aigwllmmodelpriceprovider_tmp.deserialize(i)
              @ProviderList << aigwllmmodelpriceprovider_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 模型单价供应商出参
      class AIGWLLMModelPriceProvider < TencentCloud::Common::AbstractModel
        # @param Provider: <p>供应商类型标识，如 openai。</p>
        # @type Provider: String
        # @param ProviderName: <p>供应商名称</p>
        # @type ProviderName: String

        attr_accessor :Provider, :ProviderName

        def initialize(provider=nil, providername=nil)
          @Provider = provider
          @ProviderName = providername
        end

        def deserialize(params)
          @Provider = params['Provider']
          @ProviderName = params['ProviderName']
        end
      end

      # AI网关模型阶梯价
      class AIGWLLMModelPriceTier < TencentCloud::Common::AbstractModel
        # @param TierIndex: <p>阶梯价阶梯索引</p><p>取值范围：[1, 5]</p>
        # @type TierIndex: Integer
        # @param MinPromptTokens: <p>最小输入Token数</p>
        # @type MinPromptTokens: Integer
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param MaxPromptTokens: <p>最大输入Token数</p>
        # @type MaxPromptTokens: Integer
        # @param CachedInputPrice: <p>缓存命中模型输入单价</p>
        # @type CachedInputPrice: String

        attr_accessor :TierIndex, :MinPromptTokens, :InputPrice, :OutputPrice, :MaxPromptTokens, :CachedInputPrice

        def initialize(tierindex=nil, minprompttokens=nil, inputprice=nil, outputprice=nil, maxprompttokens=nil, cachedinputprice=nil)
          @TierIndex = tierindex
          @MinPromptTokens = minprompttokens
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @MaxPromptTokens = maxprompttokens
          @CachedInputPrice = cachedinputprice
        end

        def deserialize(params)
          @TierIndex = params['TierIndex']
          @MinPromptTokens = params['MinPromptTokens']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @MaxPromptTokens = params['MaxPromptTokens']
          @CachedInputPrice = params['CachedInputPrice']
        end
      end

      # 模型服务二级路由配置
      class AIGWLLMModelServiceSubRoute < TencentCloud::Common::AbstractModel
        # @param SelectedTypes: <p>生效的路由算法类型：权重路由，模型名称路由、参数路由等Weighted/ModelName/Query (预留多个，暂时只能填写一个)</p>
        # @type SelectedTypes: Array
        # @param WeightedConfig: <p>权重路由配置，最多10个</p>
        # @type WeightedConfig: Array
        # @param LatencyPriorityConfig: <p>延迟路由</p>
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLatencyPriorityConfig`
        # @param ModelServiceConfig: <p>指定模型路由（暂时只用在Token长度路由时的子路由选择）</p>
        # @type ModelServiceConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRouteModelServiceConfig`

        attr_accessor :SelectedTypes, :WeightedConfig, :LatencyPriorityConfig, :ModelServiceConfig

        def initialize(selectedtypes=nil, weightedconfig=nil, latencypriorityconfig=nil, modelserviceconfig=nil)
          @SelectedTypes = selectedtypes
          @WeightedConfig = weightedconfig
          @LatencyPriorityConfig = latencypriorityconfig
          @ModelServiceConfig = modelserviceconfig
        end

        def deserialize(params)
          @SelectedTypes = params['SelectedTypes']
          unless params['WeightedConfig'].nil?
            @WeightedConfig = []
            params['WeightedConfig'].each do |i|
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteWeightedStrategy.new
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp.deserialize(i)
              @WeightedConfig << cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp
            end
          end
          unless params['LatencyPriorityConfig'].nil?
            @LatencyPriorityConfig = AIGWLatencyPriorityConfig.new
            @LatencyPriorityConfig.deserialize(params['LatencyPriorityConfig'])
          end
          unless params['ModelServiceConfig'].nil?
            @ModelServiceConfig = AIGWRouteModelServiceConfig.new
            @ModelServiceConfig.deserialize(params['ModelServiceConfig'])
          end
        end
      end

      # 有序参数改写动作
      class AIGWLLMParamRewriteAction < TencentCloud::Common::AbstractModel
        # @param Operate: <p>动作。取值：</p><ul><li>add：仅当目标不存在时写入</li><li>set：覆盖已有值，不存在则创建</li><li>remove：删除</li><li>rename：重命名<br>与旧接口相同。旧结构的 rename 仅响应 Body 支持，新路径写在 Value。有序规则的 rename 新路径写在 NewKey，不要传 Type 和 Value。</li></ul>
        # @type Operate: String
        # @param Key: <p>参数路径。最大 128 字符。未转义的点号表示分层，反斜杠加点表示键名里的点。不支持数组下标。旧结构中，请求 Body 最多 1 个未转义点号，响应 Body 最多 2 个。有序规则的路径最多 5 段。查询参数不能分层，只允许字母、数字、下划线和中划线。</p>
        # @type Key: String
        # @param Type: <p>参数类型。取值：</p><ul><li>string：字符串</li><li>number：数字</li><li>boolean：布尔</li><li>json：对象或数组</li><li>unset：仅 Legacy 为 true 的兼容动作使用<br>add 和 set 必填。remove 和 rename 不要传。查询参数只允许 string。</li></ul>
        # @type Type: String
        # @param Value: <p>参数值。按 JSON 书写，长度不超过 4096 字节。字符串、数字、布尔、对象或数组直接写 JSON 值。等于和不等于时必填；存在、不存在和删除时不要传。旧结构重命名时，该字段是新的参数路径字符串。有序规则重命名使用 NewKey，不要传本字段。</p>
        # @type Value: String
        # @param NewKey: <p>重命名后的参数路径。最大 128 字符。仅动作为 rename 时必填，不能与原路径相同，也不能互为父子路径。其他动作不要传。</p>
        # @type NewKey: String
        # @param Legacy: <p>是否来自旧结构。true 表示该配置或动作由旧结构转换而来，类型为 unset，可以按旧结构写回。不改变 add 和 set 的执行方式。false 表示调用方直接提交的有序规则。</p>
        # @type Legacy: Boolean

        attr_accessor :Operate, :Key, :Type, :Value, :NewKey, :Legacy

        def initialize(operate=nil, key=nil, type=nil, value=nil, newkey=nil, legacy=nil)
          @Operate = operate
          @Key = key
          @Type = type
          @Value = value
          @NewKey = newkey
          @Legacy = legacy
        end

        def deserialize(params)
          @Operate = params['Operate']
          @Key = params['Key']
          @Type = params['Type']
          @Value = params['Value']
          @NewKey = params['NewKey']
          @Legacy = params['Legacy']
        end
      end

      # 参数改写匹配条件
      class AIGWLLMParamRewriteCondition < TencentCloud::Common::AbstractModel
        # @param Location: 位置。规则取值：
        # - req-body：请求 Body
        # - req-query：请求 Query
        # - resp-body：响应 Body
        # 条件还可以取 req-header、resp-header。请求阶段只能使用请求侧位置，响应阶段只能使用响应侧位置。Header 键名不区分大小写。
        # @type Location: String
        # @param Key: 参数路径。最大 128 字符。未转义的点号表示分层，反斜杠加点表示键名里的点。不支持数组下标。旧结构中，请求 Body 最多 1 个未转义点号，响应 Body 最多 2 个。有序规则的路径最多 5 段。查询参数不能分层，只允许字母、数字、下划线和中划线。
        # @type Key: String
        # @param Operator: 比较方式。取值：
        # - eq：等于
        # - ne：不等于
        # - exists：字段存在
        # - absent：字段不存在
        # 等于和不等于需要 Value。存在和不存在不要传 Value。
        # @type Operator: String
        # @param ValueType: 条件值类型。取值：string、number、boolean、json。等于和不等于未传时按 string 处理。
        # @type ValueType: String
        # @param Value: 参数值。按 JSON 书写，长度不超过 4096 字节。字符串、数字、布尔、对象或数组直接写 JSON 值。等于和不等于时必填；存在、不存在和删除时不要传。旧结构重命名时，该字段是新的参数路径字符串。有序规则重命名使用 NewKey，不要传本字段。
        # @type Value: String

        attr_accessor :Location, :Key, :Operator, :ValueType, :Value

        def initialize(location=nil, key=nil, operator=nil, valuetype=nil, value=nil)
          @Location = location
          @Key = key
          @Operator = operator
          @ValueType = valuetype
          @Value = value
        end

        def deserialize(params)
          @Location = params['Location']
          @Key = params['Key']
          @Operator = params['Operator']
          @ValueType = params['ValueType']
          @Value = params['Value']
        end
      end

      # 有序参数改写配置
      class AIGWLLMParamRewriteConfigV2 < TencentCloud::Common::AbstractModel
        # @param Schema: 规则格式。取值：v2。
        # @type Schema: String
        # @param Enabled: 是否启用参数改写。true 表示启用，false 表示停用。停用后已保存的规则不生效。
        # @type Enabled: Boolean
        # @param Legacy: 是否来自旧结构。true 表示该配置或动作由旧结构转换而来，类型为 unset，可以按旧结构写回。不改变 add 和 set 的执行方式。false 表示调用方直接提交的有序规则。
        # @type Legacy: Boolean
        # @param RequestRules: 请求阶段规则列表。最多 32 条。规则位置只允许 req-body 或 req-query。
        # @type RequestRules: Array
        # @param ResponseRules: 响应阶段规则列表。最多 32 条。规则位置只允许 resp-body。非空数组按元素改写，空数组保持为空数组，空对象可以写入子字段。
        # @type ResponseRules: Array

        attr_accessor :Schema, :Enabled, :Legacy, :RequestRules, :ResponseRules

        def initialize(schema=nil, enabled=nil, legacy=nil, requestrules=nil, responserules=nil)
          @Schema = schema
          @Enabled = enabled
          @Legacy = legacy
          @RequestRules = requestrules
          @ResponseRules = responserules
        end

        def deserialize(params)
          @Schema = params['Schema']
          @Enabled = params['Enabled']
          @Legacy = params['Legacy']
          unless params['RequestRules'].nil?
            @RequestRules = []
            params['RequestRules'].each do |i|
              aigwllmparamrewriterulev2_tmp = AIGWLLMParamRewriteRuleV2.new
              aigwllmparamrewriterulev2_tmp.deserialize(i)
              @RequestRules << aigwllmparamrewriterulev2_tmp
            end
          end
          unless params['ResponseRules'].nil?
            @ResponseRules = []
            params['ResponseRules'].each do |i|
              aigwllmparamrewriterulev2_tmp = AIGWLLMParamRewriteRuleV2.new
              aigwllmparamrewriterulev2_tmp.deserialize(i)
              @ResponseRules << aigwllmparamrewriterulev2_tmp
            end
          end
        end
      end

      # 有序参数改写规则
      class AIGWLLMParamRewriteRuleV2 < TencentCloud::Common::AbstractModel
        # @param Id: 规则 ID。
        # @type Id: String
        # @param Location: 位置。规则取值：
        # - req-body：请求 Body
        # - req-query：请求 Query
        # - resp-body：响应 Body
        # 条件还可以取 req-header、resp-header。请求阶段只能使用请求侧位置，响应阶段只能使用响应侧位置。Header 键名不区分大小写。
        # @type Location: String
        # @param Conditions: 匹配条件列表。最多 5 条，全部满足才执行。条件按改写前的原始内容判断。
        # @type Conditions: Array
        # @param Actions: 动作列表。按数组顺序执行，后一条可以看到前一条的写入结果。
        # @type Actions: Array

        attr_accessor :Id, :Location, :Conditions, :Actions

        def initialize(id=nil, location=nil, conditions=nil, actions=nil)
          @Id = id
          @Location = location
          @Conditions = conditions
          @Actions = actions
        end

        def deserialize(params)
          @Id = params['Id']
          @Location = params['Location']
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              aigwllmparamrewritecondition_tmp = AIGWLLMParamRewriteCondition.new
              aigwllmparamrewritecondition_tmp.deserialize(i)
              @Conditions << aigwllmparamrewritecondition_tmp
            end
          end
          unless params['Actions'].nil?
            @Actions = []
            params['Actions'].each do |i|
              aigwllmparamrewriteaction_tmp = AIGWLLMParamRewriteAction.new
              aigwllmparamrewriteaction_tmp.deserialize(i)
              @Actions << aigwllmparamrewriteaction_tmp
            end
          end
        end
      end

      # 云原生网关模型API 配额降级触发条件信息
      class AIGWLLMQuotaFallbackTrigger < TencentCloud::Common::AbstractModel
        # @param ThresholdPercent: <p>配额感知阈值百分比（RPM 与 TPM 共用）</p><p>取值范围：[0, 99]</p>
        # @type ThresholdPercent: Integer
        # @param CheckDimension: <p>检查维度策略</p><p>枚举值：</p><ul><li>AnyInsufficient：  RPM 或 TPM 任一不足即触发</li><li>AllInsufficient： RPM 和 TPM 同时不足才触发</li></ul>
        # @type CheckDimension: String

        attr_accessor :ThresholdPercent, :CheckDimension

        def initialize(thresholdpercent=nil, checkdimension=nil)
          @ThresholdPercent = thresholdpercent
          @CheckDimension = checkdimension
        end

        def deserialize(params)
          @ThresholdPercent = params['ThresholdPercent']
          @CheckDimension = params['CheckDimension']
        end
      end

      # 云原生网关模型LLM配额限制信息
      class AIGWLLMQuotaLimit < TencentCloud::Common::AbstractModel
        # @param RPMLimit: <p>该模型服务每分钟请求数上限，0 表示该维度不限</p>
        # @type RPMLimit: Integer
        # @param TPMLimit: <p>该模型服务每分钟 Token 数上限，0 表示该维度不限</p>
        # @type TPMLimit: Integer
        # @param ConcurrentCountLimit: <p>并发数限流</p>
        # @type ConcurrentCountLimit: Integer

        attr_accessor :RPMLimit, :TPMLimit, :ConcurrentCountLimit

        def initialize(rpmlimit=nil, tpmlimit=nil, concurrentcountlimit=nil)
          @RPMLimit = rpmlimit
          @TPMLimit = tpmlimit
          @ConcurrentCountLimit = concurrentcountlimit
        end

        def deserialize(params)
          @RPMLimit = params['RPMLimit']
          @TPMLimit = params['TPMLimit']
          @ConcurrentCountLimit = params['ConcurrentCountLimit']
        end
      end

      # AI网关成本报表列表维度信息
      class AIGWLLMResourceDimension < TencentCloud::Common::AbstractModel
        # @param Key: <p>维度Key</p>
        # @type Key: String
        # @param Values: <p>维度值</p>
        # @type Values: Array

        attr_accessor :Key, :Values

        def initialize(key=nil, values=nil)
          @Key = key
          @Values = values
        end

        def deserialize(params)
          @Key = params['Key']
          @Values = params['Values']
        end
      end

      # 单个消费者 Token 用量查询结果
      class AIGWLLMTokenUsageItem < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>消费者Id</p>
        # @type ConsumerId: String
        # @param ConsumerName: <p>消费者名称</p>
        # @type ConsumerName: String
        # @param ConsumerGroups: <p>消费者当前直接所属组列表。网关版本不低于 3.9.8 时，从 Kong CP 当前目录补齐全部直接所属组的 ID、名称和 ConsumerGroupPath，不按 IsPrimary 筛选；无所属组为 []。更早版本保留原消费者组信息且省略路径。</p>
        # @type ConsumerGroups: Array
        # @param ModelServiceId: <p>模型服务Id</p>
        # @type ModelServiceId: String
        # @param ModelServiceName: <p>模型服务名称</p>
        # @type ModelServiceName: String
        # @param InputTokens: <p>输入Token数（包含缓存命中Token数）</p>
        # @type InputTokens: Integer
        # @param CacheReadInputTokens: <p>命中缓存输入Token数</p>
        # @type CacheReadInputTokens: Integer
        # @param OutputTokens: <p>输出Token数</p>
        # @type OutputTokens: Integer
        # @param TotalTokens: <p>消耗总Token数</p>
        # @type TotalTokens: Integer
        # @param RequestCount: <p>请求总数</p>
        # @type RequestCount: Integer
        # @param Cost: <p>花费成本</p>
        # @type Cost: String
        # @param Currency: <p>成本货币单位</p><p>枚举值：</p><ul><li>CNY： 人民币</li></ul><p>当前仅支持CNY</p>
        # @type Currency: String
        # @param DimensionList: <p>按 Dimension 聚合的维度键值；未指定 Dimension 时不返回此字段。</p><p>Key 顺序：</p><ul><li>SecretKey：SecretKeyId、SecretKeyName</li><li>Model：ModelName</li><li>ModelAPI：ModelAPIId、ModelAPIName</li><li>ModelService：ModelServiceId、ModelServiceName</li><li>Consumer：ConsumerId、ConsumerName、ConsumerGroupId、ConsumerGroupName、ConsumerGroupPath</li><li>ConsumerGroup 组行：ConsumerGroupId、ConsumerGroupName、MemberCount、ConsumerGroupPath</li></ul><p>3.9.8 起，消费者行的 ConsumerGroupId、ConsumerGroupName、ConsumerGroupPath 数组按同一下标对应，表示当前全部直接所属组，不按 IsPrimary 筛选；无所属组为 []。组行的 MemberCount 是当前节点及下属存在且未软删消费者的去重人数，不是历史活跃人数；人数已知为零时为 ["0"]，未知为 []。路径来自 Kong CP 当前目录，多父节点使用确定性展示路径；元数据缺失时名称回退 ID，路径为 []。更早版本保留原字段，省略 ConsumerGroupPath。</p><p>User 维度通过 UserId 返回终端用户 ID。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DimensionList: Array
        # @param UserId: <p>终端用户 ID，未识别时返回 Unknown。</p>
        # @type UserId: String

        attr_accessor :ConsumerId, :ConsumerName, :ConsumerGroups, :ModelServiceId, :ModelServiceName, :InputTokens, :CacheReadInputTokens, :OutputTokens, :TotalTokens, :RequestCount, :Cost, :Currency, :DimensionList, :UserId

        def initialize(consumerid=nil, consumername=nil, consumergroups=nil, modelserviceid=nil, modelservicename=nil, inputtokens=nil, cachereadinputtokens=nil, outputtokens=nil, totaltokens=nil, requestcount=nil, cost=nil, currency=nil, dimensionlist=nil, userid=nil)
          @ConsumerId = consumerid
          @ConsumerName = consumername
          @ConsumerGroups = consumergroups
          @ModelServiceId = modelserviceid
          @ModelServiceName = modelservicename
          @InputTokens = inputtokens
          @CacheReadInputTokens = cachereadinputtokens
          @OutputTokens = outputtokens
          @TotalTokens = totaltokens
          @RequestCount = requestcount
          @Cost = cost
          @Currency = currency
          @DimensionList = dimensionlist
          @UserId = userid
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @ConsumerName = params['ConsumerName']
          unless params['ConsumerGroups'].nil?
            @ConsumerGroups = []
            params['ConsumerGroups'].each do |i|
              aigwconsumergroupbrief_tmp = AIGWConsumerGroupBrief.new
              aigwconsumergroupbrief_tmp.deserialize(i)
              @ConsumerGroups << aigwconsumergroupbrief_tmp
            end
          end
          @ModelServiceId = params['ModelServiceId']
          @ModelServiceName = params['ModelServiceName']
          @InputTokens = params['InputTokens']
          @CacheReadInputTokens = params['CacheReadInputTokens']
          @OutputTokens = params['OutputTokens']
          @TotalTokens = params['TotalTokens']
          @RequestCount = params['RequestCount']
          @Cost = params['Cost']
          @Currency = params['Currency']
          unless params['DimensionList'].nil?
            @DimensionList = []
            params['DimensionList'].each do |i|
              aigwllmresourcedimension_tmp = AIGWLLMResourceDimension.new
              aigwllmresourcedimension_tmp.deserialize(i)
              @DimensionList << aigwllmresourcedimension_tmp
            end
          end
          @UserId = params['UserId']
        end
      end

      # Token用量统计结果
      class AIGWLLMTokenUsageListResult < TencentCloud::Common::AbstractModel
        # @param DataList: <p>网关版本不低于 3.9.8 且 Dimension=ConsumerGroup 时，未指定节点筛选则列出 Kong CP 当前目录的全部真实节点，包含同步、自定义、禁用及保留中的软删节点，排除合成展示节点。按当前名称、节点 UUID 升序，先分页节点再查询历史指标；无调用节点仍返回，Token 与请求数补零。节点指标包含历史下属，同一请求可计入多个组行，不能逐行相加作为网关总量。</p>
        # @type DataList: Array
        # @param TotalCount: <p>筛选后的结果总数。新版 ConsumerGroup 查询为候选节点总数，包含无调用节点，不受 Limit / Offset 影响。</p>
        # @type TotalCount: Integer
        # @param OrgAttributionIncomplete: <p>组织归属是否不完整。网关版本不低于 3.9.8，使用 ConsumerGroup 维度或 ConsumerGroupId / ConsumerGroupName 筛选时返回，其余请求省略。true 表示时间及业务筛选范围内存在组归属未知的日志；检查不受组筛选条件遮蔽，空结果也执行检查。组范围统计仅计入可归因日志。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OrgAttributionIncomplete: Boolean

        attr_accessor :DataList, :TotalCount, :OrgAttributionIncomplete

        def initialize(datalist=nil, totalcount=nil, orgattributionincomplete=nil)
          @DataList = datalist
          @TotalCount = totalcount
          @OrgAttributionIncomplete = orgattributionincomplete
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwllmtokenusageitem_tmp = AIGWLLMTokenUsageItem.new
              aigwllmtokenusageitem_tmp.deserialize(i)
              @DataList << aigwllmtokenusageitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @OrgAttributionIncomplete = params['OrgAttributionIncomplete']
        end
      end

      # AI 网关token消耗统计汇总响应结果
      class AIGWLLMTokenUsageStatisticsResult < TencentCloud::Common::AbstractModel
        # @param TotalRequestCount: <p>查询时间范围内请求总数</p>
        # @type TotalRequestCount: Integer
        # @param TotalInputTokens: <p>查询时间范围内总输入Token数（包含命中缓存的Token数）</p>
        # @type TotalInputTokens: Integer
        # @param TotalOutputTokens: <p>查询时间范围内总输出Token数</p>
        # @type TotalOutputTokens: Integer
        # @param TotalCachedReadInputTokens: <p>查询时间范围内总命中缓存输入Token数</p>
        # @type TotalCachedReadInputTokens: Integer
        # @param TotalCost: <p>查询时间范围内总成本</p>
        # @type TotalCost: String
        # @param Currency: <p>成本货币单位</p>
        # @type Currency: String
        # @param TopConsumers: <p>未传 Dimension 时返回原消费者排行；传入 Dimension 时为 []。ConsumerGroup 汇总不逐组拆分。</p>
        # @type TopConsumers: Array
        # @param TotalTokens: <p>查询时间范围内原始 total_tokens 累计</p>
        # @type TotalTokens: Integer
        # @param OrgAttributionIncomplete: <p>组织归属是否不完整。网关版本不低于 3.9.8，使用 ConsumerGroup 维度或 ConsumerGroupId / ConsumerGroupName 筛选时返回，其余请求省略。true 表示时间及业务筛选范围内存在组归属未知的日志；检查不受组筛选条件遮蔽，空结果也执行检查。组范围统计仅计入可归因日志。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OrgAttributionIncomplete: Boolean

        attr_accessor :TotalRequestCount, :TotalInputTokens, :TotalOutputTokens, :TotalCachedReadInputTokens, :TotalCost, :Currency, :TopConsumers, :TotalTokens, :OrgAttributionIncomplete

        def initialize(totalrequestcount=nil, totalinputtokens=nil, totaloutputtokens=nil, totalcachedreadinputtokens=nil, totalcost=nil, currency=nil, topconsumers=nil, totaltokens=nil, orgattributionincomplete=nil)
          @TotalRequestCount = totalrequestcount
          @TotalInputTokens = totalinputtokens
          @TotalOutputTokens = totaloutputtokens
          @TotalCachedReadInputTokens = totalcachedreadinputtokens
          @TotalCost = totalcost
          @Currency = currency
          @TopConsumers = topconsumers
          @TotalTokens = totaltokens
          @OrgAttributionIncomplete = orgattributionincomplete
        end

        def deserialize(params)
          @TotalRequestCount = params['TotalRequestCount']
          @TotalInputTokens = params['TotalInputTokens']
          @TotalOutputTokens = params['TotalOutputTokens']
          @TotalCachedReadInputTokens = params['TotalCachedReadInputTokens']
          @TotalCost = params['TotalCost']
          @Currency = params['Currency']
          unless params['TopConsumers'].nil?
            @TopConsumers = []
            params['TopConsumers'].each do |i|
              aigwtopconsumersitem_tmp = AIGWTopConsumersItem.new
              aigwtopconsumersitem_tmp.deserialize(i)
              @TopConsumers << aigwtopconsumersitem_tmp
            end
          end
          @TotalTokens = params['TotalTokens']
          @OrgAttributionIncomplete = params['OrgAttributionIncomplete']
        end
      end

      # 延迟优先路由配置
      class AIGWLatencyPriorityConfig < TencentCloud::Common::AbstractModel
        # @param Rules: <p>路由规则列表</p>
        # @type Rules: Array
        # @param LatencyMetric: <p>延迟指标</p><p>枚举值：</p><ul><li>LLMLatency： LLM 延迟</li><li>NetworkLatency： 网络延迟</li></ul>
        # @type LatencyMetric: String
        # @param RouteMode: <p>路由策略</p><p>枚举值：</p><ul><li>FastMode： 快速模式</li><li>BalanceMode： 均衡模式</li></ul>
        # @type RouteMode: String

        attr_accessor :Rules, :LatencyMetric, :RouteMode

        def initialize(rules=nil, latencymetric=nil, routemode=nil)
          @Rules = rules
          @LatencyMetric = latencymetric
          @RouteMode = routemode
        end

        def deserialize(params)
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwlatencypriorityrouterule_tmp = AIGWLatencyPriorityRouteRule.new
              aigwlatencypriorityrouterule_tmp.deserialize(i)
              @Rules << aigwlatencypriorityrouterule_tmp
            end
          end
          @LatencyMetric = params['LatencyMetric']
          @RouteMode = params['RouteMode']
        end
      end

      # AI 网关延迟优先路由模型服务
      class AIGWLatencyPriorityRouteRule < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>模型服务id</p>
        # @type ModelServiceId: String

        attr_accessor :ModelServiceId

        def initialize(modelserviceid=nil)
          @ModelServiceId = modelserviceid
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
        end
      end

      # AI 网关模型服务单次请求输入字符长度限制。只拒绝超限输入，不做截断。计量为整个请求 JSON 的 Unicode 字符数。
      class AIGWLengthLimitConfig < TencentCloud::Common::AbstractModel
        # @param EnableInputLimit: <p>是否开启输入长度限制</p>
        # @type EnableInputLimit: Boolean
        # @param MaxInputChars: <p>最大输入长度字符数</p>
        # @type MaxInputChars: Integer

        attr_accessor :EnableInputLimit, :MaxInputChars

        def initialize(enableinputlimit=nil, maxinputchars=nil)
          @EnableInputLimit = enableinputlimit
          @MaxInputChars = maxinputchars
        end

        def deserialize(params)
          @EnableInputLimit = params['EnableInputLimit']
          @MaxInputChars = params['MaxInputChars']
        end
      end

      # 负载均衡配置，仅服务来源（ServiceSource，SourceId 非空）场景生效。
      class AIGWLoadBalanceConfig < TencentCloud::Common::AbstractModel
        # @param Algorithm: <p>负载均衡类型</p><p>枚举值：</p><ul><li>RoundRobin： 轮询</li><li>WeightedRoundRobin： 加权轮询</li><li>LeastConnections： 最少连接</li><li>Random： 随机</li></ul><p>默认值：RoundRobin</p>
        # @type Algorithm: String

        attr_accessor :Algorithm

        def initialize(algorithm=nil)
          @Algorithm = algorithm
        end

        def deserialize(params)
          @Algorithm = params['Algorithm']
        end
      end

      # AI 网关日志输出配置
      class AIGWLogConfig < TencentCloud::Common::AbstractModel
        # @param EnableRequestLogPayloads: <p>是否开启请求 payload 记录日志</p>
        # @type EnableRequestLogPayloads: Boolean
        # @param EnableResponseLogPayloads: <p>是否开启响应 payload 记录日志</p>
        # @type EnableResponseLogPayloads: Boolean
        # @param RequestLogPayloadMaxSize: <p>日志记录的请求body的最大字节数</p><p>取值范围：[512, 1048576]</p><p>EnableRequestLogPayloads 为true时必填</p>
        # @type RequestLogPayloadMaxSize: Integer
        # @param ResponseLogPayloadMaxSize: <p>日志记录的响应body的最大字节数</p><p>取值范围：[512, 1048576]</p><p>EnableResponseLogPayloads 为true时必填</p>
        # @type ResponseLogPayloadMaxSize: Integer
        # @param RequestLogPayloadMode: <p>请求 payload access log 输出模式。MCP情况下不需要传入</p><p>枚举值：</p><ul><li>raw： access log 中 body 记录客户端原始请求</li><li>processed： access log 中 body 记录 AI 网关协议适配、改写、归一化后的 OpenAI-compatible 内容</li></ul>
        # @type RequestLogPayloadMode: String
        # @param ResponseLogPayloadMode: <p>上游原始 payload access log 输出模式。MCP情况下不需要传入</p><p>枚举值：</p><ul><li>raw： access log 中 body 记录客户端原始上游响应</li><li>processed： access log 中 body 记录 AI 网关协议适配、改写、归一化后的 OpenAI-compatible 内容</li></ul>
        # @type ResponseLogPayloadMode: String
        # @param RequestLogPayloadTruncationPolicy: <p>请求 Body 大小裁剪策略</p><p>枚举值：</p><ul><li>Bounded： 裁剪大小</li><li>UnBounded： 不裁剪大小</li></ul>
        # @type RequestLogPayloadTruncationPolicy: String
        # @param ResponseLogPayloadTruncationPolicy: <p>响应 Body 大小裁剪策略</p><p>枚举值：</p><ul><li>Bounded： 裁剪大小</li><li>UnBounded： 不裁剪大小</li></ul>
        # @type ResponseLogPayloadTruncationPolicy: String

        attr_accessor :EnableRequestLogPayloads, :EnableResponseLogPayloads, :RequestLogPayloadMaxSize, :ResponseLogPayloadMaxSize, :RequestLogPayloadMode, :ResponseLogPayloadMode, :RequestLogPayloadTruncationPolicy, :ResponseLogPayloadTruncationPolicy

        def initialize(enablerequestlogpayloads=nil, enableresponselogpayloads=nil, requestlogpayloadmaxsize=nil, responselogpayloadmaxsize=nil, requestlogpayloadmode=nil, responselogpayloadmode=nil, requestlogpayloadtruncationpolicy=nil, responselogpayloadtruncationpolicy=nil)
          @EnableRequestLogPayloads = enablerequestlogpayloads
          @EnableResponseLogPayloads = enableresponselogpayloads
          @RequestLogPayloadMaxSize = requestlogpayloadmaxsize
          @ResponseLogPayloadMaxSize = responselogpayloadmaxsize
          @RequestLogPayloadMode = requestlogpayloadmode
          @ResponseLogPayloadMode = responselogpayloadmode
          @RequestLogPayloadTruncationPolicy = requestlogpayloadtruncationpolicy
          @ResponseLogPayloadTruncationPolicy = responselogpayloadtruncationpolicy
        end

        def deserialize(params)
          @EnableRequestLogPayloads = params['EnableRequestLogPayloads']
          @EnableResponseLogPayloads = params['EnableResponseLogPayloads']
          @RequestLogPayloadMaxSize = params['RequestLogPayloadMaxSize']
          @ResponseLogPayloadMaxSize = params['ResponseLogPayloadMaxSize']
          @RequestLogPayloadMode = params['RequestLogPayloadMode']
          @ResponseLogPayloadMode = params['ResponseLogPayloadMode']
          @RequestLogPayloadTruncationPolicy = params['RequestLogPayloadTruncationPolicy']
          @ResponseLogPayloadTruncationPolicy = params['ResponseLogPayloadTruncationPolicy']
        end
      end

      # AI 网关日志脱敏配置
      class AIGWLogDesensitizeConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>日志脱敏配置总开关</p>
        # @type Enabled: Boolean
        # @param PredefinedRuleTypes: <p>内置规则类型：Phone、IdCard、BankCard、Email、IP、Name</p>
        # @type PredefinedRuleTypes: Array
        # @param CustomRules: <p>自定义规则，最多 20 条</p>
        # @type CustomRules: Array
        # @param Scope: <p>脱敏方向：Request、Response；为空时默认两者</p>
        # @type Scope: Array

        attr_accessor :Enabled, :PredefinedRuleTypes, :CustomRules, :Scope

        def initialize(enabled=nil, predefinedruletypes=nil, customrules=nil, scope=nil)
          @Enabled = enabled
          @PredefinedRuleTypes = predefinedruletypes
          @CustomRules = customrules
          @Scope = scope
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @PredefinedRuleTypes = params['PredefinedRuleTypes']
          unless params['CustomRules'].nil?
            @CustomRules = []
            params['CustomRules'].each do |i|
              aigwcustomdesensitizerule_tmp = AIGWCustomDesensitizeRule.new
              aigwcustomdesensitizerule_tmp.deserialize(i)
              @CustomRules << aigwcustomdesensitizerule_tmp
            end
          end
          @Scope = params['Scope']
        end
      end

      # 模型访问组详情
      class AIGWMAGDetail < TencentCloud::Common::AbstractModel
        # @param MagInfo: <p>MAG 基础信息</p>
        # @type MagInfo: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMAGInfo`
        # @param ReferencedByConsumerGroups: <p>引用该 MAG 的消费者组 ID 列表</p>
        # @type ReferencedByConsumerGroups: Array

        attr_accessor :MagInfo, :ReferencedByConsumerGroups

        def initialize(maginfo=nil, referencedbyconsumergroups=nil)
          @MagInfo = maginfo
          @ReferencedByConsumerGroups = referencedbyconsumergroups
        end

        def deserialize(params)
          unless params['MagInfo'].nil?
            @MagInfo = AIGWMAGInfo.new
            @MagInfo.deserialize(params['MagInfo'])
          end
          @ReferencedByConsumerGroups = params['ReferencedByConsumerGroups']
        end
      end

      # 模型访问组信息
      class AIGWMAGInfo < TencentCloud::Common::AbstractModel
        # @param MagId: <p>MAG ID</p>
        # @type MagId: String
        # @param Name: <p>MAG名字</p>
        # @type Name: String
        # @param Description: <p>MAG描述</p>
        # @type Description: String
        # @param ModelNames: <p>模型列表</p>
        # @type ModelNames: Array
        # @param ModelCount: <p>包含的模型数量</p>
        # @type ModelCount: Integer
        # @param ReferencedByCount: <p>被引用的授权记录数</p>
        # @type ReferencedByCount: Integer
        # @param CreatedAt: <p>创建时间</p>
        # @type CreatedAt: String
        # @param UpdatedAt: <p>修改时间</p>
        # @type UpdatedAt: String
        # @param AllowedModels: <p>模型 + 供应商明细</p>
        # @type AllowedModels: Array

        attr_accessor :MagId, :Name, :Description, :ModelNames, :ModelCount, :ReferencedByCount, :CreatedAt, :UpdatedAt, :AllowedModels

        def initialize(magid=nil, name=nil, description=nil, modelnames=nil, modelcount=nil, referencedbycount=nil, createdat=nil, updatedat=nil, allowedmodels=nil)
          @MagId = magid
          @Name = name
          @Description = description
          @ModelNames = modelnames
          @ModelCount = modelcount
          @ReferencedByCount = referencedbycount
          @CreatedAt = createdat
          @UpdatedAt = updatedat
          @AllowedModels = allowedmodels
        end

        def deserialize(params)
          @MagId = params['MagId']
          @Name = params['Name']
          @Description = params['Description']
          @ModelNames = params['ModelNames']
          @ModelCount = params['ModelCount']
          @ReferencedByCount = params['ReferencedByCount']
          @CreatedAt = params['CreatedAt']
          @UpdatedAt = params['UpdatedAt']
          unless params['AllowedModels'].nil?
            @AllowedModels = []
            params['AllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @AllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # 模型访问组列表
      class AIGWMAGList < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param MagList: <p>MAG列表</p>
        # @type MagList: Array

        attr_accessor :TotalCount, :MagList

        def initialize(totalcount=nil, maglist=nil)
          @TotalCount = totalcount
          @MagList = maglist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['MagList'].nil?
            @MagList = []
            params['MagList'].each do |i|
              aigwmaginfo_tmp = AIGWMAGInfo.new
              aigwmaginfo_tmp.deserialize(i)
              @MagList << aigwmaginfo_tmp
            end
          end
        end
      end

      # MCP路由对象
      class AIGWMCPRoute < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Expression: <p>路由表达式</p>
        # @type Expression: String
        # @param HeaderMatch: <p>Header匹配规则</p>
        # @type HeaderMatch: Array
        # @param IsDefault: <p>是否为默认路由</p><p>枚举值：</p><ul><li>true： 是</li><li>false： 否</li></ul>
        # @type IsDefault: Boolean
        # @param Methods: <p>http path</p>
        # @type Methods: Array
        # @param Name: <p>路由名称</p>
        # @type Name: String
        # @param Path: <p>路由路径</p>
        # @type Path: String
        # @param PathMatchType: <p>路径匹配方式</p><p>枚举值：</p><ul><li>Exact： 精确</li><li>Prefix： 前缀</li><li>Regex： 正则</li></ul>
        # @type PathMatchType: String
        # @param Priority: <p>优先级</p>
        # @type Priority: Integer
        # @param RouteId: <p>路由ID</p>
        # @type RouteId: String
        # @param Status: <p>启用/禁用状态</p><p>枚举值：</p><ul><li>Enabled： 启用</li><li>Disabled： 禁用</li></ul>
        # @type Status: String
        # @param PreserveHost: <p>是否开启保留原Host功能</p>
        # @type PreserveHost: Boolean
        # @param Description: <p>路由描述</p>
        # @type Description: String

        attr_accessor :CreateTime, :Expression, :HeaderMatch, :IsDefault, :Methods, :Name, :Path, :PathMatchType, :Priority, :RouteId, :Status, :PreserveHost, :Description

        def initialize(createtime=nil, expression=nil, headermatch=nil, isdefault=nil, methods=nil, name=nil, path=nil, pathmatchtype=nil, priority=nil, routeid=nil, status=nil, preservehost=nil, description=nil)
          @CreateTime = createtime
          @Expression = expression
          @HeaderMatch = headermatch
          @IsDefault = isdefault
          @Methods = methods
          @Name = name
          @Path = path
          @PathMatchType = pathmatchtype
          @Priority = priority
          @RouteId = routeid
          @Status = status
          @PreserveHost = preservehost
          @Description = description
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @Expression = params['Expression']
          unless params['HeaderMatch'].nil?
            @HeaderMatch = []
            params['HeaderMatch'].each do |i|
              aigwheaderrule_tmp = AIGWHeaderRule.new
              aigwheaderrule_tmp.deserialize(i)
              @HeaderMatch << aigwheaderrule_tmp
            end
          end
          @IsDefault = params['IsDefault']
          @Methods = params['Methods']
          @Name = params['Name']
          @Path = params['Path']
          @PathMatchType = params['PathMatchType']
          @Priority = params['Priority']
          @RouteId = params['RouteId']
          @Status = params['Status']
          @PreserveHost = params['PreserveHost']
          @Description = params['Description']
        end
      end

      # MCP路由规则的校验结果
      class AIGWMCPRouteCheckResult < TencentCloud::Common::AbstractModel
        # @param ConflictRouteId: <p>冲突路由ID</p>
        # @type ConflictRouteId: String
        # @param IsConflict: <p>是否冲突</p><p>枚举值：</p><ul><li>true： 冲突</li><li>false： 未冲突</li></ul>
        # @type IsConflict: Boolean
        # @param Reason: <p>冲突原因</p>
        # @type Reason: String

        attr_accessor :ConflictRouteId, :IsConflict, :Reason

        def initialize(conflictrouteid=nil, isconflict=nil, reason=nil)
          @ConflictRouteId = conflictrouteid
          @IsConflict = isconflict
          @Reason = reason
        end

        def deserialize(params)
          @ConflictRouteId = params['ConflictRouteId']
          @IsConflict = params['IsConflict']
          @Reason = params['Reason']
        end
      end

      # MCP 路由列表分页查询结果
      class AIGWMCPRouteListResult < TencentCloud::Common::AbstractModel
        # @param DataList: <p>路由列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwmcproute_tmp = AIGWMCPRoute.new
              aigwmcproute_tmp.deserialize(i)
              @DataList << aigwmcproute_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # MCP Server详情
      class AIGWMCPServer < TencentCloud::Common::AbstractModel
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param Name: <p>MCP Server名称</p>
        # @type Name: String
        # @param ServerType: <p>MCP Server类型，取值：MCP/Rest2MCP</p>
        # @type ServerType: String
        # @param Transport: <p>协议类型，取值: StreamableHttp</p>
        # @type Transport: String
        # @param UpstreamType: <p>后端类型</p><p>枚举值：</p><ul><li>MCPRegistry： mcp 注册中心</li><li>Registry： 普通注册中心</li><li>HostIP： 域名或ip</li><li>VirtualMCPServer： 虚拟MCPServer</li><li>DNS： 私有域名</li><li>Kubernetes： Kubernetes服务</li></ul>
        # @type UpstreamType: String
        # @param DisplayName: <p>展示名字</p>
        # @type DisplayName: String
        # @param MCPEndpoint: <p>MCP提供给客户端的Endpoint</p>
        # @type MCPEndpoint: String
        # @param UpstreamInfo: <p>注册中心来源信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpstreamInfo: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPUpstreamInfoDetail`
        # @param SessionConfig: <p>会话配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SessionConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPSessionConfig`
        # @param Timeout: <p>超时时间，单位ms</p>
        # @type Timeout: Integer
        # @param RetryCount: <p>失败重试次数</p>
        # @type RetryCount: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Status: <p>运行状态</p><p>枚举值：</p><ul><li>Online： 在线</li><li>Offline： 离线</li><li>Error： 错误</li></ul>
        # @type Status: String
        # @param EnableHealthCheck: <p>是否启用健康检查</p>
        # @type EnableHealthCheck: Boolean
        # @param HealthCheck: <p>健康检查配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HealthCheck: :class:`Tencentcloud::Cngw.v20230418.models.AIGWHealthCheckSetting`
        # @param ToolCountLimit: <p>Tool分组内工具数量限制</p>
        # @type ToolCountLimit: Integer
        # @param ConflictStrategy: <p>Tool分组内工具命名冲突策略</p><p>枚举值：</p><ul><li>AutoPrefix： 自动前缀</li><li>Reject： 拒绝</li></ul>
        # @type ConflictStrategy: String
        # @param MarketStatus: <p>MCP 市场发布状态</p><p>枚举值：</p><ul><li>None： 未发布</li><li>Published： 已发布</li></ul>
        # @type MarketStatus: String
        # @param PreserveHost: <p>是否开启保留原Host功能</p>
        # @type PreserveHost: Boolean
        # @param LogConfig: <p>日志采集配置</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param ParamRewriteConfig: <p>服务级参数重写规则</p>
        # @type ParamRewriteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerParamRewriteConfig`
        # @param GatewayVerifyConfig: <p>网关验签配置</p>
        # @type GatewayVerifyConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWGatewayVerifyConfig`
        # @param ResponseContentType: <p>Rest2MCP类型的服务，响应格式</p><p>枚举值：</p><ul><li>application/json： json格式</li><li>text/event-stream： 流式传输</li></ul>
        # @type ResponseContentType: String
        # @param MappingConfig: <p>数据库映射配置</p>
        # @type MappingConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWDBMappingConfig`

        attr_accessor :ServerId, :Name, :ServerType, :Transport, :UpstreamType, :DisplayName, :MCPEndpoint, :UpstreamInfo, :SessionConfig, :Timeout, :RetryCount, :CreateTime, :UpdateTime, :Description, :Status, :EnableHealthCheck, :HealthCheck, :ToolCountLimit, :ConflictStrategy, :MarketStatus, :PreserveHost, :LogConfig, :ParamRewriteConfig, :GatewayVerifyConfig, :ResponseContentType, :MappingConfig

        def initialize(serverid=nil, name=nil, servertype=nil, transport=nil, upstreamtype=nil, displayname=nil, mcpendpoint=nil, upstreaminfo=nil, sessionconfig=nil, timeout=nil, retrycount=nil, createtime=nil, updatetime=nil, description=nil, status=nil, enablehealthcheck=nil, healthcheck=nil, toolcountlimit=nil, conflictstrategy=nil, marketstatus=nil, preservehost=nil, logconfig=nil, paramrewriteconfig=nil, gatewayverifyconfig=nil, responsecontenttype=nil, mappingconfig=nil)
          @ServerId = serverid
          @Name = name
          @ServerType = servertype
          @Transport = transport
          @UpstreamType = upstreamtype
          @DisplayName = displayname
          @MCPEndpoint = mcpendpoint
          @UpstreamInfo = upstreaminfo
          @SessionConfig = sessionconfig
          @Timeout = timeout
          @RetryCount = retrycount
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Description = description
          @Status = status
          @EnableHealthCheck = enablehealthcheck
          @HealthCheck = healthcheck
          @ToolCountLimit = toolcountlimit
          @ConflictStrategy = conflictstrategy
          @MarketStatus = marketstatus
          @PreserveHost = preservehost
          @LogConfig = logconfig
          @ParamRewriteConfig = paramrewriteconfig
          @GatewayVerifyConfig = gatewayverifyconfig
          @ResponseContentType = responsecontenttype
          @MappingConfig = mappingconfig
        end

        def deserialize(params)
          @ServerId = params['ServerId']
          @Name = params['Name']
          @ServerType = params['ServerType']
          @Transport = params['Transport']
          @UpstreamType = params['UpstreamType']
          @DisplayName = params['DisplayName']
          @MCPEndpoint = params['MCPEndpoint']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = AIGWMCPUpstreamInfoDetail.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          unless params['SessionConfig'].nil?
            @SessionConfig = AIGWMCPSessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
          @Timeout = params['Timeout']
          @RetryCount = params['RetryCount']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Description = params['Description']
          @Status = params['Status']
          @EnableHealthCheck = params['EnableHealthCheck']
          unless params['HealthCheck'].nil?
            @HealthCheck = AIGWHealthCheckSetting.new
            @HealthCheck.deserialize(params['HealthCheck'])
          end
          @ToolCountLimit = params['ToolCountLimit']
          @ConflictStrategy = params['ConflictStrategy']
          @MarketStatus = params['MarketStatus']
          @PreserveHost = params['PreserveHost']
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['ParamRewriteConfig'].nil?
            @ParamRewriteConfig = AIGWMCPServerParamRewriteConfig.new
            @ParamRewriteConfig.deserialize(params['ParamRewriteConfig'])
          end
          unless params['GatewayVerifyConfig'].nil?
            @GatewayVerifyConfig = AIGWGatewayVerifyConfig.new
            @GatewayVerifyConfig.deserialize(params['GatewayVerifyConfig'])
          end
          @ResponseContentType = params['ResponseContentType']
          unless params['MappingConfig'].nil?
            @MappingConfig = AIGWDBMappingConfig.new
            @MappingConfig.deserialize(params['MappingConfig'])
          end
        end
      end

      # AI 网关 MCP Server ACL 配置详情
      class AIGWMCPServerACLResult < TencentCloud::Common::AbstractModel
        # @param ACLType: <p>黑白名单鉴权类型</p><p>枚举值：</p><ul><li>None： 不鉴权</li><li>Allow： 白名单</li><li>Deny： 黑名单</li></ul>
        # @type ACLType: String
        # @param ACLConsumers: <p>关联的消费者ID列表</p>
        # @type ACLConsumers: Array
        # @param ACLConsumerGroups: <p>关联的消费者组ID列表</p>
        # @type ACLConsumerGroups: Array
        # @param AuthType: <p>认证类型</p><p>枚举值：</p><ul><li>None： 无认证</li><li>ApiKey： API Key认证</li></ul>
        # @type AuthType: String

        attr_accessor :ACLType, :ACLConsumers, :ACLConsumerGroups, :AuthType

        def initialize(acltype=nil, aclconsumers=nil, aclconsumergroups=nil, authtype=nil)
          @ACLType = acltype
          @ACLConsumers = aclconsumers
          @ACLConsumerGroups = aclconsumergroups
          @AuthType = authtype
        end

        def deserialize(params)
          @ACLType = params['ACLType']
          unless params['ACLConsumers'].nil?
            @ACLConsumers = []
            params['ACLConsumers'].each do |i|
              aigwaclsubject_tmp = AIGWACLSubject.new
              aigwaclsubject_tmp.deserialize(i)
              @ACLConsumers << aigwaclsubject_tmp
            end
          end
          unless params['ACLConsumerGroups'].nil?
            @ACLConsumerGroups = []
            params['ACLConsumerGroups'].each do |i|
              aigwaclsubject_tmp = AIGWACLSubject.new
              aigwaclsubject_tmp.deserialize(i)
              @ACLConsumerGroups << aigwaclsubject_tmp
            end
          end
          @AuthType = params['AuthType']
        end
      end

      # AI 网关 MCP Server 认证配置详情
      class AIGWMCPServerAuthResult < TencentCloud::Common::AbstractModel
        # @param AuthType: <p>MCP服务认证类型</p><p>枚举值：</p><ul><li>None： 无认证</li><li>ApiKey： API Key认证</li></ul>
        # @type AuthType: String
        # @param JWTAuthConfig: <p>JWT认证配置</p>
        # @type JWTAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWJWTAuthPluginConfig`
        # @param OAuthAuthConfig: <p>OAuth2认证配置</p>
        # @type OAuthAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOAuthAuthPluginConfig`
        # @param OIDCAuthConfig: <p>OIDC认证配置</p>
        # @type OIDCAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOIDCAuthPluginConfig`

        attr_accessor :AuthType, :JWTAuthConfig, :OAuthAuthConfig, :OIDCAuthConfig

        def initialize(authtype=nil, jwtauthconfig=nil, oauthauthconfig=nil, oidcauthconfig=nil)
          @AuthType = authtype
          @JWTAuthConfig = jwtauthconfig
          @OAuthAuthConfig = oauthauthconfig
          @OIDCAuthConfig = oidcauthconfig
        end

        def deserialize(params)
          @AuthType = params['AuthType']
          unless params['JWTAuthConfig'].nil?
            @JWTAuthConfig = AIGWJWTAuthPluginConfig.new
            @JWTAuthConfig.deserialize(params['JWTAuthConfig'])
          end
          unless params['OAuthAuthConfig'].nil?
            @OAuthAuthConfig = AIGWOAuthAuthPluginConfig.new
            @OAuthAuthConfig.deserialize(params['OAuthAuthConfig'])
          end
          unless params['OIDCAuthConfig'].nil?
            @OIDCAuthConfig = AIGWOIDCAuthPluginConfig.new
            @OIDCAuthConfig.deserialize(params['OIDCAuthConfig'])
          end
        end
      end

      # MCP Server 列表
      class AIGWMCPServerList < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param DataList: <p>mcp server 数据列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwmcpserver_tmp = AIGWMCPServer.new
              aigwmcpserver_tmp.deserialize(i)
              @DataList << aigwmcpserver_tmp
            end
          end
        end
      end

      # AI 网关 HTTP 转 MCP 参数改写配置
      class AIGWMCPServerParamRewriteConfig < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启服务级参数重写</p>
        # @type Enable: Boolean
        # @param Request: <p>服务级请求参数重写配置</p>
        # @type Request: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerRequestRewriteConfig`

        attr_accessor :Enable, :Request

        def initialize(enable=nil, request=nil)
          @Enable = enable
          @Request = request
        end

        def deserialize(params)
          @Enable = params['Enable']
          unless params['Request'].nil?
            @Request = AIGWMCPServerRequestRewriteConfig.new
            @Request.deserialize(params['Request'])
          end
        end
      end

      # AI 网关 MCP Server 参数改写规则
      class AIGWMCPServerParamRewriteRule < TencentCloud::Common::AbstractModel
        # @param Operate: <p>操作方式</p>
        # @type Operate: String
        # @param Key: <p>键</p>
        # @type Key: String
        # @param Value: <p>值</p>
        # @type Value: String

        attr_accessor :Operate, :Key, :Value

        def initialize(operate=nil, key=nil, value=nil)
          @Operate = operate
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Operate = params['Operate']
          @Key = params['Key']
          @Value = params['Value']
        end
      end

      # AI 网关 HTTP 转 MCP 请求阶段参数改写配置
      class AIGWMCPServerRequestRewriteConfig < TencentCloud::Common::AbstractModel
        # @param Headers: <p>头部重写规则</p>
        # @type Headers: Array

        attr_accessor :Headers

        def initialize(headers=nil)
          @Headers = headers
        end

        def deserialize(params)
          unless params['Headers'].nil?
            @Headers = []
            params['Headers'].each do |i|
              aigwmcpserverparamrewriterule_tmp = AIGWMCPServerParamRewriteRule.new
              aigwmcpserverparamrewriterule_tmp.deserialize(i)
              @Headers << aigwmcpserverparamrewriterule_tmp
            end
          end
        end
      end

      # 云原生网关MCP会话配置
      class AIGWMCPSessionConfig < TencentCloud::Common::AbstractModel
        # @param SessionStorage: <p>会话存储类型</p><p>枚举值：</p><ul><li>memory： 内存</li><li>redis： redis</li></ul>
        # @type SessionStorage: String
        # @param RedisConfig: <p>Redis配置</p>
        # @type RedisConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRedisConfig`

        attr_accessor :SessionStorage, :RedisConfig

        def initialize(sessionstorage=nil, redisconfig=nil)
          @SessionStorage = sessionstorage
          @RedisConfig = redisconfig
        end

        def deserialize(params)
          @SessionStorage = params['SessionStorage']
          unless params['RedisConfig'].nil?
            @RedisConfig = AIGWRedisConfig.new
            @RedisConfig.deserialize(params['RedisConfig'])
          end
        end
      end

      # AI 网关 Tool ACL 单条记录（DescribeMCPToolACLList 数组元素）
      class AIGWMCPToolACLItem < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>MCP工具ID</p>
        # @type ToolId: String
        # @param ToolName: <p>MCP工具名称</p>
        # @type ToolName: String
        # @param ACLType: <p>MCP工具鉴权类型</p><p>枚举值：</p><ul><li>None： 继承server鉴权类型</li><li>Allow： 白名单</li><li>Deny： 黑名单</li></ul>
        # @type ACLType: String
        # @param ACLConsumers: <p>关联的消费者ID列表</p>
        # @type ACLConsumers: Array
        # @param ACLConsumerGroups: <p>关联的消费者组ID列表</p>
        # @type ACLConsumerGroups: Array

        attr_accessor :ToolId, :ToolName, :ACLType, :ACLConsumers, :ACLConsumerGroups

        def initialize(toolid=nil, toolname=nil, acltype=nil, aclconsumers=nil, aclconsumergroups=nil)
          @ToolId = toolid
          @ToolName = toolname
          @ACLType = acltype
          @ACLConsumers = aclconsumers
          @ACLConsumerGroups = aclconsumergroups
        end

        def deserialize(params)
          @ToolId = params['ToolId']
          @ToolName = params['ToolName']
          @ACLType = params['ACLType']
          unless params['ACLConsumers'].nil?
            @ACLConsumers = []
            params['ACLConsumers'].each do |i|
              aigwaclsubject_tmp = AIGWACLSubject.new
              aigwaclsubject_tmp.deserialize(i)
              @ACLConsumers << aigwaclsubject_tmp
            end
          end
          unless params['ACLConsumerGroups'].nil?
            @ACLConsumerGroups = []
            params['ACLConsumerGroups'].each do |i|
              aigwaclsubject_tmp = AIGWACLSubject.new
              aigwaclsubject_tmp.deserialize(i)
              @ACLConsumerGroups << aigwaclsubject_tmp
            end
          end
        end
      end

      # AI 网关 mcp server 下所有 tool 的 ACL 状态
      class AIGWMCPToolACLListResult < TencentCloud::Common::AbstractModel
        # @param ACLType: <p>黑白名单鉴权类型</p><p>枚举值：</p><ul><li>None： 不鉴权</li><li>Allow： 白名单</li><li>Deny： 黑名单</li></ul>
        # @type ACLType: String
        # @param DataList: <p>数据列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>计数</p>
        # @type TotalCount: Integer

        attr_accessor :ACLType, :DataList, :TotalCount

        def initialize(acltype=nil, datalist=nil, totalcount=nil)
          @ACLType = acltype
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          @ACLType = params['ACLType']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwmcptoolaclitem_tmp = AIGWMCPToolACLItem.new
              aigwmcptoolaclitem_tmp.deserialize(i)
              @DataList << aigwmcptoolaclitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 数据库工具配置
      class AIGWMCPToolDBConfig < TencentCloud::Common::AbstractModel
        # @param SqlTemplate: <p>参数化 SQL 模板</p>
        # @type SqlTemplate: String
        # @param Params: <p>执行器参数定义</p>
        # @type Params: Array
        # @param Database: <p>从模板反解出的库名</p>
        # @type Database: String
        # @param Table: <p>从模板反解出的表名</p>
        # @type Table: String

        attr_accessor :SqlTemplate, :Params, :Database, :Table

        def initialize(sqltemplate=nil, params=nil, database=nil, table=nil)
          @SqlTemplate = sqltemplate
          @Params = params
          @Database = database
          @Table = table
        end

        def deserialize(params)
          @SqlTemplate = params['SqlTemplate']
          unless params['Params'].nil?
            @Params = []
            params['Params'].each do |i|
              aigwmcptooldbparam_tmp = AIGWMCPToolDBParam.new
              aigwmcptooldbparam_tmp.deserialize(i)
              @Params << aigwmcptooldbparam_tmp
            end
          end
          @Database = params['Database']
          @Table = params['Table']
        end
      end

      # AI网关数据库 MCP 工具执行参数
      class AIGWMCPToolDBParam < TencentCloud::Common::AbstractModel
        # @param Name: <p>参数名</p>
        # @type Name: String
        # @param Type: <p>参数数据类型</p>
        # @type Type: String
        # @param Slot: <p>参数槽位类型</p>
        # @type Slot: String
        # @param Ordinal: <p>占位符顺序</p>
        # @type Ordinal: Integer
        # @param Default: <p>limit 槽位的默认值</p>
        # @type Default: Integer

        attr_accessor :Name, :Type, :Slot, :Ordinal, :Default

        def initialize(name=nil, type=nil, slot=nil, ordinal=nil, default=nil)
          @Name = name
          @Type = type
          @Slot = slot
          @Ordinal = ordinal
          @Default = default
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Slot = params['Slot']
          @Ordinal = params['Ordinal']
          @Default = params['Default']
        end
      end

      # mcp tool版本信息
      class AIGWMCPToolVersion < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Creator: <p>创建者</p>
        # @type Creator: String
        # @param IsActive: <p>是否生效</p>
        # @type IsActive: Boolean
        # @param TotalParam: <p>总参数</p>
        # @type TotalParam: Integer
        # @param Version: <p>版本号</p>
        # @type Version: String

        attr_accessor :CreateTime, :Creator, :IsActive, :TotalParam, :Version

        def initialize(createtime=nil, creator=nil, isactive=nil, totalparam=nil, version=nil)
          @CreateTime = createtime
          @Creator = creator
          @IsActive = isactive
          @TotalParam = totalparam
          @Version = version
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @Creator = params['Creator']
          @IsActive = params['IsActive']
          @TotalParam = params['TotalParam']
          @Version = params['Version']
        end
      end

      # 分页查询返回的mcp tool version列表
      class AIGWMCPToolVersionList < TencentCloud::Common::AbstractModel
        # @param MCPToolVersions: <p>mcp. tool 版本详情</p>
        # @type MCPToolVersions: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer

        attr_accessor :MCPToolVersions, :TotalCount

        def initialize(mcptoolversions=nil, totalcount=nil)
          @MCPToolVersions = mcptoolversions
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['MCPToolVersions'].nil?
            @MCPToolVersions = []
            params['MCPToolVersions'].each do |i|
              aigwmcptoolversion_tmp = AIGWMCPToolVersion.new
              aigwmcptoolversion_tmp.deserialize(i)
              @MCPToolVersions << aigwmcptoolversion_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 云原生网关MCP后端信息,用于创建、修改请求
      class AIGWMCPUpstreamInfo < TencentCloud::Common::AbstractModel
        # @param SourceId: <p>注册中心来源ID</p>
        # @type SourceId: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param MCPServerId: <p>MCP服务 id</p>
        # @type MCPServerId: String
        # @param Protocol: <p>协议，UpstreamType是Registry 时必传</p><ul><li>http</li><li>https</li></ul>
        # @type Protocol: String
        # @param Host: <p>域名或ip</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param ServiceId: <p>服务 id</p>
        # @type ServiceId: String
        # @param ServiceGroup: <p>服务分组</p>
        # @type ServiceGroup: String
        # @param MCPEndpoint: <p>mcp endpoint</p>
        # @type MCPEndpoint: String
        # @param MessageEndpoint: <p>message端点路径，SSE协议时配置</p>
        # @type MessageEndpoint: String
        # @param TLSConfig: <p>TLS认证配置</p>
        # @type TLSConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWUpstreamTLSConfig`

        attr_accessor :SourceId, :Namespace, :MCPServerId, :Protocol, :Host, :Port, :ServiceId, :ServiceGroup, :MCPEndpoint, :MessageEndpoint, :TLSConfig

        def initialize(sourceid=nil, namespace=nil, mcpserverid=nil, protocol=nil, host=nil, port=nil, serviceid=nil, servicegroup=nil, mcpendpoint=nil, messageendpoint=nil, tlsconfig=nil)
          @SourceId = sourceid
          @Namespace = namespace
          @MCPServerId = mcpserverid
          @Protocol = protocol
          @Host = host
          @Port = port
          @ServiceId = serviceid
          @ServiceGroup = servicegroup
          @MCPEndpoint = mcpendpoint
          @MessageEndpoint = messageendpoint
          @TLSConfig = tlsconfig
        end

        def deserialize(params)
          @SourceId = params['SourceId']
          @Namespace = params['Namespace']
          @MCPServerId = params['MCPServerId']
          @Protocol = params['Protocol']
          @Host = params['Host']
          @Port = params['Port']
          @ServiceId = params['ServiceId']
          @ServiceGroup = params['ServiceGroup']
          @MCPEndpoint = params['MCPEndpoint']
          @MessageEndpoint = params['MessageEndpoint']
          unless params['TLSConfig'].nil?
            @TLSConfig = AIGWUpstreamTLSConfig.new
            @TLSConfig.deserialize(params['TLSConfig'])
          end
        end
      end

      # 云原生网关MCP后端信息，用于展示
      class AIGWMCPUpstreamInfoDetail < TencentCloud::Common::AbstractModel
        # @param SourceId: <p>注册中心来源ID</p>
        # @type SourceId: String
        # @param SourceName: <p>注册中心来源名称, 入参不传，用于返回</p>
        # @type SourceName: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param MCPServerId: <p>服务 id</p>
        # @type MCPServerId: String
        # @param Protocol: <p>协议，UpstreamType是Registry 时必传</p><ul><li>http</li><li>https</li></ul>
        # @type Protocol: String
        # @param Host: <p>域名或ip</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param ServiceId: <p>服务 id</p>
        # @type ServiceId: String
        # @param ServiceName: <p>服务名字</p>
        # @type ServiceName: String
        # @param ServiceGroup: <p>服务分组</p>
        # @type ServiceGroup: String
        # @param MCPEndpoint: <p>mcp endpoint</p>
        # @type MCPEndpoint: String
        # @param MessageEndpoint: <p>SSE message路径</p>
        # @type MessageEndpoint: String
        # @param TLSConfig: <p>TLS配置</p>
        # @type TLSConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWUpstreamTLSConfig`

        attr_accessor :SourceId, :SourceName, :Namespace, :MCPServerId, :Protocol, :Host, :Port, :ServiceId, :ServiceName, :ServiceGroup, :MCPEndpoint, :MessageEndpoint, :TLSConfig

        def initialize(sourceid=nil, sourcename=nil, namespace=nil, mcpserverid=nil, protocol=nil, host=nil, port=nil, serviceid=nil, servicename=nil, servicegroup=nil, mcpendpoint=nil, messageendpoint=nil, tlsconfig=nil)
          @SourceId = sourceid
          @SourceName = sourcename
          @Namespace = namespace
          @MCPServerId = mcpserverid
          @Protocol = protocol
          @Host = host
          @Port = port
          @ServiceId = serviceid
          @ServiceName = servicename
          @ServiceGroup = servicegroup
          @MCPEndpoint = mcpendpoint
          @MessageEndpoint = messageendpoint
          @TLSConfig = tlsconfig
        end

        def deserialize(params)
          @SourceId = params['SourceId']
          @SourceName = params['SourceName']
          @Namespace = params['Namespace']
          @MCPServerId = params['MCPServerId']
          @Protocol = params['Protocol']
          @Host = params['Host']
          @Port = params['Port']
          @ServiceId = params['ServiceId']
          @ServiceName = params['ServiceName']
          @ServiceGroup = params['ServiceGroup']
          @MCPEndpoint = params['MCPEndpoint']
          @MessageEndpoint = params['MessageEndpoint']
          unless params['TLSConfig'].nil?
            @TLSConfig = AIGWUpstreamTLSConfig.new
            @TLSConfig.deserialize(params['TLSConfig'])
          end
        end
      end

      # AI网关入口按模型名称路由
      class AIGWModelNameRoute < TencentCloud::Common::AbstractModel
        # @param ModelNames: <p>模型名称和别名列表；对象存在即启用</p>
        # @type ModelNames: Array

        attr_accessor :ModelNames

        def initialize(modelnames=nil)
          @ModelNames = modelnames
        end

        def deserialize(params)
          @ModelNames = params['ModelNames']
        end
      end

      # 分时段计价未命中任何时段时使用的默认价格。
      class AIGWModelPriceDefaultPrice < TencentCloud::Common::AbstractModel
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param CachedInputPrice: <p>模型缓存命中输入单价</p>
        # @type CachedInputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String

        attr_accessor :InputPrice, :CachedInputPrice, :OutputPrice

        def initialize(inputprice=nil, cachedinputprice=nil, outputprice=nil)
          @InputPrice = inputprice
          @CachedInputPrice = cachedinputprice
          @OutputPrice = outputprice
        end

        def deserialize(params)
          @InputPrice = params['InputPrice']
          @CachedInputPrice = params['CachedInputPrice']
          @OutputPrice = params['OutputPrice']
        end
      end

      # AI 网关模型分时计价时段
      class AIGWModelPriceTimePeriodItem < TencentCloud::Common::AbstractModel
        # @param PeriodIndex: <p>时段序号，取值范围 1～10；在同一 <code>TimePeriods</code> 数组内必须从 1 连续编号。</p><p>取值范围：[1, 10]</p>
        # @type PeriodIndex: Integer
        # @param PeriodName: <p>计费时段展示名称，允许不同时段使用相同名称。</p>
        # @type PeriodName: String
        # @param ApplicableDay: <p>适用日：<code>Everyday</code>（每天）、<code>Weekday</code>（周一至周五）或 <code>Weekend</code>（周六、周日）。按请求时间戳和实例时区判定。</p><p>枚举值：</p><ul><li>Everyday： 每天</li><li>Weekday： 工作日</li><li>Weekend： 周末</li></ul>
        # @type ApplicableDay: String
        # @param StartTime: <p>网关实例所在时区的开始时间，严格使用 <code>HH:MM</code> 格式，取值范围 <code>00:00</code>～<code>23:59</code>，包含该边界。</p><p>参数格式：HH:MM</p>
        # @type StartTime: String
        # @param EndTime: <p>网关实例所在时区的结束时间，严格使用 <code>HH:MM</code> 格式，取值范围 <code>00:00</code>～<code>23:59</code>，不包含该边界；<code>00:00</code>～<code>00:00</code> 表示全天，其他相同起止时间非法，早于开始时间表示跨零点。</p><p>参数格式：HH:MM</p>
        # @type EndTime: String
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param CachedInputPrice: <p>缓存命中模型输入单价</p>
        # @type CachedInputPrice: String

        attr_accessor :PeriodIndex, :PeriodName, :ApplicableDay, :StartTime, :EndTime, :InputPrice, :OutputPrice, :CachedInputPrice

        def initialize(periodindex=nil, periodname=nil, applicableday=nil, starttime=nil, endtime=nil, inputprice=nil, outputprice=nil, cachedinputprice=nil)
          @PeriodIndex = periodindex
          @PeriodName = periodname
          @ApplicableDay = applicableday
          @StartTime = starttime
          @EndTime = endtime
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @CachedInputPrice = cachedinputprice
        end

        def deserialize(params)
          @PeriodIndex = params['PeriodIndex']
          @PeriodName = params['PeriodName']
          @ApplicableDay = params['ApplicableDay']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @CachedInputPrice = params['CachedInputPrice']
        end
      end

      # 模型名字重写规则
      class AIGWModelRewriteRule < TencentCloud::Common::AbstractModel
        # @param SourceModel: <p>原始模型</p>
        # @type SourceModel: String
        # @param TargetModel: <p>目标模型</p>
        # @type TargetModel: String

        attr_accessor :SourceModel, :TargetModel

        def initialize(sourcemodel=nil, targetmodel=nil)
          @SourceModel = sourcemodel
          @TargetModel = targetmodel
        end

        def deserialize(params)
          @SourceModel = params['SourceModel']
          @TargetModel = params['TargetModel']
        end
      end

      # AI网关模型可用范围
      class AIGWModelScope < TencentCloud::Common::AbstractModel
        # @param ScopeType: <p>范围类型</p><p>枚举值：</p><ul><li>ALL： 允许全部访问</li><li>ALLOWLIST： 允许访问的模型列表</li><li>MAG： 模型访问组</li></ul>
        # @type ScopeType: String
        # @param AllowList: <p>允许访问的模型列表，ScopeType=ALLOWLIST时设置</p>
        # @type AllowList: Array
        # @param MagRefs: <p>模型访问组，ScopeType=MAG时设置</p>
        # @type MagRefs: Array
        # @param AllowedModels: <p>允许访问的模型与供应商列表；设置后以该列表作为模型范围。</p>
        # @type AllowedModels: Array
        # @param TimeWindow: <p>ALL 或 MAG 范围的统一时间窗，与 ModelTimeWindows 互斥。</p>
        # @type TimeWindow: :class:`Tencentcloud::Cngw.v20230418.models.AIGWTimeWindowConfig`
        # @param ModelTimeWindows: <p>ALLOWLIST 范围内各模型与供应商组合的时间窗。</p>
        # @type ModelTimeWindows: Array

        attr_accessor :ScopeType, :AllowList, :MagRefs, :AllowedModels, :TimeWindow, :ModelTimeWindows

        def initialize(scopetype=nil, allowlist=nil, magrefs=nil, allowedmodels=nil, timewindow=nil, modeltimewindows=nil)
          @ScopeType = scopetype
          @AllowList = allowlist
          @MagRefs = magrefs
          @AllowedModels = allowedmodels
          @TimeWindow = timewindow
          @ModelTimeWindows = modeltimewindows
        end

        def deserialize(params)
          @ScopeType = params['ScopeType']
          @AllowList = params['AllowList']
          @MagRefs = params['MagRefs']
          unless params['AllowedModels'].nil?
            @AllowedModels = []
            params['AllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @AllowedModels << aigwallowedmodel_tmp
            end
          end
          unless params['TimeWindow'].nil?
            @TimeWindow = AIGWTimeWindowConfig.new
            @TimeWindow.deserialize(params['TimeWindow'])
          end
          unless params['ModelTimeWindows'].nil?
            @ModelTimeWindows = []
            params['ModelTimeWindows'].each do |i|
              aigwmodeltimewindow_tmp = AIGWModelTimeWindow.new
              aigwmodeltimewindow_tmp.deserialize(i)
              @ModelTimeWindows << aigwmodeltimewindow_tmp
            end
          end
        end
      end

      # 单个模型所配置的时间窗
      class AIGWModelTimeWindow < TencentCloud::Common::AbstractModel
        # @param Model: <p>模型名称。</p>
        # @type Model: String
        # @param Provider: <p>模型供应商标识；请求按所属接口要求填写，历史响应可能省略。</p>
        # @type Provider: String
        # @param Enabled: <p>是否启用时间窗；false 表示不限制时间。</p>
        # @type Enabled: Boolean
        # @param Rules: <p>同一挂载点内的时间窗规则，满足任一规则即有效，最多 3 条。</p>
        # @type Rules: Array

        attr_accessor :Model, :Provider, :Enabled, :Rules

        def initialize(model=nil, provider=nil, enabled=nil, rules=nil)
          @Model = model
          @Provider = provider
          @Enabled = enabled
          @Rules = rules
        end

        def deserialize(params)
          @Model = params['Model']
          @Provider = params['Provider']
          @Enabled = params['Enabled']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwtimewindowrule_tmp = AIGWTimeWindowRule.new
              aigwtimewindowrule_tmp.deserialize(i)
              @Rules << aigwtimewindowrule_tmp
            end
          end
        end
      end

      # 修改配额接口响应结构
      class AIGWModifyAIQuotaResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>修改是否成功</p><p>枚举值：</p><ul><li>true： 修改成功</li><li>false： 修改失败</li></ul>
        # @type Success: Boolean
        # @param SourceChanged: <p>Source字段是否发生修改</p><p>枚举值：</p><ul><li>true： Source字段发生修改</li><li>false： Source字段未发生修改</li></ul><p>ConsumerGroup 规则始终返回 false。</p>
        # @type SourceChanged: Boolean

        attr_accessor :Success, :SourceChanged

        def initialize(success=nil, sourcechanged=nil)
          @Success = success
          @SourceChanged = sourcechanged
        end

        def deserialize(params)
          @Success = params['Success']
          @SourceChanged = params['SourceChanged']
        end
      end

      # 修改服务来源返回结果
      class AIGWModifyAIServiceSourceResult < TencentCloud::Common::AbstractModel
        # @param Probe: <p>数据库探测信息</p>
        # @type Probe: :class:`Tencentcloud::Cngw.v20230418.models.AIGWAISourceProbeInfo`

        attr_accessor :Probe

        def initialize(probe=nil)
          @Probe = probe
        end

        def deserialize(params)
          unless params['Probe'].nil?
            @Probe = AIGWAISourceProbeInfo.new
            @Probe.deserialize(params['Probe'])
          end
        end
      end

      # 资源端 OAuth2 认证插件配置
      class AIGWOAuthAuthPluginConfig < TencentCloud::Common::AbstractModel
        # @param HeaderNames: <p>取token的头部名称</p>
        # @type HeaderNames: Array
        # @param TokenExpiration: <p>过期时间</p>
        # @type TokenExpiration: Integer
        # @param Scopes: <p>授权范围</p>
        # @type Scopes: Array
        # @param MandatoryScope: <p>是否强制判断授权范围</p>
        # @type MandatoryScope: Boolean

        attr_accessor :HeaderNames, :TokenExpiration, :Scopes, :MandatoryScope

        def initialize(headernames=nil, tokenexpiration=nil, scopes=nil, mandatoryscope=nil)
          @HeaderNames = headernames
          @TokenExpiration = tokenexpiration
          @Scopes = scopes
          @MandatoryScope = mandatoryscope
        end

        def deserialize(params)
          @HeaderNames = params['HeaderNames']
          @TokenExpiration = params['TokenExpiration']
          @Scopes = params['Scopes']
          @MandatoryScope = params['MandatoryScope']
        end
      end

      # OAuth2 凭证物料配置
      class AIGWOAuthCredentialConfig < TencentCloud::Common::AbstractModel
        # @param ClientId: <p>OAuth2 client_id</p>
        # @type ClientId: String
        # @param ClientSecret: <p>OAuth2 client_secret</p>
        # @type ClientSecret: String
        # @param RedirectURIs: <p>OAuth2 授权回调地址</p>
        # @type RedirectURIs: String

        attr_accessor :ClientId, :ClientSecret, :RedirectURIs

        def initialize(clientid=nil, clientsecret=nil, redirecturis=nil)
          @ClientId = clientid
          @ClientSecret = clientsecret
          @RedirectURIs = redirecturis
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @RedirectURIs = params['RedirectURIs']
        end
      end

      # 资源端 OIDC 认证插件配置
      class AIGWOIDCAuthPluginConfig < TencentCloud::Common::AbstractModel
        # @param Audience: <p>目标受众</p>
        # @type Audience: String
        # @param BearerOnly: <p>是否BearerOnly</p><p>目前只能为true</p>
        # @type BearerOnly: Boolean
        # @param Scopes: <p>授权范围</p>
        # @type Scopes: Array
        # @param ConsumerClaim: <p>消费者标识</p>
        # @type ConsumerClaim: String
        # @param Realm: <p>认证域</p>
        # @type Realm: String
        # @param Timeout: <p>超时时间</p>
        # @type Timeout: Integer
        # @param TokenEndpointAuthMethod: <p>令牌端点认证方法</p><p>枚举值：</p><ul><li>client_secret_post： client_secret_post</li><li>client_secret_basic： client_secret_basic</li><li>private_key_jwt： private_key_jwt</li></ul>
        # @type TokenEndpointAuthMethod: String
        # @param IntrospectionEndpoint: <p>令牌内省端点</p>
        # @type IntrospectionEndpoint: String
        # @param IntrospectionEndpointAuthMethod: <p>令牌内省端点认证方法</p><p>枚举值：</p><ul><li>client_secret_basic： client_secret_basic</li><li>client_secret_post： client_secret_post</li></ul>
        # @type IntrospectionEndpointAuthMethod: String
        # @param IssuerURL: <p>签发者地址</p>
        # @type IssuerURL: String
        # @param ClientId: <p>客户端 ID</p>
        # @type ClientId: String
        # @param ClientSecret: <p>客户端密钥</p>
        # @type ClientSecret: String

        attr_accessor :Audience, :BearerOnly, :Scopes, :ConsumerClaim, :Realm, :Timeout, :TokenEndpointAuthMethod, :IntrospectionEndpoint, :IntrospectionEndpointAuthMethod, :IssuerURL, :ClientId, :ClientSecret

        def initialize(audience=nil, beareronly=nil, scopes=nil, consumerclaim=nil, realm=nil, timeout=nil, tokenendpointauthmethod=nil, introspectionendpoint=nil, introspectionendpointauthmethod=nil, issuerurl=nil, clientid=nil, clientsecret=nil)
          @Audience = audience
          @BearerOnly = beareronly
          @Scopes = scopes
          @ConsumerClaim = consumerclaim
          @Realm = realm
          @Timeout = timeout
          @TokenEndpointAuthMethod = tokenendpointauthmethod
          @IntrospectionEndpoint = introspectionendpoint
          @IntrospectionEndpointAuthMethod = introspectionendpointauthmethod
          @IssuerURL = issuerurl
          @ClientId = clientid
          @ClientSecret = clientsecret
        end

        def deserialize(params)
          @Audience = params['Audience']
          @BearerOnly = params['BearerOnly']
          @Scopes = params['Scopes']
          @ConsumerClaim = params['ConsumerClaim']
          @Realm = params['Realm']
          @Timeout = params['Timeout']
          @TokenEndpointAuthMethod = params['TokenEndpointAuthMethod']
          @IntrospectionEndpoint = params['IntrospectionEndpoint']
          @IntrospectionEndpointAuthMethod = params['IntrospectionEndpointAuthMethod']
          @IssuerURL = params['IssuerURL']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
        end
      end

      # OIDC 凭证物料配置
      class AIGWOIDCCredentialConfig < TencentCloud::Common::AbstractModel
        # @param ClientId: <p>IdP 注册的 client_id</p>
        # @type ClientId: String
        # @param ClientSecret: <p>IdP 注册的 client_secret</p>
        # @type ClientSecret: String
        # @param IssuerURL: <p>IdP Issuer URL</p>
        # @type IssuerURL: String
        # @param ConsumerClaimValue: <p>IdP 中该用户的 claim 值</p>
        # @type ConsumerClaimValue: String

        attr_accessor :ClientId, :ClientSecret, :IssuerURL, :ConsumerClaimValue

        def initialize(clientid=nil, clientsecret=nil, issuerurl=nil, consumerclaimvalue=nil)
          @ClientId = clientid
          @ClientSecret = clientsecret
          @IssuerURL = issuerurl
          @ConsumerClaimValue = consumerclaimvalue
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @IssuerURL = params['IssuerURL']
          @ConsumerClaimValue = params['ConsumerClaimValue']
        end
      end

      # AI网关模型官方价格结构
      class AIGWOfficialModelPriceItem < TencentCloud::Common::AbstractModel
        # @param PriceType: <p>单价类型</p><p>枚举值：</p><ul><li>Fixed： 固定价</li><li>Tiered： 阶梯价</li></ul>
        # @type PriceType: String
        # @param PriceUnit: <p>单价计量单位</p><p>枚举值：</p><ul><li>Per1KTokens： 每1千Tokens</li><li>Per1MTokens： 每1百万Tokens</li></ul>
        # @type PriceUnit: String
        # @param Currency: <p>货币单位</p><p>枚举值：</p><ul><li>CNY： 人民币元</li></ul><p>当前仅支持CNY</p>
        # @type Currency: String
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param CachedInputPrice: <p>缓存命中模型输入单价</p>
        # @type CachedInputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param Tiers: <p>阶梯价配置</p>
        # @type Tiers: Array
        # @param TimePeriods: <p>分时段计费单价配置</p>
        # @type TimePeriods: Array
        # @param DefaultPrice: <p>分时段计价未命中任何时段时使用的默认价格</p>
        # @type DefaultPrice: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelPriceDefaultPrice`

        attr_accessor :PriceType, :PriceUnit, :Currency, :InputPrice, :CachedInputPrice, :OutputPrice, :Tiers, :TimePeriods, :DefaultPrice

        def initialize(pricetype=nil, priceunit=nil, currency=nil, inputprice=nil, cachedinputprice=nil, outputprice=nil, tiers=nil, timeperiods=nil, defaultprice=nil)
          @PriceType = pricetype
          @PriceUnit = priceunit
          @Currency = currency
          @InputPrice = inputprice
          @CachedInputPrice = cachedinputprice
          @OutputPrice = outputprice
          @Tiers = tiers
          @TimePeriods = timeperiods
          @DefaultPrice = defaultprice
        end

        def deserialize(params)
          @PriceType = params['PriceType']
          @PriceUnit = params['PriceUnit']
          @Currency = params['Currency']
          @InputPrice = params['InputPrice']
          @CachedInputPrice = params['CachedInputPrice']
          @OutputPrice = params['OutputPrice']
          unless params['Tiers'].nil?
            @Tiers = []
            params['Tiers'].each do |i|
              aigwllmmodelpricetier_tmp = AIGWLLMModelPriceTier.new
              aigwllmmodelpricetier_tmp.deserialize(i)
              @Tiers << aigwllmmodelpricetier_tmp
            end
          end
          unless params['TimePeriods'].nil?
            @TimePeriods = []
            params['TimePeriods'].each do |i|
              aigwmodelpricetimeperioditem_tmp = AIGWModelPriceTimePeriodItem.new
              aigwmodelpricetimeperioditem_tmp.deserialize(i)
              @TimePeriods << aigwmodelpricetimeperioditem_tmp
            end
          end
          unless params['DefaultPrice'].nil?
            @DefaultPrice = AIGWModelPriceDefaultPrice.new
            @DefaultPrice.deserialize(params['DefaultPrice'])
          end
        end
      end

      # 模型API请求优先级调度
      class AIGWPriorityScheduleConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启优先级调度</p><p>枚举值：</p><ul><li>true： 是</li><li>false： 否</li></ul>
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # AI网关 Query Param 凭证物料配置
      class AIGWQueryParamCredentialConfig < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名</p>
        # @type ParamName: String
        # @param ParamValue: <p>参数值</p>
        # @type ParamValue: String

        attr_accessor :ParamName, :ParamValue

        def initialize(paramname=nil, paramvalue=nil)
          @ParamName = paramname
          @ParamValue = paramvalue
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ParamValue = params['ParamValue']
        end
      end

      # AI网关配额
      class AIGWQuota < TencentCloud::Common::AbstractModel
        # @param Id: <p>Id</p>
        # @type Id: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Consumer： 消费者</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源 id</p>
        # @type ResourceId: String
        # @param ResourceName: <p>资源名字</p><p>如消费者名字</p>
        # @type ResourceName: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： 总 token</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期单位</p><p>枚举值：</p><ul><li>Day： 天</li><li>Week： 周</li><li>Month： 月</li></ul>
        # @type PeriodUnit: String
        # @param QuotaLimit: <p>配额</p>
        # @type QuotaLimit: Integer
        # @param Enabled: <p>启用</p>
        # @type Enabled: Boolean
        # @param CreateTime: <p>创建时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type ModifyTime: String
        # @param Source: <p>配额类型，手动配额还是默认配额</p>
        # @type Source: String
        # @param ExceedAction: <p>配额超限行为</p><p>枚举值：</p><ul><li>Reject： 拒绝请求</li><li>AllowOverage： 允许超支</li></ul>
        # @type ExceedAction: String
        # @param CacheHitStat: <p>缓存是否计入限额</p><p>枚举值：</p><ul><li>Full： 全量计入</li><li>Exclude： 不计入网关缓存命中部分</li></ul>
        # @type CacheHitStat: String
        # @param ExceedPercentage: <p>超限比例</p><p>Consumer 的超量百分比，指定模型服务配额默认为0；ConsumerGroup 固定为 0。</p>
        # @type ExceedPercentage: Integer
        # @param SetExceedPercentage: <p>设置超限</p><p>是否设置超量百分比，仅 Consumer 的 AllowOverage 场景可用，指定模型服务的配额必须为false；ConsumerGroup 必须为 false。</p>
        # @type SetExceedPercentage: Boolean
        # @param Scope: <p>Consumer粒度某资源对象的配额范围，支持：全部模型服务（all）、指定模型服务（specified）</p><p>枚举值：</p><ul><li>All： 全部</li><li>Specified： 指定</li></ul><p>默认值：All</p>
        # @type Scope: String
        # @param SubResourceType: <p>Consumer粒度配额的资源类型，如“模型服务”</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li></ul><p>默认值：ModelService</p>
        # @type SubResourceType: String
        # @param SubResourceCount: <p>Consumer粒度配额若支持指定子资源配额，则该项为子资源配额个数</p>
        # @type SubResourceCount: Integer
        # @param ConsumerGroupPath: <p>消费者组完整层级路径。仅 ResourceType=ConsumerGroup 返回，未知时为空字符串；Consumer 行省略。</p>
        # @type ConsumerGroupPath: String
        # @param ConsumerGroupActive: <p>消费者组是否有效。仅 ResourceType=ConsumerGroup 返回；组不存在或非 active 时为 false。与配额规则 Enabled 区分，字段省略与 false 含义不同。</p>
        # @type ConsumerGroupActive: Boolean
        # @param Used: <p>兼容用量字段。Cost 为向下取整的整数元；TotalToken 单位为 token；RequestCount 单位为次。精确显示优先使用 UsedExact。</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type Used: Integer
        # @param UsedExact: <p>精确使用量。Cost 单位为元，保留 1e-7 元精度；TotalToken 单位为 token；RequestCount 单位为次。旧版插件不提供精确值时省略，调用方可回退使用 Used；该值已换算为业务单位，不要再除以 ValueScale。</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedExact: Float
        # @param UsageRate: <p>使用率</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type UsageRate: Float
        # @param AlarmLevel: <p>预警级别</p><p>枚举值：</p><ul><li>Normal： 正常</li><li>Warning： 预警</li><li>NearLimit： 临近超限</li><li>Exceeded： 超限</li></ul> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type AlarmLevel: String
        # @param SecretKeyCount: <p>关联消费者密钥数量。ConsumerGroup 规则固定为 0。</p>
        # @type SecretKeyCount: Integer
        # @param QuotaCarryOverEnabled: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverEnabled: Boolean
        # @param QuotaCarryOverLimit: <p>月末结转额度上限，QuotaCarryOverEnabled=true 时必填，需 &gt;0 且 ≤ QuotaLimit；QuotaCarryOverEnabled=false 时忽略该字段</p>
        # @type QuotaCarryOverLimit: Integer
        # @param QuotaCarryInAmount: <p>本期结转转入额度，未开启/本期无转入/维度不支持结转时为 0</p>
        # @type QuotaCarryInAmount: Integer
        # @param EffectiveLimit: <p>本期有效额度，= QuotaLimit + QuotaCarryInAmount（AllowOverage 场景叠加超支百分比）。未开启结转时 EffectiveLimit 退化为现状逻辑下的有效硬上限，不受影响</p>
        # @type EffectiveLimit: Integer
        # @param UsageStatus: <p>用户配额的用量状态。Available 表示指定用户的用量可读，Unavailable 表示暂时无法读取，NotApplicable 表示每个用户模板没有单一用量。仅用户配额返回。</p>
        # @type UsageStatus: String
        # @param UserScope: <p>用户范围。Each 表示每个用户独立计量，Specified 表示指定用户。仅用户配额返回。</p>
        # @type UserScope: String
        # @param UserId: <p>规范化后的用户 ID，区分大小写。仅指定用户配额返回。</p>
        # @type UserId: String

        attr_accessor :Id, :ResourceType, :ResourceId, :ResourceName, :QuotaType, :PeriodUnit, :QuotaLimit, :Enabled, :CreateTime, :ModifyTime, :Source, :ExceedAction, :CacheHitStat, :ExceedPercentage, :SetExceedPercentage, :Scope, :SubResourceType, :SubResourceCount, :ConsumerGroupPath, :ConsumerGroupActive, :Used, :UsedExact, :UsageRate, :AlarmLevel, :SecretKeyCount, :QuotaCarryOverEnabled, :QuotaCarryOverLimit, :QuotaCarryInAmount, :EffectiveLimit, :UsageStatus, :UserScope, :UserId

        def initialize(id=nil, resourcetype=nil, resourceid=nil, resourcename=nil, quotatype=nil, periodunit=nil, quotalimit=nil, enabled=nil, createtime=nil, modifytime=nil, source=nil, exceedaction=nil, cachehitstat=nil, exceedpercentage=nil, setexceedpercentage=nil, scope=nil, subresourcetype=nil, subresourcecount=nil, consumergrouppath=nil, consumergroupactive=nil, used=nil, usedexact=nil, usagerate=nil, alarmlevel=nil, secretkeycount=nil, quotacarryoverenabled=nil, quotacarryoverlimit=nil, quotacarryinamount=nil, effectivelimit=nil, usagestatus=nil, userscope=nil, userid=nil)
          @Id = id
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @QuotaLimit = quotalimit
          @Enabled = enabled
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Source = source
          @ExceedAction = exceedaction
          @CacheHitStat = cachehitstat
          @ExceedPercentage = exceedpercentage
          @SetExceedPercentage = setexceedpercentage
          @Scope = scope
          @SubResourceType = subresourcetype
          @SubResourceCount = subresourcecount
          @ConsumerGroupPath = consumergrouppath
          @ConsumerGroupActive = consumergroupactive
          @Used = used
          @UsedExact = usedexact
          @UsageRate = usagerate
          @AlarmLevel = alarmlevel
          @SecretKeyCount = secretkeycount
          @QuotaCarryOverEnabled = quotacarryoverenabled
          @QuotaCarryOverLimit = quotacarryoverlimit
          @QuotaCarryInAmount = quotacarryinamount
          @EffectiveLimit = effectivelimit
          @UsageStatus = usagestatus
          @UserScope = userscope
          @UserId = userid
        end

        def deserialize(params)
          @Id = params['Id']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @QuotaLimit = params['QuotaLimit']
          @Enabled = params['Enabled']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Source = params['Source']
          @ExceedAction = params['ExceedAction']
          @CacheHitStat = params['CacheHitStat']
          @ExceedPercentage = params['ExceedPercentage']
          @SetExceedPercentage = params['SetExceedPercentage']
          @Scope = params['Scope']
          @SubResourceType = params['SubResourceType']
          @SubResourceCount = params['SubResourceCount']
          @ConsumerGroupPath = params['ConsumerGroupPath']
          @ConsumerGroupActive = params['ConsumerGroupActive']
          @Used = params['Used']
          @UsedExact = params['UsedExact']
          @UsageRate = params['UsageRate']
          @AlarmLevel = params['AlarmLevel']
          @SecretKeyCount = params['SecretKeyCount']
          @QuotaCarryOverEnabled = params['QuotaCarryOverEnabled']
          @QuotaCarryOverLimit = params['QuotaCarryOverLimit']
          @QuotaCarryInAmount = params['QuotaCarryInAmount']
          @EffectiveLimit = params['EffectiveLimit']
          @UsageStatus = params['UsageStatus']
          @UserScope = params['UserScope']
          @UserId = params['UserId']
        end
      end

      # AI 网关配额告警统计。统计维度支持消费者和消费者组，计数单位为已启用的配额规则条数。 当配额规则的作用域（Scope）为指定子资源（Specified）时，该规则的告警级别取其所有子资源中的最高告警级别，并以此级别计入对应的告警统计。
      class AIGWQuotaAlarmStatistics < TencentCloud::Common::AbstractModel
        # @param ExceededCount: <p>超限个数</p>
        # @type ExceededCount: Integer
        # @param NearLimitCount: <p>临近限制个数</p>
        # @type NearLimitCount: Integer
        # @param WarningCount: <p>预警个数</p>
        # @type WarningCount: Integer
        # @param TotalAlarmCount: <p>预警总数</p>
        # @type TotalAlarmCount: Integer

        attr_accessor :ExceededCount, :NearLimitCount, :WarningCount, :TotalAlarmCount

        def initialize(exceededcount=nil, nearlimitcount=nil, warningcount=nil, totalalarmcount=nil)
          @ExceededCount = exceededcount
          @NearLimitCount = nearlimitcount
          @WarningCount = warningcount
          @TotalAlarmCount = totalalarmcount
        end

        def deserialize(params)
          @ExceededCount = params['ExceededCount']
          @NearLimitCount = params['NearLimitCount']
          @WarningCount = params['WarningCount']
          @TotalAlarmCount = params['TotalAlarmCount']
        end
      end

      # AI 网关配额详情
      class AIGWQuotaDetail < TencentCloud::Common::AbstractModel
        # @param Id: <p>id</p>
        # @type Id: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Consumer： 消费者</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源id</p>
        # @type ResourceId: String
        # @param ResourceName: <p>资源名字</p>
        # @type ResourceName: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： token总数</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额单位</p><p>枚举值：</p><ul><li>Day： 天</li><li>Week： 周</li><li>Month： 月</li></ul>
        # @type PeriodUnit: String
        # @param QuotaLimit: <p>配额</p><p>如果是成本则数值单位是分，如 1000 表示 10.00 元</p>
        # @type QuotaLimit: Integer
        # @param Enabled: <p>启用</p>
        # @type Enabled: Boolean
        # @param Used: <p>用量</p>
        # @type Used: Integer
        # @param UsageRate: <p>使用率</p>
        # @type UsageRate: Float
        # @param AlarmLevel: <p>预警级别</p><p>枚举值：</p><ul><li>Normal： 正常</li><li>Warning： 预警</li><li>NearLimit： 临近超限</li><li>Exceeded： 超限</li></ul>
        # @type AlarmLevel: String
        # @param Source: <p>配额规则来源</p><p>枚举值：</p><ul><li>Manual： 手动配置</li><li>Default： 默认配额</li></ul>
        # @type Source: String
        # @param ExceedAction: <p>配额超限行为</p><p>枚举值：</p><ul><li>Reject： 拒绝请求</li><li>AllowOverage： 允许超支</li></ul>
        # @type ExceedAction: String
        # @param CreateTime: <p>创建时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param CacheHitStat: <p>缓存是否计入限额</p><p>枚举值：</p><ul><li>Full： 全量计入</li><li>Exclude： 不计入网关缓存命中部分</li></ul>
        # @type CacheHitStat: String
        # @param SetExceedPercentage: <p>是否超限</p>
        # @type SetExceedPercentage: Boolean
        # @param ExceedPercentage: <p>超限比例</p>
        # @type ExceedPercentage: Integer
        # @param UsedExact: <p>精确使用量。Cost 单位为元，保留 1e-7 元精度；TotalToken 单位为 token；RequestCount 单位为次。旧版插件不提供精确值时省略，调用方可回退使用 Used；该值已换算为业务单位，不要再除以 ValueScale。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedExact: Float
        # @param ConsumerGroupPath: <p>消费者组完整层级路径。仅 ResourceType=ConsumerGroup 返回，未知时为空字符串；Consumer 行省略。</p>
        # @type ConsumerGroupPath: String
        # @param ConsumerGroupActive: <p>消费者组是否有效。仅 ResourceType=ConsumerGroup 返回；组不存在或非 active 时为 false。与配额规则 Enabled 区分，字段省略与 false 含义不同。</p>
        # @type ConsumerGroupActive: Boolean
        # @param SubResources: <p>配额规则中，某资源对象的指定子资源配额信息。如资源对象“模型服务”的“指定模型服务”的配额信息。</p>
        # @type SubResources: Array
        # @param QuotaCarryOverEnabled: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverEnabled: Boolean
        # @param QuotaCarryOverLimit: <p>月末结转额度上限，QuotaCarryOverEnabled=true 时必填，需 &gt;0 且 ≤ QuotaLimit；QuotaCarryOverEnabled=false 时忽略该字段</p>
        # @type QuotaCarryOverLimit: Integer
        # @param QuotaCarryInAmount: <p>本期结转转入额度，未开启/本期无转入/维度不支持结转时为 0</p>
        # @type QuotaCarryInAmount: Integer
        # @param EffectiveLimit: <p>本期有效额度，= QuotaLimit + QuotaCarryInAmount（AllowOverage 场景叠加超支百分比）。未开启结转时 EffectiveLimit 退化为现状逻辑下的有效硬上限，不受影响</p>
        # @type EffectiveLimit: Integer
        # @param Scope: <p>Consumer粒度某资源对象的配额范围，支持：全部模型服务（all）、指定模型服务（specified）</p><p>枚举值：</p><ul><li>All： 全部</li><li>Specified： 指定</li></ul><p>默认值：All</p><p>用户配额中，Scope 表示模型范围，UserScope 表示用户范围。</p>
        # @type Scope: String
        # @param SubResourceType: <p>Consumer粒度配额的资源类型，如“模型服务”</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li></ul><p>默认值：ModelService</p>
        # @type SubResourceType: String
        # @param SubResourceCount: <p>Consumer粒度配额若支持指定子资源配额，则该项为子资源配额个数</p>
        # @type SubResourceCount: Integer
        # @param UsageStatus: <p>用户配额的用量状态。Available 表示指定用户的用量可读，Unavailable 表示暂时无法读取，NotApplicable 表示每个用户模板没有单一用量。仅用户配额返回。</p>
        # @type UsageStatus: String
        # @param UserScope: <p>用户范围。Each 表示每个用户独立计量，Specified 表示指定用户。仅用户配额返回。</p>
        # @type UserScope: String
        # @param UserId: <p>规范化后的用户 ID，区分大小写。仅指定用户配额返回。</p>
        # @type UserId: String

        attr_accessor :Id, :ResourceType, :ResourceId, :ResourceName, :QuotaType, :PeriodUnit, :QuotaLimit, :Enabled, :Used, :UsageRate, :AlarmLevel, :Source, :ExceedAction, :CreateTime, :ModifyTime, :CacheHitStat, :SetExceedPercentage, :ExceedPercentage, :UsedExact, :ConsumerGroupPath, :ConsumerGroupActive, :SubResources, :QuotaCarryOverEnabled, :QuotaCarryOverLimit, :QuotaCarryInAmount, :EffectiveLimit, :Scope, :SubResourceType, :SubResourceCount, :UsageStatus, :UserScope, :UserId

        def initialize(id=nil, resourcetype=nil, resourceid=nil, resourcename=nil, quotatype=nil, periodunit=nil, quotalimit=nil, enabled=nil, used=nil, usagerate=nil, alarmlevel=nil, source=nil, exceedaction=nil, createtime=nil, modifytime=nil, cachehitstat=nil, setexceedpercentage=nil, exceedpercentage=nil, usedexact=nil, consumergrouppath=nil, consumergroupactive=nil, subresources=nil, quotacarryoverenabled=nil, quotacarryoverlimit=nil, quotacarryinamount=nil, effectivelimit=nil, scope=nil, subresourcetype=nil, subresourcecount=nil, usagestatus=nil, userscope=nil, userid=nil)
          @Id = id
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @QuotaLimit = quotalimit
          @Enabled = enabled
          @Used = used
          @UsageRate = usagerate
          @AlarmLevel = alarmlevel
          @Source = source
          @ExceedAction = exceedaction
          @CreateTime = createtime
          @ModifyTime = modifytime
          @CacheHitStat = cachehitstat
          @SetExceedPercentage = setexceedpercentage
          @ExceedPercentage = exceedpercentage
          @UsedExact = usedexact
          @ConsumerGroupPath = consumergrouppath
          @ConsumerGroupActive = consumergroupactive
          @SubResources = subresources
          @QuotaCarryOverEnabled = quotacarryoverenabled
          @QuotaCarryOverLimit = quotacarryoverlimit
          @QuotaCarryInAmount = quotacarryinamount
          @EffectiveLimit = effectivelimit
          @Scope = scope
          @SubResourceType = subresourcetype
          @SubResourceCount = subresourcecount
          @UsageStatus = usagestatus
          @UserScope = userscope
          @UserId = userid
        end

        def deserialize(params)
          @Id = params['Id']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @QuotaLimit = params['QuotaLimit']
          @Enabled = params['Enabled']
          @Used = params['Used']
          @UsageRate = params['UsageRate']
          @AlarmLevel = params['AlarmLevel']
          @Source = params['Source']
          @ExceedAction = params['ExceedAction']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @CacheHitStat = params['CacheHitStat']
          @SetExceedPercentage = params['SetExceedPercentage']
          @ExceedPercentage = params['ExceedPercentage']
          @UsedExact = params['UsedExact']
          @ConsumerGroupPath = params['ConsumerGroupPath']
          @ConsumerGroupActive = params['ConsumerGroupActive']
          unless params['SubResources'].nil?
            @SubResources = []
            params['SubResources'].each do |i|
              aigwquotasubitem_tmp = AIGWQuotaSubItem.new
              aigwquotasubitem_tmp.deserialize(i)
              @SubResources << aigwquotasubitem_tmp
            end
          end
          @QuotaCarryOverEnabled = params['QuotaCarryOverEnabled']
          @QuotaCarryOverLimit = params['QuotaCarryOverLimit']
          @QuotaCarryInAmount = params['QuotaCarryInAmount']
          @EffectiveLimit = params['EffectiveLimit']
          @Scope = params['Scope']
          @SubResourceType = params['SubResourceType']
          @SubResourceCount = params['SubResourceCount']
          @UsageStatus = params['UsageStatus']
          @UserScope = params['UserScope']
          @UserId = params['UserId']
        end
      end

      # AI网关配额列表
      class AIGWQuotaList < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param DataList: <p>配额列表</p>
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwquota_tmp = AIGWQuota.new
              aigwquota_tmp.deserialize(i)
              @DataList << aigwquota_tmp
            end
          end
        end
      end

      # AI 网关关联配额规则明细，含资源信息、实际用量及与当前组的关系。
      class AIGWQuotaRelationListItem < TencentCloud::Common::AbstractModel
        # @param Id: <p>Id</p>
        # @type Id: String
        # @param ResourceType: <p>资源类型：Consumer（消费者）或 ConsumerGroup（消费者组 / 组织节点）。</p>
        # @type ResourceType: String
        # @param ResourceId: <p>资源 ID。Consumer 传消费者 ID；ConsumerGroup 传组织视图中的消费者组 UUID，与 ConsumerGroupId 相同，不使用旧 cg-* ID、组织外部 ID或 Kong 内部消费者组 UUID。</p>
        # @type ResourceId: String
        # @param ResourceName: <p>资源名字</p><p>如消费者名字</p>
        # @type ResourceName: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： 总 token</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期：Day（日）、Week（周）、Month（月）、Year（年）、Unlimit（不按周期重置，不表示额度无限）。</p>
        # @type PeriodUnit: String
        # @param QuotaLimit: <p>配额</p>
        # @type QuotaLimit: Integer
        # @param Enabled: <p>启用</p>
        # @type Enabled: Boolean
        # @param Scope: <p>Consumer粒度某资源对象的配额范围，支持：全部模型服务（all）、指定模型服务（specified）</p><p>枚举值：</p><ul><li>All： 全部</li><li>Specified： 指定模型服务</li></ul><p>默认值：All</p>
        # @type Scope: String
        # @param SubResourceType: <p>Consumer粒度配额的资源类型，如“模型服务” </p><p>枚举值：</p><ul><li>ModelService： 模型服务</li></ul><p>默认值：ModelService</p>
        # @type SubResourceType: String
        # @param SubResourceCount: <p>Consumer粒度配额若支持指定子资源配额，则该项为子资源配额个数</p>
        # @type SubResourceCount: Integer
        # @param CreateTime: <p>创建时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type ModifyTime: String
        # @param Source: <p>规则来源：Manual（手动）、Default（消费者默认规则）、DefaultPolicy（默认策略模板）。ConsumerGroup 本期仅支持 Manual。</p>
        # @type Source: String
        # @param ExceedAction: <p>超限行为：Consumer 支持 Reject（拒绝请求）或 AllowOverage（允许超支）；ConsumerGroup 仅支持 Reject。</p>
        # @type ExceedAction: String
        # @param CacheHitStat: <p>缓存是否计入限额</p><p>枚举值：</p><ul><li>Full： 全量计入</li><li>Exclude： 不计入网关缓存命中部分</li></ul>
        # @type CacheHitStat: String
        # @param ExceedPercentage: <p>Consumer 的超量百分比；ConsumerGroup 固定为 0。</p>
        # @type ExceedPercentage: Integer
        # @param SetExceedPercentage: <p>是否设置超量百分比，仅 Consumer 的 AllowOverage 场景可用；ConsumerGroup 必须为 false。</p>
        # @type SetExceedPercentage: Boolean
        # @param ConsumerGroupPath: <p>消费者组完整层级路径。仅 ResourceType=ConsumerGroup 返回，未知时为空字符串；Consumer 行省略。</p>
        # @type ConsumerGroupPath: String
        # @param ConsumerGroupActive: <p>消费者组是否有效。仅 ResourceType=ConsumerGroup 返回；组不存在或非 active 时为 false。与配额规则 Enabled 区分，字段省略与 false 含义不同。</p>
        # @type ConsumerGroupActive: Boolean
        # @param Used: <p>兼容用量字段。Cost 为向下取整的整数元；TotalToken 单位为 token；RequestCount 单位为次。精确显示优先使用 UsedExact。</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type Used: Integer
        # @param UsedExact: <p>精确使用量。Cost 单位为元，保留 1e-7 元精度；TotalToken 单位为 token；RequestCount 单位为次。旧版插件不提供精确值时省略，调用方可回退使用 Used；该值已换算为业务单位，不要再除以 ValueScale。</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UsedExact: Float
        # @param UsageRate: <p>使用率</p> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type UsageRate: Float
        # @param AlarmLevel: <p>预警级别</p><p>枚举值：</p><ul><li>Normal： 正常</li><li>Warning： 预警</li><li>NearLimit： 临近超限</li><li>Exceeded： 超限</li></ul> 仅支持用量查询的实际规则返回；旧 Consumer 网关和 DefaultPolicy 模板可省略。
        # @type AlarmLevel: String
        # @param SecretKeyCount: <p>关联消费者密钥数量。ConsumerGroup 规则固定为 0。</p>
        # @type SecretKeyCount: Integer
        # @param RelationType: <p>规则所属资源与当前组的关系：Self、Ancestor、Descendant、DirectConsumer。</p>
        # @type RelationType: String
        # @param Depth: <p>确定性组织路径中的目录层级，不是相对当前组的距离。直属消费者取当前组层级。</p>
        # @type Depth: Integer
        # @param QuotaCarryOverEnabled: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverEnabled: Boolean
        # @param QuotaCarryOverLimit: <p>月末结转额度上限，QuotaCarryOverEnabled=true 时必填，需 &gt;0 且 ≤ QuotaLimit；QuotaCarryOverEnabled=false 时忽略该字段</p>
        # @type QuotaCarryOverLimit: Integer
        # @param QuotaCarryInAmount: <p>本期结转转入额度，未开启/本期无转入/维度不支持结转时为 0</p>
        # @type QuotaCarryInAmount: Integer
        # @param EffectiveLimit: <p>本期有效额度，= QuotaLimit + QuotaCarryInAmount（AllowOverage 场景叠加超支百分比）。未开启结转时 EffectiveLimit 退化为现状逻辑下的有效硬上限，不受影响</p>
        # @type EffectiveLimit: Integer

        attr_accessor :Id, :ResourceType, :ResourceId, :ResourceName, :QuotaType, :PeriodUnit, :QuotaLimit, :Enabled, :Scope, :SubResourceType, :SubResourceCount, :CreateTime, :ModifyTime, :Source, :ExceedAction, :CacheHitStat, :ExceedPercentage, :SetExceedPercentage, :ConsumerGroupPath, :ConsumerGroupActive, :Used, :UsedExact, :UsageRate, :AlarmLevel, :SecretKeyCount, :RelationType, :Depth, :QuotaCarryOverEnabled, :QuotaCarryOverLimit, :QuotaCarryInAmount, :EffectiveLimit

        def initialize(id=nil, resourcetype=nil, resourceid=nil, resourcename=nil, quotatype=nil, periodunit=nil, quotalimit=nil, enabled=nil, scope=nil, subresourcetype=nil, subresourcecount=nil, createtime=nil, modifytime=nil, source=nil, exceedaction=nil, cachehitstat=nil, exceedpercentage=nil, setexceedpercentage=nil, consumergrouppath=nil, consumergroupactive=nil, used=nil, usedexact=nil, usagerate=nil, alarmlevel=nil, secretkeycount=nil, relationtype=nil, depth=nil, quotacarryoverenabled=nil, quotacarryoverlimit=nil, quotacarryinamount=nil, effectivelimit=nil)
          @Id = id
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @QuotaLimit = quotalimit
          @Enabled = enabled
          @Scope = scope
          @SubResourceType = subresourcetype
          @SubResourceCount = subresourcecount
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Source = source
          @ExceedAction = exceedaction
          @CacheHitStat = cachehitstat
          @ExceedPercentage = exceedpercentage
          @SetExceedPercentage = setexceedpercentage
          @ConsumerGroupPath = consumergrouppath
          @ConsumerGroupActive = consumergroupactive
          @Used = used
          @UsedExact = usedexact
          @UsageRate = usagerate
          @AlarmLevel = alarmlevel
          @SecretKeyCount = secretkeycount
          @RelationType = relationtype
          @Depth = depth
          @QuotaCarryOverEnabled = quotacarryoverenabled
          @QuotaCarryOverLimit = quotacarryoverlimit
          @QuotaCarryInAmount = quotacarryinamount
          @EffectiveLimit = effectivelimit
        end

        def deserialize(params)
          @Id = params['Id']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @QuotaLimit = params['QuotaLimit']
          @Enabled = params['Enabled']
          @Scope = params['Scope']
          @SubResourceType = params['SubResourceType']
          @SubResourceCount = params['SubResourceCount']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Source = params['Source']
          @ExceedAction = params['ExceedAction']
          @CacheHitStat = params['CacheHitStat']
          @ExceedPercentage = params['ExceedPercentage']
          @SetExceedPercentage = params['SetExceedPercentage']
          @ConsumerGroupPath = params['ConsumerGroupPath']
          @ConsumerGroupActive = params['ConsumerGroupActive']
          @Used = params['Used']
          @UsedExact = params['UsedExact']
          @UsageRate = params['UsageRate']
          @AlarmLevel = params['AlarmLevel']
          @SecretKeyCount = params['SecretKeyCount']
          @RelationType = params['RelationType']
          @Depth = params['Depth']
          @QuotaCarryOverEnabled = params['QuotaCarryOverEnabled']
          @QuotaCarryOverLimit = params['QuotaCarryOverLimit']
          @QuotaCarryInAmount = params['QuotaCarryInAmount']
          @EffectiveLimit = params['EffectiveLimit']
        end
      end

      # 配额规则中，某资源对象的指定子资源信息。如资源对象“模型服务”的“指定模型服务”的信息。当Scope=Specified 必填（1~50 项，msvc_id 不重复，QuotaLimit>0）；Scope=All 必须为空。
      class AIGWQuotaSubItem < TencentCloud::Common::AbstractModel
        # @param SubResourceId: <p>子资源 ID（如：模型服务 ID）</p>
        # @type SubResourceId: String
        # @param QuotaLimit: <p>该子资源独立配额上限，必须 &gt; 0；单位与 QuotaType 对齐（Cost=元 TotalToken=tokens RequestCount=次）</p>
        # @type QuotaLimit: Integer

        attr_accessor :SubResourceId, :QuotaLimit

        def initialize(subresourceid=nil, quotalimit=nil)
          @SubResourceId = subresourceid
          @QuotaLimit = quotalimit
        end

        def deserialize(params)
          @SubResourceId = params['SubResourceId']
          @QuotaLimit = params['QuotaLimit']
        end
      end

      # 精确缓存 redis 配置
      class AIGWRedisConfig < TencentCloud::Common::AbstractModel
        # @param Host: <p>Host</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param Username: <p>用户名</p>
        # @type Username: String
        # @param Password: <p>密码</p>
        # @type Password: String
        # @param RedisConfigId: <p>Redis配置ID</p>
        # @type RedisConfigId: String
        # @param Type: <p>Redis部署类型，如standalone（单机）、cluster（集群）</p>
        # @type Type: String

        attr_accessor :Host, :Port, :Username, :Password, :RedisConfigId, :Type

        def initialize(host=nil, port=nil, username=nil, password=nil, redisconfigid=nil, type=nil)
          @Host = host
          @Port = port
          @Username = username
          @Password = password
          @RedisConfigId = redisconfigid
          @Type = type
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @Username = params['Username']
          @Password = params['Password']
          @RedisConfigId = params['RedisConfigId']
          @Type = params['Type']
        end
      end

      # AI 网关Rerank场景最大文档数限制配置
      class AIGWRerankMaxDocumentsConfig < TencentCloud::Common::AbstractModel
        # @param EnableMaxDocuments: <p>启用最大文档数限制</p>
        # @type EnableMaxDocuments: Boolean
        # @param MaxDocumentValue: <p>Rerank场景最大文档数限制</p>
        # @type MaxDocumentValue: Integer

        attr_accessor :EnableMaxDocuments, :MaxDocumentValue

        def initialize(enablemaxdocuments=nil, maxdocumentvalue=nil)
          @EnableMaxDocuments = enablemaxdocuments
          @MaxDocumentValue = maxdocumentvalue
        end

        def deserialize(params)
          @EnableMaxDocuments = params['EnableMaxDocuments']
          @MaxDocumentValue = params['MaxDocumentValue']
        end
      end

      # AI 网关指定模型路由（暂时只用在Token长度路由时的子路由选择）
      class AIGWRouteModelServiceConfig < TencentCloud::Common::AbstractModel
        # @param ModelServiceName: <p>模型服务名字</p>
        # @type ModelServiceName: String

        attr_accessor :ModelServiceName

        def initialize(modelservicename=nil)
          @ModelServiceName = modelservicename
        end

        def deserialize(params)
          @ModelServiceName = params['ModelServiceName']
        end
      end

      # 模型路由会话亲和配置
      class AIGWRouteSessionAffinityConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启会话亲和</p>
        # @type Enabled: Boolean
        # @param SessionKeySource: <p>亲和参数类型</p><p>枚举值：</p><ul><li>header： 请求头</li><li>consumer： 消费者</li></ul>
        # @type SessionKeySource: String
        # @param TTLSeconds: <p>亲和有效时间</p><p>单位：秒（s）</p>
        # @type TTLSeconds: Integer
        # @param HeaderName: <p>请求头参数名</p>
        # @type HeaderName: String

        attr_accessor :Enabled, :SessionKeySource, :TTLSeconds, :HeaderName

        def initialize(enabled=nil, sessionkeysource=nil, ttlseconds=nil, headername=nil)
          @Enabled = enabled
          @SessionKeySource = sessionkeysource
          @TTLSeconds = ttlseconds
          @HeaderName = headername
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @SessionKeySource = params['SessionKeySource']
          @TTLSeconds = params['TTLSeconds']
          @HeaderName = params['HeaderName']
        end
      end

      # 语义缓存配置
      class AIGWSemanticCacheConfig < TencentCloud::Common::AbstractModel
        # @param Enable: <p>开启语义缓存</p>
        # @type Enable: Boolean
        # @param SimilarityThreshold: <p>语义相似度</p>
        # @type SimilarityThreshold: Float
        # @param MaxTokenDistance: <p>最大token距离</p>
        # @type MaxTokenDistance: Integer
        # @param TTL: <p>缓存超时时间</p><p>单位：秒</p>
        # @type TTL: Integer
        # @param VDBConfig: <p>vdb 配置</p>
        # @type VDBConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWVDBConfig`
        # @param VectorStoreType: <p>语义缓存配置类型</p><p>枚举值：</p><ul><li>ES： ES</li><li>VDB： VDB</li></ul>
        # @type VectorStoreType: String
        # @param ESConfig: <p>ES 配置信息</p>
        # @type ESConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWESConfig`

        attr_accessor :Enable, :SimilarityThreshold, :MaxTokenDistance, :TTL, :VDBConfig, :VectorStoreType, :ESConfig

        def initialize(enable=nil, similaritythreshold=nil, maxtokendistance=nil, ttl=nil, vdbconfig=nil, vectorstoretype=nil, esconfig=nil)
          @Enable = enable
          @SimilarityThreshold = similaritythreshold
          @MaxTokenDistance = maxtokendistance
          @TTL = ttl
          @VDBConfig = vdbconfig
          @VectorStoreType = vectorstoretype
          @ESConfig = esconfig
        end

        def deserialize(params)
          @Enable = params['Enable']
          @SimilarityThreshold = params['SimilarityThreshold']
          @MaxTokenDistance = params['MaxTokenDistance']
          @TTL = params['TTL']
          unless params['VDBConfig'].nil?
            @VDBConfig = AIGWVDBConfig.new
            @VDBConfig.deserialize(params['VDBConfig'])
          end
          @VectorStoreType = params['VectorStoreType']
          unless params['ESConfig'].nil?
            @ESConfig = AIGWESConfig.new
            @ESConfig.deserialize(params['ESConfig'])
          end
        end
      end

      # AI GW Sensitive Word Route
      class AIGWSensitiveWordRoute < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启</p>
        # @type Enabled: Boolean
        # @param ModelServiceRefs: <p>模型API ID列表</p>
        # @type ModelServiceRefs: Array
        # @param ModelServiceNames: <p>查询接口会返回模型API的Name列表</p>
        # @type ModelServiceNames: Array
        # @param SelectedTypes: <p>路由方式</p><p>枚举值：</p><ul><li>Weighted： 权重路由</li><li>ModelName： 按模型名称路由</li></ul>
        # @type SelectedTypes: Array
        # @param WeightedConfig: <p>权重路由配置</p>
        # @type WeightedConfig: Array
        # @param ModelNameConfig: <p>路由名称路由配置</p>
        # @type ModelNameConfig: Array
        # @param StandardModelName: <p>敏感词路由单模型直选时的标准模型名称。仅在 Enabled=true、SelectedTypes 为空且 ModelServiceRefs 只有一个模型服务时可设置；使用 Weighted 或 ModelName 策略时应在相应配置条目中填写。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String

        attr_accessor :Enabled, :ModelServiceRefs, :ModelServiceNames, :SelectedTypes, :WeightedConfig, :ModelNameConfig, :StandardModelName

        def initialize(enabled=nil, modelservicerefs=nil, modelservicenames=nil, selectedtypes=nil, weightedconfig=nil, modelnameconfig=nil, standardmodelname=nil)
          @Enabled = enabled
          @ModelServiceRefs = modelservicerefs
          @ModelServiceNames = modelservicenames
          @SelectedTypes = selectedtypes
          @WeightedConfig = weightedconfig
          @ModelNameConfig = modelnameconfig
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @ModelServiceRefs = params['ModelServiceRefs']
          @ModelServiceNames = params['ModelServiceNames']
          @SelectedTypes = params['SelectedTypes']
          unless params['WeightedConfig'].nil?
            @WeightedConfig = []
            params['WeightedConfig'].each do |i|
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteWeightedStrategy.new
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp.deserialize(i)
              @WeightedConfig << cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp
            end
          end
          unless params['ModelNameConfig'].nil?
            @ModelNameConfig = []
            params['ModelNameConfig'].each do |i|
              cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteModelNameStrategy.new
              cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp.deserialize(i)
              @ModelNameConfig << cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp
            end
          end
          @StandardModelName = params['StandardModelName']
        end
      end

      # 简单密钥信息
      class AIGWSimpleSecretKey < TencentCloud::Common::AbstractModel
        # @param SecretKeyId: <p>密钥ID</p>
        # @type SecretKeyId: String
        # @param Name: <p>密钥名称</p>
        # @type Name: String
        # @param Status: <p>启用状态</p><p>枚举值：</p><ul><li>Enable： 启动</li><li>Disable： 禁用</li></ul>
        # @type Status: String
        # @param SecretType: <p>密钥类型</p><p>枚举值：</p><ul><li>ApiKey： ApiKey类型</li></ul>
        # @type SecretType: String
        # @param CreateTime: <p>创建时间</p><p>参数格式：2026-09-03 14:11:05</p>
        # @type CreateTime: String

        attr_accessor :SecretKeyId, :Name, :Status, :SecretType, :CreateTime

        def initialize(secretkeyid=nil, name=nil, status=nil, secrettype=nil, createtime=nil)
          @SecretKeyId = secretkeyid
          @Name = name
          @Status = status
          @SecretType = secrettype
          @CreateTime = createtime
        end

        def deserialize(params)
          @SecretKeyId = params['SecretKeyId']
          @Name = params['Name']
          @Status = params['Status']
          @SecretType = params['SecretType']
          @CreateTime = params['CreateTime']
        end
      end

      # 智能负载均衡配置，仅服务来源（ServiceSource，SourceId 非空）场景生效。
      class AIGWSmartBalanceConfig < TencentCloud::Common::AbstractModel
        # @param Algorithm: <p>负载均衡类型</p><p>枚举值：</p><ul><li>LeastRequests： 最少运行请求</li><li>LeastQueued： 最少排队请求</li><li>LeastTTFT： 最少TTFT</li><li>LeastTPOT： 最少TPOT</li></ul>
        # @type Algorithm: String

        attr_accessor :Algorithm

        def initialize(algorithm=nil)
          @Algorithm = algorithm
        end

        def deserialize(params)
          @Algorithm = params['Algorithm']
        end
      end

      # AI网关标签过滤
      class AIGWTagFilter < TencentCloud::Common::AbstractModel
        # @param MatchStrategy: <p>匹配策略</p><p>枚举值：</p><ul><li>AND： 并</li><li>OR： 或</li></ul>
        # @type MatchStrategy: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array

        attr_accessor :MatchStrategy, :Tags

        def initialize(matchstrategy=nil, tags=nil)
          @MatchStrategy = matchstrategy
          @Tags = tags
        end

        def deserialize(params)
          @MatchStrategy = params['MatchStrategy']
          @Tags = params['Tags']
        end
      end

      # 对于ScopeType为ALL/MAG时的时间窗
      class AIGWTimeWindowConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否启用时间窗；false 表示不限制时间。</p>
        # @type Enabled: Boolean
        # @param Rules: <p>同一挂载点内的时间窗规则，满足任一规则即有效，最多 3 条。</p>
        # @type Rules: Array

        attr_accessor :Enabled, :Rules

        def initialize(enabled=nil, rules=nil)
          @Enabled = enabled
          @Rules = rules
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwtimewindowrule_tmp = AIGWTimeWindowRule.new
              aigwtimewindowrule_tmp.deserialize(i)
              @Rules << aigwtimewindowrule_tmp
            end
          end
        end
      end

      # 单个时间窗规则
      class AIGWTimeWindowRule < TencentCloud::Common::AbstractModel
        # @param Name: <p>时间窗规则名称。</p>
        # @type Name: String
        # @param Priority: <p>时间窗规则优先级，未指定时按 100 处理。</p>
        # @type Priority: Integer
        # @param Weekdays: <p>生效星期列表，1 表示周一，7 表示周日。</p>
        # @type Weekdays: Array
        # @param StartTime: <p>规则开始时间，格式 HH:mm。</p>
        # @type StartTime: String
        # @param EndTime: <p>规则结束时间，格式 HH:mm。</p>
        # @type EndTime: String
        # @param CurrentHit: <p>只读；按网关时区计算当前是否命中规则，请求传入时忽略。</p>
        # @type CurrentHit: Boolean

        attr_accessor :Name, :Priority, :Weekdays, :StartTime, :EndTime, :CurrentHit

        def initialize(name=nil, priority=nil, weekdays=nil, starttime=nil, endtime=nil, currenthit=nil)
          @Name = name
          @Priority = priority
          @Weekdays = weekdays
          @StartTime = starttime
          @EndTime = endtime
          @CurrentHit = currenthit
        end

        def deserialize(params)
          @Name = params['Name']
          @Priority = params['Priority']
          @Weekdays = params['Weekdays']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @CurrentHit = params['CurrentHit']
        end
      end

      # AI 网关token长度路由配置
      class AIGWTokenLengthRoute < TencentCloud::Common::AbstractModel
        # @param DefaultEncodingName: <p>默认tokenizer编码器</p><p>枚举值：</p><ul><li>o200k_base： OpenApi o200k_base</li><li>cl100k_base： OpenApi cl100k_base</li><li>p50k_base： OpenApi p50k_base</li><li>r50k_base： OpenApi r50k_base</li></ul>
        # @type DefaultEncodingName: String
        # @param DefaultTarget: <p>token 计数失败、规则为空或未命中任何规则时执行的默认二级路由（暂时只能选择一个指定模型路由）</p>
        # @type DefaultTarget: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMModelServiceSubRoute`
        # @param Rules: <p>规则</p>
        # @type Rules: Array

        attr_accessor :DefaultEncodingName, :DefaultTarget, :Rules

        def initialize(defaultencodingname=nil, defaulttarget=nil, rules=nil)
          @DefaultEncodingName = defaultencodingname
          @DefaultTarget = defaulttarget
          @Rules = rules
        end

        def deserialize(params)
          @DefaultEncodingName = params['DefaultEncodingName']
          unless params['DefaultTarget'].nil?
            @DefaultTarget = AIGWLLMModelServiceSubRoute.new
            @DefaultTarget.deserialize(params['DefaultTarget'])
          end
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              aigwtokenlengthrouterule_tmp = AIGWTokenLengthRouteRule.new
              aigwtokenlengthrouterule_tmp.deserialize(i)
              @Rules << aigwtokenlengthrouterule_tmp
            end
          end
        end
      end

      # AI 网关Token长度路由规则
      class AIGWTokenLengthRouteRule < TencentCloud::Common::AbstractModel
        # @param MinTokenLength: <p>token 长度下界，闭区间；0 合法</p>
        # @type MinTokenLength: Integer
        # @param MaxTokenLength: <p>token 长度上界，闭区间</p>
        # @type MaxTokenLength: Integer
        # @param Target: <p>命中该分段后执行的二级路由</p>
        # @type Target: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMModelServiceSubRoute`

        attr_accessor :MinTokenLength, :MaxTokenLength, :Target

        def initialize(mintokenlength=nil, maxtokenlength=nil, target=nil)
          @MinTokenLength = mintokenlength
          @MaxTokenLength = maxtokenlength
          @Target = target
        end

        def deserialize(params)
          @MinTokenLength = params['MinTokenLength']
          @MaxTokenLength = params['MaxTokenLength']
          unless params['Target'].nil?
            @Target = AIGWLLMModelServiceSubRoute.new
            @Target.deserialize(params['Target'])
          end
        end
      end

      # MCP Tool分组信息
      class AIGWToolGroup < TencentCloud::Common::AbstractModel
        # @param ConflictStrategy: <p>MCP Tool分组的冲突处理策略</p>
        # @type ConflictStrategy: String
        # @param CreateTime: <p>MCP Tool分组的创建时间</p>
        # @type CreateTime: String
        # @param Description: <p>MCP Tool分组的描述</p>
        # @type Description: String
        # @param DisplayName: <p>MCP Tool分组的展示名称</p>
        # @type DisplayName: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String
        # @param MCPEndpoint: <p>MCP Tool的访问端点</p>
        # @type MCPEndpoint: String
        # @param Name: <p>MCP Tool分组名称</p>
        # @type Name: String
        # @param Status: <p>MCP Tool分组的状态</p><p>枚举值：</p><ul><li>Online： 在线</li><li>Offline： 下线</li><li>Error： 健康检查失败</li></ul>
        # @type Status: String
        # @param ToolCountLimit: <p>MCP Tool分组的工具数量上限</p>
        # @type ToolCountLimit: Integer
        # @param UpdateTime: <p>MCP Tool分组的修改时间</p>
        # @type UpdateTime: String

        attr_accessor :ConflictStrategy, :CreateTime, :Description, :DisplayName, :GroupId, :MCPEndpoint, :Name, :Status, :ToolCountLimit, :UpdateTime

        def initialize(conflictstrategy=nil, createtime=nil, description=nil, displayname=nil, groupid=nil, mcpendpoint=nil, name=nil, status=nil, toolcountlimit=nil, updatetime=nil)
          @ConflictStrategy = conflictstrategy
          @CreateTime = createtime
          @Description = description
          @DisplayName = displayname
          @GroupId = groupid
          @MCPEndpoint = mcpendpoint
          @Name = name
          @Status = status
          @ToolCountLimit = toolcountlimit
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ConflictStrategy = params['ConflictStrategy']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @DisplayName = params['DisplayName']
          @GroupId = params['GroupId']
          @MCPEndpoint = params['MCPEndpoint']
          @Name = params['Name']
          @Status = params['Status']
          @ToolCountLimit = params['ToolCountLimit']
          @UpdateTime = params['UpdateTime']
        end
      end

      # MCP Tool分组的Tool列表结果
      class AIGWToolGroupToolListResult < TencentCloud::Common::AbstractModel
        # @param DataList: <p>MCP Tool分组内的Tool列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>MCP Tool分组内的Tool数量</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              aigwgrouptoolitem_tmp = AIGWGroupToolItem.new
              aigwgrouptoolitem_tmp.deserialize(i)
              @DataList << aigwgrouptoolitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 最高Token用量消费者
      class AIGWTopConsumersItem < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>消费者Id</p>
        # @type ConsumerId: String
        # @param ConsumerName: <p>消费者名称</p>
        # @type ConsumerName: String
        # @param TotalTokens: <p>该消费者花费的Token数</p>
        # @type TotalTokens: Integer

        attr_accessor :ConsumerId, :ConsumerName, :TotalTokens

        def initialize(consumerid=nil, consumername=nil, totaltokens=nil)
          @ConsumerId = consumerid
          @ConsumerName = consumername
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @ConsumerName = params['ConsumerName']
          @TotalTokens = params['TotalTokens']
        end
      end

      # AI网关Upstream TLS配置
      class AIGWUpstreamTLSConfig < TencentCloud::Common::AbstractModel
        # @param TLSVerify: <p>是否校验上游服务端证书</p><p>默认值：false</p>
        # @type TLSVerify: Boolean
        # @param ClientCertId: <p>客户端证书 ID（mTLS 用）</p>
        # @type ClientCertId: String
        # @param UpstreamCACertIds: <p>信任的 CA 证书 ID 列表</p>
        # @type UpstreamCACertIds: Array

        attr_accessor :TLSVerify, :ClientCertId, :UpstreamCACertIds

        def initialize(tlsverify=nil, clientcertid=nil, upstreamcacertids=nil)
          @TLSVerify = tlsverify
          @ClientCertId = clientcertid
          @UpstreamCACertIds = upstreamcacertids
        end

        def deserialize(params)
          @TLSVerify = params['TLSVerify']
          @ClientCertId = params['ClientCertId']
          @UpstreamCACertIds = params['UpstreamCACertIds']
        end
      end

      # vdb 配置信息
      class AIGWVDBConfig < TencentCloud::Common::AbstractModel
        # @param Host: <p>请求地址</p>
        # @type Host: String
        # @param ApiKey: <p>API key</p>
        # @type ApiKey: String
        # @param Database: <p>vdb 数据库</p>
        # @type Database: String
        # @param Account: <p>vdb 账号</p>
        # @type Account: String
        # @param Type: <p>向量数据库类型</p><p>枚举值：</p><ul><li>ExternalVDB： 固定为外部VDB集群</li></ul>
        # @type Type: String
        # @param VDBConfigId: <p>VDB 引用ID</p>
        # @type VDBConfigId: String
        # @param VDBConfigName: <p>VDB 引用配置名称</p>
        # @type VDBConfigName: String

        attr_accessor :Host, :ApiKey, :Database, :Account, :Type, :VDBConfigId, :VDBConfigName

        def initialize(host=nil, apikey=nil, database=nil, account=nil, type=nil, vdbconfigid=nil, vdbconfigname=nil)
          @Host = host
          @ApiKey = apikey
          @Database = database
          @Account = account
          @Type = type
          @VDBConfigId = vdbconfigid
          @VDBConfigName = vdbconfigname
        end

        def deserialize(params)
          @Host = params['Host']
          @ApiKey = params['ApiKey']
          @Database = params['Database']
          @Account = params['Account']
          @Type = params['Type']
          @VDBConfigId = params['VDBConfigId']
          @VDBConfigName = params['VDBConfigName']
        end
      end

      # 消费者私有 API Key 有效期配置。
      class APIKeyValidity < TencentCloud::Common::AbstractModel
        # @param Mode: <p>有效期模式：Permanent（永久）、Date（指定日期）、Duration（相对期限）。必填，区分大小写。</p>
        # @type Mode: String
        # @param Date: <p>Mode=Date 时必填，格式 YYYY-MM-DD；按 TimeZone 当日最后一个有效整数秒计算。不允许其他模式携带，最终到期不得超过五个自然年。</p>
        # @type Date: String
        # @param Amount: <p>Mode=Duration 时必填，正整数；Unit=Day 时最大 1827、Month 时最大 60、Year 时最大 5，且最终到期不得超过五个自然年。其他模式禁止携带。</p>
        # @type Amount: Integer
        # @param Unit: <p>Mode=Duration 时必填，枚举 Day、Month、Year。其他模式禁止携带。</p>
        # @type Unit: String
        # @param TimeZone: <p>Mode=Date 或 Duration 时必填，IANA 时区，例如 Asia/Shanghai；不接受空值或 Local。Permanent 模式禁止携带。</p>
        # @type TimeZone: String
        # @param ReminderDays: <p>到期前提醒天数。有限期省略时默认 [30,7,1]；最多 10 个不重复的整数，范围 1–1827，按降序保存。关闭提醒请显式设置 DisableReminder=true。后端兼容空数组关闭提醒，但云 API 转发可能省略空数组，不能仅依赖 [] 表达关闭意图。Permanent 仅允许空提醒配置。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReminderDays: Array
        # @param DisableReminder: <p>是否关闭临期提醒。true 时将提醒天数清空；须省略 ReminderDays 或传空数组，不允许与非空 ReminderDays 同时设置。false 或省略时沿用 ReminderDays 规则，有限期未传 ReminderDays 默认 [30,7,1]。本字段不修改密钥的有效期、启停状态或明文展示次数。</p>
        # @type DisableReminder: Boolean

        attr_accessor :Mode, :Date, :Amount, :Unit, :TimeZone, :ReminderDays, :DisableReminder

        def initialize(mode=nil, date=nil, amount=nil, unit=nil, timezone=nil, reminderdays=nil, disablereminder=nil)
          @Mode = mode
          @Date = date
          @Amount = amount
          @Unit = unit
          @TimeZone = timezone
          @ReminderDays = reminderdays
          @DisableReminder = disablereminder
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Date = params['Date']
          @Amount = params['Amount']
          @Unit = params['Unit']
          @TimeZone = params['TimeZone']
          @ReminderDays = params['ReminderDays']
          @DisableReminder = params['DisableReminder']
        end
      end

      # AddAIGWAuthResourceToConsumer请求参数结构体
      class AddAIGWAuthResourceToConsumerRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>消费者ID</p>
        # @type ConsumerId: String
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceIds: <p>资源ID列表</p>
        # @type ResourceIds: Array
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPSever： MCP服务</li></ul>
        # @type ResourceType: String
        # @param ModelScopes: <p>模型可用范围，与 ResourceIds 一一对应，长度必须一致</p>
        # @type ModelScopes: Array

        attr_accessor :ConsumerId, :GatewayId, :ResourceIds, :ResourceType, :ModelScopes

        def initialize(consumerid=nil, gatewayid=nil, resourceids=nil, resourcetype=nil, modelscopes=nil)
          @ConsumerId = consumerid
          @GatewayId = gatewayid
          @ResourceIds = resourceids
          @ResourceType = resourcetype
          @ModelScopes = modelscopes
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @GatewayId = params['GatewayId']
          @ResourceIds = params['ResourceIds']
          @ResourceType = params['ResourceType']
          unless params['ModelScopes'].nil?
            @ModelScopes = []
            params['ModelScopes'].each do |i|
              aigwmodelscope_tmp = AIGWModelScope.new
              aigwmodelscope_tmp.deserialize(i)
              @ModelScopes << aigwmodelscope_tmp
            end
          end
        end
      end

      # AddAIGWAuthResourceToConsumer返回参数结构体
      class AddAIGWAuthResourceToConsumerResponse < TencentCloud::Common::AbstractModel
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

      # AddAIGWConsumerAuthToResource请求参数结构体
      class AddAIGWConsumerAuthToResourceRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerIds: <p>消费者ID列表</p>
        # @type ConsumerIds: Array
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPServer： MCP服务</li></ul>
        # @type ResourceType: String
        # @param ModelScopes: <p>AI网关模型可用范围</p>
        # @type ModelScopes: Array

        attr_accessor :ConsumerIds, :GatewayId, :ResourceId, :ResourceType, :ModelScopes

        def initialize(consumerids=nil, gatewayid=nil, resourceid=nil, resourcetype=nil, modelscopes=nil)
          @ConsumerIds = consumerids
          @GatewayId = gatewayid
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @ModelScopes = modelscopes
        end

        def deserialize(params)
          @ConsumerIds = params['ConsumerIds']
          @GatewayId = params['GatewayId']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          unless params['ModelScopes'].nil?
            @ModelScopes = []
            params['ModelScopes'].each do |i|
              aigwmodelscope_tmp = AIGWModelScope.new
              aigwmodelscope_tmp.deserialize(i)
              @ModelScopes << aigwmodelscope_tmp
            end
          end
        end
      end

      # AddAIGWConsumerAuthToResource返回参数结构体
      class AddAIGWConsumerAuthToResourceResponse < TencentCloud::Common::AbstractModel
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

      # AddCloudNativeAPIGatewayAuthResourceToConsumerGroup请求参数结构体
      class AddCloudNativeAPIGatewayAuthResourceToConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroupId: <p>资源类型</p>
        # @type ConsumerGroupId: String
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ResourceIds: <p>资源id, 最多10个</p>
        # @type ResourceIds: Array
        # @param ResourceType: <p>资源类型：</p><ul><li>ModelAPI: 模型API</li></ul>
        # @type ResourceType: String
        # @param ModelScopes: <p>模型可用范围，与 ResourceIds 一一对应，长度必须一致</p>
        # @type ModelScopes: Array

        attr_accessor :ConsumerGroupId, :GatewayId, :ResourceIds, :ResourceType, :ModelScopes

        def initialize(consumergroupid=nil, gatewayid=nil, resourceids=nil, resourcetype=nil, modelscopes=nil)
          @ConsumerGroupId = consumergroupid
          @GatewayId = gatewayid
          @ResourceIds = resourceids
          @ResourceType = resourcetype
          @ModelScopes = modelscopes
        end

        def deserialize(params)
          @ConsumerGroupId = params['ConsumerGroupId']
          @GatewayId = params['GatewayId']
          @ResourceIds = params['ResourceIds']
          @ResourceType = params['ResourceType']
          unless params['ModelScopes'].nil?
            @ModelScopes = []
            params['ModelScopes'].each do |i|
              aigwmodelscope_tmp = AIGWModelScope.new
              aigwmodelscope_tmp.deserialize(i)
              @ModelScopes << aigwmodelscope_tmp
            end
          end
        end
      end

      # AddCloudNativeAPIGatewayAuthResourceToConsumerGroup返回参数结构体
      class AddCloudNativeAPIGatewayAuthResourceToConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # AddCloudNativeAPIGatewayConsumerGroupAuth请求参数结构体
      class AddCloudNativeAPIGatewayConsumerGroupAuthRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>对应资源的 ID。</p><ul><li>ResourceType=ModelAPI 时是模型 API ID</li><li>ResourceType=MCPServer 时是 MCP Server ID</li></ul>
        # @type ResourceId: String
        # @param ConsumerGroupIds: <p>消费者组 ID 列表（每个 ID 以 cg- 开头），长度 1-10。</p>
        # @type ConsumerGroupIds: Array
        # @param ModelScopes: <p>AI网关模型可用范围</p>
        # @type ModelScopes: Array

        attr_accessor :GatewayId, :ResourceType, :ResourceId, :ConsumerGroupIds, :ModelScopes

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil, consumergroupids=nil, modelscopes=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ConsumerGroupIds = consumergroupids
          @ModelScopes = modelscopes
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ConsumerGroupIds = params['ConsumerGroupIds']
          unless params['ModelScopes'].nil?
            @ModelScopes = []
            params['ModelScopes'].each do |i|
              aigwmodelscope_tmp = AIGWModelScope.new
              aigwmodelscope_tmp.deserialize(i)
              @ModelScopes << aigwmodelscope_tmp
            end
          end
        end
      end

      # AddCloudNativeAPIGatewayConsumerGroupAuth返回参数结构体
      class AddCloudNativeAPIGatewayConsumerGroupAuthResponse < TencentCloud::Common::AbstractModel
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

      # AddCloudNativeAPIGatewayConsumerInGroup请求参数结构体
      class AddCloudNativeAPIGatewayConsumerInGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>消费者组 ID（以 cg- 开头）。</p>
        # @type ConsumerGroupId: String
        # @param ConsumerIds: <p>消费者 ID 列表，长度 1-10。</p>
        # @type ConsumerIds: Array

        attr_accessor :GatewayId, :ConsumerGroupId, :ConsumerIds

        def initialize(gatewayid=nil, consumergroupid=nil, consumerids=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @ConsumerIds = consumerids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @ConsumerIds = params['ConsumerIds']
        end
      end

      # AddCloudNativeAPIGatewayConsumerInGroup返回参数结构体
      class AddCloudNativeAPIGatewayConsumerInGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功。</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # AddCloudNativeAPIGatewayToolsToMCPToolGroup请求参数结构体
      class AddCloudNativeAPIGatewayToolsToMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String
        # @param ToolIdList: <p>待导入的MCP Tool的ID</p>
        # @type ToolIdList: Array

        attr_accessor :GatewayId, :GroupId, :ToolIdList

        def initialize(gatewayid=nil, groupid=nil, toolidlist=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @ToolIdList = toolidlist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @ToolIdList = params['ToolIdList']
        end
      end

      # AddCloudNativeAPIGatewayToolsToMCPToolGroup返回参数结构体
      class AddCloudNativeAPIGatewayToolsToMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>添加结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ApplyCloudNativeAPIGatewayLLMCache请求参数结构体
      class ApplyCloudNativeAPIGatewayLLMCacheRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param Enable: <p>是否开启</p>
        # @type Enable: Boolean
        # @param ExactCache: <p>精确缓存配置</p>
        # @type ExactCache: :class:`Tencentcloud::Cngw.v20230418.models.AIGWExactCacheConfig`
        # @param SemanticCache: <p>语义缓存配置</p>
        # @type SemanticCache: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSemanticCacheConfig`
        # @param EnableCacheIsolation: <p>是否开启缓存隔离</p>
        # @type EnableCacheIsolation: Boolean
        # @param CacheIsolationDimension: <p>缓存隔离维度</p><p>枚举值：</p><ul><li>Consumer：按消费者隔离</li><li>ConsumerGroup：按消费者组隔离</li></ul>
        # @type CacheIsolationDimension: String
        # @param CacheOnlySuccess: <p>只缓存成功的请求</p>
        # @type CacheOnlySuccess: Boolean
        # @param CacheHeaderIndicator: <p>缓存请求头</p>
        # @type CacheHeaderIndicator: Boolean

        attr_accessor :GatewayId, :ResourceType, :ResourceId, :Enable, :ExactCache, :SemanticCache, :EnableCacheIsolation, :CacheIsolationDimension, :CacheOnlySuccess, :CacheHeaderIndicator

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil, enable=nil, exactcache=nil, semanticcache=nil, enablecacheisolation=nil, cacheisolationdimension=nil, cacheonlysuccess=nil, cacheheaderindicator=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @Enable = enable
          @ExactCache = exactcache
          @SemanticCache = semanticcache
          @EnableCacheIsolation = enablecacheisolation
          @CacheIsolationDimension = cacheisolationdimension
          @CacheOnlySuccess = cacheonlysuccess
          @CacheHeaderIndicator = cacheheaderindicator
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @Enable = params['Enable']
          unless params['ExactCache'].nil?
            @ExactCache = AIGWExactCacheConfig.new
            @ExactCache.deserialize(params['ExactCache'])
          end
          unless params['SemanticCache'].nil?
            @SemanticCache = AIGWSemanticCacheConfig.new
            @SemanticCache.deserialize(params['SemanticCache'])
          end
          @EnableCacheIsolation = params['EnableCacheIsolation']
          @CacheIsolationDimension = params['CacheIsolationDimension']
          @CacheOnlySuccess = params['CacheOnlySuccess']
          @CacheHeaderIndicator = params['CacheHeaderIndicator']
        end
      end

      # ApplyCloudNativeAPIGatewayLLMCache返回参数结构体
      class ApplyCloudNativeAPIGatewayLLMCacheResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否创建成功</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 新建消费者时为消费者自动绑定API密钥时自动生成密钥的参数体。仅当 SecretBindType="AutoGenerate" 时必填，其他分支禁止携带，否则返回 InvalidParameterValue.CreateError。
      class AutoSecretKey < TencentCloud::Common::AbstractModel
        # @param Name: <p>密钥名称，2-60 字符。</p><p>字符集与「密钥管理-新建密钥」一致（中英文、数字、下划线、短横线），禁止 -share 后缀，同网关内不可重名。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>密钥描述。长度 ≤ 200，可为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Validity: <p>消费者私有 API Key 有效期配置，仅网关版本 &gt;= 3.9.9 支持。省略时默认 90 天、Asia/Shanghai（可受服务端策略限制）；旧版本省略仍为永久，显式传入则拒绝。不可为 null；不接受客户端过期时间戳。</p>
        # @type Validity: :class:`Tencentcloud::Cngw.v20230418.models.APIKeyValidity`

        attr_accessor :Name, :Description, :Validity

        def initialize(name=nil, description=nil, validity=nil)
          @Name = name
          @Description = description
          @Validity = validity
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          unless params['Validity'].nil?
            @Validity = APIKeyValidity.new
            @Validity.deserialize(params['Validity'])
          end
        end
      end

      # BindCloudNativeAPIGatewaySecretKey请求参数结构体
      class BindCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ResourceType: 资源类型
        # @type ResourceType: String
        # @param ResourceIds: 资源ID，当前最多支持一个
        # @type ResourceIds: Array
        # @param SecretKeyId: 密钥id
        # @type SecretKeyId: String

        attr_accessor :GatewayId, :ResourceType, :ResourceIds, :SecretKeyId

        def initialize(gatewayid=nil, resourcetype=nil, resourceids=nil, secretkeyid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceIds = resourceids
          @SecretKeyId = secretkeyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceIds = params['ResourceIds']
          @SecretKeyId = params['SecretKeyId']
        end
      end

      # BindCloudNativeAPIGatewaySecretKey返回参数结构体
      class BindCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
        # @param Result: 结果
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # AI服务来源
      class CNAPIGwAIServiceSource < TencentCloud::Common::AbstractModel
        # @param SourceName: <p>服务来源</p>
        # @type SourceName: String
        # @param SourceId: <p>服务ID</p>
        # @type SourceId: String
        # @param SourceType: <p>来源类型</p>
        # @type SourceType: String
        # @param SourceProduct: <p>来源产品</p>
        # @type SourceProduct: String
        # @param SourceInfo: <p>来源配置信息</p>
        # @type SourceInfo: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwAIServiceSourceInfo`
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param ProbeVersion: <p>连接探测版本号</p>
        # @type ProbeVersion: String

        attr_accessor :SourceName, :SourceId, :SourceType, :SourceProduct, :SourceInfo, :Description, :CreateTime, :UpdateTime, :ProbeVersion

        def initialize(sourcename=nil, sourceid=nil, sourcetype=nil, sourceproduct=nil, sourceinfo=nil, description=nil, createtime=nil, updatetime=nil, probeversion=nil)
          @SourceName = sourcename
          @SourceId = sourceid
          @SourceType = sourcetype
          @SourceProduct = sourceproduct
          @SourceInfo = sourceinfo
          @Description = description
          @CreateTime = createtime
          @UpdateTime = updatetime
          @ProbeVersion = probeversion
        end

        def deserialize(params)
          @SourceName = params['SourceName']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
          @SourceProduct = params['SourceProduct']
          unless params['SourceInfo'].nil?
            @SourceInfo = CNAPIGwAIServiceSourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @ProbeVersion = params['ProbeVersion']
        end
      end

      # AI的服务来源授权信息
      class CNAPIGwAIServiceSourceAuth < TencentCloud::Common::AbstractModel
        # @param Username: <p>账号</p>
        # @type Username: String
        # @param Password: <p>密码</p>
        # @type Password: String
        # @param AccessToken: <p>接入Token</p>
        # @type AccessToken: String

        attr_accessor :Username, :Password, :AccessToken

        def initialize(username=nil, password=nil, accesstoken=nil)
          @Username = username
          @Password = password
          @AccessToken = accesstoken
        end

        def deserialize(params)
          @Username = params['Username']
          @Password = params['Password']
          @AccessToken = params['AccessToken']
        end
      end

      # AI 的服务来源配置信息
      class CNAPIGwAIServiceSourceInfo < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>服务来源实例id</p>
        # @type InstanceId: String
        # @param Auth: <p>授权信息</p>
        # @type Auth: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwAIServiceSourceAuth`
        # @param Addresses: <p>地址列表</p>
        # @type Addresses: Array
        # @param Region: <p>地域</p>
        # @type Region: String

        attr_accessor :InstanceId, :Auth, :Addresses, :Region

        def initialize(instanceid=nil, auth=nil, addresses=nil, region=nil)
          @InstanceId = instanceid
          @Auth = auth
          @Addresses = addresses
          @Region = region
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Auth'].nil?
            @Auth = CNAPIGwAIServiceSourceAuth.new
            @Auth.deserialize(params['Auth'])
          end
          @Addresses = params['Addresses']
          @Region = params['Region']
        end
      end

      # AI数据源列表
      class CNAPIGwAIServiceSourceList < TencentCloud::Common::AbstractModel
        # @param DataList: <p>MCP服务列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              cnapigwaiservicesource_tmp = CNAPIGwAIServiceSource.new
              cnapigwaiservicesource_tmp.deserialize(i)
              @DataList << cnapigwaiservicesource_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 消费者结构
      class CNAPIGwConsumer < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>消费者 ID。</p>
        # @type ConsumerId: String
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间 yyyy-MM-dd hh:mm:ss</p>
        # @type ModifyTime: String
        # @param Priority: <p>消费者优先级</p><p>枚举值：</p><ul><li>High： 高优</li><li>Medium： 中优</li><li>Low： 低优</li></ul>
        # @type Priority: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ConsumerGroups: <p>消费者分组</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerGroups: Array
        # @param SyncStatus: <p>同步状态</p><p>枚举值：</p><ul><li>Fail： 失败</li></ul>
        # @type SyncStatus: String
        # @param SourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li><li>Consumer： 消费者</li><li>SecretKey： 密钥</li></ul>
        # @type SourceType: String
        # @param SyncedVersion: <p>同步版本</p>
        # @type SyncedVersion: String
        # @param DisplayName: <p>消费者展示名称；目录同步对象可与登录名不同。</p>
        # @type DisplayName: String
        # @param UserName: <p>消费者登录名称。</p>
        # @type UserName: String
        # @param Status: <p>目录消费者状态：active / disabled / soft_deleted。保留存量接口原始值，不转换为 AIGW 枚举。</p>
        # @type Status: String
        # @param Origin: <p>消费者来源：manual / sync；保留目录隔离和同步对象只读规则。</p>
        # @type Origin: String
        # @param SyncSourceId: <p>产生该消费者的同步源 ID；手工消费者可为空。</p>
        # @type SyncSourceId: String
        # @param ExternalId: <p>对象在外部目录中的稳定标识；手工消费者可为空。</p>
        # @type ExternalId: String
        # @param ModelScope: <p>模型可用范围</p>
        # @type ModelScope: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelScope`
        # @param EffectiveAllowedModels: <p>生效的模型 + 供应商明细</p>
        # @type EffectiveAllowedModels: Array
        # @param ConsumerInheritModelScope: <p>从消费者组继承的模型范围</p>
        # @type ConsumerInheritModelScope: :class:`Tencentcloud::Cngw.v20230418.models.AIGWConsumerModelScope`

        attr_accessor :ConsumerId, :Name, :CreateTime, :ModifyTime, :Priority, :Description, :ConsumerGroups, :SyncStatus, :SourceType, :SyncedVersion, :DisplayName, :UserName, :Status, :Origin, :SyncSourceId, :ExternalId, :ModelScope, :EffectiveAllowedModels, :ConsumerInheritModelScope

        def initialize(consumerid=nil, name=nil, createtime=nil, modifytime=nil, priority=nil, description=nil, consumergroups=nil, syncstatus=nil, sourcetype=nil, syncedversion=nil, displayname=nil, username=nil, status=nil, origin=nil, syncsourceid=nil, externalid=nil, modelscope=nil, effectiveallowedmodels=nil, consumerinheritmodelscope=nil)
          @ConsumerId = consumerid
          @Name = name
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Priority = priority
          @Description = description
          @ConsumerGroups = consumergroups
          @SyncStatus = syncstatus
          @SourceType = sourcetype
          @SyncedVersion = syncedversion
          @DisplayName = displayname
          @UserName = username
          @Status = status
          @Origin = origin
          @SyncSourceId = syncsourceid
          @ExternalId = externalid
          @ModelScope = modelscope
          @EffectiveAllowedModels = effectiveallowedmodels
          @ConsumerInheritModelScope = consumerinheritmodelscope
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @Name = params['Name']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Priority = params['Priority']
          @Description = params['Description']
          unless params['ConsumerGroups'].nil?
            @ConsumerGroups = []
            params['ConsumerGroups'].each do |i|
              cnapigwconsumergroup_tmp = CNAPIGwConsumerGroup.new
              cnapigwconsumergroup_tmp.deserialize(i)
              @ConsumerGroups << cnapigwconsumergroup_tmp
            end
          end
          @SyncStatus = params['SyncStatus']
          @SourceType = params['SourceType']
          @SyncedVersion = params['SyncedVersion']
          @DisplayName = params['DisplayName']
          @UserName = params['UserName']
          @Status = params['Status']
          @Origin = params['Origin']
          @SyncSourceId = params['SyncSourceId']
          @ExternalId = params['ExternalId']
          unless params['ModelScope'].nil?
            @ModelScope = AIGWModelScope.new
            @ModelScope.deserialize(params['ModelScope'])
          end
          unless params['EffectiveAllowedModels'].nil?
            @EffectiveAllowedModels = []
            params['EffectiveAllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @EffectiveAllowedModels << aigwallowedmodel_tmp
            end
          end
          unless params['ConsumerInheritModelScope'].nil?
            @ConsumerInheritModelScope = AIGWConsumerModelScope.new
            @ConsumerInheritModelScope.deserialize(params['ConsumerInheritModelScope'])
          end
        end
      end

      # 消费者组结构
      class CNAPIGwConsumerGroup < TencentCloud::Common::AbstractModel
        # @param ConsumerGroupId: <p>分组id</p>
        # @type ConsumerGroupId: String
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param Status: <p>状态Disable/Enable</p>
        # @type Status: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>更新时间 yyyy-MM-dd hh:mm:ss</p>
        # @type ModifyTime: String
        # @param BindCount: <p>绑定的消费者数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BindCount: Integer
        # @param SyncStatus: <p>同步状态</p><p>枚举值：</p><ul><li>Fail： 失败</li><li>Succes： 成功</li></ul>
        # @type SyncStatus: String
        # @param SourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Public： 公共</li><li>Private： 私有</li><li>SourceDeleted： 资源已删除</li></ul>
        # @type SourceType: String
        # @param SyncedVersion: <p>同步版本</p>
        # @type SyncedVersion: String
        # @param ExternalId: <p>只读保留的组织部门外部标识，仅 SoftDeleted 对象返回；用于后续删除检查，不在基础信息页面展示。</p>
        # @type ExternalId: String
        # @param ModelScope: <p>组的模型可用范围</p>
        # @type ModelScope: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelScope`
        # @param EffectiveAllowedModels: <p>生效的模型 + 供应商明细</p>
        # @type EffectiveAllowedModels: Array

        attr_accessor :ConsumerGroupId, :Name, :Status, :Description, :CreateTime, :ModifyTime, :BindCount, :SyncStatus, :SourceType, :SyncedVersion, :ExternalId, :ModelScope, :EffectiveAllowedModels

        def initialize(consumergroupid=nil, name=nil, status=nil, description=nil, createtime=nil, modifytime=nil, bindcount=nil, syncstatus=nil, sourcetype=nil, syncedversion=nil, externalid=nil, modelscope=nil, effectiveallowedmodels=nil)
          @ConsumerGroupId = consumergroupid
          @Name = name
          @Status = status
          @Description = description
          @CreateTime = createtime
          @ModifyTime = modifytime
          @BindCount = bindcount
          @SyncStatus = syncstatus
          @SourceType = sourcetype
          @SyncedVersion = syncedversion
          @ExternalId = externalid
          @ModelScope = modelscope
          @EffectiveAllowedModels = effectiveallowedmodels
        end

        def deserialize(params)
          @ConsumerGroupId = params['ConsumerGroupId']
          @Name = params['Name']
          @Status = params['Status']
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @BindCount = params['BindCount']
          @SyncStatus = params['SyncStatus']
          @SourceType = params['SourceType']
          @SyncedVersion = params['SyncedVersion']
          @ExternalId = params['ExternalId']
          unless params['ModelScope'].nil?
            @ModelScope = AIGWModelScope.new
            @ModelScope.deserialize(params['ModelScope'])
          end
          unless params['EffectiveAllowedModels'].nil?
            @EffectiveAllowedModels = []
            params['EffectiveAllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @EffectiveAllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # 分组列表
      class CNAPIGwConsumerGroupList < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param ConsumerGroups: 消费者分组信息
        # @type ConsumerGroups: Array

        attr_accessor :TotalCount, :ConsumerGroups

        def initialize(totalcount=nil, consumergroups=nil)
          @TotalCount = totalcount
          @ConsumerGroups = consumergroups
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConsumerGroups'].nil?
            @ConsumerGroups = []
            params['ConsumerGroups'].each do |i|
              cnapigwconsumergroup_tmp = CNAPIGwConsumerGroup.new
              cnapigwconsumergroup_tmp.deserialize(i)
              @ConsumerGroups << cnapigwconsumergroup_tmp
            end
          end
        end
      end

      # 消费者列表
      class CNAPIGwConsumerList < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param Consumers: 消费者列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Consumers: Array

        attr_accessor :TotalCount, :Consumers

        def initialize(totalcount=nil, consumers=nil)
          @TotalCount = totalcount
          @Consumers = consumers
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Consumers'].nil?
            @Consumers = []
            params['Consumers'].each do |i|
              cnapigwconsumer_tmp = CNAPIGwConsumer.new
              cnapigwconsumer_tmp.deserialize(i)
              @Consumers << cnapigwconsumer_tmp
            end
          end
        end
      end

      # 创建资源通用结果
      class CNAPIGwCreateCommonResult < TencentCloud::Common::AbstractModel
        # @param ID: <p>对应的id 值</p>
        # @type ID: String
        # @param Success: <p>是否成功</p>
        # @type Success: Boolean
        # @param Probe: <p>数据库来源创建/修改时的连通性复测结果</p>
        # @type Probe: :class:`Tencentcloud::Cngw.v20230418.models.AIGWAISourceProbeInfo`

        attr_accessor :ID, :Success, :Probe

        def initialize(id=nil, success=nil, probe=nil)
          @ID = id
          @Success = success
          @Probe = probe
        end

        def deserialize(params)
          @ID = params['ID']
          @Success = params['Success']
          unless params['Probe'].nil?
            @Probe = AIGWAISourceProbeInfo.new
            @Probe.deserialize(params['Probe'])
          end
        end
      end

      # MCP Tool 信息
      class CNAPIGwMCPTool < TencentCloud::Common::AbstractModel
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param DisplayName: <p>展示名字</p>
        # @type DisplayName: String
        # @param Method: <p>方法</p><p>枚举值：</p><ul><li>GET： GET</li><li>POST： POST</li><li>PUT： PUT</li><li>DELETE： DELETE</li><li>PATCH： PATCH</li></ul>
        # @type Method: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param ContentType: <p>报文格式</p>
        # @type ContentType: String
        # @param ServiceId: <p>服务 id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceId: String
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param InputParams: <p>参数</p>
        # @type InputParams: Array
        # @param CreateTime: <p>创建时间</p><p>参数格式：yyyy-MM-dd hh:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：yyyy-MM-dd hh:mm:ss</p>
        # @type UpdateTime: String
        # @param Status: <p>tool状态</p><p>枚举值：</p><ul><li>Enable： 启用</li><li>Disable： 禁用</li><li>Frozen： 冻结，配额不足冻结</li></ul>
        # @type Status: String
        # @param CurrentVersion: <p>当前版本号</p>
        # @type CurrentVersion: String
        # @param Type: <p>工具类型</p>
        # @type Type: String
        # @param DatabaseConfig: <p>数据库配置</p>
        # @type DatabaseConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPToolDBConfig`

        attr_accessor :Name, :DisplayName, :Method, :Description, :ToolId, :ContentType, :ServiceId, :Path, :InputParams, :CreateTime, :UpdateTime, :Status, :CurrentVersion, :Type, :DatabaseConfig

        def initialize(name=nil, displayname=nil, method=nil, description=nil, toolid=nil, contenttype=nil, serviceid=nil, path=nil, inputparams=nil, createtime=nil, updatetime=nil, status=nil, currentversion=nil, type=nil, databaseconfig=nil)
          @Name = name
          @DisplayName = displayname
          @Method = method
          @Description = description
          @ToolId = toolid
          @ContentType = contenttype
          @ServiceId = serviceid
          @Path = path
          @InputParams = inputparams
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @CurrentVersion = currentversion
          @Type = type
          @DatabaseConfig = databaseconfig
        end

        def deserialize(params)
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @Method = params['Method']
          @Description = params['Description']
          @ToolId = params['ToolId']
          @ContentType = params['ContentType']
          @ServiceId = params['ServiceId']
          @Path = params['Path']
          unless params['InputParams'].nil?
            @InputParams = []
            params['InputParams'].each do |i|
              cnapigwmcptoolparam_tmp = CNAPIGwMCPToolParam.new
              cnapigwmcptoolparam_tmp.deserialize(i)
              @InputParams << cnapigwmcptoolparam_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @CurrentVersion = params['CurrentVersion']
          @Type = params['Type']
          unless params['DatabaseConfig'].nil?
            @DatabaseConfig = AIGWMCPToolDBConfig.new
            @DatabaseConfig.deserialize(params['DatabaseConfig'])
          end
        end
      end

      # MCP Tools的导入结果
      class CNAPIGwMCPToolImportResult < TencentCloud::Common::AbstractModel
        # @param FailedMessage: <p>导入失败的原因信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedMessage: String
        # @param Method: <p>请求方法</p>
        # @type Method: String
        # @param Name: <p>MCP Tool 名字</p>
        # @type Name: String
        # @param Path: <p>MCP Tool的请求路径</p>
        # @type Path: String
        # @param Status: <p>导入结果</p><p>枚举值：</p><ul><li>Waiting： 等待导入</li><li>Success： 导入成功</li><li>Failed： 导入失败</li></ul>
        # @type Status: String
        # @param UpstreamUrl: <p>虚拟MCP Server的Tool的完整后端地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpstreamUrl: String

        attr_accessor :FailedMessage, :Method, :Name, :Path, :Status, :UpstreamUrl

        def initialize(failedmessage=nil, method=nil, name=nil, path=nil, status=nil, upstreamurl=nil)
          @FailedMessage = failedmessage
          @Method = method
          @Name = name
          @Path = path
          @Status = status
          @UpstreamUrl = upstreamurl
        end

        def deserialize(params)
          @FailedMessage = params['FailedMessage']
          @Method = params['Method']
          @Name = params['Name']
          @Path = params['Path']
          @Status = params['Status']
          @UpstreamUrl = params['UpstreamUrl']
        end
      end

      # MCP Tools导入任务的进度
      class CNAPIGwMCPToolImportTaskResult < TencentCloud::Common::AbstractModel
        # @param FailedCount: <p>导入失败的数量</p>
        # @type FailedCount: Integer
        # @param ProcessedCount: <p>已处理导入Tool的总数</p>
        # @type ProcessedCount: Integer
        # @param SuccessCount: <p>成功导入的Tool数量</p>
        # @type SuccessCount: Integer
        # @param TaskEndTime: <p>任务结束时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskEndTime: String
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TaskStartTime: <p>任务开始时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStartTime: String
        # @param TaskStatus: <p>任务状态</p><p>枚举值：</p><ul><li>Running： 运行中</li><li>End： 结束</li></ul>
        # @type TaskStatus: String
        # @param ToolsImportResult: <p>导入结果详情</p>
        # @type ToolsImportResult: Array
        # @param TotalCount: <p>待导入Tools的总数</p>
        # @type TotalCount: Integer

        attr_accessor :FailedCount, :ProcessedCount, :SuccessCount, :TaskEndTime, :TaskId, :TaskStartTime, :TaskStatus, :ToolsImportResult, :TotalCount

        def initialize(failedcount=nil, processedcount=nil, successcount=nil, taskendtime=nil, taskid=nil, taskstarttime=nil, taskstatus=nil, toolsimportresult=nil, totalcount=nil)
          @FailedCount = failedcount
          @ProcessedCount = processedcount
          @SuccessCount = successcount
          @TaskEndTime = taskendtime
          @TaskId = taskid
          @TaskStartTime = taskstarttime
          @TaskStatus = taskstatus
          @ToolsImportResult = toolsimportresult
          @TotalCount = totalcount
        end

        def deserialize(params)
          @FailedCount = params['FailedCount']
          @ProcessedCount = params['ProcessedCount']
          @SuccessCount = params['SuccessCount']
          @TaskEndTime = params['TaskEndTime']
          @TaskId = params['TaskId']
          @TaskStartTime = params['TaskStartTime']
          @TaskStatus = params['TaskStatus']
          unless params['ToolsImportResult'].nil?
            @ToolsImportResult = []
            params['ToolsImportResult'].each do |i|
              cnapigwmcptoolimportresult_tmp = CNAPIGwMCPToolImportResult.new
              cnapigwmcptoolimportresult_tmp.deserialize(i)
              @ToolsImportResult << cnapigwmcptoolimportresult_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # MCP Tool 列表
      class CNAPIGwMCPToolList < TencentCloud::Common::AbstractModel
        # @param DataList: <p>MCPTool 列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              cnapigwmcptool_tmp = CNAPIGwMCPTool.new
              cnapigwmcptool_tmp.deserialize(i)
              @DataList << cnapigwmcptool_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # MCP tool 参数
      class CNAPIGwMCPToolParam < TencentCloud::Common::AbstractModel
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param Type: <p>参数类型</p><p>枚举值：</p><ul><li>string： 字符串</li><li>number： 数字</li><li>boolean： 布尔</li><li>array： 数组</li><li>object： 对象</li></ul>
        # @type Type: String
        # @param Required: <p>必填</p>
        # @type Required: Boolean
        # @param Position: <p>位置</p><p>枚举值：</p><ul><li>query： query</li><li>path： query</li><li>header： header</li><li>body： body</li></ul>
        # @type Position: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Default: <p>默认值</p>
        # @type Default: String
        # @param Items: <p>数组子项</p>
        # @type Items: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwMCPToolParam`
        # @param Properties: <p>对象属性</p>
        # @type Properties: Array
        # @param BackendName: <p>转发到后端的名称</p><p>不填则使用原始名称</p>
        # @type BackendName: String

        attr_accessor :Name, :Type, :Required, :Position, :Description, :Default, :Items, :Properties, :BackendName

        def initialize(name=nil, type=nil, required=nil, position=nil, description=nil, default=nil, items=nil, properties=nil, backendname=nil)
          @Name = name
          @Type = type
          @Required = required
          @Position = position
          @Description = description
          @Default = default
          @Items = items
          @Properties = properties
          @BackendName = backendname
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Required = params['Required']
          @Position = params['Position']
          @Description = params['Description']
          @Default = params['Default']
          unless params['Items'].nil?
            @Items = CNAPIGwMCPToolParam.new
            @Items.deserialize(params['Items'])
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              cnapigwmcptoolparam_tmp = CNAPIGwMCPToolParam.new
              cnapigwmcptoolparam_tmp.deserialize(i)
              @Properties << cnapigwmcptoolparam_tmp
            end
          end
          @BackendName = params['BackendName']
        end
      end

      # 通过OpenAPI文件导入MCP tools的预览内容
      class CNAPIGwMCPToolPreview < TencentCloud::Common::AbstractModel
        # @param ContentType: <p>MCP Tool入参的ContentType</p><p>枚举值：</p><ul><li>application/json： json格式</li><li>application/x-www-form-urlencoded： 表单格式</li></ul>
        # @type ContentType: String
        # @param Description: <p>MCP Tool的描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param InputParams: <p>MCP Tool的参数</p>
        # @type InputParams: Array
        # @param Method: <p>MCP Tool的请求方法</p>
        # @type Method: String
        # @param Name: <p>MCP Tool名字</p>
        # @type Name: String
        # @param Path: <p>MCP Tool的请求路径</p>
        # @type Path: String
        # @param Status: <p>MCP Tool的状态</p><p>枚举值：</p><ul><li>Valid： 可导入</li><li>Invalid： 不可导入</li></ul>
        # @type Status: String
        # @param StatusMessage: <p>不可导入的原因</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusMessage: String
        # @param UpstreamUrl: <p>虚拟MCP Server的tools的完整url路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpstreamUrl: String

        attr_accessor :ContentType, :Description, :InputParams, :Method, :Name, :Path, :Status, :StatusMessage, :UpstreamUrl

        def initialize(contenttype=nil, description=nil, inputparams=nil, method=nil, name=nil, path=nil, status=nil, statusmessage=nil, upstreamurl=nil)
          @ContentType = contenttype
          @Description = description
          @InputParams = inputparams
          @Method = method
          @Name = name
          @Path = path
          @Status = status
          @StatusMessage = statusmessage
          @UpstreamUrl = upstreamurl
        end

        def deserialize(params)
          @ContentType = params['ContentType']
          @Description = params['Description']
          unless params['InputParams'].nil?
            @InputParams = []
            params['InputParams'].each do |i|
              cnapigwmcptoolparam_tmp = CNAPIGwMCPToolParam.new
              cnapigwmcptoolparam_tmp.deserialize(i)
              @InputParams << cnapigwmcptoolparam_tmp
            end
          end
          @Method = params['Method']
          @Name = params['Name']
          @Path = params['Path']
          @Status = params['Status']
          @StatusMessage = params['StatusMessage']
          @UpstreamUrl = params['UpstreamUrl']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolsFromFile接口的出参
      class CNAPIGwParseMCPToolsResult < TencentCloud::Common::AbstractModel
        # @param DataList: <p>MCP Tools列表</p>
        # @type DataList: Array
        # @param TotalCount: <p>MCP tools的数量</p>
        # @type TotalCount: Integer

        attr_accessor :DataList, :TotalCount

        def initialize(datalist=nil, totalcount=nil)
          @DataList = datalist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              cnapigwmcptoolpreview_tmp = CNAPIGwMCPToolPreview.new
              cnapigwmcptoolpreview_tmp.deserialize(i)
              @DataList << cnapigwmcptoolpreview_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 密钥信息
      class CNAPIGwSecretKey < TencentCloud::Common::AbstractModel
        # @param BindCount: <p>绑定数</p>
        # @type BindCount: Integer
        # @param CanBind: <p>是否可以绑定</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CanBind: Boolean
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param GenerateType: <p>密钥生成方式。</p><p>枚举值：</p><ul><li>System： 系统自动生成</li><li>Custom： 用户自定义</li><li>KMS： 使用 KMS 密钥</li></ul>
        # @type GenerateType: String
        # @param JWTCredentialConfig: <p>JWT凭证配置</p>
        # @type JWTCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWJWTCredentialConfig`
        # @param KmsKeyName: <p>KMS凭证名字</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKeyName: String
        # @param KmsKeyVersion: <p>KMS凭证版本</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KmsKeyVersion: String
        # @param ModifyTime: <p>修改时间</p>
        # @type ModifyTime: String
        # @param Name: <p>密钥名字</p>
        # @type Name: String
        # @param OAuthCredentialConfig: <p>OAuth2凭证配置</p>
        # @type OAuthCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOAuthCredentialConfig`
        # @param OIDCCredentialConfig: <p>OIDC凭证配置</p>
        # @type OIDCCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOIDCCredentialConfig`
        # @param Provider: <p>Agent 密钥类型</p>
        # @type Provider: String
        # @param ResourceType: <p>密钥归属资源类型。</p><p>枚举值：</p><ul><li>Consumer： 消费者</li><li>ModelService： 模型服务</li></ul>
        # @type ResourceType: String
        # @param SecretKeyId: <p>密钥id</p>
        # @type SecretKeyId: String
        # @param SecretType: <p>密钥协议类型。</p>
        # @type SecretType: String
        # @param SecretValue: <p>密钥明文</p>
        # @type SecretValue: String
        # @param Status: <p>状态。</p><p>枚举值：</p><ul><li>Enable： 启用</li><li>Disable： 禁用</li></ul>
        # @type Status: String
        # @param SyncStatus: <p>同步状态</p><p>枚举值：</p><ul><li>Fail： 失败</li><li>Success： 成功</li></ul>
        # @type SyncStatus: String
        # @param SourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Public： 公共</li><li>Private： 私有</li><li>SourceDeleted： 资源删除</li></ul>
        # @type SourceType: String
        # @param SyncedVersion: <p>同步版本</p>
        # @type SyncedVersion: String
        # @param AKSKCredentialConfig: <p>AK/SK凭证配置</p>
        # @type AKSKCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWAKSKCredentialConfig`
        # @param CAMCredentialConfig: <p>CAM凭证配置</p>
        # @type CAMCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCAMCredentialConfig`
        # @param BearerTokenCredentialConfig: <p>Bearer Token凭证配置</p>
        # @type BearerTokenCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWBearerTokenCredentialConfig`
        # @param BasicCredentialConfig: <p>Basic Auth凭证配置</p>
        # @type BasicCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWBasicCredentialConfig`
        # @param CustomHeaderCredentialConfig: <p>自定义Header凭证配置</p>
        # @type CustomHeaderCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCustomHeaderCredentialConfig`
        # @param QueryParamCredentialConfig: <p>自定义Query参数凭证配置</p>
        # @type QueryParamCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWQueryParamCredentialConfig`
        # @param BoundModelSecretKeys: <p>该消费者密钥绑定的模型密钥列表</p>
        # @type BoundModelSecretKeys: Array
        # @param BoundConsumerSecretKeys: <p>绑定了该模型密钥的消费者密钥列表</p>
        # @type BoundConsumerSecretKeys: Array
        # @param CredentialGenerateType: <p>可选返回字段，仅 IncludeCreationInfo=true 且 ResourceType=Consumer 时存在。凭证内容生成方式：System 自动生成、Custom 自定义、KMS。旧 GenerateType=AutoWithConsumer 映射为 System；其他值保持原 GenerateType，未知值由前端显示“未知”。不改写原 GenerateType。</p>
        # @type CredentialGenerateType: String
        # @param CreationSource: <p>可选返回字段，仅 IncludeCreationInfo=true 且 ResourceType=Consumer 时存在。创建来源：Manual 手动新建、AutoWithConsumer 随消费者自动新建、Batch 批量新建。按持久化 BatchId 和原 GenerateType 判定，不按名称前缀猜测。</p>
        # @type CreationSource: String
        # @param BatchId: <p>可选返回字段，仅 IncludeCreationInfo=true 且 ResourceType=Consumer 时存在。批量创建填原批次 ID，非批量为空字符串。来源关联随密钥保留，不因批次结果过期而消失；此字段不表示批次结果或明文仍可读取。</p>
        # @type BatchId: String
        # @param ExpireTime: <p>最后一个有效整数秒，UTC RFC3339；其后一秒起到期。永久或不适用时为空字符串。</p>
        # @type ExpireTime: String
        # @param ExpireDate: <p>到期日，按 ExpireTimeZone 返回 YYYY-MM-DD；永久或不适用时为空字符串。</p>
        # @type ExpireDate: String
        # @param ExpireTimeZone: <p>到期时间的 IANA 时区，如 Asia/Shanghai；永久或不适用时为空字符串。</p>
        # @type ExpireTimeZone: String
        # @param ReminderDays: <p>到期前提醒天数，降序排列；无提醒、永久或不适用时为空数组。</p>
        # @type ReminderDays: Array
        # @param ExpireVersion: <p>有效期乐观锁版本，修改时作为 ExpectedExpireVersion 传回；不适用时为 0。</p>
        # @type ExpireVersion: Integer
        # @param ExpirationStatus: <p>有效期状态：NotApplicable、Permanent、Valid、ExpiringSoon、Expired；ExpiringSoon 表示剩余有效期不超过 7 天。</p>
        # @type ExpirationStatus: String
        # @param ExpirationSyncStatus: <p>有效期配置同步状态：NotApplicable、Pending、CPApplied、Failed。CPApplied 表示控制面应用完成，不代表全部数据面已确认。</p>
        # @type ExpirationSyncStatus: String
        # @param DisableReason: <p>禁用原因：空字符串、Manual、Expired、Unknown。</p>
        # @type DisableReason: String
        # @param RecoveryTime: <p>恢复启用时间，UTC RFC3339；无记录或不适用时为空字符串。</p>
        # @type RecoveryTime: String
        # @param CanRevealSecretValue: <p>是否允许通过专用查看接口读取 API Key 明文；综合密钥状态、到期状态与当前调用方权限判断。</p>
        # @type CanRevealSecretValue: Boolean

        attr_accessor :BindCount, :CanBind, :CreateTime, :Description, :GenerateType, :JWTCredentialConfig, :KmsKeyName, :KmsKeyVersion, :ModifyTime, :Name, :OAuthCredentialConfig, :OIDCCredentialConfig, :Provider, :ResourceType, :SecretKeyId, :SecretType, :SecretValue, :Status, :SyncStatus, :SourceType, :SyncedVersion, :AKSKCredentialConfig, :CAMCredentialConfig, :BearerTokenCredentialConfig, :BasicCredentialConfig, :CustomHeaderCredentialConfig, :QueryParamCredentialConfig, :BoundModelSecretKeys, :BoundConsumerSecretKeys, :CredentialGenerateType, :CreationSource, :BatchId, :ExpireTime, :ExpireDate, :ExpireTimeZone, :ReminderDays, :ExpireVersion, :ExpirationStatus, :ExpirationSyncStatus, :DisableReason, :RecoveryTime, :CanRevealSecretValue

        def initialize(bindcount=nil, canbind=nil, createtime=nil, description=nil, generatetype=nil, jwtcredentialconfig=nil, kmskeyname=nil, kmskeyversion=nil, modifytime=nil, name=nil, oauthcredentialconfig=nil, oidccredentialconfig=nil, provider=nil, resourcetype=nil, secretkeyid=nil, secrettype=nil, secretvalue=nil, status=nil, syncstatus=nil, sourcetype=nil, syncedversion=nil, akskcredentialconfig=nil, camcredentialconfig=nil, bearertokencredentialconfig=nil, basiccredentialconfig=nil, customheadercredentialconfig=nil, queryparamcredentialconfig=nil, boundmodelsecretkeys=nil, boundconsumersecretkeys=nil, credentialgeneratetype=nil, creationsource=nil, batchid=nil, expiretime=nil, expiredate=nil, expiretimezone=nil, reminderdays=nil, expireversion=nil, expirationstatus=nil, expirationsyncstatus=nil, disablereason=nil, recoverytime=nil, canrevealsecretvalue=nil)
          @BindCount = bindcount
          @CanBind = canbind
          @CreateTime = createtime
          @Description = description
          @GenerateType = generatetype
          @JWTCredentialConfig = jwtcredentialconfig
          @KmsKeyName = kmskeyname
          @KmsKeyVersion = kmskeyversion
          @ModifyTime = modifytime
          @Name = name
          @OAuthCredentialConfig = oauthcredentialconfig
          @OIDCCredentialConfig = oidccredentialconfig
          @Provider = provider
          @ResourceType = resourcetype
          @SecretKeyId = secretkeyid
          @SecretType = secrettype
          @SecretValue = secretvalue
          @Status = status
          @SyncStatus = syncstatus
          @SourceType = sourcetype
          @SyncedVersion = syncedversion
          @AKSKCredentialConfig = akskcredentialconfig
          @CAMCredentialConfig = camcredentialconfig
          @BearerTokenCredentialConfig = bearertokencredentialconfig
          @BasicCredentialConfig = basiccredentialconfig
          @CustomHeaderCredentialConfig = customheadercredentialconfig
          @QueryParamCredentialConfig = queryparamcredentialconfig
          @BoundModelSecretKeys = boundmodelsecretkeys
          @BoundConsumerSecretKeys = boundconsumersecretkeys
          @CredentialGenerateType = credentialgeneratetype
          @CreationSource = creationsource
          @BatchId = batchid
          @ExpireTime = expiretime
          @ExpireDate = expiredate
          @ExpireTimeZone = expiretimezone
          @ReminderDays = reminderdays
          @ExpireVersion = expireversion
          @ExpirationStatus = expirationstatus
          @ExpirationSyncStatus = expirationsyncstatus
          @DisableReason = disablereason
          @RecoveryTime = recoverytime
          @CanRevealSecretValue = canrevealsecretvalue
        end

        def deserialize(params)
          @BindCount = params['BindCount']
          @CanBind = params['CanBind']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @GenerateType = params['GenerateType']
          unless params['JWTCredentialConfig'].nil?
            @JWTCredentialConfig = AIGWJWTCredentialConfig.new
            @JWTCredentialConfig.deserialize(params['JWTCredentialConfig'])
          end
          @KmsKeyName = params['KmsKeyName']
          @KmsKeyVersion = params['KmsKeyVersion']
          @ModifyTime = params['ModifyTime']
          @Name = params['Name']
          unless params['OAuthCredentialConfig'].nil?
            @OAuthCredentialConfig = AIGWOAuthCredentialConfig.new
            @OAuthCredentialConfig.deserialize(params['OAuthCredentialConfig'])
          end
          unless params['OIDCCredentialConfig'].nil?
            @OIDCCredentialConfig = AIGWOIDCCredentialConfig.new
            @OIDCCredentialConfig.deserialize(params['OIDCCredentialConfig'])
          end
          @Provider = params['Provider']
          @ResourceType = params['ResourceType']
          @SecretKeyId = params['SecretKeyId']
          @SecretType = params['SecretType']
          @SecretValue = params['SecretValue']
          @Status = params['Status']
          @SyncStatus = params['SyncStatus']
          @SourceType = params['SourceType']
          @SyncedVersion = params['SyncedVersion']
          unless params['AKSKCredentialConfig'].nil?
            @AKSKCredentialConfig = AIGWAKSKCredentialConfig.new
            @AKSKCredentialConfig.deserialize(params['AKSKCredentialConfig'])
          end
          unless params['CAMCredentialConfig'].nil?
            @CAMCredentialConfig = AIGWCAMCredentialConfig.new
            @CAMCredentialConfig.deserialize(params['CAMCredentialConfig'])
          end
          unless params['BearerTokenCredentialConfig'].nil?
            @BearerTokenCredentialConfig = AIGWBearerTokenCredentialConfig.new
            @BearerTokenCredentialConfig.deserialize(params['BearerTokenCredentialConfig'])
          end
          unless params['BasicCredentialConfig'].nil?
            @BasicCredentialConfig = AIGWBasicCredentialConfig.new
            @BasicCredentialConfig.deserialize(params['BasicCredentialConfig'])
          end
          unless params['CustomHeaderCredentialConfig'].nil?
            @CustomHeaderCredentialConfig = AIGWCustomHeaderCredentialConfig.new
            @CustomHeaderCredentialConfig.deserialize(params['CustomHeaderCredentialConfig'])
          end
          unless params['QueryParamCredentialConfig'].nil?
            @QueryParamCredentialConfig = AIGWQueryParamCredentialConfig.new
            @QueryParamCredentialConfig.deserialize(params['QueryParamCredentialConfig'])
          end
          unless params['BoundModelSecretKeys'].nil?
            @BoundModelSecretKeys = []
            params['BoundModelSecretKeys'].each do |i|
              aigwsimplesecretkey_tmp = AIGWSimpleSecretKey.new
              aigwsimplesecretkey_tmp.deserialize(i)
              @BoundModelSecretKeys << aigwsimplesecretkey_tmp
            end
          end
          unless params['BoundConsumerSecretKeys'].nil?
            @BoundConsumerSecretKeys = []
            params['BoundConsumerSecretKeys'].each do |i|
              aigwsimplesecretkey_tmp = AIGWSimpleSecretKey.new
              aigwsimplesecretkey_tmp.deserialize(i)
              @BoundConsumerSecretKeys << aigwsimplesecretkey_tmp
            end
          end
          @CredentialGenerateType = params['CredentialGenerateType']
          @CreationSource = params['CreationSource']
          @BatchId = params['BatchId']
          @ExpireTime = params['ExpireTime']
          @ExpireDate = params['ExpireDate']
          @ExpireTimeZone = params['ExpireTimeZone']
          @ReminderDays = params['ReminderDays']
          @ExpireVersion = params['ExpireVersion']
          @ExpirationStatus = params['ExpirationStatus']
          @ExpirationSyncStatus = params['ExpirationSyncStatus']
          @DisableReason = params['DisableReason']
          @RecoveryTime = params['RecoveryTime']
          @CanRevealSecretValue = params['CanRevealSecretValue']
        end
      end

      # 密钥列表
      class CNAPIGwSecretKeyList < TencentCloud::Common::AbstractModel
        # @param SecretKeys: <p>密钥列表</p>
        # @type SecretKeys: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param ExpiringSoonCount: <p>当前可见且启用的、7 天内到期的消费者私有 API Key 数量；按基础筛选统计，不受分页及 ExpirationStatus 筛选影响。不适用时为 0。</p>
        # @type ExpiringSoonCount: Integer

        attr_accessor :SecretKeys, :TotalCount, :ExpiringSoonCount

        def initialize(secretkeys=nil, totalcount=nil, expiringsooncount=nil)
          @SecretKeys = secretkeys
          @TotalCount = totalcount
          @ExpiringSoonCount = expiringsooncount
        end

        def deserialize(params)
          unless params['SecretKeys'].nil?
            @SecretKeys = []
            params['SecretKeys'].each do |i|
              cnapigwsecretkey_tmp = CNAPIGwSecretKey.new
              cnapigwsecretkey_tmp.deserialize(i)
              @SecretKeys << cnapigwsecretkey_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @ExpiringSoonCount = params['ExpiringSoonCount']
        end
      end

      # 证书信息
      class CertificateInfo < TencentCloud::Common::AbstractModel
        # @param Id: 唯一id
        # @type Id: String

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # CheckCloudNativeAPIGatewayAIQuotaConflict请求参数结构体
      class CheckCloudNativeAPIGatewayAIQuotaConflictRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Consumer： 消费者</li><li>ConsumerGroup： 消费者组 / 组织节点</li><li>ModelService： 模型服务</li></ul>
        # @type ResourceType: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： 总token</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期</p><p>枚举值：</p><ul><li>Day： 天</li><li>Week： 周</li><li>Month： 月</li><li>Year： 年</li></ul>
        # @type PeriodUnit: String
        # @param ResourceId: <p>资源 ID。Consumer 传消费者 ID；ResourceType=ConsumerGroup 时填写组织节点 UUID。</p>
        # @type ResourceId: String
        # @param SubResourceType: <p>配额子资源类型</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li><li>MCPServer： MCP服务</li><li>MCPTool： MCP工具</li></ul><p>默认值：ModelService</p>
        # @type SubResourceType: String
        # @param UserScope: <p>仅 ResourceType=User 时必填。Each 为每个用户配置独立额度，Specified 为一个指定用户配置独立额度。相同子资源类型、配额类型和周期下，启用的指定用户规则优先。</p>
        # @type UserScope: String
        # @param UserId: <p>UserScope=Specified 时必填一个用户 ID。UserScope=Each 时省略或传空串。去除首尾 ASCII 空白后长度为 1～128 字节，区分大小写，仅支持英文字母、数字和字符 _、-、.、@。</p>
        # @type UserId: String

        attr_accessor :GatewayId, :ResourceType, :QuotaType, :PeriodUnit, :ResourceId, :SubResourceType, :UserScope, :UserId

        def initialize(gatewayid=nil, resourcetype=nil, quotatype=nil, periodunit=nil, resourceid=nil, subresourcetype=nil, userscope=nil, userid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @ResourceId = resourceid
          @SubResourceType = subresourcetype
          @UserScope = userscope
          @UserId = userid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @ResourceId = params['ResourceId']
          @SubResourceType = params['SubResourceType']
          @UserScope = params['UserScope']
          @UserId = params['UserId']
        end
      end

      # CheckCloudNativeAPIGatewayAIQuotaConflict返回参数结构体
      class CheckCloudNativeAPIGatewayAIQuotaConflictResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否冲突</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # CheckCloudNativeAPIGatewayMCPRouteMatch请求参数结构体
      class CheckCloudNativeAPIGatewayMCPRouteMatchRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param ExcludeRouteId: <p>Modify时用于排除自身的Route ID</p>
        # @type ExcludeRouteId: String
        # @param HeaderMatch: <p>Head匹配规则</p>
        # @type HeaderMatch: Array
        # @param Methods: <p>http method</p>
        # @type Methods: Array
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param PathMatchType: <p>path的匹配方式</p><p>枚举值：</p><ul><li>Exact： 精确</li><li>Prefix： 前缀</li><li>Regex： 正则</li></ul>
        # @type PathMatchType: String

        attr_accessor :GatewayId, :ServerId, :ExcludeRouteId, :HeaderMatch, :Methods, :Path, :PathMatchType

        def initialize(gatewayid=nil, serverid=nil, excluderouteid=nil, headermatch=nil, methods=nil, path=nil, pathmatchtype=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ExcludeRouteId = excluderouteid
          @HeaderMatch = headermatch
          @Methods = methods
          @Path = path
          @PathMatchType = pathmatchtype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ExcludeRouteId = params['ExcludeRouteId']
          unless params['HeaderMatch'].nil?
            @HeaderMatch = []
            params['HeaderMatch'].each do |i|
              aigwheaderrule_tmp = AIGWHeaderRule.new
              aigwheaderrule_tmp.deserialize(i)
              @HeaderMatch << aigwheaderrule_tmp
            end
          end
          @Methods = params['Methods']
          @Path = params['Path']
          @PathMatchType = params['PathMatchType']
        end
      end

      # CheckCloudNativeAPIGatewayMCPRouteMatch返回参数结构体
      class CheckCloudNativeAPIGatewayMCPRouteMatchResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否冲突</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPRouteCheckResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPRouteCheckResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CheckCloudNativeAPIGatewayMCPToolVersionExist请求参数结构体
      class CheckCloudNativeAPIGatewayMCPToolVersionExistRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param ToolVersion: <p>mcp tool版本id</p>
        # @type ToolVersion: String

        attr_accessor :GatewayId, :ServerId, :ToolId, :ToolVersion

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, toolversion=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @ToolVersion = toolversion
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @ToolVersion = params['ToolVersion']
        end
      end

      # CheckCloudNativeAPIGatewayMCPToolVersionExist返回参数结构体
      class CheckCloudNativeAPIGatewayMCPToolVersionExistResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>版本是否存在</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # LLM 模型 API
      class CloudNativeAPIGatewayLLMModelAPI < TencentCloud::Common::AbstractModel
        # @param Id: <p>模型 API ID。</p>
        # @type Id: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>修改时间</p>
        # @type ModifyTime: String
        # @param Name: <p>AI 网关 LLM 模型 API 的唯一标识名称，格式规则：2-50 字符，支持英文、数字、下划线。</p>
        # @type Name: String
        # @param SceneType: <p>选择业务场景,xa0 选项：Chat（聊天）。</p>
        # @type SceneType: String
        # @param RequestProtocol: <p>业务场景对应的请求协议，选项：OpenAI（目前只支持 OpenAI）。</p>
        # @type RequestProtocol: String
        # @param RouteList: <p>路由列表</p>
        # @type RouteList: Array
        # @param BasePath: <p>为API设置统一的前缀，格式：以/开头，支持字母、数字、短横线。</p>
        # @type BasePath: String
        # @param StripPath: <p>路径简化，<br>启用时：客户端请求路径 → 移除Base Path → 后端接收简洁路径<br>禁用时：客户端请求路径 → 完整传递给后端。</p>
        # @type StripPath: Boolean
        # @param Description: <p>模型 API 的相关描述。</p>
        # @type Description: String
        # @param ModelServiceId: <p>模型服务Id</p>
        # @type ModelServiceId: String
        # @param ModelServiceName: <p>模型服务名称</p>
        # @type ModelServiceName: String
        # @param ModelServiceRoute: <p>模型服务路由策略（是指如何路由到模型服务）</p>
        # @type ModelServiceRoute: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>HTTP 请求头匹配规则，用于按请求头路由到不同模型服务。</p>
        # @type MatchHeaders: Array
        # @param EnableCrossServiceFallback: <p>是否开启跨服务fallback</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务fallback配置详情</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCrossServiceFallbackConfig`
        # @param DescribeCloudNativeAPIGatewayLLMModelAPI: <p>是否展示模型API</p>
        # @type DescribeCloudNativeAPIGatewayLLMModelAPI: Boolean
        # @param TagFilter: <p>标签</p>
        # @type TagFilter: :class:`Tencentcloud::Cngw.v20230418.models.AIGWTagFilter`
        # @param LogConfig: <p>日志显示相关开关</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param LogDesensitizeConfig: <p>日志脱敏规则</p>
        # @type LogDesensitizeConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogDesensitizeConfig`
        # @param ForwardDesensitizeConfig: <p>转发脱敏规则</p>
        # @type ForwardDesensitizeConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWForwardDesensitizeConfig`
        # @param MaxDocumentsConfig: <p>rerank documents 上限</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: <p>敏感词路由配置</p>
        # @type SensitiveWordRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSensitiveWordRoute`
        # @param ConsumerGroupModelScopes: <p>消费者组模型范围</p>
        # @type ConsumerGroupModelScopes: Array
        # @param ConsumerInheritModelScope: <p>消费者继承的模型范围</p>
        # @type ConsumerInheritModelScope: :class:`Tencentcloud::Cngw.v20230418.models.AIGWConsumerModelScope`
        # @param ConsumerDirectModelScopes: <p>消费者模型范围</p>
        # @type ConsumerDirectModelScopes: Array
        # @param SecretKeyModelScopes: <p>消费者密钥模型范围</p>
        # @type SecretKeyModelScopes: Array
        # @param PriorityScheduleConfig: <p>请求优先级配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWPriorityScheduleConfig`
        # @param PlaygroundAvailable: <p>模型API是否支持Playground调试</p>
        # @type PlaygroundAvailable: Boolean
        # @param ModelNameRoute: <p>模型 API 当前配置的入口模型名路由规则，根据请求体顶层 model 字段匹配 ModelNames 中的名称或别名；未配置时不启用该入口路由规则。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelNameRoute`
        # @param StandardModelName: <p>单模型 API 当前配置的顶层标准模型名称，仅适用于其关联的 TIONE 模型服务；为空表示未配置。多模型场景的标准模型名称在各路由或降级条目中返回。</p>
        # @type StandardModelName: String

        attr_accessor :Id, :CreateTime, :ModifyTime, :Name, :SceneType, :RequestProtocol, :RouteList, :BasePath, :StripPath, :Description, :ModelServiceId, :ModelServiceName, :ModelServiceRoute, :MatchHeaders, :EnableCrossServiceFallback, :CrossServiceFallbackConfig, :DescribeCloudNativeAPIGatewayLLMModelAPI, :TagFilter, :LogConfig, :LogDesensitizeConfig, :ForwardDesensitizeConfig, :MaxDocumentsConfig, :SensitiveWordRoute, :ConsumerGroupModelScopes, :ConsumerInheritModelScope, :ConsumerDirectModelScopes, :SecretKeyModelScopes, :PriorityScheduleConfig, :PlaygroundAvailable, :ModelNameRoute, :StandardModelName

        def initialize(id=nil, createtime=nil, modifytime=nil, name=nil, scenetype=nil, requestprotocol=nil, routelist=nil, basepath=nil, strippath=nil, description=nil, modelserviceid=nil, modelservicename=nil, modelserviceroute=nil, matchheaders=nil, enablecrossservicefallback=nil, crossservicefallbackconfig=nil, describecloudnativeapigatewayllmmodelapi=nil, tagfilter=nil, logconfig=nil, logdesensitizeconfig=nil, forwarddesensitizeconfig=nil, maxdocumentsconfig=nil, sensitivewordroute=nil, consumergroupmodelscopes=nil, consumerinheritmodelscope=nil, consumerdirectmodelscopes=nil, secretkeymodelscopes=nil, priorityscheduleconfig=nil, playgroundavailable=nil, modelnameroute=nil, standardmodelname=nil)
          @Id = id
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Name = name
          @SceneType = scenetype
          @RequestProtocol = requestprotocol
          @RouteList = routelist
          @BasePath = basepath
          @StripPath = strippath
          @Description = description
          @ModelServiceId = modelserviceid
          @ModelServiceName = modelservicename
          @ModelServiceRoute = modelserviceroute
          @MatchHeaders = matchheaders
          @EnableCrossServiceFallback = enablecrossservicefallback
          @CrossServiceFallbackConfig = crossservicefallbackconfig
          @DescribeCloudNativeAPIGatewayLLMModelAPI = describecloudnativeapigatewayllmmodelapi
          @TagFilter = tagfilter
          @LogConfig = logconfig
          @LogDesensitizeConfig = logdesensitizeconfig
          @ForwardDesensitizeConfig = forwarddesensitizeconfig
          @MaxDocumentsConfig = maxdocumentsconfig
          @SensitiveWordRoute = sensitivewordroute
          @ConsumerGroupModelScopes = consumergroupmodelscopes
          @ConsumerInheritModelScope = consumerinheritmodelscope
          @ConsumerDirectModelScopes = consumerdirectmodelscopes
          @SecretKeyModelScopes = secretkeymodelscopes
          @PriorityScheduleConfig = priorityscheduleconfig
          @PlaygroundAvailable = playgroundavailable
          @ModelNameRoute = modelnameroute
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @Id = params['Id']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Name = params['Name']
          @SceneType = params['SceneType']
          @RequestProtocol = params['RequestProtocol']
          unless params['RouteList'].nil?
            @RouteList = []
            params['RouteList'].each do |i|
              defaultkongroute_tmp = DefaultKongRoute.new
              defaultkongroute_tmp.deserialize(i)
              @RouteList << defaultkongroute_tmp
            end
          end
          @BasePath = params['BasePath']
          @StripPath = params['StripPath']
          @Description = params['Description']
          @ModelServiceId = params['ModelServiceId']
          @ModelServiceName = params['ModelServiceName']
          unless params['ModelServiceRoute'].nil?
            @ModelServiceRoute = CloudNativeAPIGatewayLLMModelServiceRoute.new
            @ModelServiceRoute.deserialize(params['ModelServiceRoute'])
          end
          unless params['MatchHeaders'].nil?
            @MatchHeaders = []
            params['MatchHeaders'].each do |i|
              aigwkvmatch_tmp = AIGWKVMatch.new
              aigwkvmatch_tmp.deserialize(i)
              @MatchHeaders << aigwkvmatch_tmp
            end
          end
          @EnableCrossServiceFallback = params['EnableCrossServiceFallback']
          unless params['CrossServiceFallbackConfig'].nil?
            @CrossServiceFallbackConfig = AIGWCrossServiceFallbackConfig.new
            @CrossServiceFallbackConfig.deserialize(params['CrossServiceFallbackConfig'])
          end
          @DescribeCloudNativeAPIGatewayLLMModelAPI = params['DescribeCloudNativeAPIGatewayLLMModelAPI']
          unless params['TagFilter'].nil?
            @TagFilter = AIGWTagFilter.new
            @TagFilter.deserialize(params['TagFilter'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['LogDesensitizeConfig'].nil?
            @LogDesensitizeConfig = AIGWLogDesensitizeConfig.new
            @LogDesensitizeConfig.deserialize(params['LogDesensitizeConfig'])
          end
          unless params['ForwardDesensitizeConfig'].nil?
            @ForwardDesensitizeConfig = AIGWForwardDesensitizeConfig.new
            @ForwardDesensitizeConfig.deserialize(params['ForwardDesensitizeConfig'])
          end
          unless params['MaxDocumentsConfig'].nil?
            @MaxDocumentsConfig = AIGWRerankMaxDocumentsConfig.new
            @MaxDocumentsConfig.deserialize(params['MaxDocumentsConfig'])
          end
          unless params['SensitiveWordRoute'].nil?
            @SensitiveWordRoute = AIGWSensitiveWordRoute.new
            @SensitiveWordRoute.deserialize(params['SensitiveWordRoute'])
          end
          unless params['ConsumerGroupModelScopes'].nil?
            @ConsumerGroupModelScopes = []
            params['ConsumerGroupModelScopes'].each do |i|
              aigwauthmodelscopeitem_tmp = AIGWAuthModelScopeItem.new
              aigwauthmodelscopeitem_tmp.deserialize(i)
              @ConsumerGroupModelScopes << aigwauthmodelscopeitem_tmp
            end
          end
          unless params['ConsumerInheritModelScope'].nil?
            @ConsumerInheritModelScope = AIGWConsumerModelScope.new
            @ConsumerInheritModelScope.deserialize(params['ConsumerInheritModelScope'])
          end
          unless params['ConsumerDirectModelScopes'].nil?
            @ConsumerDirectModelScopes = []
            params['ConsumerDirectModelScopes'].each do |i|
              aigwauthmodelscopeitem_tmp = AIGWAuthModelScopeItem.new
              aigwauthmodelscopeitem_tmp.deserialize(i)
              @ConsumerDirectModelScopes << aigwauthmodelscopeitem_tmp
            end
          end
          unless params['SecretKeyModelScopes'].nil?
            @SecretKeyModelScopes = []
            params['SecretKeyModelScopes'].each do |i|
              aigwauthmodelscopeitem_tmp = AIGWAuthModelScopeItem.new
              aigwauthmodelscopeitem_tmp.deserialize(i)
              @SecretKeyModelScopes << aigwauthmodelscopeitem_tmp
            end
          end
          unless params['PriorityScheduleConfig'].nil?
            @PriorityScheduleConfig = AIGWPriorityScheduleConfig.new
            @PriorityScheduleConfig.deserialize(params['PriorityScheduleConfig'])
          end
          @PlaygroundAvailable = params['PlaygroundAvailable']
          unless params['ModelNameRoute'].nil?
            @ModelNameRoute = AIGWModelNameRoute.new
            @ModelNameRoute.deserialize(params['ModelNameRoute'])
          end
          @StandardModelName = params['StandardModelName']
        end
      end

      # LLM-单模型内降级规则
      class CloudNativeAPIGatewayLLMModelFallbackRule < TencentCloud::Common::AbstractModel
        # @param FallbackModels: 备选模型，主模型不可用时将依次按顺序尝试。
        # @type FallbackModels: Array

        attr_accessor :FallbackModels

        def initialize(fallbackmodels=nil)
          @FallbackModels = fallbackmodels
        end

        def deserialize(params)
          @FallbackModels = params['FallbackModels']
        end
      end

      # LLM-模型参数检查信息
      class CloudNativeAPIGatewayLLMModelParamCheckInfo < TencentCloud::Common::AbstractModel
        # @param AllowModelList: 允许的模型列表。
        # @type AllowModelList: Array
        # @param ModelValidationFailureStrategy: 模型参数校验失败时的处理策略，选项：Return404（返回404）、FallBackToDefaultModel（使用默认模型降级）。
        # @type ModelValidationFailureStrategy: String

        attr_accessor :AllowModelList, :ModelValidationFailureStrategy

        def initialize(allowmodellist=nil, modelvalidationfailurestrategy=nil)
          @AllowModelList = allowmodellist
          @ModelValidationFailureStrategy = modelvalidationfailurestrategy
        end

        def deserialize(params)
          @AllowModelList = params['AllowModelList']
          @ModelValidationFailureStrategy = params['ModelValidationFailureStrategy']
        end
      end

      # LLM 模型服务
      class CloudNativeAPIGatewayLLMModelService < TencentCloud::Common::AbstractModel
        # @param Id: <p>模型服务 ID。</p>
        # @type Id: String
        # @param Name: <p>模型服务名称。</p>
        # @type Name: String
        # @param CreateTime: <p>创建时间。</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>修改时间。</p>
        # @type ModifyTime: String
        # @param ServiceType: <p>服务类型，目前只支持xa0LLMService。</p>
        # @type ServiceType: String
        # @param ModelProvider: <p>选择模型提供商, 选项：OpenAI、Anthropic、Azure OpenAI、自定义HTTP。</p>
        # @type ModelProvider: String
        # @param ModelProtocol: <p>API协议标准，根据供应商动态变化：OpenAI→OpenAI/v1，Anthropic→Anthropic/v1等</p>
        # @type ModelProtocol: String
        # @param UpstreamURL: <p>自定义的模型请求 URL。</p>
        # @type UpstreamURL: String
        # @param ModelSelector: <p>模型选择方式，选项：Specify（指定模型）、PassThrough（透传请求模型）。</p>
        # @type ModelSelector: String
        # @param DefaultModel: <p>默认模型，模型选择方式为 Specify 时必填。</p>
        # @type DefaultModel: String
        # @param EnableModelFallback: <p>开启模型降级，模型选择方式为 Specify 时必填。</p>
        # @type EnableModelFallback: Boolean
        # @param ModelFallbackRule: <p>可以配置备用模型规则，EnableSpecifyModelFallbackxa0为 true 时必填。</p>
        # @type ModelFallbackRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>开启模型参数校验，是否校验客户端传递的 model 参数,xa0模型选择方式为 PassThrough 时必填。</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>模型检验信息，EnableModelParamCheckxa0为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
        # @param Description: <p>描述。</p>
        # @type Description: String
        # @param ConnectTimeout: <p>连接超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p><p>默认值：10000</p>
        # @type ConnectTimeout: Integer
        # @param WriteTimeout: <p>写入超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p><p>默认值：60000</p>
        # @type WriteTimeout: Integer
        # @param ReadTimeout: <p>读取超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p>
        # @type ReadTimeout: Integer
        # @param Retries: <p>重试次数</p><p>取值范围：[0, 5]</p><p>单位：次</p><p>默认值：0</p>
        # @type Retries: Integer
        # @param UpstreamUrlMode: <p>路径拼接模式</p><p>枚举值：</p><ul><li>FixedPath： 固定路径</li><li>AutoConcat： 自动拼接</li></ul>
        # @type UpstreamUrlMode: String
        # @param SNI: <p>sni</p>
        # @type SNI: String
        # @param QuotaLimit: <p>配额限制</p>
        # @type QuotaLimit: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMQuotaLimit`
        # @param Tags: <p>标签</p>
        # @type Tags: String
        # @param SecretKeyIds: <p>绑定的模型服务秘钥</p>
        # @type SecretKeyIds: Array
        # @param ModelRewriteRules: <p>模型改写规则</p>
        # @type ModelRewriteRules: Array
        # @param SourceId: <p>服务来源</p>
        # @type SourceId: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param ServiceName: <p>服务名称</p>
        # @type ServiceName: String
        # @param Protocol: <p>命名空间</p>
        # @type Protocol: String
        # @param ExtParams: <p>扩展参数</p>
        # @type ExtParams: Array
        # @param CustomProviderName: <p>模型自定义供应商名称</p>
        # @type CustomProviderName: String
        # @param KeyRotationEnabled: <p>是否开启密钥轮转</p>
        # @type KeyRotationEnabled: Boolean
        # @param KeyRotationPeriodDays: <p>密钥轮转周期</p><p>单位：天</p>
        # @type KeyRotationPeriodDays: Integer
        # @param ExternalInstanceId: <p>外部服务来源ID</p>
        # @type ExternalInstanceId: String
        # @param LoadBalanceConfig: <p>负载均衡配置。</p>
        # @type LoadBalanceConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLoadBalanceConfig`
        # @param CanPublish: <p>是否可以发布到广场</p>
        # @type CanPublish: Boolean
        # @param PublishStatus: <p>发布状态</p><p>枚举值：</p><ul><li>Unpublished： 未发布</li><li>Published： 已发布</li></ul>
        # @type PublishStatus: String
        # @param SyncStatus: <p>同步状态</p><p>枚举值：</p><ul><li>Success： 成功</li><li>Fail： 失败</li></ul>
        # @type SyncStatus: String
        # @param SourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Public： 公共</li><li>Private： 私有</li><li>SourceDeleted： 资源删除</li></ul>
        # @type SourceType: String
        # @param SyncedVersion: <p>同步版本</p>
        # @type SyncedVersion: String
        # @param Status: <p>模型服务状态</p><p>枚举值：</p><ul><li>Online：  已上线</li><li>Offline： 已下线</li><li>Error： 健康检查异常</li></ul>
        # @type Status: String
        # @param EnableHealthCheck: <p>是否启用健康检查</p>
        # @type EnableHealthCheck: Boolean
        # @param HealthCheck: <p>健康检查配置</p>
        # @type HealthCheck: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMHealthCheckSetting`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLengthLimitConfig`
        # @param SmartBalance: <p>智能负载均衡配置。</p>
        # @type SmartBalance: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSmartBalanceConfig`
        # @param CustomProviderId: <p>模型自定义供应商 ID</p>
        # @type CustomProviderId: String

        attr_accessor :Id, :Name, :CreateTime, :ModifyTime, :ServiceType, :ModelProvider, :ModelProtocol, :UpstreamURL, :ModelSelector, :DefaultModel, :EnableModelFallback, :ModelFallbackRule, :EnableModelParamCheck, :ModelParamCheckRule, :Description, :ConnectTimeout, :WriteTimeout, :ReadTimeout, :Retries, :UpstreamUrlMode, :SNI, :QuotaLimit, :Tags, :SecretKeyIds, :ModelRewriteRules, :SourceId, :Namespace, :ServiceName, :Protocol, :ExtParams, :CustomProviderName, :KeyRotationEnabled, :KeyRotationPeriodDays, :ExternalInstanceId, :LoadBalanceConfig, :CanPublish, :PublishStatus, :SyncStatus, :SourceType, :SyncedVersion, :Status, :EnableHealthCheck, :HealthCheck, :LengthLimitConfig, :SmartBalance, :CustomProviderId

        def initialize(id=nil, name=nil, createtime=nil, modifytime=nil, servicetype=nil, modelprovider=nil, modelprotocol=nil, upstreamurl=nil, modelselector=nil, defaultmodel=nil, enablemodelfallback=nil, modelfallbackrule=nil, enablemodelparamcheck=nil, modelparamcheckrule=nil, description=nil, connecttimeout=nil, writetimeout=nil, readtimeout=nil, retries=nil, upstreamurlmode=nil, sni=nil, quotalimit=nil, tags=nil, secretkeyids=nil, modelrewriterules=nil, sourceid=nil, namespace=nil, servicename=nil, protocol=nil, extparams=nil, customprovidername=nil, keyrotationenabled=nil, keyrotationperioddays=nil, externalinstanceid=nil, loadbalanceconfig=nil, canpublish=nil, publishstatus=nil, syncstatus=nil, sourcetype=nil, syncedversion=nil, status=nil, enablehealthcheck=nil, healthcheck=nil, lengthlimitconfig=nil, smartbalance=nil, customproviderid=nil)
          @Id = id
          @Name = name
          @CreateTime = createtime
          @ModifyTime = modifytime
          @ServiceType = servicetype
          @ModelProvider = modelprovider
          @ModelProtocol = modelprotocol
          @UpstreamURL = upstreamurl
          @ModelSelector = modelselector
          @DefaultModel = defaultmodel
          @EnableModelFallback = enablemodelfallback
          @ModelFallbackRule = modelfallbackrule
          @EnableModelParamCheck = enablemodelparamcheck
          @ModelParamCheckRule = modelparamcheckrule
          @Description = description
          @ConnectTimeout = connecttimeout
          @WriteTimeout = writetimeout
          @ReadTimeout = readtimeout
          @Retries = retries
          @UpstreamUrlMode = upstreamurlmode
          @SNI = sni
          @QuotaLimit = quotalimit
          @Tags = tags
          @SecretKeyIds = secretkeyids
          @ModelRewriteRules = modelrewriterules
          @SourceId = sourceid
          @Namespace = namespace
          @ServiceName = servicename
          @Protocol = protocol
          @ExtParams = extparams
          @CustomProviderName = customprovidername
          @KeyRotationEnabled = keyrotationenabled
          @KeyRotationPeriodDays = keyrotationperioddays
          @ExternalInstanceId = externalinstanceid
          @LoadBalanceConfig = loadbalanceconfig
          @CanPublish = canpublish
          @PublishStatus = publishstatus
          @SyncStatus = syncstatus
          @SourceType = sourcetype
          @SyncedVersion = syncedversion
          @Status = status
          @EnableHealthCheck = enablehealthcheck
          @HealthCheck = healthcheck
          @LengthLimitConfig = lengthlimitconfig
          @SmartBalance = smartbalance
          @CustomProviderId = customproviderid
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @ServiceType = params['ServiceType']
          @ModelProvider = params['ModelProvider']
          @ModelProtocol = params['ModelProtocol']
          @UpstreamURL = params['UpstreamURL']
          @ModelSelector = params['ModelSelector']
          @DefaultModel = params['DefaultModel']
          @EnableModelFallback = params['EnableModelFallback']
          unless params['ModelFallbackRule'].nil?
            @ModelFallbackRule = CloudNativeAPIGatewayLLMModelFallbackRule.new
            @ModelFallbackRule.deserialize(params['ModelFallbackRule'])
          end
          @EnableModelParamCheck = params['EnableModelParamCheck']
          unless params['ModelParamCheckRule'].nil?
            @ModelParamCheckRule = CloudNativeAPIGatewayLLMModelParamCheckInfo.new
            @ModelParamCheckRule.deserialize(params['ModelParamCheckRule'])
          end
          @Description = params['Description']
          @ConnectTimeout = params['ConnectTimeout']
          @WriteTimeout = params['WriteTimeout']
          @ReadTimeout = params['ReadTimeout']
          @Retries = params['Retries']
          @UpstreamUrlMode = params['UpstreamUrlMode']
          @SNI = params['SNI']
          unless params['QuotaLimit'].nil?
            @QuotaLimit = AIGWLLMQuotaLimit.new
            @QuotaLimit.deserialize(params['QuotaLimit'])
          end
          @Tags = params['Tags']
          @SecretKeyIds = params['SecretKeyIds']
          unless params['ModelRewriteRules'].nil?
            @ModelRewriteRules = []
            params['ModelRewriteRules'].each do |i|
              aigwmodelrewriterule_tmp = AIGWModelRewriteRule.new
              aigwmodelrewriterule_tmp.deserialize(i)
              @ModelRewriteRules << aigwmodelrewriterule_tmp
            end
          end
          @SourceId = params['SourceId']
          @Namespace = params['Namespace']
          @ServiceName = params['ServiceName']
          @Protocol = params['Protocol']
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          @CustomProviderName = params['CustomProviderName']
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @KeyRotationPeriodDays = params['KeyRotationPeriodDays']
          @ExternalInstanceId = params['ExternalInstanceId']
          unless params['LoadBalanceConfig'].nil?
            @LoadBalanceConfig = AIGWLoadBalanceConfig.new
            @LoadBalanceConfig.deserialize(params['LoadBalanceConfig'])
          end
          @CanPublish = params['CanPublish']
          @PublishStatus = params['PublishStatus']
          @SyncStatus = params['SyncStatus']
          @SourceType = params['SourceType']
          @SyncedVersion = params['SyncedVersion']
          @Status = params['Status']
          @EnableHealthCheck = params['EnableHealthCheck']
          unless params['HealthCheck'].nil?
            @HealthCheck = AIGWLLMHealthCheckSetting.new
            @HealthCheck.deserialize(params['HealthCheck'])
          end
          unless params['LengthLimitConfig'].nil?
            @LengthLimitConfig = AIGWLengthLimitConfig.new
            @LengthLimitConfig.deserialize(params['LengthLimitConfig'])
          end
          unless params['SmartBalance'].nil?
            @SmartBalance = AIGWSmartBalanceConfig.new
            @SmartBalance.deserialize(params['SmartBalance'])
          end
          @CustomProviderId = params['CustomProviderId']
        end
      end

      # 模型服务路由配置
      class CloudNativeAPIGatewayLLMModelServiceRoute < TencentCloud::Common::AbstractModel
        # @param SelectedTypes: <p>生效的路由策略，数组中必须恰好填写一项。顶层支持 Weighted（权重）、ModelName（模型名称）、IntentRoute（意图识别）、LatencyPriority（延迟优先）、TokenLengthRoute（Token 长度）、CacheAwareRoute（缓存感知）和 Auto（智能路由）。TokenLengthRoute 的二级目标支持 ModelService（固定模型服务）、Weighted 和 LatencyPriority。选择 Auto 时须填写 AutoRouteConfig，网关版本须为 3.9.9 或更高并支持智能路由。开启 AUTO 智能压缩时，场景须为文本生成（Chat）。</p>
        # @type SelectedTypes: Array
        # @param WeightedConfig: <p>权重路由配置，最多10个</p>
        # @type WeightedConfig: Array
        # @param ModelNameConfig: <p>模型名称路由配置，最多10个</p>
        # @type ModelNameConfig: Array
        # @param IntentRouteConfig: <p>意图识别</p>
        # @type IntentRouteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWIntentRoute`
        # @param LatencyPriorityConfig: <p>延迟路由</p>
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLatencyPriorityConfig`
        # @param CacheAwareRouteConfig: <p>前缀缓存感知路由</p>
        # @type CacheAwareRouteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCacheAwareRouteConfig`
        # @param TokenLengthRouteConfig: <p>token 长度路</p>
        # @type TokenLengthRouteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWTokenLengthRoute`
        # @param RouteSessionAffinityConfig: <p>路由会话亲和配置</p>
        # @type RouteSessionAffinityConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRouteSessionAffinityConfig`
        # @param AutoRouteConfig: <p>AUTO 智能路由配置。SelectedTypes 为 Auto 时必填。</p>
        # @type AutoRouteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWAutoRouteConfig`
        # @param CaseInsensitive: <p>模型名称匹配是否忽略大小写。开启后按 ModelName 路由时，请求模型名与 MatchModelName 规则比较不区分大小写。仅网关版本 &gt;= 3.9.9 支持，低版本返回该字段为 null。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CaseInsensitive: Boolean

        attr_accessor :SelectedTypes, :WeightedConfig, :ModelNameConfig, :IntentRouteConfig, :LatencyPriorityConfig, :CacheAwareRouteConfig, :TokenLengthRouteConfig, :RouteSessionAffinityConfig, :AutoRouteConfig, :CaseInsensitive

        def initialize(selectedtypes=nil, weightedconfig=nil, modelnameconfig=nil, intentrouteconfig=nil, latencypriorityconfig=nil, cacheawarerouteconfig=nil, tokenlengthrouteconfig=nil, routesessionaffinityconfig=nil, autorouteconfig=nil, caseinsensitive=nil)
          @SelectedTypes = selectedtypes
          @WeightedConfig = weightedconfig
          @ModelNameConfig = modelnameconfig
          @IntentRouteConfig = intentrouteconfig
          @LatencyPriorityConfig = latencypriorityconfig
          @CacheAwareRouteConfig = cacheawarerouteconfig
          @TokenLengthRouteConfig = tokenlengthrouteconfig
          @RouteSessionAffinityConfig = routesessionaffinityconfig
          @AutoRouteConfig = autorouteconfig
          @CaseInsensitive = caseinsensitive
        end

        def deserialize(params)
          @SelectedTypes = params['SelectedTypes']
          unless params['WeightedConfig'].nil?
            @WeightedConfig = []
            params['WeightedConfig'].each do |i|
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteWeightedStrategy.new
              cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp.deserialize(i)
              @WeightedConfig << cloudnativeapigatewayllmmodelservicerouteweightedstrategy_tmp
            end
          end
          unless params['ModelNameConfig'].nil?
            @ModelNameConfig = []
            params['ModelNameConfig'].each do |i|
              cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp = CloudNativeAPIGatewayLLMModelServiceRouteModelNameStrategy.new
              cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp.deserialize(i)
              @ModelNameConfig << cloudnativeapigatewayllmmodelserviceroutemodelnamestrategy_tmp
            end
          end
          unless params['IntentRouteConfig'].nil?
            @IntentRouteConfig = AIGWIntentRoute.new
            @IntentRouteConfig.deserialize(params['IntentRouteConfig'])
          end
          unless params['LatencyPriorityConfig'].nil?
            @LatencyPriorityConfig = AIGWLatencyPriorityConfig.new
            @LatencyPriorityConfig.deserialize(params['LatencyPriorityConfig'])
          end
          unless params['CacheAwareRouteConfig'].nil?
            @CacheAwareRouteConfig = AIGWCacheAwareRouteConfig.new
            @CacheAwareRouteConfig.deserialize(params['CacheAwareRouteConfig'])
          end
          unless params['TokenLengthRouteConfig'].nil?
            @TokenLengthRouteConfig = AIGWTokenLengthRoute.new
            @TokenLengthRouteConfig.deserialize(params['TokenLengthRouteConfig'])
          end
          unless params['RouteSessionAffinityConfig'].nil?
            @RouteSessionAffinityConfig = AIGWRouteSessionAffinityConfig.new
            @RouteSessionAffinityConfig.deserialize(params['RouteSessionAffinityConfig'])
          end
          unless params['AutoRouteConfig'].nil?
            @AutoRouteConfig = AIGWAutoRouteConfig.new
            @AutoRouteConfig.deserialize(params['AutoRouteConfig'])
          end
          @CaseInsensitive = params['CaseInsensitive']
        end
      end

      # 模型服务模型名称路由策略
      class CloudNativeAPIGatewayLLMModelServiceRouteModelNameStrategy < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>模型服务id</p>
        # @type ModelServiceId: String
        # @param MatchModelName: <p>匹配模型服务</p>
        # @type MatchModelName: String
        # @param RewriteModelName: <p>重写模型</p>
        # @type RewriteModelName: String
        # @param StandardModelName: <p>当前模型名称匹配路由条目中 ModelServiceId 对应的标准模型名称；为空表示未配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String

        attr_accessor :ModelServiceId, :MatchModelName, :RewriteModelName, :StandardModelName

        def initialize(modelserviceid=nil, matchmodelname=nil, rewritemodelname=nil, standardmodelname=nil)
          @ModelServiceId = modelserviceid
          @MatchModelName = matchmodelname
          @RewriteModelName = rewritemodelname
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
          @MatchModelName = params['MatchModelName']
          @RewriteModelName = params['RewriteModelName']
          @StandardModelName = params['StandardModelName']
        end
      end

      # 权重路由配置
      class CloudNativeAPIGatewayLLMModelServiceRouteWeightedStrategy < TencentCloud::Common::AbstractModel
        # @param ModelServiceId: <p>模型服务id</p>
        # @type ModelServiceId: String
        # @param Weight: <p>权重值</p>
        # @type Weight: Integer
        # @param StandardModelName: <p>当前权重路由条目中 ModelServiceId 对应的标准模型名称；为空表示未配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String

        attr_accessor :ModelServiceId, :Weight, :StandardModelName

        def initialize(modelserviceid=nil, weight=nil, standardmodelname=nil)
          @ModelServiceId = modelserviceid
          @Weight = weight
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @ModelServiceId = params['ModelServiceId']
          @Weight = params['Weight']
          @StandardModelName = params['StandardModelName']
        end
      end

      # 云原生API网关节点配置。
      class CloudNativeAPIGatewayNodeConfig < TencentCloud::Common::AbstractModel
        # @param Specification: <p>节点配置, 1c2g|2c4g|4c8g|8c16g。</p>
        # @type Specification: String
        # @param Number: <p>节点数量，2-9。</p>
        # @type Number: Integer

        attr_accessor :Specification, :Number

        def initialize(specification=nil, number=nil)
          @Specification = specification
          @Number = number
        end

        def deserialize(params)
          @Specification = params['Specification']
          @Number = params['Number']
        end
      end

      # 云原生API网关vpc配置。
      class CloudNativeAPIGatewayVpcConfig < TencentCloud::Common::AbstractModel
        # @param VpcId: 私有网络ID。
        # @type VpcId: String
        # @param SubnetId: 子网ID。
        # @type SubnetId: String

        attr_accessor :VpcId, :SubnetId

        def initialize(vpcid=nil, subnetid=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
        end
      end

      # CompareCloudNativeAPIGatewayMCPToolVersion请求参数结构体
      class CompareCloudNativeAPIGatewayMCPToolVersionRequest < TencentCloud::Common::AbstractModel
        # @param BaseVersion: <p>对比源版本号</p>
        # @type BaseVersion: String
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param TargetVersion: <p>对比目标版本号</p>
        # @type TargetVersion: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String

        attr_accessor :BaseVersion, :GatewayId, :ServerId, :TargetVersion, :ToolId

        def initialize(baseversion=nil, gatewayid=nil, serverid=nil, targetversion=nil, toolid=nil)
          @BaseVersion = baseversion
          @GatewayId = gatewayid
          @ServerId = serverid
          @TargetVersion = targetversion
          @ToolId = toolid
        end

        def deserialize(params)
          @BaseVersion = params['BaseVersion']
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @TargetVersion = params['TargetVersion']
          @ToolId = params['ToolId']
        end
      end

      # CompareCloudNativeAPIGatewayMCPToolVersion返回参数结构体
      class CompareCloudNativeAPIGatewayMCPToolVersionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>对比总结</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWChangeSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWChangeSummary.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAIGWCustomGuardrailPolicy请求参数结构体
      class CreateAIGWCustomGuardrailPolicyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param Name: <p>策略名称，同一网关内唯一，长度 1～64</p>
        # @type Name: String
        # @param ServiceConfig: <p>审核服务配置</p>
        # @type ServiceConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailServiceConfigInput`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailDecisionConfigInput`
        # @param Scope: <p>资源绑定范围，global 或 resource。修改时传入的是新的完整范围，不是增量追加。</p>
        # @type Scope: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailScopeInput`
        # @param AuthConfig: <p>必填，必须显式选择鉴权类型；无鉴权填写 {"AuthType":"none"}。</p>
        # @type AuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailAuthConfigInput`
        # @param BehaviorConfig: <p>必填，Direction、HandleAction、TimeoutMs、FailureMode 四项均须显式填写。</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailBehaviorConfigInput`
        # @param Description: <p>策略描述，最长 200</p>
        # @type Description: String
        # @param Enabled: <p>是否启用策略，默认 true</p>
        # @type Enabled: Boolean
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFilterConfigInput`

        attr_accessor :GatewayId, :Name, :ServiceConfig, :DecisionConfig, :Scope, :AuthConfig, :BehaviorConfig, :Description, :Enabled, :FilterConfig

        def initialize(gatewayid=nil, name=nil, serviceconfig=nil, decisionconfig=nil, scope=nil, authconfig=nil, behaviorconfig=nil, description=nil, enabled=nil, filterconfig=nil)
          @GatewayId = gatewayid
          @Name = name
          @ServiceConfig = serviceconfig
          @DecisionConfig = decisionconfig
          @Scope = scope
          @AuthConfig = authconfig
          @BehaviorConfig = behaviorconfig
          @Description = description
          @Enabled = enabled
          @FilterConfig = filterconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          unless params['ServiceConfig'].nil?
            @ServiceConfig = CustomGuardrailServiceConfigInput.new
            @ServiceConfig.deserialize(params['ServiceConfig'])
          end
          unless params['DecisionConfig'].nil?
            @DecisionConfig = CustomGuardrailDecisionConfigInput.new
            @DecisionConfig.deserialize(params['DecisionConfig'])
          end
          unless params['Scope'].nil?
            @Scope = CustomGuardrailScopeInput.new
            @Scope.deserialize(params['Scope'])
          end
          unless params['AuthConfig'].nil?
            @AuthConfig = CustomGuardrailAuthConfigInput.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
          unless params['BehaviorConfig'].nil?
            @BehaviorConfig = CustomGuardrailBehaviorConfigInput.new
            @BehaviorConfig.deserialize(params['BehaviorConfig'])
          end
          @Description = params['Description']
          @Enabled = params['Enabled']
          unless params['FilterConfig'].nil?
            @FilterConfig = CustomGuardrailFilterConfigInput.new
            @FilterConfig.deserialize(params['FilterConfig'])
          end
        end
      end

      # CreateAIGWCustomGuardrailPolicy返回参数结构体
      class CreateAIGWCustomGuardrailPolicyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CreateAIGWCustomGuardrailPolicyResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CreateAIGWCustomGuardrailPolicyResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建自定义安全护栏策略结果
      class CreateAIGWCustomGuardrailPolicyResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>本次配置同步是否全部成功。即使云 API 未返回 Response.Error，仍须检查此值、SyncStatus 和 FailedResources。</p>
        # @type Success: Boolean
        # @param PolicyId: <p>新建策略 ID</p>
        # @type PolicyId: String
        # @param AddedResources: <p>本次同步成功的业务资源引用；Modify 返回的不是严格的新增差集。</p>
        # @type AddedResources: Array
        # @param FailedResources: <p>失败资源及原因；非空表示配置同步仍需处理，不要因 HTTP 200 判定全部成功。</p>
        # @type FailedResources: Array
        # @param SyncStatus: <p>同步状态：pending 待同步，synced 已完成本次配置同步，partial 部分失败，failed 失败。需结合 FailedResources/SyncError；synced 不等于已完成所有数据面实例的业务端到端验证。</p>
        # @type SyncStatus: String

        attr_accessor :Success, :PolicyId, :AddedResources, :FailedResources, :SyncStatus

        def initialize(success=nil, policyid=nil, addedresources=nil, failedresources=nil, syncstatus=nil)
          @Success = success
          @PolicyId = policyid
          @AddedResources = addedresources
          @FailedResources = failedresources
          @SyncStatus = syncstatus
        end

        def deserialize(params)
          @Success = params['Success']
          @PolicyId = params['PolicyId']
          unless params['AddedResources'].nil?
            @AddedResources = []
            params['AddedResources'].each do |i|
              customguardrailresourceref_tmp = CustomGuardrailResourceRef.new
              customguardrailresourceref_tmp.deserialize(i)
              @AddedResources << customguardrailresourceref_tmp
            end
          end
          unless params['FailedResources'].nil?
            @FailedResources = []
            params['FailedResources'].each do |i|
              customguardrailsyncfailure_tmp = CustomGuardrailSyncFailure.new
              customguardrailsyncfailure_tmp.deserialize(i)
              @FailedResources << customguardrailsyncfailure_tmp
            end
          end
          @SyncStatus = params['SyncStatus']
        end
      end

      # CreateAIGWLLMAutoRouteRecommendation请求参数结构体
      class CreateAIGWLLMAutoRouteRecommendationRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelServiceIds: <p>候选模型服务 ID 列表，2 到 200 项，不能重复。每个服务属于本实例，指定模型，且至少有一个能力特性</p>
        # @type ModelServiceIds: Array

        attr_accessor :GatewayId, :ModelServiceIds

        def initialize(gatewayid=nil, modelserviceids=nil)
          @GatewayId = gatewayid
          @ModelServiceIds = modelserviceids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelServiceIds = params['ModelServiceIds']
        end
      end

      # CreateAIGWLLMAutoRouteRecommendation返回参数结构体
      class CreateAIGWLLMAutoRouteRecommendationResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果。ID 为推荐任务 ID</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAIGWMAG请求参数结构体
      class CreateAIGWMAGRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Name: <p>MAG 名称</p>
        # @type Name: String
        # @param ModelNames: <p>模型名称列表</p>
        # @type ModelNames: Array
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param AllowedModels: <p>模型和供应商明细</p>
        # @type AllowedModels: Array

        attr_accessor :GatewayId, :Name, :ModelNames, :Description, :AllowedModels

        def initialize(gatewayid=nil, name=nil, modelnames=nil, description=nil, allowedmodels=nil)
          @GatewayId = gatewayid
          @Name = name
          @ModelNames = modelnames
          @Description = description
          @AllowedModels = allowedmodels
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @ModelNames = params['ModelNames']
          @Description = params['Description']
          unless params['AllowedModels'].nil?
            @AllowedModels = []
            params['AllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @AllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # CreateAIGWMAG返回参数结构体
      class CreateAIGWMAGResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果。包含成功标识与新建资源 ID。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayAIQuota请求参数结构体
      class CreateCloudNativeAPIGatewayAIQuotaRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>Consumer： 消费者</li><li>ConsumerGroup： 消费者组 / 组织节点</li><li>ModelService： 模型服务</li></ul>
        # @type ResourceType: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： token总数</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期</p><p>枚举值：</p><ul><li>Day： 天</li><li>Week： 周</li><li>Month： 月</li><li>Year： 年</li></ul>
        # @type PeriodUnit: String
        # @param ResourceId: <p>消费者 ID。ResourceType=ConsumerGroup 时填写组织节点 UUID。</p>
        # @type ResourceId: String
        # @param Enabled: <p>启动</p>
        # @type Enabled: Boolean
        # @param QuotaLimit: <p>配额</p>
        # @type QuotaLimit: Integer
        # @param ExceedAction: <p>配额超限行为</p><p>枚举值：</p><ul><li>Reject： 拒绝请求</li><li>AllowOverage： 允许超支</li></ul><p>Scope=Specified场景，强制为Reject</p>
        # @type ExceedAction: String
        # @param CacheHitStat: <p>缓存是否计入</p>
        # @type CacheHitStat: String
        # @param Scope: <p>Consumer粒度下某配额资源的子资源范围</p><p>枚举值：</p><ul><li>All： 某配额资源的全部子资源</li><li>Specified： 某配额资源的指定子资源</li></ul><p>Scope 切换时必传（All / Specified）；不传表示不切换</p>
        # @type Scope: String
        # @param SubResourceType: <p>Consumer粒度下的配额资源类型</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li></ul><p>默认值：ModelService</p>
        # @type SubResourceType: String
        # @param SubResources: <p>Consumer粒度下的配额资源的子资源信息列表</p>
        # @type SubResources: Array
        # @param SetExceedPercentage: <p>是否设置超量百分比，仅 Consumer 的 AllowOverage 场景可用；ConsumerGroup 必须为 false。</p>
        # @type SetExceedPercentage: Boolean
        # @param ExceedPercentage: <p>超量百分比，仅 Consumer 开启 SetExceedPercentage 时设置，范围 1～100；ConsumerGroup 不支持超量百分比。</p>
        # @type ExceedPercentage: Integer
        # @param QuotaCarryOverEnabled: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverEnabled: Boolean
        # @param QuotaCarryOverLimit: <p>月末结转额度上限，QuotaCarryOverEnabled=true 时必填，需 &gt;0 且 ≤ QuotaLimit；QuotaCarryOverEnabled=false 时忽略该字段</p>
        # @type QuotaCarryOverLimit: Integer
        # @param UserScope: <p>仅 ResourceType=User 时必填。Each 为每个用户配置独立额度，Specified 为一个指定用户配置独立额度。相同子资源类型、配额类型和周期下，启用的指定用户规则优先。</p>
        # @type UserScope: String
        # @param UserId: <p>UserScope=Specified 时必填一个用户 ID。UserScope=Each 时省略或传空串。去除首尾 ASCII 空白后长度为 1～128 字节，区分大小写，仅支持英文字母、数字和字符 _、-、.、@。</p>
        # @type UserId: String

        attr_accessor :GatewayId, :ResourceType, :QuotaType, :PeriodUnit, :ResourceId, :Enabled, :QuotaLimit, :ExceedAction, :CacheHitStat, :Scope, :SubResourceType, :SubResources, :SetExceedPercentage, :ExceedPercentage, :QuotaCarryOverEnabled, :QuotaCarryOverLimit, :UserScope, :UserId

        def initialize(gatewayid=nil, resourcetype=nil, quotatype=nil, periodunit=nil, resourceid=nil, enabled=nil, quotalimit=nil, exceedaction=nil, cachehitstat=nil, scope=nil, subresourcetype=nil, subresources=nil, setexceedpercentage=nil, exceedpercentage=nil, quotacarryoverenabled=nil, quotacarryoverlimit=nil, userscope=nil, userid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @ResourceId = resourceid
          @Enabled = enabled
          @QuotaLimit = quotalimit
          @ExceedAction = exceedaction
          @CacheHitStat = cachehitstat
          @Scope = scope
          @SubResourceType = subresourcetype
          @SubResources = subresources
          @SetExceedPercentage = setexceedpercentage
          @ExceedPercentage = exceedpercentage
          @QuotaCarryOverEnabled = quotacarryoverenabled
          @QuotaCarryOverLimit = quotacarryoverlimit
          @UserScope = userscope
          @UserId = userid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @ResourceId = params['ResourceId']
          @Enabled = params['Enabled']
          @QuotaLimit = params['QuotaLimit']
          @ExceedAction = params['ExceedAction']
          @CacheHitStat = params['CacheHitStat']
          @Scope = params['Scope']
          @SubResourceType = params['SubResourceType']
          unless params['SubResources'].nil?
            @SubResources = []
            params['SubResources'].each do |i|
              aigwquotasubitem_tmp = AIGWQuotaSubItem.new
              aigwquotasubitem_tmp.deserialize(i)
              @SubResources << aigwquotasubitem_tmp
            end
          end
          @SetExceedPercentage = params['SetExceedPercentage']
          @ExceedPercentage = params['ExceedPercentage']
          @QuotaCarryOverEnabled = params['QuotaCarryOverEnabled']
          @QuotaCarryOverLimit = params['QuotaCarryOverLimit']
          @UserScope = params['UserScope']
          @UserId = params['UserId']
        end
      end

      # CreateCloudNativeAPIGatewayAIQuota返回参数结构体
      class CreateCloudNativeAPIGatewayAIQuotaResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayAIServiceSource请求参数结构体
      class CreateCloudNativeAPIGatewayAIServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param SourceType: <p>来源类型</p><p>枚举值：</p><ul><li>MCPRegistry： mcp 注册中心</li><li>Database： 数据库</li></ul>
        # @type SourceType: String
        # @param SourceName: <p>服务来源名字</p>
        # @type SourceName: String
        # @param SourceProduct: <p>来源产品：- TSFNacos：TSF Nacos</p>
        # @type SourceProduct: String
        # @param SourceInfo: <p>来源详情</p>
        # @type SourceInfo: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwAIServiceSourceInfo`
        # @param Description: <p>描述</p>
        # @type Description: String

        attr_accessor :GatewayId, :SourceType, :SourceName, :SourceProduct, :SourceInfo, :Description

        def initialize(gatewayid=nil, sourcetype=nil, sourcename=nil, sourceproduct=nil, sourceinfo=nil, description=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceName = sourcename
          @SourceProduct = sourceproduct
          @SourceInfo = sourceinfo
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceName = params['SourceName']
          @SourceProduct = params['SourceProduct']
          unless params['SourceInfo'].nil?
            @SourceInfo = CNAPIGwAIServiceSourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
          @Description = params['Description']
        end
      end

      # CreateCloudNativeAPIGatewayAIServiceSource返回参数结构体
      class CreateCloudNativeAPIGatewayAIServiceSourceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayCertificate请求参数结构体
      class CreateCloudNativeAPIGatewayCertificateRequest < TencentCloud::Common::AbstractModel
        # @param CertId: <p>ssl平台证书 Id</p>
        # @type CertId: String
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param BindDomains: <p>绑定的域名</p>
        # @type BindDomains: Array
        # @param Name: <p>证书名称</p>
        # @type Name: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>SVR：  服务证书</li><li>CA： CA证书</li></ul>
        # @type CertType: String
        # @param CertUsage: <p>证书用途</p><p>枚举值：</p><ul><li>SERVER： 作为服务端证书</li><li>CLIENT： 作为客户端证书</li></ul><p>默认值：SERVER</p>
        # @type CertUsage: String
        # @param Key: <p>证书私钥（已废弃，请使用 CertId 通过SSL平台管理证书）</p>
        # @type Key: String
        # @param Crt: <p>证书PEM格式内容（已废弃，请使用 CertId 通过SSL平台管理证书）</p>
        # @type Crt: String

        attr_accessor :CertId, :GatewayId, :BindDomains, :Name, :CertType, :CertUsage, :Key, :Crt
        extend Gem::Deprecate
        deprecate :Key, :none, 2026, 12
        deprecate :Key=, :none, 2026, 12
        deprecate :Crt, :none, 2026, 12
        deprecate :Crt=, :none, 2026, 12

        def initialize(certid=nil, gatewayid=nil, binddomains=nil, name=nil, certtype=nil, certusage=nil, key=nil, crt=nil)
          @CertId = certid
          @GatewayId = gatewayid
          @BindDomains = binddomains
          @Name = name
          @CertType = certtype
          @CertUsage = certusage
          @Key = key
          @Crt = crt
        end

        def deserialize(params)
          @CertId = params['CertId']
          @GatewayId = params['GatewayId']
          @BindDomains = params['BindDomains']
          @Name = params['Name']
          @CertType = params['CertType']
          @CertUsage = params['CertUsage']
          @Key = params['Key']
          @Crt = params['Crt']
        end
      end

      # CreateCloudNativeAPIGatewayCertificate返回参数结构体
      class CreateCloudNativeAPIGatewayCertificateResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建证书结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CertificateInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CertificateInfo.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayConsumerGroup请求参数结构体
      class CreateCloudNativeAPIGatewayConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Name: <p>消费者组名称，最长 60 字符。同一网关下唯一。</p>
        # @type Name: String
        # @param Status: <p>启用状态。</p><p>枚举值：</p><ul><li>Enable：启用</li><li>Disable：禁用</li></ul>
        # @type Status: String
        # @param Description: <p>消费者组描述。最长 200 字符。</p>
        # @type Description: String
        # @param OperationSource: <p>调用业务来源，可选 Legacy 或 CustomOrganization；省略或空串按 Legacy。Legacy 保持原行为，CustomOrganization 用于自定义组织架构。该字段不替代鉴权，不改变资源归属，不覆盖 RequestSource。来源保存在操作记录请求内容中。</p>
        # @type OperationSource: String
        # @param ParentConsumerGroupIds: <p>仅 CustomOrganization 使用。1–32 个当前网关自定义父部门 UUID，完整保留多父关系；省略时挂自定义根，空数组非法。不得使用同步部门或未归属组。Legacy 不使用此字段。</p>
        # @type ParentConsumerGroupIds: Array

        attr_accessor :GatewayId, :Name, :Status, :Description, :OperationSource, :ParentConsumerGroupIds

        def initialize(gatewayid=nil, name=nil, status=nil, description=nil, operationsource=nil, parentconsumergroupids=nil)
          @GatewayId = gatewayid
          @Name = name
          @Status = status
          @Description = description
          @OperationSource = operationsource
          @ParentConsumerGroupIds = parentconsumergroupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @Status = params['Status']
          @Description = params['Description']
          @OperationSource = params['OperationSource']
          @ParentConsumerGroupIds = params['ParentConsumerGroupIds']
        end
      end

      # CreateCloudNativeAPIGatewayConsumerGroup返回参数结构体
      class CreateCloudNativeAPIGatewayConsumerGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果。包含成功标识与新建资源 ID。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayConsumer请求参数结构体
      class CreateCloudNativeAPIGatewayConsumerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Name: <p>消费者名称，最长 60 字符。同一网关下唯一。</p>
        # @type Name: String
        # @param Priority: <p>优先级</p><p>枚举值：</p><ul><li>High： 高优</li><li>Medium： 中优</li><li>Low： 低优</li></ul>
        # @type Priority: String
        # @param Description: <p>消费者描述。最长 200 字符。</p>
        # @type Description: String
        # @param OperationSource: <p>调用业务来源，可选 Legacy 或 CustomOrganization；省略或空串按 Legacy。Legacy 保持原行为，CustomOrganization 用于自定义组织架构。该字段不替代鉴权，不改变资源归属，不覆盖 RequestSource。来源保存在操作记录请求内容中。</p>
        # @type OperationSource: String
        # @param Status: <p>仅 CustomOrganization 使用 Active 或 Disabled，默认 Active。Legacy 不新增状态行为。</p>
        # @type Status: String
        # @param SecretBindType: <p>密钥关联方式，三选一枚举。不传时兼容老逻辑（等价于 None 或 Existing，取决于是否传 SecretKeyId）</p><p>枚举值：</p><ul><li>Existing： 选择已有密钥</li><li>AutoGenerate： 自动生成并关联密钥</li><li>None： 暂不关联密钥</li></ul><p>默认值：None</p>
        # @type SecretBindType: String
        # @param AutoSecretKey: <p>自动生成密钥的参数体。仅当 SecretBindType=&quot;AutoGenerate&quot; 时必填，其他分支禁止携带，否则返回 InvalidParameterValue.CreateError。</p>
        # @type AutoSecretKey: :class:`Tencentcloud::Cngw.v20230418.models.AutoSecretKey`

        attr_accessor :GatewayId, :Name, :Priority, :Description, :OperationSource, :Status, :SecretBindType, :AutoSecretKey

        def initialize(gatewayid=nil, name=nil, priority=nil, description=nil, operationsource=nil, status=nil, secretbindtype=nil, autosecretkey=nil)
          @GatewayId = gatewayid
          @Name = name
          @Priority = priority
          @Description = description
          @OperationSource = operationsource
          @Status = status
          @SecretBindType = secretbindtype
          @AutoSecretKey = autosecretkey
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @Priority = params['Priority']
          @Description = params['Description']
          @OperationSource = params['OperationSource']
          @Status = params['Status']
          @SecretBindType = params['SecretBindType']
          unless params['AutoSecretKey'].nil?
            @AutoSecretKey = AutoSecretKey.new
            @AutoSecretKey.deserialize(params['AutoSecretKey'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayConsumer返回参数结构体
      class CreateCloudNativeAPIGatewayConsumerResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果。包含成功标识与新建资源 ID。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelAPIBindModelService请求参数结构体
      class CreateCloudNativeAPIGatewayLLMModelAPIBindModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelAPIId: <p>模型 API ID，全局唯一标识</p>
        # @type ModelAPIId: String
        # @param ModelServiceId: <p>关联的模型服务 ID，目前限制了一个模型 API 只能关联一个模型服务。</p>
        # @type ModelServiceId: String
        # @param StandardModelName: <p>标准模型名称</p>
        # @type StandardModelName: String

        attr_accessor :GatewayId, :ModelAPIId, :ModelServiceId, :StandardModelName

        def initialize(gatewayid=nil, modelapiid=nil, modelserviceid=nil, standardmodelname=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
          @ModelServiceId = modelserviceid
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
          @ModelServiceId = params['ModelServiceId']
          @StandardModelName = params['StandardModelName']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelAPIBindModelService返回参数结构体
      class CreateCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelAPI请求参数结构体
      class CreateCloudNativeAPIGatewayLLMModelAPIRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param Name: <p>模型 API 名称，最长 60 字符。同一网关下唯一。</p>
        # @type Name: String
        # @param SceneType: <p>业务场景。</p><p>枚举值：</p><ul><li>Chat：聊天</li><li>Image：图像（需要网关版本 ≥ 3.9.3）</li></ul>
        # @type SceneType: String
        # @param RequestProtocol: <p>请求协议（小写）。当前仅支持：</p><ul><li>openai</li></ul>
        # @type RequestProtocol: String
        # @param ListModelServiceId: <p>关联的模型服务 ID 列表，长度 1-10。</p><p>注：字段名建议改为 ModelServiceIds，当前保留用于兼容。</p>
        # @type ListModelServiceId: Array
        # @param RouteList: <p>路由列表，至少 1 条。每条包含 Methods/Paths/Hosts 等 Kong 路由属性。</p>
        # @type RouteList: Array
        # @param BasePath: <p>统一前缀路径（可选）。例如 /v1/openai。</p>
        # @type BasePath: String
        # @param Description: <p>模型 API 描述。最长 200 字符。</p>
        # @type Description: String
        # @param ModelServiceRoute: 多模型服务路由策略。AUTO 智能压缩通过 AutoRouteConfig.CompressionEnabled 控制；修改路由为整体替换，不传此开关视为关闭智能压缩。
        # @type ModelServiceRoute: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>Header 路由匹配规则。当前仅支持 Operator=exact。</p>
        # @type MatchHeaders: Array
        # @param EnableCrossServiceFallback: <p>是否启用跨服务 Fallback。开启后需提供 CrossServiceFallbackConfig。</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务 Fallback 配置。EnableCrossServiceFallback=true 时必填。</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCrossServiceFallbackConfig`
        # @param TagFilter: <p>标签过滤策略。需要网关版本 ≥ 3.9.4。</p>
        # @type TagFilter: :class:`Tencentcloud::Cngw.v20230418.models.AIGWTagFilter`
        # @param LogConfig: <p>日志输出配置（请求/响应 payload 落 LLM Log）。需要网关版本 ≥ 3.9.4。</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param MaxDocumentsConfig: <p>Rerank场景最大文档数高级配置</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: 敏感信息路由配置。PolicyIds 可选择已启用且生效范围覆盖本模型 API 的内容安全策略，最多 10 个，不得重复。
        # @type SensitiveWordRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSensitiveWordRoute`
        # @param PriorityScheduleConfig: <p>请求优先级调度配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWPriorityScheduleConfig`
        # @param ModelNameRoute: <p>按请求体顶层 model 字段选择模型 API 的入口路由配置。传入对象即启用，ModelNames 须为非空列表；不传表示不启用。仅用于 Chat 场景下受支持的 POST 路由：openai 协议的 /v1/chat/completions、/v1/responses，或 anthropic 协议的 /v1/messages。公有云要求网关版本不低于 3.9.8，TCS 要求不低于 3.9.6。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelNameRoute`
        # @param StandardModelName: <p>单模型 API 的顶层标准模型名称。仅当 ListModelServiceId 包含一个模型服务且未配置 ModelServiceRoute 时可设置；多模型场景应在对应路由或降级条目中配置。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String

        attr_accessor :GatewayId, :Name, :SceneType, :RequestProtocol, :ListModelServiceId, :RouteList, :BasePath, :Description, :ModelServiceRoute, :MatchHeaders, :EnableCrossServiceFallback, :CrossServiceFallbackConfig, :TagFilter, :LogConfig, :MaxDocumentsConfig, :SensitiveWordRoute, :PriorityScheduleConfig, :ModelNameRoute, :StandardModelName

        def initialize(gatewayid=nil, name=nil, scenetype=nil, requestprotocol=nil, listmodelserviceid=nil, routelist=nil, basepath=nil, description=nil, modelserviceroute=nil, matchheaders=nil, enablecrossservicefallback=nil, crossservicefallbackconfig=nil, tagfilter=nil, logconfig=nil, maxdocumentsconfig=nil, sensitivewordroute=nil, priorityscheduleconfig=nil, modelnameroute=nil, standardmodelname=nil)
          @GatewayId = gatewayid
          @Name = name
          @SceneType = scenetype
          @RequestProtocol = requestprotocol
          @ListModelServiceId = listmodelserviceid
          @RouteList = routelist
          @BasePath = basepath
          @Description = description
          @ModelServiceRoute = modelserviceroute
          @MatchHeaders = matchheaders
          @EnableCrossServiceFallback = enablecrossservicefallback
          @CrossServiceFallbackConfig = crossservicefallbackconfig
          @TagFilter = tagfilter
          @LogConfig = logconfig
          @MaxDocumentsConfig = maxdocumentsconfig
          @SensitiveWordRoute = sensitivewordroute
          @PriorityScheduleConfig = priorityscheduleconfig
          @ModelNameRoute = modelnameroute
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @SceneType = params['SceneType']
          @RequestProtocol = params['RequestProtocol']
          @ListModelServiceId = params['ListModelServiceId']
          unless params['RouteList'].nil?
            @RouteList = []
            params['RouteList'].each do |i|
              defaultkongroute_tmp = DefaultKongRoute.new
              defaultkongroute_tmp.deserialize(i)
              @RouteList << defaultkongroute_tmp
            end
          end
          @BasePath = params['BasePath']
          @Description = params['Description']
          unless params['ModelServiceRoute'].nil?
            @ModelServiceRoute = CloudNativeAPIGatewayLLMModelServiceRoute.new
            @ModelServiceRoute.deserialize(params['ModelServiceRoute'])
          end
          unless params['MatchHeaders'].nil?
            @MatchHeaders = []
            params['MatchHeaders'].each do |i|
              aigwkvmatch_tmp = AIGWKVMatch.new
              aigwkvmatch_tmp.deserialize(i)
              @MatchHeaders << aigwkvmatch_tmp
            end
          end
          @EnableCrossServiceFallback = params['EnableCrossServiceFallback']
          unless params['CrossServiceFallbackConfig'].nil?
            @CrossServiceFallbackConfig = AIGWCrossServiceFallbackConfig.new
            @CrossServiceFallbackConfig.deserialize(params['CrossServiceFallbackConfig'])
          end
          unless params['TagFilter'].nil?
            @TagFilter = AIGWTagFilter.new
            @TagFilter.deserialize(params['TagFilter'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['MaxDocumentsConfig'].nil?
            @MaxDocumentsConfig = AIGWRerankMaxDocumentsConfig.new
            @MaxDocumentsConfig.deserialize(params['MaxDocumentsConfig'])
          end
          unless params['SensitiveWordRoute'].nil?
            @SensitiveWordRoute = AIGWSensitiveWordRoute.new
            @SensitiveWordRoute.deserialize(params['SensitiveWordRoute'])
          end
          unless params['PriorityScheduleConfig'].nil?
            @PriorityScheduleConfig = AIGWPriorityScheduleConfig.new
            @PriorityScheduleConfig.deserialize(params['PriorityScheduleConfig'])
          end
          unless params['ModelNameRoute'].nil?
            @ModelNameRoute = AIGWModelNameRoute.new
            @ModelNameRoute.deserialize(params['ModelNameRoute'])
          end
          @StandardModelName = params['StandardModelName']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelAPI返回参数结构体
      class CreateCloudNativeAPIGatewayLLMModelAPIResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功。</p>
        # @type Result: Boolean
        # @param ModelAPIId: <p>模型 API ID，全局唯一标识。</p>
        # @type ModelAPIId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :ModelAPIId, :RequestId

        def initialize(result=nil, modelapiid=nil, requestid=nil)
          @Result = result
          @ModelAPIId = modelapiid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @ModelAPIId = params['ModelAPIId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelPrice请求参数结构体
      class CreateCloudNativeAPIGatewayLLMModelPriceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Provider: <p>模型提供商的Type类型</p>
        # @type Provider: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param PriceType: <p>单价类型支持 Fixed、Tiered、TimeBased，多模态计价仅支持 Fixed。</p>
        # @type PriceType: String
        # @param PriceUnit: <p>计价单位支持 Per1KTokens、Per1MTokens、PerSecond、PerMinute、Per1KCharacters、Per10KCharacters、PerImage、PerRequest、PerCredit（按积分），新格式的所有计费项共用目录 PriceUnits 中的一个单位。</p>
        # @type PriceUnit: String
        # @param Currency: <p>模型单价货币类型</p><p>枚举值：</p><ul><li>CNY： 人民币</li></ul><p>当前仅支持CNY</p>
        # @type Currency: String
        # @param CustomProviderName: <p>自定义供应商名称</p>
        # @type CustomProviderName: String
        # @param CustomProviderId: <p>自定义供应商 ID。只有 provider- 前缀才绑定；不传或空串表示不绑定。其他取值忽略，不落库、不下发。</p>
        # @type CustomProviderId: String
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param CachedInputPrice: <p>缓存命中模型输入单价</p>
        # @type CachedInputPrice: String
        # @param Tiers: <p>模型阶梯价</p>
        # @type Tiers: Array
        # @param TimePeriods: <p>分时段计价配置</p>
        # @type TimePeriods: Array
        # @param DefaultPrice: <p>分时段计价未命中任意时间段时的默认单价</p>
        # @type DefaultPrice: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelPriceDefaultPrice`
        # @param ExtParams: <p>额外参数</p>
        # @type ExtParams: Array
        # @param SceneType: <p>模型场景支持 Chat、Embedding、Rerank、Video、ASR、TTS、Image，多模态创建时使用目录返回的场景。</p>
        # @type SceneType: String
        # @param CatalogId: <p>目录接口返回的稳定ID；新ID为32位无连字符UUID，兼容历史ID，上限64字符。多模态创建必填。</p>
        # @type CatalogId: String
        # @param CatalogVersion: <p>启用中的目录版本，多模态创建时必填。</p>
        # @type CatalogVersion: Integer
        # @param PriceItems: <p>多模态创建时填写 1 至 256 个目录计费项及单价，序列化后最多 65535 字节。</p>
        # @type PriceItems: Array

        attr_accessor :GatewayId, :Provider, :ModelName, :PriceType, :PriceUnit, :Currency, :CustomProviderName, :CustomProviderId, :InputPrice, :OutputPrice, :CachedInputPrice, :Tiers, :TimePeriods, :DefaultPrice, :ExtParams, :SceneType, :CatalogId, :CatalogVersion, :PriceItems

        def initialize(gatewayid=nil, provider=nil, modelname=nil, pricetype=nil, priceunit=nil, currency=nil, customprovidername=nil, customproviderid=nil, inputprice=nil, outputprice=nil, cachedinputprice=nil, tiers=nil, timeperiods=nil, defaultprice=nil, extparams=nil, scenetype=nil, catalogid=nil, catalogversion=nil, priceitems=nil)
          @GatewayId = gatewayid
          @Provider = provider
          @ModelName = modelname
          @PriceType = pricetype
          @PriceUnit = priceunit
          @Currency = currency
          @CustomProviderName = customprovidername
          @CustomProviderId = customproviderid
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @CachedInputPrice = cachedinputprice
          @Tiers = tiers
          @TimePeriods = timeperiods
          @DefaultPrice = defaultprice
          @ExtParams = extparams
          @SceneType = scenetype
          @CatalogId = catalogid
          @CatalogVersion = catalogversion
          @PriceItems = priceitems
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Provider = params['Provider']
          @ModelName = params['ModelName']
          @PriceType = params['PriceType']
          @PriceUnit = params['PriceUnit']
          @Currency = params['Currency']
          @CustomProviderName = params['CustomProviderName']
          @CustomProviderId = params['CustomProviderId']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @CachedInputPrice = params['CachedInputPrice']
          unless params['Tiers'].nil?
            @Tiers = []
            params['Tiers'].each do |i|
              aigwllmmodelpricetier_tmp = AIGWLLMModelPriceTier.new
              aigwllmmodelpricetier_tmp.deserialize(i)
              @Tiers << aigwllmmodelpricetier_tmp
            end
          end
          unless params['TimePeriods'].nil?
            @TimePeriods = []
            params['TimePeriods'].each do |i|
              aigwmodelpricetimeperioditem_tmp = AIGWModelPriceTimePeriodItem.new
              aigwmodelpricetimeperioditem_tmp.deserialize(i)
              @TimePeriods << aigwmodelpricetimeperioditem_tmp
            end
          end
          unless params['DefaultPrice'].nil?
            @DefaultPrice = AIGWModelPriceDefaultPrice.new
            @DefaultPrice.deserialize(params['DefaultPrice'])
          end
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          @SceneType = params['SceneType']
          @CatalogId = params['CatalogId']
          @CatalogVersion = params['CatalogVersion']
          unless params['PriceItems'].nil?
            @PriceItems = []
            params['PriceItems'].each do |i|
              aigwllmmodelpricebillingitem_tmp = AIGWLLMModelPriceBillingItem.new
              aigwllmmodelpricebillingitem_tmp.deserialize(i)
              @PriceItems << aigwllmmodelpricebillingitem_tmp
            end
          end
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelPrice返回参数结构体
      class CreateCloudNativeAPIGatewayLLMModelPriceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建模型单价配置结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMModelPriceCreationResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMModelPriceCreationResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelService请求参数结构体
      class CreateCloudNativeAPIGatewayLLMModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param Name: <p>服务名称，最长60个字符，支持中英文大小写、数字及分隔符（“-”、“_”)，不能以数字和分隔符开头，不能以分隔符结尾。</p>
        # @type Name: String
        # @param ServiceType: <p>服务类型。目前仅支持 LLMService。枚举值：LLMService： 大语言模型服务</p>
        # @type ServiceType: String
        # @param ModelProvider: <p>选择模型提供商, 选项：OpenAI、Anthropic、Azure OpenAI等。</p>
        # @type ModelProvider: String
        # @param ModelProtocol: <p>API协议标准，根据供应商动态变化：OpenAI→OpenAI/v1，Anthropic→Anthropic/v1等</p>
        # @type ModelProtocol: String
        # @param ModelSelector: <p>模型选择方式，选项：Specify（指定模型）、PassThrough（透传请求模型）。</p>
        # @type ModelSelector: String
        # @param SecretKeyIds: <p>LLM 厂商颁发的认证信息 token 。</p>
        # @type SecretKeyIds: Array
        # @param DefaultModel: <p>默认模型，模型选择方式为 Specify 时必填。</p>
        # @type DefaultModel: String
        # @param EnableModelFallback: <p>开启模型降级，模型选择方式为 Specify 时必填。</p>
        # @type EnableModelFallback: Boolean
        # @param ModelFallbackRule: <p>可以配置备用模型规则，EnableSpecifyModelFallbackxa0为 true 时必填。</p>
        # @type ModelFallbackRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>开启模型参数校验，是否校验客户端传递的 model 参数,xa0模型选择方式为 PassThrough 时必填</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>模型检验信息，EnableModelParamCheckxa0为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
        # @param Description: <p>描述。</p>
        # @type Description: String
        # @param UpstreamURL: <p>服务提供商自定义 url</p>
        # @type UpstreamURL: String
        # @param ConnectTimeout: <p>连接超时时间取值范围：[1, 3600000]单位：毫秒默认值：10000</p>
        # @type ConnectTimeout: Integer
        # @param WriteTimeout: <p>写入超时时间取值范围：[1, 3600000]单位：毫秒默认值：60000</p>
        # @type WriteTimeout: Integer
        # @param ReadTimeout: <p>读取超时时间取值范围：[1, 3600000]单位：毫秒默认值：60000</p>
        # @type ReadTimeout: Integer
        # @param Retries: <p>重试次数取值范围：[0, 5]单位：次默认值：0</p>
        # @type Retries: Integer
        # @param UpstreamUrlMode: <p>路径拼接模式枚举值：FixedPath： 固定地址AutoConcat： 自动拼接</p>
        # @type UpstreamUrlMode: String
        # @param SNI: <p>sni</p>
        # @type SNI: String
        # @param QuotaLimit: <p>模型服务级别的配额上限（RPM/TPM）。需要网关版本 ≥ 3.9.4。</p>
        # @type QuotaLimit: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMQuotaLimit`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param ModelRewriteRules: <p>参数改写规则</p>
        # @type ModelRewriteRules: Array
        # @param CustomProviderName: <p>模型自定义供应商名称</p>
        # @type CustomProviderName: String
        # @param CustomProviderId: <p>模型自定义供应商 ID</p>
        # @type CustomProviderId: String
        # @param ExternalInstanceId: <p>外部服务来源ID</p>
        # @type ExternalInstanceId: String
        # @param ExtParams: <p>其他参数</p>
        # @type ExtParams: Array
        # @param KeyRotationEnabled: <p>密钥轮转开关</p>
        # @type KeyRotationEnabled: Boolean
        # @param KeyRotationPeriodDays: <p>密钥轮转周期单位：天数</p>
        # @type KeyRotationPeriodDays: Integer
        # @param SourceId: <p>来源服务 ID。</p>
        # @type SourceId: String
        # @param Namespace: <p>命名空间。</p>
        # @type Namespace: String
        # @param ServiceName: <p>服务名称。</p>
        # @type ServiceName: String
        # @param Protocol: <p>协议类型，如 OpenAI、Custom。</p>
        # @type Protocol: String
        # @param LoadBalanceConfig: <p>负载均衡配置</p>
        # @type LoadBalanceConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLoadBalanceConfig`
        # @param SmartBalance: <p>智能负载均衡配置</p>
        # @type SmartBalance: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSmartBalanceConfig`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLengthLimitConfig`

        attr_accessor :GatewayId, :Name, :ServiceType, :ModelProvider, :ModelProtocol, :ModelSelector, :SecretKeyIds, :DefaultModel, :EnableModelFallback, :ModelFallbackRule, :EnableModelParamCheck, :ModelParamCheckRule, :Description, :UpstreamURL, :ConnectTimeout, :WriteTimeout, :ReadTimeout, :Retries, :UpstreamUrlMode, :SNI, :QuotaLimit, :Tags, :ModelRewriteRules, :CustomProviderName, :CustomProviderId, :ExternalInstanceId, :ExtParams, :KeyRotationEnabled, :KeyRotationPeriodDays, :SourceId, :Namespace, :ServiceName, :Protocol, :LoadBalanceConfig, :SmartBalance, :LengthLimitConfig

        def initialize(gatewayid=nil, name=nil, servicetype=nil, modelprovider=nil, modelprotocol=nil, modelselector=nil, secretkeyids=nil, defaultmodel=nil, enablemodelfallback=nil, modelfallbackrule=nil, enablemodelparamcheck=nil, modelparamcheckrule=nil, description=nil, upstreamurl=nil, connecttimeout=nil, writetimeout=nil, readtimeout=nil, retries=nil, upstreamurlmode=nil, sni=nil, quotalimit=nil, tags=nil, modelrewriterules=nil, customprovidername=nil, customproviderid=nil, externalinstanceid=nil, extparams=nil, keyrotationenabled=nil, keyrotationperioddays=nil, sourceid=nil, namespace=nil, servicename=nil, protocol=nil, loadbalanceconfig=nil, smartbalance=nil, lengthlimitconfig=nil)
          @GatewayId = gatewayid
          @Name = name
          @ServiceType = servicetype
          @ModelProvider = modelprovider
          @ModelProtocol = modelprotocol
          @ModelSelector = modelselector
          @SecretKeyIds = secretkeyids
          @DefaultModel = defaultmodel
          @EnableModelFallback = enablemodelfallback
          @ModelFallbackRule = modelfallbackrule
          @EnableModelParamCheck = enablemodelparamcheck
          @ModelParamCheckRule = modelparamcheckrule
          @Description = description
          @UpstreamURL = upstreamurl
          @ConnectTimeout = connecttimeout
          @WriteTimeout = writetimeout
          @ReadTimeout = readtimeout
          @Retries = retries
          @UpstreamUrlMode = upstreamurlmode
          @SNI = sni
          @QuotaLimit = quotalimit
          @Tags = tags
          @ModelRewriteRules = modelrewriterules
          @CustomProviderName = customprovidername
          @CustomProviderId = customproviderid
          @ExternalInstanceId = externalinstanceid
          @ExtParams = extparams
          @KeyRotationEnabled = keyrotationenabled
          @KeyRotationPeriodDays = keyrotationperioddays
          @SourceId = sourceid
          @Namespace = namespace
          @ServiceName = servicename
          @Protocol = protocol
          @LoadBalanceConfig = loadbalanceconfig
          @SmartBalance = smartbalance
          @LengthLimitConfig = lengthlimitconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @ServiceType = params['ServiceType']
          @ModelProvider = params['ModelProvider']
          @ModelProtocol = params['ModelProtocol']
          @ModelSelector = params['ModelSelector']
          @SecretKeyIds = params['SecretKeyIds']
          @DefaultModel = params['DefaultModel']
          @EnableModelFallback = params['EnableModelFallback']
          unless params['ModelFallbackRule'].nil?
            @ModelFallbackRule = CloudNativeAPIGatewayLLMModelFallbackRule.new
            @ModelFallbackRule.deserialize(params['ModelFallbackRule'])
          end
          @EnableModelParamCheck = params['EnableModelParamCheck']
          unless params['ModelParamCheckRule'].nil?
            @ModelParamCheckRule = CloudNativeAPIGatewayLLMModelParamCheckInfo.new
            @ModelParamCheckRule.deserialize(params['ModelParamCheckRule'])
          end
          @Description = params['Description']
          @UpstreamURL = params['UpstreamURL']
          @ConnectTimeout = params['ConnectTimeout']
          @WriteTimeout = params['WriteTimeout']
          @ReadTimeout = params['ReadTimeout']
          @Retries = params['Retries']
          @UpstreamUrlMode = params['UpstreamUrlMode']
          @SNI = params['SNI']
          unless params['QuotaLimit'].nil?
            @QuotaLimit = AIGWLLMQuotaLimit.new
            @QuotaLimit.deserialize(params['QuotaLimit'])
          end
          @Tags = params['Tags']
          unless params['ModelRewriteRules'].nil?
            @ModelRewriteRules = []
            params['ModelRewriteRules'].each do |i|
              aigwmodelrewriterule_tmp = AIGWModelRewriteRule.new
              aigwmodelrewriterule_tmp.deserialize(i)
              @ModelRewriteRules << aigwmodelrewriterule_tmp
            end
          end
          @CustomProviderName = params['CustomProviderName']
          @CustomProviderId = params['CustomProviderId']
          @ExternalInstanceId = params['ExternalInstanceId']
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @KeyRotationPeriodDays = params['KeyRotationPeriodDays']
          @SourceId = params['SourceId']
          @Namespace = params['Namespace']
          @ServiceName = params['ServiceName']
          @Protocol = params['Protocol']
          unless params['LoadBalanceConfig'].nil?
            @LoadBalanceConfig = AIGWLoadBalanceConfig.new
            @LoadBalanceConfig.deserialize(params['LoadBalanceConfig'])
          end
          unless params['SmartBalance'].nil?
            @SmartBalance = AIGWSmartBalanceConfig.new
            @SmartBalance.deserialize(params['SmartBalance'])
          end
          unless params['LengthLimitConfig'].nil?
            @LengthLimitConfig = AIGWLengthLimitConfig.new
            @LengthLimitConfig.deserialize(params['LengthLimitConfig'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayLLMModelService返回参数结构体
      class CreateCloudNativeAPIGatewayLLMModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功</p>
        # @type Result: Boolean
        # @param ModelServiceId: <p>模型服务 ID，全局唯一标识。</p>
        # @type ModelServiceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :ModelServiceId, :RequestId

        def initialize(result=nil, modelserviceid=nil, requestid=nil)
          @Result = result
          @ModelServiceId = modelserviceid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @ModelServiceId = params['ModelServiceId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayMCPRoute请求参数结构体
      class CreateCloudNativeAPIGatewayMCPRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param HeaderMatch: <p>Header匹配规则</p>
        # @type HeaderMatch: Array
        # @param Methods: <p>http method</p>
        # @type Methods: Array
        # @param Name: <p>路由名称</p>
        # @type Name: String
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param PathMatchType: <p>路径匹配规则</p><p>枚举值：</p><ul><li>Exact： 精确</li><li>Prefix： 前缀</li><li>Regex： 正则</li></ul>
        # @type PathMatchType: String
        # @param Priority: <p>route优先级</p>
        # @type Priority: Integer

        attr_accessor :GatewayId, :ServerId, :Description, :HeaderMatch, :Methods, :Name, :Path, :PathMatchType, :Priority

        def initialize(gatewayid=nil, serverid=nil, description=nil, headermatch=nil, methods=nil, name=nil, path=nil, pathmatchtype=nil, priority=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Description = description
          @HeaderMatch = headermatch
          @Methods = methods
          @Name = name
          @Path = path
          @PathMatchType = pathmatchtype
          @Priority = priority
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Description = params['Description']
          unless params['HeaderMatch'].nil?
            @HeaderMatch = []
            params['HeaderMatch'].each do |i|
              aigwheaderrule_tmp = AIGWHeaderRule.new
              aigwheaderrule_tmp.deserialize(i)
              @HeaderMatch << aigwheaderrule_tmp
            end
          end
          @Methods = params['Methods']
          @Name = params['Name']
          @Path = params['Path']
          @PathMatchType = params['PathMatchType']
          @Priority = params['Priority']
        end
      end

      # CreateCloudNativeAPIGatewayMCPRoute返回参数结构体
      class CreateCloudNativeAPIGatewayMCPRouteResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCreateMCPRouteResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWCreateMCPRouteResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayMCPServer请求参数结构体
      class CreateCloudNativeAPIGatewayMCPServerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param DisplayName: <p>展示名字</p>
        # @type DisplayName: String
        # @param ServerType: <p>MCP服务类型</p><p>枚举值：</p><ul><li>MCP： MCP</li><li>Rest2MCP： Rest2MCP</li><li>Database： Database</li></ul>
        # @type ServerType: String
        # @param Transport: <p>传输协议：StreamableHttp或SSE</p><p>枚举值：</p><ul><li>StreamableHttp： Streamable HTTP</li><li>SSE： Server-Sent Events</li></ul>
        # @type Transport: String
        # @param UpstreamType: <p>后端类型</p><p>枚举值：</p><ul><li>MCPRegistry： mcp 注册中心</li><li>Registry： 普通注册中心</li><li>HostIP： 域名或ip</li><li>VirtualMCPServer： 虚拟MCPServer</li><li>DNS： 私有域名</li><li>Kubernetes： Kubernetes服务</li><li>Database： 数据库</li></ul>
        # @type UpstreamType: String
        # @param UpstreamInfo: <p>注册中心来源信息</p>
        # @type UpstreamInfo: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPUpstreamInfo`
        # @param SessionConfig: <p>会话配置</p>
        # @type SessionConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPSessionConfig`
        # @param Timeout: <p>超时时间，单位ms，最大60000</p>
        # @type Timeout: Integer
        # @param RetryCount: <p>重试次数，最大3次</p>
        # @type RetryCount: Integer
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param EnableHealthCheck: <p>是否启用健康检查</p>
        # @type EnableHealthCheck: Boolean
        # @param HealthCheck: <p>健康检查配置</p>
        # @type HealthCheck: :class:`Tencentcloud::Cngw.v20230418.models.AIGWHealthCheckSetting`
        # @param PreserveHost: <p>是否开启保留原Host功能</p>
        # @type PreserveHost: Boolean
        # @param LogConfig: <p>日志采集配置</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param ParamRewriteConfig: <p>服务级参数改写规则</p>
        # @type ParamRewriteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerParamRewriteConfig`
        # @param ResponseContentType: <p>Rest2MCP类型服务的响应格式</p><p>枚举值：</p><ul><li>text/event-stream： 流式传输</li><li>application/json： json格式</li></ul>
        # @type ResponseContentType: String
        # @param MappingConfig: <p>数据库映射配置</p>
        # @type MappingConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWDBMappingConfig`

        attr_accessor :GatewayId, :Name, :DisplayName, :ServerType, :Transport, :UpstreamType, :UpstreamInfo, :SessionConfig, :Timeout, :RetryCount, :Description, :EnableHealthCheck, :HealthCheck, :PreserveHost, :LogConfig, :ParamRewriteConfig, :ResponseContentType, :MappingConfig

        def initialize(gatewayid=nil, name=nil, displayname=nil, servertype=nil, transport=nil, upstreamtype=nil, upstreaminfo=nil, sessionconfig=nil, timeout=nil, retrycount=nil, description=nil, enablehealthcheck=nil, healthcheck=nil, preservehost=nil, logconfig=nil, paramrewriteconfig=nil, responsecontenttype=nil, mappingconfig=nil)
          @GatewayId = gatewayid
          @Name = name
          @DisplayName = displayname
          @ServerType = servertype
          @Transport = transport
          @UpstreamType = upstreamtype
          @UpstreamInfo = upstreaminfo
          @SessionConfig = sessionconfig
          @Timeout = timeout
          @RetryCount = retrycount
          @Description = description
          @EnableHealthCheck = enablehealthcheck
          @HealthCheck = healthcheck
          @PreserveHost = preservehost
          @LogConfig = logconfig
          @ParamRewriteConfig = paramrewriteconfig
          @ResponseContentType = responsecontenttype
          @MappingConfig = mappingconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @DisplayName = params['DisplayName']
          @ServerType = params['ServerType']
          @Transport = params['Transport']
          @UpstreamType = params['UpstreamType']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = AIGWMCPUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          unless params['SessionConfig'].nil?
            @SessionConfig = AIGWMCPSessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
          @Timeout = params['Timeout']
          @RetryCount = params['RetryCount']
          @Description = params['Description']
          @EnableHealthCheck = params['EnableHealthCheck']
          unless params['HealthCheck'].nil?
            @HealthCheck = AIGWHealthCheckSetting.new
            @HealthCheck.deserialize(params['HealthCheck'])
          end
          @PreserveHost = params['PreserveHost']
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['ParamRewriteConfig'].nil?
            @ParamRewriteConfig = AIGWMCPServerParamRewriteConfig.new
            @ParamRewriteConfig.deserialize(params['ParamRewriteConfig'])
          end
          @ResponseContentType = params['ResponseContentType']
          unless params['MappingConfig'].nil?
            @MappingConfig = AIGWDBMappingConfig.new
            @MappingConfig.deserialize(params['MappingConfig'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayMCPServer返回参数结构体
      class CreateCloudNativeAPIGatewayMCPServerResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayMCPToolGroup请求参数结构体
      class CreateCloudNativeAPIGatewayMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param DisplayName: <p>MCP分组的展示名称</p>
        # @type DisplayName: String
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param Name: <p>MCP 分组名称</p>
        # @type Name: String
        # @param ConflictStrategy: <p>Tool名称冲突处理策略</p><p>枚举值：</p><ul><li>AutoPrefix： 分组内已有的同名tool时自动增加MCP 名称作为前缀</li><li>Reject： 不允许存在同名的Tool</li></ul>
        # @type ConflictStrategy: String
        # @param Description: <p>MCP分组描述</p>
        # @type Description: String
        # @param ToolCountLimit: <p>MCP 分组内的允许的最大工具数量</p><p>取值范围：[1, 100]</p>
        # @type ToolCountLimit: Integer

        attr_accessor :DisplayName, :GatewayId, :Name, :ConflictStrategy, :Description, :ToolCountLimit

        def initialize(displayname=nil, gatewayid=nil, name=nil, conflictstrategy=nil, description=nil, toolcountlimit=nil)
          @DisplayName = displayname
          @GatewayId = gatewayid
          @Name = name
          @ConflictStrategy = conflictstrategy
          @Description = description
          @ToolCountLimit = toolcountlimit
        end

        def deserialize(params)
          @DisplayName = params['DisplayName']
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @ConflictStrategy = params['ConflictStrategy']
          @Description = params['Description']
          @ToolCountLimit = params['ToolCountLimit']
        end
      end

      # CreateCloudNativeAPIGatewayMCPToolGroup返回参数结构体
      class CreateCloudNativeAPIGatewayMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP Tool分组的创建结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayMCPTool请求参数结构体
      class CreateCloudNativeAPIGatewayMCPToolRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP Server Id</p>
        # @type ServerId: String
        # @param ContentType: <p>内容类型</p>
        # @type ContentType: String
        # @param Name: <p>名字</p>
        # @type Name: String
        # @param Method: <p>方法</p><p>枚举值：</p><ul><li>GET： GET</li><li>POST： POST</li><li>PUT： PUT</li><li>DELETE： DELETE</li><li>PATCH： PATCH</li></ul>
        # @type Method: String
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param DisplayName: <p>展示名字</p>
        # @type DisplayName: String
        # @param ServiceId: <p>服务 id</p>
        # @type ServiceId: String
        # @param InputParams: <p>输入</p>
        # @type InputParams: Array
        # @param Description: <p>描述</p>
        # @type Description: String

        attr_accessor :GatewayId, :ServerId, :ContentType, :Name, :Method, :Path, :DisplayName, :ServiceId, :InputParams, :Description

        def initialize(gatewayid=nil, serverid=nil, contenttype=nil, name=nil, method=nil, path=nil, displayname=nil, serviceid=nil, inputparams=nil, description=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ContentType = contenttype
          @Name = name
          @Method = method
          @Path = path
          @DisplayName = displayname
          @ServiceId = serviceid
          @InputParams = inputparams
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ContentType = params['ContentType']
          @Name = params['Name']
          @Method = params['Method']
          @Path = params['Path']
          @DisplayName = params['DisplayName']
          @ServiceId = params['ServiceId']
          unless params['InputParams'].nil?
            @InputParams = []
            params['InputParams'].each do |i|
              cnapigwmcptoolparam_tmp = CNAPIGwMCPToolParam.new
              cnapigwmcptoolparam_tmp.deserialize(i)
              @InputParams << cnapigwmcptoolparam_tmp
            end
          end
          @Description = params['Description']
        end
      end

      # CreateCloudNativeAPIGatewayMCPTool返回参数结构体
      class CreateCloudNativeAPIGatewayMCPToolResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGateway请求参数结构体
      class CreateCloudNativeAPIGatewayRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>云原生API网关名字, 最多支持60个字符。</p>
        # @type Name: String
        # @param Type: <p>云原生API网关类型, 目前只支持kong。</p>
        # @type Type: String
        # @param GatewayVersion: <p>云原生API网关版本。参考值：</p><ul><li>2.4.1</li><li>2.5.1</li></ul>
        # @type GatewayVersion: String
        # @param NodeConfig: <p>云原生API网关节点配置。</p>
        # @type NodeConfig: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayNodeConfig`
        # @param VpcConfig: <p>云原生API网关vpc配置。</p>
        # @type VpcConfig: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayVpcConfig`
        # @param Description: <p>云原生API网关描述信息, 最多支持120个字符。</p>
        # @type Description: String
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param EnableCls: <p>是否开启 CLS 日志。默认值：fasle</p>
        # @type EnableCls: Boolean
        # @param FeatureVersion: <p>产品版本</p><p>枚举值：</p><ul><li>STANDARD： 标准版</li><li>PROFESSIONAL： 专业版</li></ul>
        # @type FeatureVersion: String
        # @param InternetMaxBandwidthOut: <p>公网出流量带宽，[1,2048]Mbps</p>
        # @type InternetMaxBandwidthOut: Integer
        # @param EngineRegion: <p>实例实际的地域信息，默认值：ap-guangzhou</p>
        # @type EngineRegion: String
        # @param IngressClassName: <p>ingress Class名称</p>
        # @type IngressClassName: String
        # @param TradeType: <p>付费类型。参考值：<br>0：后付费（默认值）<br>1：预付费（接口暂不支持创建预付费实例）</p>
        # @type TradeType: Integer
        # @param InternetConfig: <p>公网相关配置</p>
        # @type InternetConfig: :class:`Tencentcloud::Cngw.v20230418.models.InternetConfig`
        # @param PromId: <p>关联的prometheus ID</p>
        # @type PromId: String
        # @param EnableHttpPort: <p>是否开启HTTP 80 端口访问</p>
        # @type EnableHttpPort: Boolean

        attr_accessor :Name, :Type, :GatewayVersion, :NodeConfig, :VpcConfig, :Description, :Tags, :EnableCls, :FeatureVersion, :InternetMaxBandwidthOut, :EngineRegion, :IngressClassName, :TradeType, :InternetConfig, :PromId, :EnableHttpPort

        def initialize(name=nil, type=nil, gatewayversion=nil, nodeconfig=nil, vpcconfig=nil, description=nil, tags=nil, enablecls=nil, featureversion=nil, internetmaxbandwidthout=nil, engineregion=nil, ingressclassname=nil, tradetype=nil, internetconfig=nil, promid=nil, enablehttpport=nil)
          @Name = name
          @Type = type
          @GatewayVersion = gatewayversion
          @NodeConfig = nodeconfig
          @VpcConfig = vpcconfig
          @Description = description
          @Tags = tags
          @EnableCls = enablecls
          @FeatureVersion = featureversion
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @EngineRegion = engineregion
          @IngressClassName = ingressclassname
          @TradeType = tradetype
          @InternetConfig = internetconfig
          @PromId = promid
          @EnableHttpPort = enablehttpport
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @GatewayVersion = params['GatewayVersion']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
          unless params['VpcConfig'].nil?
            @VpcConfig = CloudNativeAPIGatewayVpcConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
          @Description = params['Description']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @Tags << instancetaginfo_tmp
            end
          end
          @EnableCls = params['EnableCls']
          @FeatureVersion = params['FeatureVersion']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @EngineRegion = params['EngineRegion']
          @IngressClassName = params['IngressClassName']
          @TradeType = params['TradeType']
          unless params['InternetConfig'].nil?
            @InternetConfig = InternetConfig.new
            @InternetConfig.deserialize(params['InternetConfig'])
          end
          @PromId = params['PromId']
          @EnableHttpPort = params['EnableHttpPort']
        end
      end

      # CreateCloudNativeAPIGateway返回参数结构体
      class CreateCloudNativeAPIGatewayResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建云原生API网关实例响应结果。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CreateCloudNativeAPIGatewayResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CreateCloudNativeAPIGatewayResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建云原生API网关响应结果。
      class CreateCloudNativeAPIGatewayResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关ID。
        # @type GatewayId: String
        # @param Status: 云原生网关状态。
        # @type Status: String
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :GatewayId, :Status, :TaskId

        def initialize(gatewayid=nil, status=nil, taskid=nil)
          @GatewayId = gatewayid
          @Status = status
          @TaskId = taskid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Status = params['Status']
          @TaskId = params['TaskId']
        end
      end

      # CreateCloudNativeAPIGatewaySecretKey请求参数结构体
      class CreateCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param GenerateType: <p>密钥生成方式。</p><p>枚举值：</p><ul><li>System：系统自动生成</li><li>Custom：用户自定义（需传 SecretValue）</li><li>KMS：使用 KMS 密钥（需传 KmsKeyName 与 KmsKeyVersion）</li></ul>
        # @type GenerateType: String
        # @param Name: <p>密钥名称，2-60 字符。</p>
        # @type Name: String
        # @param ResourceType: <p>密钥归属资源类型。</p><p>枚举值：</p><ul><li>Consumer：消费者</li><li>ModelService：模型服务</li></ul>
        # @type ResourceType: String
        # @param SecretType: <p>密钥协议类型。</p><p>枚举值：</p><ul><li>ApiKey</li><li>Basic</li><li>Hmac</li><li>OAuth2</li><li>JWT</li></ul>
        # @type SecretType: String
        # @param Description: <p>密钥描述。最长 200 字符。</p>
        # @type Description: String
        # @param JWTCredentialConfig: <p>JWT凭证配置</p>
        # @type JWTCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWJWTCredentialConfig`
        # @param KmsKeyName: <p>KMS 密钥名称。GenerateType=KMS 时必填。</p>
        # @type KmsKeyName: String
        # @param KmsKeyVersion: <p>KMS 密钥版本。GenerateType=KMS 时必填。</p>
        # @type KmsKeyVersion: String
        # @param OAuthCredentialConfig: <p>OAuth2.0凭证配置</p>
        # @type OAuthCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOAuthCredentialConfig`
        # @param OIDCCredentialConfig: <p>OIDC凭证配置</p>
        # @type OIDCCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOIDCCredentialConfig`
        # @param Provider: <p>第三方平台类型</p><p>枚举值：</p><ul><li>Dify： Dify平台</li></ul>
        # @type Provider: String
        # @param SecretValue: <p>密钥值，长度 8-256。GenerateType=Custom 时必填。</p>
        # @type SecretValue: String
        # @param AKSKCredentialConfig: <p>AK/SK凭证配置</p>
        # @type AKSKCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWAKSKCredentialConfig`
        # @param CAMCredentialConfig: <p>CAM凭证配置</p>
        # @type CAMCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCAMCredentialConfig`
        # @param BearerTokenCredentialConfig: <p>Bearer Token凭证配置</p>
        # @type BearerTokenCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWBearerTokenCredentialConfig`
        # @param CustomHeaderCredentialConfig: <p>自定义Header凭证配置</p>
        # @type CustomHeaderCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCustomHeaderCredentialConfig`
        # @param QueryParamCredentialConfig: <p>自定义Query参数凭证配置</p>
        # @type QueryParamCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWQueryParamCredentialConfig`
        # @param BasicCredentialConfig: <p>Basic Auth凭证配置</p>
        # @type BasicCredentialConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWBasicCredentialConfig`
        # @param Validity: <p>消费者私有 API Key 有效期配置，仅网关版本 &gt;= 3.9.9 支持。省略时默认 90 天、Asia/Shanghai（可受服务端策略限制）；旧版本省略仍为永久，显式传入则拒绝。不可为 null；不接受客户端过期时间戳。 仅 ResourceType=Consumer 且 SecretType=ApiKey 可配置；KMS 有限期受服务端同步能力限制。</p>
        # @type Validity: :class:`Tencentcloud::Cngw.v20230418.models.APIKeyValidity`

        attr_accessor :GatewayId, :GenerateType, :Name, :ResourceType, :SecretType, :Description, :JWTCredentialConfig, :KmsKeyName, :KmsKeyVersion, :OAuthCredentialConfig, :OIDCCredentialConfig, :Provider, :SecretValue, :AKSKCredentialConfig, :CAMCredentialConfig, :BearerTokenCredentialConfig, :CustomHeaderCredentialConfig, :QueryParamCredentialConfig, :BasicCredentialConfig, :Validity

        def initialize(gatewayid=nil, generatetype=nil, name=nil, resourcetype=nil, secrettype=nil, description=nil, jwtcredentialconfig=nil, kmskeyname=nil, kmskeyversion=nil, oauthcredentialconfig=nil, oidccredentialconfig=nil, provider=nil, secretvalue=nil, akskcredentialconfig=nil, camcredentialconfig=nil, bearertokencredentialconfig=nil, customheadercredentialconfig=nil, queryparamcredentialconfig=nil, basiccredentialconfig=nil, validity=nil)
          @GatewayId = gatewayid
          @GenerateType = generatetype
          @Name = name
          @ResourceType = resourcetype
          @SecretType = secrettype
          @Description = description
          @JWTCredentialConfig = jwtcredentialconfig
          @KmsKeyName = kmskeyname
          @KmsKeyVersion = kmskeyversion
          @OAuthCredentialConfig = oauthcredentialconfig
          @OIDCCredentialConfig = oidccredentialconfig
          @Provider = provider
          @SecretValue = secretvalue
          @AKSKCredentialConfig = akskcredentialconfig
          @CAMCredentialConfig = camcredentialconfig
          @BearerTokenCredentialConfig = bearertokencredentialconfig
          @CustomHeaderCredentialConfig = customheadercredentialconfig
          @QueryParamCredentialConfig = queryparamcredentialconfig
          @BasicCredentialConfig = basiccredentialconfig
          @Validity = validity
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GenerateType = params['GenerateType']
          @Name = params['Name']
          @ResourceType = params['ResourceType']
          @SecretType = params['SecretType']
          @Description = params['Description']
          unless params['JWTCredentialConfig'].nil?
            @JWTCredentialConfig = AIGWJWTCredentialConfig.new
            @JWTCredentialConfig.deserialize(params['JWTCredentialConfig'])
          end
          @KmsKeyName = params['KmsKeyName']
          @KmsKeyVersion = params['KmsKeyVersion']
          unless params['OAuthCredentialConfig'].nil?
            @OAuthCredentialConfig = AIGWOAuthCredentialConfig.new
            @OAuthCredentialConfig.deserialize(params['OAuthCredentialConfig'])
          end
          unless params['OIDCCredentialConfig'].nil?
            @OIDCCredentialConfig = AIGWOIDCCredentialConfig.new
            @OIDCCredentialConfig.deserialize(params['OIDCCredentialConfig'])
          end
          @Provider = params['Provider']
          @SecretValue = params['SecretValue']
          unless params['AKSKCredentialConfig'].nil?
            @AKSKCredentialConfig = AIGWAKSKCredentialConfig.new
            @AKSKCredentialConfig.deserialize(params['AKSKCredentialConfig'])
          end
          unless params['CAMCredentialConfig'].nil?
            @CAMCredentialConfig = AIGWCAMCredentialConfig.new
            @CAMCredentialConfig.deserialize(params['CAMCredentialConfig'])
          end
          unless params['BearerTokenCredentialConfig'].nil?
            @BearerTokenCredentialConfig = AIGWBearerTokenCredentialConfig.new
            @BearerTokenCredentialConfig.deserialize(params['BearerTokenCredentialConfig'])
          end
          unless params['CustomHeaderCredentialConfig'].nil?
            @CustomHeaderCredentialConfig = AIGWCustomHeaderCredentialConfig.new
            @CustomHeaderCredentialConfig.deserialize(params['CustomHeaderCredentialConfig'])
          end
          unless params['QueryParamCredentialConfig'].nil?
            @QueryParamCredentialConfig = AIGWQueryParamCredentialConfig.new
            @QueryParamCredentialConfig.deserialize(params['QueryParamCredentialConfig'])
          end
          unless params['BasicCredentialConfig'].nil?
            @BasicCredentialConfig = AIGWBasicCredentialConfig.new
            @BasicCredentialConfig.deserialize(params['BasicCredentialConfig'])
          end
          unless params['Validity'].nil?
            @Validity = APIKeyValidity.new
            @Validity.deserialize(params['Validity'])
          end
        end
      end

      # CreateCloudNativeAPIGatewaySecretKey返回参数结构体
      class CreateCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果。包含成功标识与新建资源 ID。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwCreateCommonResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwCreateCommonResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateOrModifyCloudNativeAPIGatewayIPRestriction请求参数结构体
      class CreateOrModifyCloudNativeAPIGatewayIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param AddressList: cidr｜ip
        # @type AddressList: Array
        # @param Enabled: 是否启用插件
        # @type Enabled: Boolean
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param RestrictionType: 访问控制类型：whiteList｜blackList
        # @type RestrictionType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String

        attr_accessor :AddressList, :Enabled, :GatewayId, :RestrictionType, :SourceId, :SourceType

        def initialize(addresslist=nil, enabled=nil, gatewayid=nil, restrictiontype=nil, sourceid=nil, sourcetype=nil)
          @AddressList = addresslist
          @Enabled = enabled
          @GatewayId = gatewayid
          @RestrictionType = restrictiontype
          @SourceId = sourceid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @AddressList = params['AddressList']
          @Enabled = params['Enabled']
          @GatewayId = params['GatewayId']
          @RestrictionType = params['RestrictionType']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
        end
      end

      # CreateOrModifyCloudNativeAPIGatewayIPRestriction返回参数结构体
      class CreateOrModifyCloudNativeAPIGatewayIPRestrictionResponse < TencentCloud::Common::AbstractModel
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

      # 自定义安全护栏鉴权配置；不返回 API Key 明文
      class CustomGuardrailAuthConfig < TencentCloud::Common::AbstractModel
        # @param AuthType: <p>鉴权类型可取 none、api_key、hmac、oauth2。修改时省略已有凭据可继续使用。</p>
        # @type AuthType: String
        # @param HeaderName: <p>api_key 模式的鉴权 Header 名，例如 X-Audit-Key 或 Authorization。需为有效 Header 名；不能使用 Content-Type、Accept 或 x-cngw-audit- 前缀的保留名称。不建议使用 Host、Content-Length 等会影响 HTTP 协议语义的头。</p>
        # @type HeaderName: String
        # @param HasApiKey: <p>只读：是否已保存审核引擎鉴权密钥。不会返回密钥本身；修改时无需回传此字段。</p>
        # @type HasApiKey: Boolean

        attr_accessor :AuthType, :HeaderName, :HasApiKey

        def initialize(authtype=nil, headername=nil, hasapikey=nil)
          @AuthType = authtype
          @HeaderName = headername
          @HasApiKey = hasapikey
        end

        def deserialize(params)
          @AuthType = params['AuthType']
          @HeaderName = params['HeaderName']
          @HasApiKey = params['HasApiKey']
        end
      end

      # 自定义安全护栏审核服务鉴权配置
      class CustomGuardrailAuthConfigInput < TencentCloud::Common::AbstractModel
        # @param AuthType: <p>鉴权类型可取 none、api_key、hmac、oauth2。修改时省略已有凭据可继续使用。</p>
        # @type AuthType: String
        # @param HeaderName: <p>AuthType=api_key 时必填的有效 HTTP Header 名，例如 X-Audit-Key 或 Authorization；禁止协议保留头。AuthType=none 时不得填写。</p>
        # @type HeaderName: String
        # @param ApiKey: <p>AuthType=api_key 时必填，作为 Header 完整值原样发送；如需 Bearer，调用方自行填写前缀。修改时省略可沿用已保存密钥；不能用 HasApiKey 代替真实密钥。</p>
        # @type ApiKey: String

        attr_accessor :AuthType, :HeaderName, :ApiKey

        def initialize(authtype=nil, headername=nil, apikey=nil)
          @AuthType = authtype
          @HeaderName = headername
          @ApiKey = apikey
        end

        def deserialize(params)
          @AuthType = params['AuthType']
          @HeaderName = params['HeaderName']
          @ApiKey = params['ApiKey']
        end
      end

      # 局部更新配置。只更新显式提供字段；未传字段保留。条件必填按合并后的完整策略校验，不会要求每次重传全部配置。
      class CustomGuardrailAuthConfigPatch < TencentCloud::Common::AbstractModel
        # @param AuthType: <p>鉴权类型可取 none、api_key、hmac、oauth2。修改时省略已有凭据可继续使用。</p>
        # @type AuthType: String
        # @param HeaderName: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。AuthType=api_key 时必填的有效 HTTP Header 名，例如 X-Audit-Key 或 Authorization；禁止协议保留头。AuthType=none 时不得填写。</p>
        # @type HeaderName: String
        # @param ApiKey: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。AuthType=api_key 时必填，作为 Header 完整值原样发送；如需 Bearer，调用方自行填写前缀。修改时省略可沿用已保存密钥；不能用 HasApiKey 代替真实密钥。</p>
        # @type ApiKey: String
        # @param ClearApiKey: <p>true 表示清除已保存密钥，不能与 ApiKey 同时传入。仅传 ClearApiKey=true 时同时切换为 none 并清空鉴权 Header；也可通过 AuthType=none 清除既有密钥。</p><p>修改时省略本字段保留原值。</p>
        # @type ClearApiKey: Boolean

        attr_accessor :AuthType, :HeaderName, :ApiKey, :ClearApiKey

        def initialize(authtype=nil, headername=nil, apikey=nil, clearapikey=nil)
          @AuthType = authtype
          @HeaderName = headername
          @ApiKey = apikey
          @ClearApiKey = clearapikey
        end

        def deserialize(params)
          @AuthType = params['AuthType']
          @HeaderName = params['HeaderName']
          @ApiKey = params['ApiKey']
          @ClearApiKey = params['ClearApiKey']
        end
      end

      # 自定义安全护栏处理行为配置
      class CustomGuardrailBehaviorConfig < TencentCloud::Common::AbstractModel
        # @param Direction: <p>检测方向支持 input、output 和 both。</p>
        # @type Direction: String
        # @param HandleAction: <p>命中后的处理：block 执行阻断或符合条件的输出替换；observe 仅观察记录命中，不执行命中阻断或替换。创建默认 block。审核调用异常另由 FailureMode 处理，不应把 observe 当作所有故障无条件放行。</p>
        # @type HandleAction: String
        # @param TimeoutMs: <p>审核调用超时，单位毫秒，范围 50～5000，创建默认 500。不是整个模型生成/SSE 连接的总时长限制；流式多批次分别发生审核 HTTP 调用。应按引擎网络及处理耗时设置，示例中的 5000 是显式测试值，不是默认值。</p>
        # @type TimeoutMs: Integer
        # @param FailureMode: <p>审核服务和审核中转出错时均按本策略处理，open 放行，closed 拦截。</p>
        # @type FailureMode: String

        attr_accessor :Direction, :HandleAction, :TimeoutMs, :FailureMode

        def initialize(direction=nil, handleaction=nil, timeoutms=nil, failuremode=nil)
          @Direction = direction
          @HandleAction = handleaction
          @TimeoutMs = timeoutms
          @FailureMode = failuremode
        end

        def deserialize(params)
          @Direction = params['Direction']
          @HandleAction = params['HandleAction']
          @TimeoutMs = params['TimeoutMs']
          @FailureMode = params['FailureMode']
        end
      end

      # 自定义安全护栏处理行为配置
      class CustomGuardrailBehaviorConfigInput < TencentCloud::Common::AbstractModel
        # @param Direction: <p>检测方向支持 input、output 和 both。</p>
        # @type Direction: String
        # @param HandleAction: <p>必填，observe 只观察记录，block 执行命中阻断或符合条件的输出替换。不再自动补默认值。审核异常另由 FailureMode 处理。</p>
        # @type HandleAction: String
        # @param TimeoutMs: <p>必填整数，50～5000 毫秒，0 无效且不再代表默认值。控制台初始显示 500，但 API 调用方仍须传入。这是每次审核 HTTP 调用的超时，不是整个模型生成或 SSE 连接时长。</p>
        # @type TimeoutMs: Integer
        # @param FailureMode: <p>审核服务和审核中转出错时均按本策略处理，open 放行，closed 拦截。</p>
        # @type FailureMode: String

        attr_accessor :Direction, :HandleAction, :TimeoutMs, :FailureMode

        def initialize(direction=nil, handleaction=nil, timeoutms=nil, failuremode=nil)
          @Direction = direction
          @HandleAction = handleaction
          @TimeoutMs = timeoutms
          @FailureMode = failuremode
        end

        def deserialize(params)
          @Direction = params['Direction']
          @HandleAction = params['HandleAction']
          @TimeoutMs = params['TimeoutMs']
          @FailureMode = params['FailureMode']
        end
      end

      # 局部更新配置。只更新显式提供字段；未传字段保留。条件必填按合并后的完整策略校验，不会要求每次重传全部配置。
      class CustomGuardrailBehaviorConfigPatch < TencentCloud::Common::AbstractModel
        # @param Direction: <p>检测方向支持 input、output 和 both。</p>
        # @type Direction: String
        # @param HandleAction: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。必填，observe 只观察记录，block 执行命中阻断或符合条件的输出替换。不再自动补默认值。审核异常另由 FailureMode 处理。</p>
        # @type HandleAction: String
        # @param TimeoutMs: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。必填整数，50～5000 毫秒，0 无效且不再代表默认值。控制台初始显示 500，但 API 调用方仍须传入。这是每次审核 HTTP 调用的超时，不是整个模型生成或 SSE 连接时长。</p>
        # @type TimeoutMs: Integer
        # @param FailureMode: <p>审核服务和审核中转出错时均按本策略处理，open 放行，closed 拦截。</p>
        # @type FailureMode: String

        attr_accessor :Direction, :HandleAction, :TimeoutMs, :FailureMode

        def initialize(direction=nil, handleaction=nil, timeoutms=nil, failuremode=nil)
          @Direction = direction
          @HandleAction = handleaction
          @TimeoutMs = timeoutms
          @FailureMode = failuremode
        end

        def deserialize(params)
          @Direction = params['Direction']
          @HandleAction = params['HandleAction']
          @TimeoutMs = params['TimeoutMs']
          @FailureMode = params['FailureMode']
        end
      end

      # 可绑定自定义安全护栏的业务资源
      class CustomGuardrailBindableResource < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>业务资源类型</p>
        # @type ResourceType: String
        # @param ResourceId: <p>业务资源 ID</p>
        # @type ResourceId: String
        # @param ResourceName: <p>业务资源名称</p>
        # @type ResourceName: String
        # @param Path: <p>业务资源访问路径</p>
        # @type Path: String
        # @param Protocol: <p>数据面解析协议</p>
        # @type Protocol: String
        # @param RouteIds: <p>该业务资源对应的全部 Kong Route ID，仅用于关联/排查；创建 Scope.Resources 时仍填业务 ResourceId。</p>
        # @type RouteIds: Array
        # @param Occupied: <p>对应任一 Route 是否被其他自定义护栏策略占用；查询时传 PolicyId 可排除自身占用。</p>
        # @type Occupied: Boolean
        # @param OccupiedBy: <p>占用策略的可读名称及 ID，格式为 策略名称 (策略ID)，多个以逗号分隔；名称不可用时回退 ID，不应按此展示字段解析策略主键。</p>
        # @type OccupiedBy: String
        # @param Supported: <p>资源当前是否可解析为受支持的绑定目标；与 Occupied 独立，选择时同时检查 Supported=true 且 Occupied=false。</p>
        # @type Supported: Boolean
        # @param UnsupportedReason: <p>不支持绑定的原因</p>
        # @type UnsupportedReason: String

        attr_accessor :ResourceType, :ResourceId, :ResourceName, :Path, :Protocol, :RouteIds, :Occupied, :OccupiedBy, :Supported, :UnsupportedReason

        def initialize(resourcetype=nil, resourceid=nil, resourcename=nil, path=nil, protocol=nil, routeids=nil, occupied=nil, occupiedby=nil, supported=nil, unsupportedreason=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @Path = path
          @Protocol = protocol
          @RouteIds = routeids
          @Occupied = occupied
          @OccupiedBy = occupiedby
          @Supported = supported
          @UnsupportedReason = unsupportedreason
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @Path = params['Path']
          @Protocol = params['Protocol']
          @RouteIds = params['RouteIds']
          @Occupied = params['Occupied']
          @OccupiedBy = params['OccupiedBy']
          @Supported = params['Supported']
          @UnsupportedReason = params['UnsupportedReason']
        end
      end

      # 自定义安全护栏能力限制
      class CustomGuardrailCapabilityLimits < TencentCloud::Common::AbstractModel
        # @param MaxHeaderAllowList: <p>Header 白名单最大条数。</p>
        # @type MaxHeaderAllowList: Integer
        # @param MaxKeywordsPerDirection: <p>单方向关键词最大条数。</p>
        # @type MaxKeywordsPerDirection: Integer
        # @param InlineBodyBytes: <p>直接内联送审的 Body 上限，单位字节。</p>
        # @type InlineBodyBytes: Integer
        # @param MaxAcceptedBodyBytes: <p>可接受的请求 Body 上限，单位字节。</p>
        # @type MaxAcceptedBodyBytes: Integer
        # @param TransferChunkBytes: <p>超大请求 Body 默认分片大小，单位字节。</p>
        # @type TransferChunkBytes: Integer
        # @param MaxTransferChunkBytes: <p>超大请求 Body 最大分片大小，单位字节。</p>
        # @type MaxTransferChunkBytes: Integer
        # @param TransferTargetMaxChunks: <p>分片传输目标最大分片数。</p>
        # @type TransferTargetMaxChunks: Integer
        # @param MaxResponseBodyBytes: <p>普通响应审核最大 Body 大小，单位字节。</p>
        # @type MaxResponseBodyBytes: Integer
        # @param MaxStreamEventBytes: <p>单个流式事件最大字节数，单位字节。</p>
        # @type MaxStreamEventBytes: Integer
        # @param StreamRelayMaxConcurrentRequests: <p>单数据面实例 Stream Relay 默认并发槽位。</p>
        # @type StreamRelayMaxConcurrentRequests: Integer
        # @param MinTimeoutMs: <p>审核超时最小值，单位毫秒。</p>
        # @type MinTimeoutMs: Integer
        # @param MaxTimeoutMs: <p>审核超时最大值，单位毫秒。</p>
        # @type MaxTimeoutMs: Integer
        # @param DefaultTimeoutMs: <p>审核超时默认值，单位毫秒。</p>
        # @type DefaultTimeoutMs: Integer

        attr_accessor :MaxHeaderAllowList, :MaxKeywordsPerDirection, :InlineBodyBytes, :MaxAcceptedBodyBytes, :TransferChunkBytes, :MaxTransferChunkBytes, :TransferTargetMaxChunks, :MaxResponseBodyBytes, :MaxStreamEventBytes, :StreamRelayMaxConcurrentRequests, :MinTimeoutMs, :MaxTimeoutMs, :DefaultTimeoutMs

        def initialize(maxheaderallowlist=nil, maxkeywordsperdirection=nil, inlinebodybytes=nil, maxacceptedbodybytes=nil, transferchunkbytes=nil, maxtransferchunkbytes=nil, transfertargetmaxchunks=nil, maxresponsebodybytes=nil, maxstreameventbytes=nil, streamrelaymaxconcurrentrequests=nil, mintimeoutms=nil, maxtimeoutms=nil, defaulttimeoutms=nil)
          @MaxHeaderAllowList = maxheaderallowlist
          @MaxKeywordsPerDirection = maxkeywordsperdirection
          @InlineBodyBytes = inlinebodybytes
          @MaxAcceptedBodyBytes = maxacceptedbodybytes
          @TransferChunkBytes = transferchunkbytes
          @MaxTransferChunkBytes = maxtransferchunkbytes
          @TransferTargetMaxChunks = transfertargetmaxchunks
          @MaxResponseBodyBytes = maxresponsebodybytes
          @MaxStreamEventBytes = maxstreameventbytes
          @StreamRelayMaxConcurrentRequests = streamrelaymaxconcurrentrequests
          @MinTimeoutMs = mintimeoutms
          @MaxTimeoutMs = maxtimeoutms
          @DefaultTimeoutMs = defaulttimeoutms
        end

        def deserialize(params)
          @MaxHeaderAllowList = params['MaxHeaderAllowList']
          @MaxKeywordsPerDirection = params['MaxKeywordsPerDirection']
          @InlineBodyBytes = params['InlineBodyBytes']
          @MaxAcceptedBodyBytes = params['MaxAcceptedBodyBytes']
          @TransferChunkBytes = params['TransferChunkBytes']
          @MaxTransferChunkBytes = params['MaxTransferChunkBytes']
          @TransferTargetMaxChunks = params['TransferTargetMaxChunks']
          @MaxResponseBodyBytes = params['MaxResponseBodyBytes']
          @MaxStreamEventBytes = params['MaxStreamEventBytes']
          @StreamRelayMaxConcurrentRequests = params['StreamRelayMaxConcurrentRequests']
          @MinTimeoutMs = params['MinTimeoutMs']
          @MaxTimeoutMs = params['MaxTimeoutMs']
          @DefaultTimeoutMs = params['DefaultTimeoutMs']
        end
      end

      # 自定义安全护栏审核响应判定配置
      class CustomGuardrailDecisionConfig < TencentCloud::Common::AbstractModel
        # @param ContractMode: <p>已保存的判定模式。新配置仅支持 field_mapping；存量策略可能返回 standard_v2，查询、删除或停用不要求迁移，修改判定配置或重新启用前必须迁移。</p>
        # @type ContractMode: String
        # @param BlockMessageMode: <p>必须显式填写 default 或 response。default 使用 BlockMessage；response 使用 FieldMapping.MessageFieldPath 读取提示，值缺失或不合法时回退默认文案。default 时 BlockMessage 必填，response 时 MessageFieldPath 必填。</p>
        # @type BlockMessageMode: String
        # @param BlockMessage: <p>本策略默认/兜底拦截提示，最长 512 个字符。未配置或为空时使用系统按请求语言选择的默认提示；不是替换后的业务响应 Body。</p>
        # @type BlockMessage: String
        # @param RewriteEnabled: <p>是否允许输出内容替换，省略为 false。开启且配置 RewriteFieldPath 后，输出审核响应只要存在该字段就优先 replace，不要求 HitFieldPath/HitValue 命中，也不要求引擎 decision=replace；替换字段不存在才按命中规则处理。输入永不替换；observe 只记录、不阻断或替换。非法替换正文是审核异常。流式仅替换当前未发送批次，不可撤回已发送内容。</p>
        # @type RewriteEnabled: Boolean
        # @param FieldMapping: <p>自定义模式必填的响应字段映射。HitFieldPath 和 HitValue 必填。输出启用替换且替换字段存在时优先 replace；否则要求命中字段存在且为有效同类型标量，值相等时 block，不相等时 allow。缺失或非法命中字段属于无效审核响应，不能等同于安全放行。</p>
        # @type FieldMapping: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFieldMapping`

        attr_accessor :ContractMode, :BlockMessageMode, :BlockMessage, :RewriteEnabled, :FieldMapping

        def initialize(contractmode=nil, blockmessagemode=nil, blockmessage=nil, rewriteenabled=nil, fieldmapping=nil)
          @ContractMode = contractmode
          @BlockMessageMode = blockmessagemode
          @BlockMessage = blockmessage
          @RewriteEnabled = rewriteenabled
          @FieldMapping = fieldmapping
        end

        def deserialize(params)
          @ContractMode = params['ContractMode']
          @BlockMessageMode = params['BlockMessageMode']
          @BlockMessage = params['BlockMessage']
          @RewriteEnabled = params['RewriteEnabled']
          unless params['FieldMapping'].nil?
            @FieldMapping = CustomGuardrailFieldMapping.new
            @FieldMapping.deserialize(params['FieldMapping'])
          end
        end
      end

      # 自定义安全护栏审核响应判定配置
      class CustomGuardrailDecisionConfigInput < TencentCloud::Common::AbstractModel
        # @param ContractMode: <p>仅支持 field_mapping（自定义字段映射），必须显式填写；不允许 standard_v2、空字符串或 null。只决定如何解析审核响应，网关送审请求仍使用统一 Schema 2.0 封装。</p>
        # @type ContractMode: String
        # @param BlockMessageMode: <p>必须显式填写 default 或 response。default 使用 BlockMessage；response 使用 FieldMapping.MessageFieldPath 读取提示，值缺失或不合法时回退默认文案。default 时 BlockMessage 必填，response 时 MessageFieldPath 必填。</p>
        # @type BlockMessageMode: String
        # @param FieldMapping: <p>自定义模式必填的响应字段映射。HitFieldPath 和 HitValue 必填。输出启用替换且替换字段存在时优先 replace；否则要求命中字段存在且为有效同类型标量，值相等时 block，不相等时 allow。缺失或非法命中字段属于无效审核响应，不能等同于安全放行。</p>
        # @type FieldMapping: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFieldMappingInput`
        # @param BlockMessage: <p>默认/兜底拦截提示，长度 1～512 字符，不是替换 Body。BlockMessageMode=default 时必填且不能为空白；创建/草稿测试使用 response 模式时可省略，后端补充系统兜底提示。修改时省略保留原值，显式空值不用于清空文案。</p>
        # @type BlockMessage: String
        # @param RewriteEnabled: <p>是否允许输出内容替换，省略为 false。开启且配置 RewriteFieldPath 后，输出审核响应只要存在该字段就优先 replace，不要求 HitFieldPath/HitValue 命中，也不要求引擎 decision=replace；替换字段不存在才按命中规则处理。输入永不替换；observe 只记录、不阻断或替换。非法替换正文是审核异常。流式仅替换当前未发送批次，不可撤回已发送内容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RewriteEnabled: Boolean

        attr_accessor :ContractMode, :BlockMessageMode, :FieldMapping, :BlockMessage, :RewriteEnabled

        def initialize(contractmode=nil, blockmessagemode=nil, fieldmapping=nil, blockmessage=nil, rewriteenabled=nil)
          @ContractMode = contractmode
          @BlockMessageMode = blockmessagemode
          @FieldMapping = fieldmapping
          @BlockMessage = blockmessage
          @RewriteEnabled = rewriteenabled
        end

        def deserialize(params)
          @ContractMode = params['ContractMode']
          @BlockMessageMode = params['BlockMessageMode']
          unless params['FieldMapping'].nil?
            @FieldMapping = CustomGuardrailFieldMappingInput.new
            @FieldMapping.deserialize(params['FieldMapping'])
          end
          @BlockMessage = params['BlockMessage']
          @RewriteEnabled = params['RewriteEnabled']
        end
      end

      # 局部更新配置。只更新显式提供字段；未传字段保留。条件必填按合并后的完整策略校验，不会要求每次重传全部配置。
      class CustomGuardrailDecisionConfigPatch < TencentCloud::Common::AbstractModel
        # @param ContractMode: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。仅支持 field_mapping（自定义字段映射），必须显式填写；不允许 standard_v2、空字符串或 null。只决定如何解析审核响应，网关送审请求仍使用统一 Schema 2.0 封装。</p>
        # @type ContractMode: String
        # @param BlockMessageMode: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。必须显式填写 default 或 response。default 使用 BlockMessage；response 使用 FieldMapping.MessageFieldPath 读取提示，值缺失或不合法时回退默认文案。default 时 BlockMessage 必填，response 时 MessageFieldPath 必填。</p>
        # @type BlockMessageMode: String
        # @param BlockMessage: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。默认/兜底拦截提示，长度 1～512 字符，不是替换 Body。BlockMessageMode=default 时必填且不能为空白；创建/草稿测试使用 response 模式时可省略，后端补充系统兜底提示。修改时省略保留原值，显式空值不用于清空文案。</p>
        # @type BlockMessage: String
        # @param RewriteEnabled: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。是否允许输出内容替换，省略为 false。开启且配置 RewriteFieldPath 后，输出审核响应只要存在该字段就优先 replace，不要求 HitFieldPath/HitValue 命中，也不要求引擎 decision=replace；替换字段不存在才按命中规则处理。输入永不替换；observe 只记录、不阻断或替换。非法替换正文是审核异常。流式仅替换当前未发送批次，不可撤回已发送内容。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RewriteEnabled: Boolean
        # @param FieldMapping: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。自定义模式必填的响应字段映射。HitFieldPath 和 HitValue 必填。输出启用替换且替换字段存在时优先 replace；否则要求命中字段存在且为有效同类型标量，值相等时 block，不相等时 allow。缺失或非法命中字段属于无效审核响应，不能等同于安全放行。</p>
        # @type FieldMapping: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFieldMappingPatch`

        attr_accessor :ContractMode, :BlockMessageMode, :BlockMessage, :RewriteEnabled, :FieldMapping

        def initialize(contractmode=nil, blockmessagemode=nil, blockmessage=nil, rewriteenabled=nil, fieldmapping=nil)
          @ContractMode = contractmode
          @BlockMessageMode = blockmessagemode
          @BlockMessage = blockmessage
          @RewriteEnabled = rewriteenabled
          @FieldMapping = fieldmapping
        end

        def deserialize(params)
          @ContractMode = params['ContractMode']
          @BlockMessageMode = params['BlockMessageMode']
          @BlockMessage = params['BlockMessage']
          @RewriteEnabled = params['RewriteEnabled']
          unless params['FieldMapping'].nil?
            @FieldMapping = CustomGuardrailFieldMappingPatch.new
            @FieldMapping.deserialize(params['FieldMapping'])
          end
        end
      end

      # 自定义审核响应字段映射
      class CustomGuardrailFieldMapping < TencentCloud::Common::AbstractModel
        # @param HitFieldPath: <p>必填。命中字段的点分隔对象路径，例如 decision 或 result.blocked；不支持数组下标、JSONPath 或通配符。</p>
        # @type HitFieldPath: String
        # @param HitValue: <p>必填，API 类型为 string。可填写 JSON 字符串、数字或布尔标量文本，也接受 block 等非空普通文本并规范化为 JSON 字符串。示例：block 或 "block" 匹配字符串，true 匹配布尔值，0 匹配数字。null、对象、数组和空白文本不支持；类型不同不视为普通未命中。</p>
        # @type HitValue: String
        # @param MessageFieldPath: <p>BlockMessageMode=response 时必填，例如 message 或 result.message；读取结果应为 1～512 字符的字符串，否则使用兜底文案。</p>
        # @type MessageFieldPath: String
        # @param RewriteFieldPath: <p>RewriteEnabled=true 时必填，例如 content.body；仅输出审核读取。字段存在即优先 replace，与命中值是否相等无关。JSON 替换值应是完整业务 JSON；SSE 必须是以空行结束的完整事件文本，替换当前未发送的 event_batch，不是整个流或某个 TCP chunk。输入不替换。</p>
        # @type RewriteFieldPath: String

        attr_accessor :HitFieldPath, :HitValue, :MessageFieldPath, :RewriteFieldPath

        def initialize(hitfieldpath=nil, hitvalue=nil, messagefieldpath=nil, rewritefieldpath=nil)
          @HitFieldPath = hitfieldpath
          @HitValue = hitvalue
          @MessageFieldPath = messagefieldpath
          @RewriteFieldPath = rewritefieldpath
        end

        def deserialize(params)
          @HitFieldPath = params['HitFieldPath']
          @HitValue = params['HitValue']
          @MessageFieldPath = params['MessageFieldPath']
          @RewriteFieldPath = params['RewriteFieldPath']
        end
      end

      # 自定义审核响应字段映射
      class CustomGuardrailFieldMappingInput < TencentCloud::Common::AbstractModel
        # @param HitFieldPath: <p>必填。命中字段的点分隔对象路径，例如 decision 或 result.blocked；不支持数组下标、JSONPath 或通配符。</p>
        # @type HitFieldPath: String
        # @param HitValue: <p>必填，API 类型为 string。可填写 JSON 字符串、数字或布尔标量文本，也接受 block 等非空普通文本并规范化为 JSON 字符串。示例：block 或 "block" 匹配字符串，true 匹配布尔值，0 匹配数字。null、对象、数组和空白文本不支持；类型不同不视为普通未命中。</p>
        # @type HitValue: String
        # @param MessageFieldPath: <p>BlockMessageMode=response 时必填，例如 message 或 result.message；读取结果应为 1～512 字符的字符串，否则使用兜底文案。</p>
        # @type MessageFieldPath: String
        # @param RewriteFieldPath: <p>RewriteEnabled=true 时必填，例如 content.body；仅输出审核读取。字段存在即优先 replace，与命中值是否相等无关。JSON 替换值应是完整业务 JSON；SSE 必须是以空行结束的完整事件文本，替换当前未发送的 event_batch，不是整个流或某个 TCP chunk。输入不替换。</p>
        # @type RewriteFieldPath: String

        attr_accessor :HitFieldPath, :HitValue, :MessageFieldPath, :RewriteFieldPath

        def initialize(hitfieldpath=nil, hitvalue=nil, messagefieldpath=nil, rewritefieldpath=nil)
          @HitFieldPath = hitfieldpath
          @HitValue = hitvalue
          @MessageFieldPath = messagefieldpath
          @RewriteFieldPath = rewritefieldpath
        end

        def deserialize(params)
          @HitFieldPath = params['HitFieldPath']
          @HitValue = params['HitValue']
          @MessageFieldPath = params['MessageFieldPath']
          @RewriteFieldPath = params['RewriteFieldPath']
        end
      end

      # 局部更新配置。只更新显式提供字段；未传字段保留。条件必填按合并后的完整策略校验，不会要求每次重传全部配置。
      class CustomGuardrailFieldMappingPatch < TencentCloud::Common::AbstractModel
        # @param HitFieldPath: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。必填。命中字段的点分隔对象路径，例如 decision 或 result.blocked；不支持数组下标、JSONPath 或通配符。</p>
        # @type HitFieldPath: String
        # @param HitValue: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。必填，API 类型为 string。可填写 JSON 字符串、数字或布尔标量文本，也接受 block 等非空普通文本并规范化为 JSON 字符串。示例：block 或 "block" 匹配字符串，true 匹配布尔值，0 匹配数字。null、对象、数组和空白文本不支持；类型不同不视为普通未命中。</p>
        # @type HitValue: String
        # @param MessageFieldPath: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。BlockMessageMode=response 时必填，例如 message 或 result.message；读取结果应为 1～512 字符的字符串，否则使用兜底文案。</p>
        # @type MessageFieldPath: String
        # @param RewriteFieldPath: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。RewriteEnabled=true 时必填，例如 content.body；仅输出审核读取。字段存在即优先 replace，与命中值是否相等无关。JSON 替换值应是完整业务 JSON；SSE 必须是以空行结束的完整事件文本，替换当前未发送的 event_batch，不是整个流或某个 TCP chunk。输入不替换。</p>
        # @type RewriteFieldPath: String

        attr_accessor :HitFieldPath, :HitValue, :MessageFieldPath, :RewriteFieldPath

        def initialize(hitfieldpath=nil, hitvalue=nil, messagefieldpath=nil, rewritefieldpath=nil)
          @HitFieldPath = hitfieldpath
          @HitValue = hitvalue
          @MessageFieldPath = messagefieldpath
          @RewriteFieldPath = rewritefieldpath
        end

        def deserialize(params)
          @HitFieldPath = params['HitFieldPath']
          @HitValue = params['HitValue']
          @MessageFieldPath = params['MessageFieldPath']
          @RewriteFieldPath = params['RewriteFieldPath']
        end
      end

      # 自定义安全护栏过滤与采样配置
      class CustomGuardrailFilterConfig < TencentCloud::Common::AbstractModel
        # @param RequestStreamMode: <p>请求方向的流式筛选：all 全部（创建默认）、streaming 流式、non_streaming 非流式。依据请求的流式意图/协议识别；无法可靠判别时保守保留送审资格，不应依赖该字段实现强隔离。</p>
        # @type RequestStreamMode: String
        # @param ResponseStreamMode: <p>响应方向的流式筛选：all 全部（创建默认）、streaming 仅流式、non_streaming 仅非流式。开启输出审核并选择 streaming 可用于 SSE 响应审核。此字段不设置窗口大小或分片步长。</p>
        # @type ResponseStreamMode: String
        # @param RequestKeywords: <p>请求送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤；非空时按 KeywordMatchMode 满足条件才送审，不是本地违禁词阻断列表。</p>
        # @type RequestKeywords: Array
        # @param ResponseKeywords: <p>响应送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤。流式审核按增量审核单元执行筛选，不代表等待完整响应后统一判断。</p>
        # @type ResponseKeywords: Array
        # @param KeywordMatchMode: <p>关键词匹配方式：any 任一关键词命中（创建默认）；all 所有关键词命中。按文本字面子串匹配，不是正则表达式。</p>
        # @type KeywordMatchMode: String
        # @param KeywordCaseSensitive: <p>关键词匹配是否区分大小写，创建默认 false。</p>
        # @type KeywordCaseSensitive: Boolean
        # @param SamplingEnabled: <p>是否启用送审采样，创建默认 false（不按采样率跳过）。采样与方向、流式、关键词过滤叠加；开启低比例采样会使未抽中的内容不送审。</p>
        # @type SamplingEnabled: Boolean
        # @param RequestSamplingRate: <p>请求送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。0 不抽取，1 全量，0.1 表示 10%，不是填写整数 10。</p>
        # @type RequestSamplingRate: Float
        # @param ResponseSamplingRate: <p>响应送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。同一请求响应流保持一致的采样选择，不是对每个 SSE 网络 chunk 独立抽样。</p>
        # @type ResponseSamplingRate: Float

        attr_accessor :RequestStreamMode, :ResponseStreamMode, :RequestKeywords, :ResponseKeywords, :KeywordMatchMode, :KeywordCaseSensitive, :SamplingEnabled, :RequestSamplingRate, :ResponseSamplingRate

        def initialize(requeststreammode=nil, responsestreammode=nil, requestkeywords=nil, responsekeywords=nil, keywordmatchmode=nil, keywordcasesensitive=nil, samplingenabled=nil, requestsamplingrate=nil, responsesamplingrate=nil)
          @RequestStreamMode = requeststreammode
          @ResponseStreamMode = responsestreammode
          @RequestKeywords = requestkeywords
          @ResponseKeywords = responsekeywords
          @KeywordMatchMode = keywordmatchmode
          @KeywordCaseSensitive = keywordcasesensitive
          @SamplingEnabled = samplingenabled
          @RequestSamplingRate = requestsamplingrate
          @ResponseSamplingRate = responsesamplingrate
        end

        def deserialize(params)
          @RequestStreamMode = params['RequestStreamMode']
          @ResponseStreamMode = params['ResponseStreamMode']
          @RequestKeywords = params['RequestKeywords']
          @ResponseKeywords = params['ResponseKeywords']
          @KeywordMatchMode = params['KeywordMatchMode']
          @KeywordCaseSensitive = params['KeywordCaseSensitive']
          @SamplingEnabled = params['SamplingEnabled']
          @RequestSamplingRate = params['RequestSamplingRate']
          @ResponseSamplingRate = params['ResponseSamplingRate']
        end
      end

      # 自定义安全护栏过滤与采样配置
      class CustomGuardrailFilterConfigInput < TencentCloud::Common::AbstractModel
        # @param RequestStreamMode: <p>请求方向的流式筛选：all 全部（创建默认）、streaming 流式、non_streaming 非流式。依据请求的流式意图/协议识别；无法可靠判别时保守保留送审资格，不应依赖该字段实现强隔离。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestStreamMode: String
        # @param ResponseStreamMode: <p>响应方向的流式筛选：all 全部（创建默认）、streaming 仅流式、non_streaming 仅非流式。开启输出审核并选择 streaming 可用于 SSE 响应审核。此字段不设置窗口大小或分片步长。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseStreamMode: String
        # @param RequestKeywords: <p>请求送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤；非空时按 KeywordMatchMode 满足条件才送审，不是本地违禁词阻断列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestKeywords: Array
        # @param ResponseKeywords: <p>响应送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤。流式审核按增量审核单元执行筛选，不代表等待完整响应后统一判断。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseKeywords: Array
        # @param KeywordMatchMode: <p>关键词匹配方式：any 任一关键词命中（创建默认）；all 所有关键词命中。按文本字面子串匹配，不是正则表达式。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeywordMatchMode: String
        # @param KeywordCaseSensitive: <p>关键词匹配是否区分大小写，创建默认 false。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeywordCaseSensitive: Boolean
        # @param SamplingEnabled: <p>是否启用送审采样，创建默认 false（不按采样率跳过）。采样与方向、流式、关键词过滤叠加；开启低比例采样会使未抽中的内容不送审。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SamplingEnabled: Boolean
        # @param RequestSamplingRate: <p>请求送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。0 不抽取，1 全量，0.1 表示 10%，不是填写整数 10。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestSamplingRate: Float
        # @param ResponseSamplingRate: <p>响应送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。同一请求响应流保持一致的采样选择，不是对每个 SSE 网络 chunk 独立抽样。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseSamplingRate: Float

        attr_accessor :RequestStreamMode, :ResponseStreamMode, :RequestKeywords, :ResponseKeywords, :KeywordMatchMode, :KeywordCaseSensitive, :SamplingEnabled, :RequestSamplingRate, :ResponseSamplingRate

        def initialize(requeststreammode=nil, responsestreammode=nil, requestkeywords=nil, responsekeywords=nil, keywordmatchmode=nil, keywordcasesensitive=nil, samplingenabled=nil, requestsamplingrate=nil, responsesamplingrate=nil)
          @RequestStreamMode = requeststreammode
          @ResponseStreamMode = responsestreammode
          @RequestKeywords = requestkeywords
          @ResponseKeywords = responsekeywords
          @KeywordMatchMode = keywordmatchmode
          @KeywordCaseSensitive = keywordcasesensitive
          @SamplingEnabled = samplingenabled
          @RequestSamplingRate = requestsamplingrate
          @ResponseSamplingRate = responsesamplingrate
        end

        def deserialize(params)
          @RequestStreamMode = params['RequestStreamMode']
          @ResponseStreamMode = params['ResponseStreamMode']
          @RequestKeywords = params['RequestKeywords']
          @ResponseKeywords = params['ResponseKeywords']
          @KeywordMatchMode = params['KeywordMatchMode']
          @KeywordCaseSensitive = params['KeywordCaseSensitive']
          @SamplingEnabled = params['SamplingEnabled']
          @RequestSamplingRate = params['RequestSamplingRate']
          @ResponseSamplingRate = params['ResponseSamplingRate']
        end
      end

      # 自定义安全护栏过滤与采样局部更新配置。仅更新显式传入的字段；省略字段保留原值，文中默认值指创建时默认值，不表示修改时重置。
      class CustomGuardrailFilterConfigPatch < TencentCloud::Common::AbstractModel
        # @param RequestStreamMode: <p>请求方向的流式筛选：all 全部（创建默认）、streaming 流式、non_streaming 非流式。依据请求的流式意图/协议识别；无法可靠判别时保守保留送审资格，不应依赖该字段实现强隔离。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestStreamMode: String
        # @param ResponseStreamMode: <p>响应方向的流式筛选：all 全部（创建默认）、streaming 仅流式、non_streaming 仅非流式。开启输出审核并选择 streaming 可用于 SSE 响应审核。此字段不设置窗口大小或分片步长。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseStreamMode: String
        # @param RequestKeywords: <p>请求送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤；非空时按 KeywordMatchMode 满足条件才送审，不是本地违禁词阻断列表。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestKeywords: Array
        # @param ResponseKeywords: <p>响应送审触发关键词；最多 64 项，每项非空且最长 128 字符。默认 [] 不按关键词过滤。流式审核按增量审核单元执行筛选，不代表等待完整响应后统一判断。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseKeywords: Array
        # @param KeywordMatchMode: <p>关键词匹配方式：any 任一关键词命中（创建默认）；all 所有关键词命中。按文本字面子串匹配，不是正则表达式。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeywordMatchMode: String
        # @param KeywordCaseSensitive: <p>关键词匹配是否区分大小写，创建默认 false。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeywordCaseSensitive: Boolean
        # @param SamplingEnabled: <p>是否启用送审采样，创建默认 false（不按采样率跳过）。采样与方向、流式、关键词过滤叠加；开启低比例采样会使未抽中的内容不送审。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SamplingEnabled: Boolean
        # @param RequestSamplingRate: <p>请求送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。0 不抽取，1 全量，0.1 表示 10%，不是填写整数 10。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RequestSamplingRate: Float
        # @param ResponseSamplingRate: <p>响应送审采样比例，范围 0～1，创建默认 1；SamplingEnabled=true 时使用。同一请求响应流保持一致的采样选择，不是对每个 SSE 网络 chunk 独立抽样。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResponseSamplingRate: Float

        attr_accessor :RequestStreamMode, :ResponseStreamMode, :RequestKeywords, :ResponseKeywords, :KeywordMatchMode, :KeywordCaseSensitive, :SamplingEnabled, :RequestSamplingRate, :ResponseSamplingRate

        def initialize(requeststreammode=nil, responsestreammode=nil, requestkeywords=nil, responsekeywords=nil, keywordmatchmode=nil, keywordcasesensitive=nil, samplingenabled=nil, requestsamplingrate=nil, responsesamplingrate=nil)
          @RequestStreamMode = requeststreammode
          @ResponseStreamMode = responsestreammode
          @RequestKeywords = requestkeywords
          @ResponseKeywords = responsekeywords
          @KeywordMatchMode = keywordmatchmode
          @KeywordCaseSensitive = keywordcasesensitive
          @SamplingEnabled = samplingenabled
          @RequestSamplingRate = requestsamplingrate
          @ResponseSamplingRate = responsesamplingrate
        end

        def deserialize(params)
          @RequestStreamMode = params['RequestStreamMode']
          @ResponseStreamMode = params['ResponseStreamMode']
          @RequestKeywords = params['RequestKeywords']
          @ResponseKeywords = params['ResponseKeywords']
          @KeywordMatchMode = params['KeywordMatchMode']
          @KeywordCaseSensitive = params['KeywordCaseSensitive']
          @SamplingEnabled = params['SamplingEnabled']
          @RequestSamplingRate = params['RequestSamplingRate']
          @ResponseSamplingRate = params['ResponseSamplingRate']
        end
      end

      # 自定义安全护栏审核记录
      class CustomGuardrailHit < TencentCloud::Common::AbstractModel
        # @param RequestId: <p>业务网关请求 ID；不是本次云 API 响应的 RequestId。流式同一业务请求可产生多条审核记录。</p>
        # @type RequestId: String
        # @param Timestamp: <p>审核记录 Unix 毫秒级时间戳；注意查询入参 StartTime/EndTime 为秒级。</p>
        # @type Timestamp: Integer
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String
        # @param PolicyName: <p>策略名称</p>
        # @type PolicyName: String
        # @param ResourceType: <p>业务资源类型</p>
        # @type ResourceType: String
        # @param ResourceId: <p>业务资源 ID</p>
        # @type ResourceId: String
        # @param RouteId: <p>Kong Route ID</p>
        # @type RouteId: String
        # @param Protocol: <p>业务协议</p>
        # @type Protocol: String
        # @param Direction: <p>审核方向：request 或 response</p>
        # @type Direction: String
        # @param Streaming: <p>是否为流式审核</p>
        # @type Streaming: Boolean
        # @param Final: <p>该审核单元是否标记为最终单元；不是是否命中/是否连接正常结束的判断依据。</p>
        # @type Final: Boolean
        # @param Decision: <p>归一化后的审核判定，可能为 allow、block、replace、error；不是原始自定义字段的任意值。观察模式仍可记录命中判定。</p>
        # @type Decision: String
        # @param ConfiguredAction: <p>策略配置动作</p>
        # @type ConfiguredAction: String
        # @param EffectiveAction: <p>该审核记录的策略处理结果，如 allow、block、replace、error。需与 Decision、ConfiguredAction、ErrorCode 联合分析；记录不等于客户端已成功收到全部响应。</p>
        # @type EffectiveAction: String
        # @param Rewritten: <p>内容是否被改写</p>
        # @type Rewritten: Boolean
        # @param Blocked: <p>请求或响应是否被拦截</p>
        # @type Blocked: Boolean
        # @param Downgraded: <p>本审核记录是否因失败放行发生降级；为 true 时不能认为内容已经审核通过。</p>
        # @type Downgraded: Boolean
        # @param ProviderStatusCode: <p>审核服务 HTTP 状态码</p>
        # @type ProviderStatusCode: Integer
        # @param LatencyMs: <p>该审核调用耗时，单位毫秒，可含小数；不是完整模型请求时长或客户端首字延迟。</p>
        # @type LatencyMs: Float
        # @param ErrorCode: <p>稳定错误码</p>
        # @type ErrorCode: String
        # @param Reason: <p>审核原因或错误摘要</p>
        # @type Reason: String

        attr_accessor :RequestId, :Timestamp, :GatewayId, :PolicyId, :PolicyName, :ResourceType, :ResourceId, :RouteId, :Protocol, :Direction, :Streaming, :Final, :Decision, :ConfiguredAction, :EffectiveAction, :Rewritten, :Blocked, :Downgraded, :ProviderStatusCode, :LatencyMs, :ErrorCode, :Reason

        def initialize(requestid=nil, timestamp=nil, gatewayid=nil, policyid=nil, policyname=nil, resourcetype=nil, resourceid=nil, routeid=nil, protocol=nil, direction=nil, streaming=nil, final=nil, decision=nil, configuredaction=nil, effectiveaction=nil, rewritten=nil, blocked=nil, downgraded=nil, providerstatuscode=nil, latencyms=nil, errorcode=nil, reason=nil)
          @RequestId = requestid
          @Timestamp = timestamp
          @GatewayId = gatewayid
          @PolicyId = policyid
          @PolicyName = policyname
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @RouteId = routeid
          @Protocol = protocol
          @Direction = direction
          @Streaming = streaming
          @Final = final
          @Decision = decision
          @ConfiguredAction = configuredaction
          @EffectiveAction = effectiveaction
          @Rewritten = rewritten
          @Blocked = blocked
          @Downgraded = downgraded
          @ProviderStatusCode = providerstatuscode
          @LatencyMs = latencyms
          @ErrorCode = errorcode
          @Reason = reason
        end

        def deserialize(params)
          @RequestId = params['RequestId']
          @Timestamp = params['Timestamp']
          @GatewayId = params['GatewayId']
          @PolicyId = params['PolicyId']
          @PolicyName = params['PolicyName']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @RouteId = params['RouteId']
          @Protocol = params['Protocol']
          @Direction = params['Direction']
          @Streaming = params['Streaming']
          @Final = params['Final']
          @Decision = params['Decision']
          @ConfiguredAction = params['ConfiguredAction']
          @EffectiveAction = params['EffectiveAction']
          @Rewritten = params['Rewritten']
          @Blocked = params['Blocked']
          @Downgraded = params['Downgraded']
          @ProviderStatusCode = params['ProviderStatusCode']
          @LatencyMs = params['LatencyMs']
          @ErrorCode = params['ErrorCode']
          @Reason = params['Reason']
        end
      end

      # 自定义安全护栏审核记录过滤条件
      class CustomGuardrailHitFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>支持 PolicyId、Direction、Decision、EffectiveAction、ResourceType、ResourceId、Protocol、RouteId、RequestId、ErrorCode。Direction 使用 request/response；Protocol 应使用实际审核日志中的协议名，如 mcp-streamable-http。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: <p>每个过滤项仅支持一个非空字符串值，不支持同一项多值 OR；不同过滤项之间为 AND。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array

        attr_accessor :Name, :Values

        def initialize(name=nil, values=nil)
          @Name = name
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
        end
      end

      # 自定义安全护栏策略
      class CustomGuardrailPolicy < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String
        # @param Name: <p>策略名称</p>
        # @type Name: String
        # @param Description: <p>策略描述</p>
        # @type Description: String
        # @param Enabled: <p>策略期望启用状态；实际生效还需检查 EffectiveEnabled 和 SyncStatus。</p>
        # @type Enabled: Boolean
        # @param EffectiveEnabled: <p>当前控制面计算值：Enabled=true 且 SyncStatus=synced 时为 true。不代表一次真实业务请求已通过审核，也不替代 DP 同步/链路验证。</p>
        # @type EffectiveEnabled: Boolean
        # @param ServiceConfig: <p>审核服务配置</p>
        # @type ServiceConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailServiceConfig`
        # @param AuthConfig: <p>审核引擎鉴权的脱敏视图，仅返回鉴权类型、Header 名和密钥存在状态，不返回 ApiKey。</p>
        # @type AuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailAuthConfig`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailDecisionConfig`
        # @param BehaviorConfig: <p>处理行为配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailBehaviorConfig`
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFilterConfig`
        # @param Scope: <p>生效范围</p>
        # @type Scope: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailScope`
        # @param Bindings: <p>业务资源到 Kong Route 的绑定及插件投影信息，一个业务资源可能对应多个 Route。</p>
        # @type Bindings: Array
        # @param SyncStatus: <p>同步状态：pending 待同步，synced 已完成本次配置同步，partial 部分失败，failed 失败。需结合 FailedResources/SyncError；synced 不等于已完成所有数据面实例的业务端到端验证。</p>
        # @type SyncStatus: String
        # @param SyncError: <p>配置同步错误摘要，无错误时可能省略。</p>
        # @type SyncError: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModificationTime: <p>最后修改时间</p>
        # @type ModificationTime: String

        attr_accessor :PolicyId, :Name, :Description, :Enabled, :EffectiveEnabled, :ServiceConfig, :AuthConfig, :DecisionConfig, :BehaviorConfig, :FilterConfig, :Scope, :Bindings, :SyncStatus, :SyncError, :CreateTime, :ModificationTime

        def initialize(policyid=nil, name=nil, description=nil, enabled=nil, effectiveenabled=nil, serviceconfig=nil, authconfig=nil, decisionconfig=nil, behaviorconfig=nil, filterconfig=nil, scope=nil, bindings=nil, syncstatus=nil, syncerror=nil, createtime=nil, modificationtime=nil)
          @PolicyId = policyid
          @Name = name
          @Description = description
          @Enabled = enabled
          @EffectiveEnabled = effectiveenabled
          @ServiceConfig = serviceconfig
          @AuthConfig = authconfig
          @DecisionConfig = decisionconfig
          @BehaviorConfig = behaviorconfig
          @FilterConfig = filterconfig
          @Scope = scope
          @Bindings = bindings
          @SyncStatus = syncstatus
          @SyncError = syncerror
          @CreateTime = createtime
          @ModificationTime = modificationtime
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @Name = params['Name']
          @Description = params['Description']
          @Enabled = params['Enabled']
          @EffectiveEnabled = params['EffectiveEnabled']
          unless params['ServiceConfig'].nil?
            @ServiceConfig = CustomGuardrailServiceConfig.new
            @ServiceConfig.deserialize(params['ServiceConfig'])
          end
          unless params['AuthConfig'].nil?
            @AuthConfig = CustomGuardrailAuthConfig.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
          unless params['DecisionConfig'].nil?
            @DecisionConfig = CustomGuardrailDecisionConfig.new
            @DecisionConfig.deserialize(params['DecisionConfig'])
          end
          unless params['BehaviorConfig'].nil?
            @BehaviorConfig = CustomGuardrailBehaviorConfig.new
            @BehaviorConfig.deserialize(params['BehaviorConfig'])
          end
          unless params['FilterConfig'].nil?
            @FilterConfig = CustomGuardrailFilterConfig.new
            @FilterConfig.deserialize(params['FilterConfig'])
          end
          unless params['Scope'].nil?
            @Scope = CustomGuardrailScope.new
            @Scope.deserialize(params['Scope'])
          end
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              customguardrailpolicybinding_tmp = CustomGuardrailPolicyBinding.new
              customguardrailpolicybinding_tmp.deserialize(i)
              @Bindings << customguardrailpolicybinding_tmp
            end
          end
          @SyncStatus = params['SyncStatus']
          @SyncError = params['SyncError']
          @CreateTime = params['CreateTime']
          @ModificationTime = params['ModificationTime']
        end
      end

      # 自定义安全护栏到 Kong Route 的运行态投影
      class CustomGuardrailPolicyBinding < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>业务资源类型</p>
        # @type ResourceType: String
        # @param ResourceId: <p>业务资源 ID</p>
        # @type ResourceId: String
        # @param ResourceName: <p>业务资源名称</p>
        # @type ResourceName: String
        # @param Path: <p>资源访问路径</p>
        # @type Path: String
        # @param Protocol: <p>数据面解析协议</p>
        # @type Protocol: String
        # @param RouteId: <p>底层 Kong Route ID</p>
        # @type RouteId: String
        # @param PluginId: <p>绑定 Route 上的 cngw-ai-custom-guardrail 插件实例 ID；未投影、禁用或同步失败时可能不存在。</p>
        # @type PluginId: String
        # @param SyncStatus: <p>同步状态：pending 待同步，synced 已完成本次配置同步，partial 部分失败，failed 失败。需结合 FailedResources/SyncError；synced 不等于已完成所有数据面实例的业务端到端验证。</p>
        # @type SyncStatus: String
        # @param SyncError: <p>最近一次同步错误摘要</p>
        # @type SyncError: String

        attr_accessor :ResourceType, :ResourceId, :ResourceName, :Path, :Protocol, :RouteId, :PluginId, :SyncStatus, :SyncError

        def initialize(resourcetype=nil, resourceid=nil, resourcename=nil, path=nil, protocol=nil, routeid=nil, pluginid=nil, syncstatus=nil, syncerror=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ResourceName = resourcename
          @Path = path
          @Protocol = protocol
          @RouteId = routeid
          @PluginId = pluginid
          @SyncStatus = syncstatus
          @SyncError = syncerror
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @Path = params['Path']
          @Protocol = params['Protocol']
          @RouteId = params['RouteId']
          @PluginId = params['PluginId']
          @SyncStatus = params['SyncStatus']
          @SyncError = params['SyncError']
        end
      end

      # 自定义安全护栏策略列表过滤条件
      class CustomGuardrailPolicyFilter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤字段：Enabled、Direction、HandleAction、BindType、SyncStatus；名称区分大小写。Direction 使用 input/output/both。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Values: <p>至少一个字符串值；同一过滤项内多个值为 OR，不同过滤项之间为 AND。例如 Enabled 的值为字符串 "true"，不是布尔值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array

        attr_accessor :Name, :Values

        def initialize(name=nil, values=nil)
          @Name = name
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
        end
      end

      # 自定义安全护栏业务资源引用
      class CustomGuardrailResourceRef < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>被审核的业务资源类型：model_api 模型 API；mcp_server MCP Server（当前支持 Streamable HTTP）；agent_api Agent API（当前支持 A2A）。</p>
        # @type ResourceType: String
        # @param ResourceId: <p>上述类型的管控业务资源 ID，可从 DescribeAIGWCustomGuardrailBindableResources 获取；不是审核引擎 ServiceId，也不是 Kong RouteId。请原样使用接口返回 ID。</p>
        # @type ResourceId: String

        attr_accessor :ResourceType, :ResourceId

        def initialize(resourcetype=nil, resourceid=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # 自定义安全护栏业务资源引用
      class CustomGuardrailResourceRefInput < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>被审核的业务资源类型：model_api 模型 API；mcp_server MCP Server（当前支持 Streamable HTTP）；agent_api Agent API（当前支持 A2A）。</p>
        # @type ResourceType: String
        # @param ResourceId: <p>上述类型的管控业务资源 ID，可从 DescribeAIGWCustomGuardrailBindableResources 获取；不是审核引擎 ServiceId，也不是 Kong RouteId。请原样使用接口返回 ID。</p>
        # @type ResourceId: String

        attr_accessor :ResourceType, :ResourceId

        def initialize(resourcetype=nil, resourceid=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # 自定义安全护栏生效范围
      class CustomGuardrailScope < TencentCloud::Common::AbstractModel
        # @param BindType: <p>绑定方式：resource 显式指定业务资源；global 覆盖网关中当前支持的业务资源，由平台关联到其 Kong Route，并随受支持的资源变更协调绑定。不是创建一个独立的 Kong global 插件。相同 Route 不能同时被多个自定义护栏策略占用。</p>
        # @type BindType: String
        # @param Resources: <p>BindType=resource 时必填，1～200 个资源，ResourceType/ResourceId 组合不得重复；global 时不应填写资源或传 []。Modify 传入 Scope 时替换整个范围，不是增量追加。暂不纳入 Dify/Custom Agent 和 Legacy SSE MCP。</p>
        # @type Resources: Array

        attr_accessor :BindType, :Resources

        def initialize(bindtype=nil, resources=nil)
          @BindType = bindtype
          @Resources = resources
        end

        def deserialize(params)
          @BindType = params['BindType']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              customguardrailresourceref_tmp = CustomGuardrailResourceRef.new
              customguardrailresourceref_tmp.deserialize(i)
              @Resources << customguardrailresourceref_tmp
            end
          end
        end
      end

      # 自定义安全护栏生效范围
      class CustomGuardrailScopeInput < TencentCloud::Common::AbstractModel
        # @param BindType: <p>绑定方式：resource 显式指定业务资源；global 覆盖网关中当前支持的业务资源，由平台关联到其 Kong Route，并随受支持的资源变更协调绑定。不是创建一个独立的 Kong global 插件。相同 Route 不能同时被多个自定义护栏策略占用。</p>
        # @type BindType: String
        # @param Resources: <p>BindType=resource 时必填，1～200 个资源，ResourceType/ResourceId 组合不得重复；global 时不应填写资源或传 []。Modify 传入 Scope 时替换整个范围，不是增量追加。暂不纳入 Dify/Custom Agent 和 Legacy SSE MCP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Resources: Array

        attr_accessor :BindType, :Resources

        def initialize(bindtype=nil, resources=nil)
          @BindType = bindtype
          @Resources = resources
        end

        def deserialize(params)
          @BindType = params['BindType']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              customguardrailresourcerefinput_tmp = CustomGuardrailResourceRefInput.new
              customguardrailresourcerefinput_tmp.deserialize(i)
              @Resources << customguardrailresourcerefinput_tmp
            end
          end
        end
      end

      # 自定义安全护栏审核服务配置
      class CustomGuardrailServiceConfig < TencentCloud::Common::AbstractModel
        # @param AddressMode: <p>审核服务地址来源：manual 手动填写完整 URL，service 引用本网关服务管理中的 Kong Service。二者互斥；创建时按接口要求显式传入。</p>
        # @type AddressMode: String
        # @param ServiceId: <p>AddressMode=service 时必填。填写审核引擎对应的 Kong Service ID，不是被审核的模型 API、MCP Server 或 Agent API ID。按该服务的 protocol、host、port、path 拼出审核 URL；直接请求该 URL，不是经过该服务的网关 Route，也不会自动继承其 Route 插件或业务鉴权。manual 模式不得填写。</p>
        # @type ServiceId: String
        # @param Endpoint: <p>AddressMode=manual 时必填，审核引擎接受 POST 的 HTTP/HTTPS 完整 URL，例如 https://audit.example.com/v2/audit；路径以实际引擎为准，不会自动补 /v2/audit。service 模式不得填写。请填写 URL 原文，不要粘贴 Markdown 链接。</p>
        # @type Endpoint: String
        # @param SSLVerify: <p>是否校验审核引擎 HTTPS 证书，创建默认 true；仅影响审核 HTTP 调用，不是客户端访问网关的 TLS 设置。</p>
        # @type SSLVerify: Boolean
        # @param QueryPassthroughEnabled: <p>是否把原业务请求的完整 Query 字符串写入送审包，创建默认 false。开启可能把 Query 中的凭据或个人信息传给审核服务，须确认接收方可信；不是审核服务 URL 自身的 Query 开关。</p>
        # @type QueryPassthroughEnabled: Boolean
        # @param HeaderAllowList: <p>允许额外写入送审包的原始 HTTP Header 名称，最多 64 项，每项最长 128 字节；名称不区分大小写，默认 []。内置保留 content-type、accept、mcp-protocol-version、a2a-version；Authorization、Cookie、API Key、MCP 会话标识和内部 Relay 等受限头不会因加入本列表而放行。审核服务自身的鉴权请使用 AuthConfig。</p>
        # @type HeaderAllowList: Array

        attr_accessor :AddressMode, :ServiceId, :Endpoint, :SSLVerify, :QueryPassthroughEnabled, :HeaderAllowList

        def initialize(addressmode=nil, serviceid=nil, endpoint=nil, sslverify=nil, querypassthroughenabled=nil, headerallowlist=nil)
          @AddressMode = addressmode
          @ServiceId = serviceid
          @Endpoint = endpoint
          @SSLVerify = sslverify
          @QueryPassthroughEnabled = querypassthroughenabled
          @HeaderAllowList = headerallowlist
        end

        def deserialize(params)
          @AddressMode = params['AddressMode']
          @ServiceId = params['ServiceId']
          @Endpoint = params['Endpoint']
          @SSLVerify = params['SSLVerify']
          @QueryPassthroughEnabled = params['QueryPassthroughEnabled']
          @HeaderAllowList = params['HeaderAllowList']
        end
      end

      # 自定义安全护栏审核服务配置
      class CustomGuardrailServiceConfigInput < TencentCloud::Common::AbstractModel
        # @param AddressMode: <p>审核服务地址来源，必须显式选择 service（已有服务）或 manual（手动 URL）；不得省略、为空或 null。service 时 ServiceId 必填，manual 时 Endpoint 必填，两种地址互斥。</p>
        # @type AddressMode: String
        # @param ServiceId: <p>AddressMode=service 时必填。填写审核引擎对应的 Kong Service ID，不是被审核的模型 API、MCP Server 或 Agent API ID。按该服务的 protocol、host、port、path 拼出审核 URL；直接请求该 URL，不是经过该服务的网关 Route，也不会自动继承其 Route 插件或业务鉴权。manual 模式不得填写。</p>
        # @type ServiceId: String
        # @param Endpoint: <p>AddressMode=manual 时必填，审核引擎接受 POST 的 HTTP/HTTPS 完整 URL，例如 https://audit.example.com/v2/audit；路径以实际引擎为准，不会自动补 /v2/audit。service 模式不得填写。请填写 URL 原文，不要粘贴 Markdown 链接。</p>
        # @type Endpoint: String
        # @param SSLVerify: <p>是否校验审核引擎 HTTPS 证书，创建默认 true；仅影响审核 HTTP 调用，不是客户端访问网关的 TLS 设置。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SSLVerify: Boolean
        # @param QueryPassthroughEnabled: <p>是否把原业务请求的完整 Query 字符串写入送审包，创建默认 false。开启可能把 Query 中的凭据或个人信息传给审核服务，须确认接收方可信；不是审核服务 URL 自身的 Query 开关。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryPassthroughEnabled: Boolean
        # @param HeaderAllowList: <p>允许额外写入送审包的原始 HTTP Header 名称，最多 64 项，每项最长 128 字节；名称不区分大小写，默认 []。内置保留 content-type、accept、mcp-protocol-version、a2a-version；Authorization、Cookie、API Key、MCP 会话标识和内部 Relay 等受限头不会因加入本列表而放行。审核服务自身的鉴权请使用 AuthConfig。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeaderAllowList: Array

        attr_accessor :AddressMode, :ServiceId, :Endpoint, :SSLVerify, :QueryPassthroughEnabled, :HeaderAllowList

        def initialize(addressmode=nil, serviceid=nil, endpoint=nil, sslverify=nil, querypassthroughenabled=nil, headerallowlist=nil)
          @AddressMode = addressmode
          @ServiceId = serviceid
          @Endpoint = endpoint
          @SSLVerify = sslverify
          @QueryPassthroughEnabled = querypassthroughenabled
          @HeaderAllowList = headerallowlist
        end

        def deserialize(params)
          @AddressMode = params['AddressMode']
          @ServiceId = params['ServiceId']
          @Endpoint = params['Endpoint']
          @SSLVerify = params['SSLVerify']
          @QueryPassthroughEnabled = params['QueryPassthroughEnabled']
          @HeaderAllowList = params['HeaderAllowList']
        end
      end

      # 局部更新配置。只更新显式提供字段；未传字段保留。条件必填按合并后的完整策略校验，不会要求每次重传全部配置。
      class CustomGuardrailServiceConfigPatch < TencentCloud::Common::AbstractModel
        # @param AddressMode: <p>局部更新：省略本字段保留原值；显式填写须满足枚举及条件必填约束。审核服务地址来源，必须显式选择 service（已有服务）或 manual（手动 URL）；不得省略、为空或 null。service 时 ServiceId 必填，manual 时 Endpoint 必填，两种地址互斥。</p>
        # @type AddressMode: String
        # @param ServiceId: <p>AddressMode=service 时必填。填写审核引擎对应的 Kong Service ID，不是被审核的模型 API、MCP Server 或 Agent API ID。按该服务的 protocol、host、port、path 拼出审核 URL；直接请求该 URL，不是经过该服务的网关 Route，也不会自动继承其 Route 插件或业务鉴权。manual 模式不得填写。</p><p>修改时省略本字段保留原值。</p>
        # @type ServiceId: String
        # @param Endpoint: <p>AddressMode=manual 时必填，审核引擎接受 POST 的 HTTP/HTTPS 完整 URL，例如 https://audit.example.com/v2/audit；路径以实际引擎为准，不会自动补 /v2/audit。service 模式不得填写。请填写 URL 原文，不要粘贴 Markdown 链接。</p><p>修改时省略本字段保留原值。</p>
        # @type Endpoint: String
        # @param SSLVerify: <p>是否校验审核引擎 HTTPS 证书，创建默认 true；仅影响审核 HTTP 调用，不是客户端访问网关的 TLS 设置。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SSLVerify: Boolean
        # @param QueryPassthroughEnabled: <p>是否把原业务请求的完整 Query 字符串写入送审包，创建默认 false。开启可能把 Query 中的凭据或个人信息传给审核服务，须确认接收方可信；不是审核服务 URL 自身的 Query 开关。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryPassthroughEnabled: Boolean
        # @param HeaderAllowList: <p>允许额外写入送审包的原始 HTTP Header 名称，最多 64 项，每项最长 128 字节；名称不区分大小写，默认 []。内置保留 content-type、accept、mcp-protocol-version、a2a-version；Authorization、Cookie、API Key、MCP 会话标识和内部 Relay 等受限头不会因加入本列表而放行。审核服务自身的鉴权请使用 AuthConfig。</p><p>修改时省略本字段保留原值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeaderAllowList: Array

        attr_accessor :AddressMode, :ServiceId, :Endpoint, :SSLVerify, :QueryPassthroughEnabled, :HeaderAllowList

        def initialize(addressmode=nil, serviceid=nil, endpoint=nil, sslverify=nil, querypassthroughenabled=nil, headerallowlist=nil)
          @AddressMode = addressmode
          @ServiceId = serviceid
          @Endpoint = endpoint
          @SSLVerify = sslverify
          @QueryPassthroughEnabled = querypassthroughenabled
          @HeaderAllowList = headerallowlist
        end

        def deserialize(params)
          @AddressMode = params['AddressMode']
          @ServiceId = params['ServiceId']
          @Endpoint = params['Endpoint']
          @SSLVerify = params['SSLVerify']
          @QueryPassthroughEnabled = params['QueryPassthroughEnabled']
          @HeaderAllowList = params['HeaderAllowList']
        end
      end

      # 自定义安全护栏资源同步失败信息
      class CustomGuardrailSyncFailure < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型；策略级错误时为 policy</p>
        # @type ResourceType: String
        # @param ResourceId: <p>资源 ID</p>
        # @type ResourceId: String
        # @param RouteId: <p>底层 Kong Route ID</p>
        # @type RouteId: String
        # @param Error: <p>错误摘要</p>
        # @type Error: String

        attr_accessor :ResourceType, :ResourceId, :RouteId, :Error

        def initialize(resourcetype=nil, resourceid=nil, routeid=nil, error=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @RouteId = routeid
          @Error = error
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @RouteId = params['RouteId']
          @Error = params['Error']
        end
      end

      # 默认kong路由，目前只在 LLM 模型 API相 关接口使用
      class DefaultKongRoute < TencentCloud::Common::AbstractModel
        # @param Name: <p>服务名字</p>
        # @type Name: String
        # @param ID: <p>服务ID</p>
        # @type ID: String
        # @param Methods: <p>HTTP Method</p>
        # @type Methods: Array
        # @param Paths: <p>Http Path</p>
        # @type Paths: Array

        attr_accessor :Name, :ID, :Methods, :Paths

        def initialize(name=nil, id=nil, methods=nil, paths=nil)
          @Name = name
          @ID = id
          @Methods = methods
          @Paths = paths
        end

        def deserialize(params)
          @Name = params['Name']
          @ID = params['ID']
          @Methods = params['Methods']
          @Paths = params['Paths']
        end
      end

      # DeleteAIGWCustomGuardrailPolicy请求参数结构体
      class DeleteAIGWCustomGuardrailPolicyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String

        attr_accessor :GatewayId, :PolicyId

        def initialize(gatewayid=nil, policyid=nil)
          @GatewayId = gatewayid
          @PolicyId = policyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @PolicyId = params['PolicyId']
        end
      end

      # DeleteAIGWCustomGuardrailPolicy返回参数结构体
      class DeleteAIGWCustomGuardrailPolicyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DeleteAIGWCustomGuardrailPolicyResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DeleteAIGWCustomGuardrailPolicyResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除自定义安全护栏策略结果
      class DeleteAIGWCustomGuardrailPolicyResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>是否完成插件投影清理并删除策略。false 时策略保留供重试，应检查 FailedResources。</p>
        # @type Success: Boolean
        # @param FailedResources: <p>投影清理失败的业务资源</p>
        # @type FailedResources: Array

        attr_accessor :Success, :FailedResources

        def initialize(success=nil, failedresources=nil)
          @Success = success
          @FailedResources = failedresources
        end

        def deserialize(params)
          @Success = params['Success']
          unless params['FailedResources'].nil?
            @FailedResources = []
            params['FailedResources'].each do |i|
              customguardrailsyncfailure_tmp = CustomGuardrailSyncFailure.new
              customguardrailsyncfailure_tmp.deserialize(i)
              @FailedResources << customguardrailsyncfailure_tmp
            end
          end
        end
      end

      # DeleteAIGWLLMCustomModel请求参数结构体
      class DeleteAIGWLLMCustomModelRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param CustomModelId: <p>自定义模型 ID。以 cm- 开头，其余仅允许字母、数字、-、_、.，且属于本实例。创建接口返回的 ID 为 cm- 加 8 位十六进制。</p>
        # @type CustomModelId: String

        attr_accessor :GatewayId, :CustomModelId

        def initialize(gatewayid=nil, custommodelid=nil)
          @GatewayId = gatewayid
          @CustomModelId = custommodelid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @CustomModelId = params['CustomModelId']
        end
      end

      # DeleteAIGWLLMCustomModel返回参数结构体
      class DeleteAIGWLLMCustomModelResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAIGWMAG请求参数结构体
      class DeleteAIGWMAGRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param MagId: <p>MAG ID</p>
        # @type MagId: String

        attr_accessor :GatewayId, :MagId

        def initialize(gatewayid=nil, magid=nil)
          @GatewayId = gatewayid
          @MagId = magid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @MagId = params['MagId']
        end
      end

      # DeleteAIGWMAG返回参数结构体
      class DeleteAIGWMAGResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayAIQuota请求参数结构体
      class DeleteCloudNativeAPIGatewayAIQuotaRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Id: <p>配额id</p>
        # @type Id: String

        attr_accessor :GatewayId, :Id

        def initialize(gatewayid=nil, id=nil)
          @GatewayId = gatewayid
          @Id = id
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
        end
      end

      # DeleteCloudNativeAPIGatewayAIQuota返回参数结构体
      class DeleteCloudNativeAPIGatewayAIQuotaResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayAIServiceSource请求参数结构体
      class DeleteCloudNativeAPIGatewayAIServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param SourceId: <p>服务来源id</p>
        # @type SourceId: String
        # @param SourceType: <p>服务来源类型</p><p>枚举值：</p><ul><li>Registry： 普通注册中心</li><li>MCPRegistry： MCP注册中心</li><li>DNS： 域名服务</li></ul>
        # @type SourceType: String

        attr_accessor :GatewayId, :SourceId, :SourceType

        def initialize(gatewayid=nil, sourceid=nil, sourcetype=nil)
          @GatewayId = gatewayid
          @SourceId = sourceid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
        end
      end

      # DeleteCloudNativeAPIGatewayAIServiceSource返回参数结构体
      class DeleteCloudNativeAPIGatewayAIServiceSourceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayCertificate请求参数结构体
      class DeleteCloudNativeAPIGatewayCertificateRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 证书Id
        # @type Id: String

        attr_accessor :GatewayId, :Id

        def initialize(gatewayid=nil, id=nil)
          @GatewayId = gatewayid
          @Id = id
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
        end
      end

      # DeleteCloudNativeAPIGatewayCertificate返回参数结构体
      class DeleteCloudNativeAPIGatewayCertificateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayConsumerGroup请求参数结构体
      class DeleteCloudNativeAPIGatewayConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConsumerGroupId: 消费者组ID<p>CustomOrganization 时必须为当前网关自定义部门 UUID，保留系统节点、子部门、成员与授权/MCP 依赖检查。Legacy 原 cg-* 及已有 UUID 兼容行为不变。成功响应不新增 Result。</p>
        # @type ConsumerGroupId: String
        # @param OperationSource: <p>调用业务来源，可选 Legacy 或 CustomOrganization；省略或空串按 Legacy。Legacy 保持原行为，CustomOrganization 用于自定义组织架构。该字段不替代鉴权，不改变资源归属，不覆盖 RequestSource。来源保存在操作记录请求内容中。</p>
        # @type OperationSource: String

        attr_accessor :GatewayId, :ConsumerGroupId, :OperationSource

        def initialize(gatewayid=nil, consumergroupid=nil, operationsource=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @OperationSource = operationsource
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @OperationSource = params['OperationSource']
        end
      end

      # DeleteCloudNativeAPIGatewayConsumerGroup返回参数结构体
      class DeleteCloudNativeAPIGatewayConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayConsumer请求参数结构体
      class DeleteCloudNativeAPIGatewayConsumerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConsumerId: 消费者ID<p>CustomOrganization 仅允许手工/存量消费者，拒绝目录来源、非空 SyncSourceId、Public 和只读保留对象，即使原源已删除也不借此入口清理。删除复用原依赖检查及全归属/凭证/授权清理，Legacy 原行为不变。成功响应不新增 Result。</p>
        # @type ConsumerId: String
        # @param OperationSource: <p>调用业务来源，可选 Legacy 或 CustomOrganization；省略或空串按 Legacy。Legacy 保持原行为，CustomOrganization 用于自定义组织架构。该字段不替代鉴权，不改变资源归属，不覆盖 RequestSource。来源保存在操作记录请求内容中。</p>
        # @type OperationSource: String

        attr_accessor :GatewayId, :ConsumerId, :OperationSource

        def initialize(gatewayid=nil, consumerid=nil, operationsource=nil)
          @GatewayId = gatewayid
          @ConsumerId = consumerid
          @OperationSource = operationsource
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerId = params['ConsumerId']
          @OperationSource = params['OperationSource']
        end
      end

      # DeleteCloudNativeAPIGatewayConsumer返回参数结构体
      class DeleteCloudNativeAPIGatewayConsumerResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayIPRestriction请求参数结构体
      class DeleteCloudNativeAPIGatewayIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String

        attr_accessor :GatewayId, :SourceId, :SourceType

        def initialize(gatewayid=nil, sourceid=nil, sourcetype=nil)
          @GatewayId = gatewayid
          @SourceId = sourceid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
        end
      end

      # DeleteCloudNativeAPIGatewayIPRestriction返回参数结构体
      class DeleteCloudNativeAPIGatewayIPRestrictionResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayLLMCache请求参数结构体
      class DeleteCloudNativeAPIGatewayLLMCacheRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String

        attr_accessor :GatewayId, :ResourceType, :ResourceId

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMCache返回参数结构体
      class DeleteCloudNativeAPIGatewayLLMCacheResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayLLMModelAPIBindModelService请求参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelAPIBindModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 id。
        # @type GatewayId: String
        # @param ModelAPIId: 模型 API ID，全局唯一标识
        # @type ModelAPIId: String
        # @param ModelServiceId: 关联的模型服务 ID，目前限制了一个模型 API 只能关联一个模型服务。
        # @type ModelServiceId: String

        attr_accessor :GatewayId, :ModelAPIId, :ModelServiceId

        def initialize(gatewayid=nil, modelapiid=nil, modelserviceid=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
          @ModelServiceId = modelserviceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
          @ModelServiceId = params['ModelServiceId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelAPIBindModelService返回参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelAPIBindModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否成功
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelAPI请求参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelAPIRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 id。
        # @type GatewayId: String
        # @param ModelAPIId: 模型 API ID，全局唯一标识。
        # @type ModelAPIId: String

        attr_accessor :GatewayId, :ModelAPIId

        def initialize(gatewayid=nil, modelapiid=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelAPI返回参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelAPIResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功。</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelPrice请求参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelPriceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param Id: <p>模型价格ID</p>
        # @type Id: Integer
        # @param ModelPriceId: <p>模型单价配置UUID</p>
        # @type ModelPriceId: String

        attr_accessor :GatewayId, :Id, :ModelPriceId
        extend Gem::Deprecate
        deprecate :Id, :none, 2026, 12
        deprecate :Id=, :none, 2026, 12

        def initialize(gatewayid=nil, id=nil, modelpriceid=nil)
          @GatewayId = gatewayid
          @Id = id
          @ModelPriceId = modelpriceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @ModelPriceId = params['ModelPriceId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelPrice返回参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelPriceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayLLMModelService请求参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 id。
        # @type GatewayId: String
        # @param ModelServiceId: 模型服务 ID，全局唯一标识。
        # @type ModelServiceId: String

        attr_accessor :GatewayId, :ModelServiceId

        def initialize(gatewayid=nil, modelserviceid=nil)
          @GatewayId = gatewayid
          @ModelServiceId = modelserviceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelServiceId = params['ModelServiceId']
        end
      end

      # DeleteCloudNativeAPIGatewayLLMModelService返回参数结构体
      class DeleteCloudNativeAPIGatewayLLMModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功。</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPRoute请求参数结构体
      class DeleteCloudNativeAPIGatewayMCPRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param RouteId: <p>路由ID</p>
        # @type RouteId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :RouteId, :ServerId

        def initialize(gatewayid=nil, routeid=nil, serverid=nil)
          @GatewayId = gatewayid
          @RouteId = routeid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @RouteId = params['RouteId']
          @ServerId = params['ServerId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPRoute返回参数结构体
      class DeleteCloudNativeAPIGatewayMCPRouteResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayMCPServer请求参数结构体
      class DeleteCloudNativeAPIGatewayMCPServerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>云原生API网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :ServerId

        def initialize(gatewayid=nil, serverid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPServer返回参数结构体
      class DeleteCloudNativeAPIGatewayMCPServerResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayMCPToolGroup请求参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String

        attr_accessor :GatewayId, :GroupId

        def initialize(gatewayid=nil, groupid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPToolGroup返回参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>删除结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPTool请求参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ToolId: <p>工具id</p>
        # @type ToolId: String
        # @param ServerId: <p>MCP 服务 id</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :ToolId, :ServerId

        def initialize(gatewayid=nil, toolid=nil, serverid=nil)
          @GatewayId = gatewayid
          @ToolId = toolid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ToolId = params['ToolId']
          @ServerId = params['ServerId']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPTool返回参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayMCPToolVersion请求参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolVersionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param ToolVersion: <p>mcp tool版本</p>
        # @type ToolVersion: String

        attr_accessor :GatewayId, :ServerId, :ToolId, :ToolVersion

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, toolversion=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @ToolVersion = toolversion
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @ToolVersion = params['ToolVersion']
        end
      end

      # DeleteCloudNativeAPIGatewayMCPToolVersion返回参数结构体
      class DeleteCloudNativeAPIGatewayMCPToolVersionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>删除mcp tool版本结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DeleteCloudNativeAPIGateway请求参数结构体
      class DeleteCloudNativeAPIGatewayRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param DeleteClsTopic: 是否删除实例关联的 CLS 日志主题。
        # @type DeleteClsTopic: Boolean

        attr_accessor :GatewayId, :DeleteClsTopic

        def initialize(gatewayid=nil, deleteclstopic=nil)
          @GatewayId = gatewayid
          @DeleteClsTopic = deleteclstopic
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @DeleteClsTopic = params['DeleteClsTopic']
        end
      end

      # DeleteCloudNativeAPIGateway返回参数结构体
      class DeleteCloudNativeAPIGatewayResponse < TencentCloud::Common::AbstractModel
        # @param Result: 删除云原生API网关实例响应结果。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DeleteCloudNativeAPIGatewayResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DeleteCloudNativeAPIGatewayResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除云原生API网关响应结果。
      class DeleteCloudNativeAPIGatewayResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>云原生网关ID。</p>
        # @type GatewayId: String
        # @param Status: <p>云原生网关状态。</p>
        # @type Status: String
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String

        attr_accessor :GatewayId, :Status, :TaskId

        def initialize(gatewayid=nil, status=nil, taskid=nil)
          @GatewayId = gatewayid
          @Status = status
          @TaskId = taskid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Status = params['Status']
          @TaskId = params['TaskId']
        end
      end

      # DeleteCloudNativeAPIGatewaySecretKey请求参数结构体
      class DeleteCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SecretKeyId: 密钥id
        # @type SecretKeyId: String

        attr_accessor :GatewayId, :SecretKeyId

        def initialize(gatewayid=nil, secretkeyid=nil)
          @GatewayId = gatewayid
          @SecretKeyId = secretkeyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SecretKeyId = params['SecretKeyId']
        end
      end

      # DeleteCloudNativeAPIGatewaySecretKey返回参数结构体
      class DeleteCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAIGWConsumerGroupAIQuotaAllocation请求参数结构体
      class DescribeAIGWConsumerGroupAIQuotaAllocationRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>当前消费者组的组织 UUID，与 ResourceType=ConsumerGroup 配额的 ResourceId 相同。</p>
        # @type ConsumerGroupId: String
        # @param QuotaType: <p>配额类型：RequestCount、TotalToken、Cost。</p>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期：Day（日）、Week（周）、Month（月）、Year（年）、Unlimit（不按周期重置，不表示额度无限）。</p>
        # @type PeriodUnit: String

        attr_accessor :GatewayId, :ConsumerGroupId, :QuotaType, :PeriodUnit

        def initialize(gatewayid=nil, consumergroupid=nil, quotatype=nil, periodunit=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @QuotaType = quotatype
          @PeriodUnit = periodunit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
        end
      end

      # DescribeAIGWConsumerGroupAIQuotaAllocation返回参数结构体
      class DescribeAIGWConsumerGroupAIQuotaAllocationResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>查询消费者组配额分配建议结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWConsumerGroupAIQuotaAllocationResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWConsumerGroupAIQuotaAllocationResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIGWConsumerGroupAIQuotaList请求参数结构体
      class DescribeAIGWConsumerGroupAIQuotaListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>当前消费者组的组织 UUID，与 ResourceType=ConsumerGroup 配额的 ResourceId 相同。</p>
        # @type ConsumerGroupId: String
        # @param RelationType: <p>关系范围。CurrentAndAncestors：当前组及沿全部父边可达的祖先；DescendantsAndDirectConsumers：沿全部子边可达的所有后代组，以及本组存在且未软删除的全部直属消费者，不含后代组成员。自定义和同步组织均不按 IsPrimary 筛选，重复资源按类型和 UUID 去重。</p>
        # @type RelationType: String
        # @param Limit: <p>每页规则数，必填，范围 1～100。</p>
        # @type Limit: Integer
        # @param QuotaType: <p>可选，RequestCount、TotalToken、Cost；省略查询全部类型。</p>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期：Day（日）、Week（周）、Month（月）、Year（年）、Unlimit（不按周期重置，不表示额度无限）。 可选，省略查询全部周期。</p>
        # @type PeriodUnit: String
        # @param AlarmLevels: <p>告警等级过滤，可选 Normal、Warning、NearLimit、Exceeded，最多 4 项。仅过滤列表，不影响全范围 AlarmStatistics。</p>
        # @type AlarmLevels: Array
        # @param Offset: <p>分页偏移量，可选，默认 0，不能小于 0。</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :ConsumerGroupId, :RelationType, :Limit, :QuotaType, :PeriodUnit, :AlarmLevels, :Offset

        def initialize(gatewayid=nil, consumergroupid=nil, relationtype=nil, limit=nil, quotatype=nil, periodunit=nil, alarmlevels=nil, offset=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @RelationType = relationtype
          @Limit = limit
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @AlarmLevels = alarmlevels
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @RelationType = params['RelationType']
          @Limit = params['Limit']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @AlarmLevels = params['AlarmLevels']
          @Offset = params['Offset']
        end
      end

      # DescribeAIGWConsumerGroupAIQuotaList返回参数结构体
      class DescribeAIGWConsumerGroupAIQuotaListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>查询消费者组关联配额列表结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWConsumerGroupAIQuotaListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWConsumerGroupAIQuotaListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIGWCustomGuardrailBindableResources请求参数结构体
      class DescribeAIGWCustomGuardrailBindableResourcesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型：model_api、mcp_server 或 agent_api</p>
        # @type ResourceType: String
        # @param PolicyId: <p>当前策略 ID；用于排除自身占用</p>
        # @type PolicyId: String
        # @param Keyword: <p>按资源名称或路径模糊搜索</p>
        # @type Keyword: String
        # @param Offset: <p>分页偏移量，最小 0</p>
        # @type Offset: Integer
        # @param Limit: <p>单页数量，范围 1～100，默认 20</p>
        # @type Limit: Integer

        attr_accessor :GatewayId, :ResourceType, :PolicyId, :Keyword, :Offset, :Limit

        def initialize(gatewayid=nil, resourcetype=nil, policyid=nil, keyword=nil, offset=nil, limit=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @PolicyId = policyid
          @Keyword = keyword
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @PolicyId = params['PolicyId']
          @Keyword = params['Keyword']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAIGWCustomGuardrailBindableResources返回参数结构体
      class DescribeAIGWCustomGuardrailBindableResourcesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeAIGWCustomGuardrailBindableResourcesResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeAIGWCustomGuardrailBindableResourcesResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询自定义安全护栏可绑定资源结果
      class DescribeAIGWCustomGuardrailBindableResourcesResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的资源总数</p>
        # @type TotalCount: Integer
        # @param DataList: <p>可绑定资源列表</p>
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              customguardrailbindableresource_tmp = CustomGuardrailBindableResource.new
              customguardrailbindableresource_tmp.deserialize(i)
              @DataList << customguardrailbindableresource_tmp
            end
          end
        end
      end

      # DescribeAIGWCustomGuardrailCapabilities请求参数结构体
      class DescribeAIGWCustomGuardrailCapabilitiesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String

        attr_accessor :GatewayId

        def initialize(gatewayid=nil)
          @GatewayId = gatewayid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
        end
      end

      # DescribeAIGWCustomGuardrailCapabilities返回参数结构体
      class DescribeAIGWCustomGuardrailCapabilitiesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeAIGWCustomGuardrailCapabilitiesResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeAIGWCustomGuardrailCapabilitiesResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询自定义安全护栏能力结果
      class DescribeAIGWCustomGuardrailCapabilitiesResult < TencentCloud::Common::AbstractModel
        # @param MinGatewayVersion: <p>支持该能力的最低网关版本，当前为 3.9.6</p>
        # @type MinGatewayVersion: String
        # @param SupportedResourceTypes: <p>支持绑定的业务资源类型</p>
        # @type SupportedResourceTypes: Array
        # @param SupportedProtocols: <p>当前控制面允许绑定的协议分类，以返回值为准；不表示每种协议变体均可用。目前不开放 Dify、Custom Agent、Legacy SSE MCP。</p>
        # @type SupportedProtocols: Array
        # @param SupportedDirections: <p>当前允许配置的审核方向，仅 input（仅输入）和 both（输入加输出）。</p>
        # @type SupportedDirections: Array
        # @param SupportsStreaming: <p>是否支持流式请求与响应审核</p>
        # @type SupportsStreaming: Boolean
        # @param SupportsFieldMapping: <p>是否支持自定义审核响应字段映射</p>
        # @type SupportsFieldMapping: Boolean
        # @param DefaultBlockMessage: <p>系统默认拦截提示</p>
        # @type DefaultBlockMessage: String
        # @param MaxBlockMessageLength: <p>拦截提示最大字符数</p>
        # @type MaxBlockMessageLength: Integer
        # @param Limits: <p>控制面公布的能力限制/默认值，不是当前请求可修改的配置对象，也不是逐个 DP 实时读取值。窗口大小、并发审核数等未作为策略 API 入参开放。</p>
        # @type Limits: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailCapabilityLimits`

        attr_accessor :MinGatewayVersion, :SupportedResourceTypes, :SupportedProtocols, :SupportedDirections, :SupportsStreaming, :SupportsFieldMapping, :DefaultBlockMessage, :MaxBlockMessageLength, :Limits

        def initialize(mingatewayversion=nil, supportedresourcetypes=nil, supportedprotocols=nil, supporteddirections=nil, supportsstreaming=nil, supportsfieldmapping=nil, defaultblockmessage=nil, maxblockmessagelength=nil, limits=nil)
          @MinGatewayVersion = mingatewayversion
          @SupportedResourceTypes = supportedresourcetypes
          @SupportedProtocols = supportedprotocols
          @SupportedDirections = supporteddirections
          @SupportsStreaming = supportsstreaming
          @SupportsFieldMapping = supportsfieldmapping
          @DefaultBlockMessage = defaultblockmessage
          @MaxBlockMessageLength = maxblockmessagelength
          @Limits = limits
        end

        def deserialize(params)
          @MinGatewayVersion = params['MinGatewayVersion']
          @SupportedResourceTypes = params['SupportedResourceTypes']
          @SupportedProtocols = params['SupportedProtocols']
          @SupportedDirections = params['SupportedDirections']
          @SupportsStreaming = params['SupportsStreaming']
          @SupportsFieldMapping = params['SupportsFieldMapping']
          @DefaultBlockMessage = params['DefaultBlockMessage']
          @MaxBlockMessageLength = params['MaxBlockMessageLength']
          unless params['Limits'].nil?
            @Limits = CustomGuardrailCapabilityLimits.new
            @Limits.deserialize(params['Limits'])
          end
        end
      end

      # DescribeAIGWCustomGuardrailHits请求参数结构体
      class DescribeAIGWCustomGuardrailHitsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param StartTime: <p>查询起始时间，Unix 秒级时间戳</p>
        # @type StartTime: Integer
        # @param EndTime: <p>查询结束时间，Unix 秒级时间戳</p>
        # @type EndTime: Integer
        # @param Offset: <p>分页偏移量，最小 0</p>
        # @type Offset: Integer
        # @param Limit: <p>单页数量，范围 1～100，默认 20</p>
        # @type Limit: Integer
        # @param Filters: <p>审核记录过滤条件</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :StartTime, :EndTime, :Offset, :Limit, :Filters

        def initialize(gatewayid=nil, starttime=nil, endtime=nil, offset=nil, limit=nil, filters=nil)
          @GatewayId = gatewayid
          @StartTime = starttime
          @EndTime = endtime
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              customguardrailhitfilter_tmp = CustomGuardrailHitFilter.new
              customguardrailhitfilter_tmp.deserialize(i)
              @Filters << customguardrailhitfilter_tmp
            end
          end
        end
      end

      # DescribeAIGWCustomGuardrailHits返回参数结构体
      class DescribeAIGWCustomGuardrailHitsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeAIGWCustomGuardrailHitsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeAIGWCustomGuardrailHitsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询自定义安全护栏命中记录结果
      class DescribeAIGWCustomGuardrailHitsResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>时间范围和过滤条件内匹配的审核日志总数，分页前统计；不再限定为最多 1000 条。日志异常条目可能无法解析为 Hits。</p>
        # @type TotalCount: Integer
        # @param Hits: <p>当前页审核记录，按时间倒序；同一业务请求的多次送审会产生多条记录，不能直接把条数当业务请求数。</p>
        # @type Hits: Array
        # @param Truncated: <p>兼容字段，当前分页查询返回 false；用 Offset、Limit、TotalCount 翻页。1000 条限制只适用于导出接口。</p>
        # @type Truncated: Boolean

        attr_accessor :TotalCount, :Hits, :Truncated

        def initialize(totalcount=nil, hits=nil, truncated=nil)
          @TotalCount = totalcount
          @Hits = hits
          @Truncated = truncated
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Hits'].nil?
            @Hits = []
            params['Hits'].each do |i|
              customguardrailhit_tmp = CustomGuardrailHit.new
              customguardrailhit_tmp.deserialize(i)
              @Hits << customguardrailhit_tmp
            end
          end
          @Truncated = params['Truncated']
        end
      end

      # DescribeAIGWCustomGuardrailPolicyList请求参数结构体
      class DescribeAIGWCustomGuardrailPolicyListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param Limit: <p>单页数量，范围 1～100</p>
        # @type Limit: Integer
        # @param Keyword: <p>按策略名称或描述模糊搜索</p>
        # @type Keyword: String
        # @param Filters: <p>策略过滤条件</p>
        # @type Filters: Array
        # @param Offset: <p>分页偏移量，最小 0</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :Limit, :Keyword, :Filters, :Offset

        def initialize(gatewayid=nil, limit=nil, keyword=nil, filters=nil, offset=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Keyword = keyword
          @Filters = filters
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Keyword = params['Keyword']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              customguardrailpolicyfilter_tmp = CustomGuardrailPolicyFilter.new
              customguardrailpolicyfilter_tmp.deserialize(i)
              @Filters << customguardrailpolicyfilter_tmp
            end
          end
          @Offset = params['Offset']
        end
      end

      # DescribeAIGWCustomGuardrailPolicyList返回参数结构体
      class DescribeAIGWCustomGuardrailPolicyListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeAIGWCustomGuardrailPolicyListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeAIGWCustomGuardrailPolicyListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询自定义安全护栏策略列表结果
      class DescribeAIGWCustomGuardrailPolicyListResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>符合条件的策略总数</p>
        # @type TotalCount: Integer
        # @param DataList: <p>策略列表</p>
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              customguardrailpolicy_tmp = CustomGuardrailPolicy.new
              customguardrailpolicy_tmp.deserialize(i)
              @DataList << customguardrailpolicy_tmp
            end
          end
        end
      end

      # DescribeAIGWCustomGuardrailPolicy请求参数结构体
      class DescribeAIGWCustomGuardrailPolicyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String

        attr_accessor :GatewayId, :PolicyId

        def initialize(gatewayid=nil, policyid=nil)
          @GatewayId = gatewayid
          @PolicyId = policyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @PolicyId = params['PolicyId']
        end
      end

      # DescribeAIGWCustomGuardrailPolicy返回参数结构体
      class DescribeAIGWCustomGuardrailPolicyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeAIGWCustomGuardrailPolicyResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeAIGWCustomGuardrailPolicyResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询自定义安全护栏策略详情结果
      class DescribeAIGWCustomGuardrailPolicyResult < TencentCloud::Common::AbstractModel
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String
        # @param Name: <p>策略名称</p>
        # @type Name: String
        # @param Description: <p>策略描述</p>
        # @type Description: String
        # @param Enabled: <p>策略期望启用状态；实际生效还需检查 EffectiveEnabled 和 SyncStatus。</p>
        # @type Enabled: Boolean
        # @param EffectiveEnabled: <p>当前控制面计算值：Enabled=true 且 SyncStatus=synced 时为 true。不代表一次真实业务请求已通过审核，也不替代 DP 同步/链路验证。</p>
        # @type EffectiveEnabled: Boolean
        # @param ServiceConfig: <p>审核服务配置</p>
        # @type ServiceConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailServiceConfig`
        # @param AuthConfig: <p>审核引擎鉴权的脱敏视图，仅返回鉴权类型、Header 名和密钥存在状态，不返回 ApiKey。</p>
        # @type AuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailAuthConfig`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailDecisionConfig`
        # @param BehaviorConfig: <p>处理行为配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailBehaviorConfig`
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFilterConfig`
        # @param Scope: <p>生效范围</p>
        # @type Scope: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailScope`
        # @param Bindings: <p>业务资源到 Kong Route 的绑定及插件投影信息，一个业务资源可能对应多个 Route。</p>
        # @type Bindings: Array
        # @param SyncStatus: <p>同步状态：pending 待同步，synced 已完成本次配置同步，partial 部分失败，failed 失败。需结合 FailedResources/SyncError；synced 不等于已完成所有数据面实例的业务端到端验证。</p>
        # @type SyncStatus: String
        # @param SyncError: <p>配置同步错误摘要，无错误时可能省略。</p>
        # @type SyncError: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param ModificationTime: <p>最后修改时间</p>
        # @type ModificationTime: String

        attr_accessor :PolicyId, :Name, :Description, :Enabled, :EffectiveEnabled, :ServiceConfig, :AuthConfig, :DecisionConfig, :BehaviorConfig, :FilterConfig, :Scope, :Bindings, :SyncStatus, :SyncError, :CreateTime, :ModificationTime

        def initialize(policyid=nil, name=nil, description=nil, enabled=nil, effectiveenabled=nil, serviceconfig=nil, authconfig=nil, decisionconfig=nil, behaviorconfig=nil, filterconfig=nil, scope=nil, bindings=nil, syncstatus=nil, syncerror=nil, createtime=nil, modificationtime=nil)
          @PolicyId = policyid
          @Name = name
          @Description = description
          @Enabled = enabled
          @EffectiveEnabled = effectiveenabled
          @ServiceConfig = serviceconfig
          @AuthConfig = authconfig
          @DecisionConfig = decisionconfig
          @BehaviorConfig = behaviorconfig
          @FilterConfig = filterconfig
          @Scope = scope
          @Bindings = bindings
          @SyncStatus = syncstatus
          @SyncError = syncerror
          @CreateTime = createtime
          @ModificationTime = modificationtime
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @Name = params['Name']
          @Description = params['Description']
          @Enabled = params['Enabled']
          @EffectiveEnabled = params['EffectiveEnabled']
          unless params['ServiceConfig'].nil?
            @ServiceConfig = CustomGuardrailServiceConfig.new
            @ServiceConfig.deserialize(params['ServiceConfig'])
          end
          unless params['AuthConfig'].nil?
            @AuthConfig = CustomGuardrailAuthConfig.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
          unless params['DecisionConfig'].nil?
            @DecisionConfig = CustomGuardrailDecisionConfig.new
            @DecisionConfig.deserialize(params['DecisionConfig'])
          end
          unless params['BehaviorConfig'].nil?
            @BehaviorConfig = CustomGuardrailBehaviorConfig.new
            @BehaviorConfig.deserialize(params['BehaviorConfig'])
          end
          unless params['FilterConfig'].nil?
            @FilterConfig = CustomGuardrailFilterConfig.new
            @FilterConfig.deserialize(params['FilterConfig'])
          end
          unless params['Scope'].nil?
            @Scope = CustomGuardrailScope.new
            @Scope.deserialize(params['Scope'])
          end
          unless params['Bindings'].nil?
            @Bindings = []
            params['Bindings'].each do |i|
              customguardrailpolicybinding_tmp = CustomGuardrailPolicyBinding.new
              customguardrailpolicybinding_tmp.deserialize(i)
              @Bindings << customguardrailpolicybinding_tmp
            end
          end
          @SyncStatus = params['SyncStatus']
          @SyncError = params['SyncError']
          @CreateTime = params['CreateTime']
          @ModificationTime = params['ModificationTime']
        end
      end

      # DescribeAIGWLLMModelAPIIPRestriction请求参数结构体
      class DescribeAIGWLLMModelAPIIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ModelAPIId: <p>模型API ID</p>
        # @type ModelAPIId: String

        attr_accessor :GatewayId, :ModelAPIId

        def initialize(gatewayid=nil, modelapiid=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
        end
      end

      # DescribeAIGWLLMModelAPIIPRestriction返回参数结构体
      class DescribeAIGWLLMModelAPIIPRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>IP 黑白名单配置</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMIPRestrictionResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMIPRestrictionResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIGWLLMModelBillingCatalogs请求参数结构体
      class DescribeAIGWLLMModelBillingCatalogsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID。</p>
        # @type GatewayId: String
        # @param Provider: <p>供应商type，最多64字符。</p>
        # @type Provider: String
        # @param SceneTypes: <p>最多6项：Embedding / Rerank / Video / ASR / TTS / Image。</p>
        # @type SceneTypes: Array
        # @param CatalogId: <p>按目录ID精确筛选，上限64字符，新ID为32位无连字符UUID。</p>
        # @type CatalogId: String
        # @param Keyword: <p>匹配模型ID及目录模型展示名，最多128字符。</p>
        # @type Keyword: String
        # @param Limit: <p>每页条数，默认20，最大200。</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移量，默认0。</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :Provider, :SceneTypes, :CatalogId, :Keyword, :Limit, :Offset

        def initialize(gatewayid=nil, provider=nil, scenetypes=nil, catalogid=nil, keyword=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @Provider = provider
          @SceneTypes = scenetypes
          @CatalogId = catalogid
          @Keyword = keyword
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Provider = params['Provider']
          @SceneTypes = params['SceneTypes']
          @CatalogId = params['CatalogId']
          @Keyword = params['Keyword']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeAIGWLLMModelBillingCatalogs返回参数结构体
      class DescribeAIGWLLMModelBillingCatalogsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型计费目录查询结果。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMModelBillingCatalogsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMModelBillingCatalogsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIGWMAGList请求参数结构体
      class DescribeAIGWMAGListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Limit: <p>每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>起始位置</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件：支持 Name（MAG 名称）/ ModelName（模型名称，如 gpt-4o）/ Provider（供应商）</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :Limit, :Offset, :Filters

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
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

      # DescribeAIGWMAGList返回参数结构体
      class DescribeAIGWMAGListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>分组列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMAGList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMAGList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAIGWMAG请求参数结构体
      class DescribeAIGWMAGRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param MagId: <p>MAG ID</p>
        # @type MagId: String

        attr_accessor :GatewayId, :MagId

        def initialize(gatewayid=nil, magid=nil)
          @GatewayId = gatewayid
          @MagId = magid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @MagId = params['MagId']
        end
      end

      # DescribeAIGWMAG返回参数结构体
      class DescribeAIGWMAGResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MAG详情</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMAGDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMAGDetail.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCNGWServicesWithRoutes请求参数结构体
      class DescribeCNGWServicesWithRoutesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param Limit: <p>列表数量</p>
        # @type Limit: Integer
        # @param Offset: <p>列表 offset</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件，多个过滤条件之间是与的关系，支持 name,upstreamType</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :Limit, :Offset, :Filters

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              listfilter_tmp = ListFilter.new
              listfilter_tmp.deserialize(i)
              @Filters << listfilter_tmp
            end
          end
        end
      end

      # DescribeCNGWServicesWithRoutes返回参数结构体
      class DescribeCNGWServicesWithRoutesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>服务及路由查询结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.KongServiceWithRoutes`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongServiceWithRoutes.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayAIQuotaList请求参数结构体
      class DescribeCloudNativeAPIGatewayAIQuotaListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Limit: <p>每页数量</p>
        # @type Limit: Integer
        # @param Offset: <p>开始位置</p>
        # @type Offset: Integer
        # @param Keyword: <p>ResourceType=User 时按用户 ID 区分大小写地进行字面子串匹配，最多 128 字节，仅命中指定用户规则；空串不筛选。其他主体沿用原关键字搜索，最长 60 个字符。</p>
        # @type Keyword: String
        # @param Filters: 可选过滤条件，不同 Name 为 AND，同一 Values 为 OR。支持 ResourceType（单值 Consumer、ConsumerGroup、ModelService 或 User，省略默认 Consumer）、ResourceId（资源 ID，1～100 项）、ConsumerId（仅 Consumer 可用）、Source（Manual / Default / DefaultPolicy）、QuotaId、QuotaType（RequestCount / TotalToken / Cost）、PeriodUnit（Day / Week / Month / Year / Unlimit）。Values 不得为空，QuotaId、QuotaType、PeriodUnit 各为 1～100 项。ConsumerGroup 使用 ResourceId，不使用 ConsumerId；不自动展开上下级。Source 省略时排除 DefaultPolicy。<p>User 页签显式传 ResourceType=[User]。User 支持 UserId、UserScope（Each 或 Specified）、QuotaId、QuotaType、PeriodUnit、ResourceId 和 Source。每个筛选项除 ResourceType 单值外可带 1～100 个值。各条件间为 AND，同一 Values 内为 OR。</p>
        # @type Filters: Array
        # @param AlarmLevels: <p>配额预警级别</p><p>枚举值：</p><ul><li>Normal： 正常</li><li>Warning： 预警</li><li>NearLimit： 临近超限</li><li>Exceeded： 超限</li></ul>
        # @type AlarmLevels: Array

        attr_accessor :GatewayId, :Limit, :Offset, :Keyword, :Filters, :AlarmLevels

        def initialize(gatewayid=nil, limit=nil, offset=nil, keyword=nil, filters=nil, alarmlevels=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Keyword = keyword
          @Filters = filters
          @AlarmLevels = alarmlevels
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Keyword = params['Keyword']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @AlarmLevels = params['AlarmLevels']
        end
      end

      # DescribeCloudNativeAPIGatewayAIQuotaList返回参数结构体
      class DescribeCloudNativeAPIGatewayAIQuotaListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>配额列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWQuotaList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWQuotaList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayAIQuota请求参数结构体
      class DescribeCloudNativeAPIGatewayAIQuotaRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Id: <p>配额 id</p>
        # @type Id: String

        attr_accessor :GatewayId, :Id

        def initialize(gatewayid=nil, id=nil)
          @GatewayId = gatewayid
          @Id = id
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
        end
      end

      # DescribeCloudNativeAPIGatewayAIQuota返回参数结构体
      class DescribeCloudNativeAPIGatewayAIQuotaResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>配额详情</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWQuotaDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWQuotaDetail.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayAIServiceSourceList请求参数结构体
      class DescribeCloudNativeAPIGatewayAIServiceSourceListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Keyword: <p>搜索关键词</p>
        # @type Keyword: String
        # @param Filters: <p>过滤条件</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :Limit, :Offset, :Keyword, :Filters

        def initialize(gatewayid=nil, limit=nil, offset=nil, keyword=nil, filters=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Keyword = keyword
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Keyword = params['Keyword']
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

      # DescribeCloudNativeAPIGatewayAIServiceSourceList返回参数结构体
      class DescribeCloudNativeAPIGatewayAIServiceSourceListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP Server 列表结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwAIServiceSourceList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwAIServiceSourceList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayCertificateDetails请求参数结构体
      class DescribeCloudNativeAPIGatewayCertificateDetailsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 证书Id
        # @type Id: String

        attr_accessor :GatewayId, :Id

        def initialize(gatewayid=nil, id=nil)
          @GatewayId = gatewayid
          @Id = id
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
        end
      end

      # DescribeCloudNativeAPIGatewayCertificateDetails返回参数结构体
      class DescribeCloudNativeAPIGatewayCertificateDetailsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 证书详情
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.KongCertificate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongCertificate.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayCertificates请求参数结构体
      class DescribeCloudNativeAPIGatewayCertificatesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param Limit: <p>列表数量</p>
        # @type Limit: Integer
        # @param Offset: <p>列表offset</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件，多个过滤条件之间是与的关系，支持BindDomain ，Name</p>
        # @type Filters: Array
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>SVR： 服务证书</li><li>CA： CA证书</li></ul>
        # @type CertType: String
        # @param CertUsage: <p>证书用途</p><p>枚举值：</p><ul><li>SERVER： 用作服务端证书</li><li>CLIENT： 用作客户端证书</li></ul>
        # @type CertUsage: String

        attr_accessor :GatewayId, :Limit, :Offset, :Filters, :CertType, :CertUsage

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil, certtype=nil, certusage=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @CertType = certtype
          @CertUsage = certusage
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              listfilter_tmp = ListFilter.new
              listfilter_tmp.deserialize(i)
              @Filters << listfilter_tmp
            end
          end
          @CertType = params['CertType']
          @CertUsage = params['CertUsage']
        end
      end

      # DescribeCloudNativeAPIGatewayCertificates返回参数结构体
      class DescribeCloudNativeAPIGatewayCertificatesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>无</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.KongCertificatesList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongCertificatesList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerGroupList请求参数结构体
      class DescribeCloudNativeAPIGatewayConsumerGroupListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Limit: <p>必填，每页条数范围 [1, 100]，作用于整个合并列表。</p>
        # @type Limit: Integer
        # @param Offset: <p>整个合并列表的起始位置，从 0 开始。</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :Limit, :Offset

        def initialize(gatewayid=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerGroupList返回参数结构体
      class DescribeCloudNativeAPIGatewayConsumerGroupListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>普通查询返回合并列表及总数，保持原字段结构。存量组保留 cg-*，部门用 UUID；部门 Status 映射为 Enable/Disable（soft_deleted 原样），BindCount 为直属成员数，缺失时间返回空字符串。SourceType 保持公共资源来源语义，实例内部门为 Private，SyncedVersion 为空。授权资源查询仍为原组列表。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwConsumerGroupList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwConsumerGroupList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerGroup请求参数结构体
      class DescribeCloudNativeAPIGatewayConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>消费者组ID</p>
        # @type ConsumerGroupId: String

        attr_accessor :GatewayId, :ConsumerGroupId

        def initialize(gatewayid=nil, consumergroupid=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerGroup返回参数结构体
      class DescribeCloudNativeAPIGatewayConsumerGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>消费者组详情。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwConsumerGroup`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwConsumerGroup.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerList请求参数结构体
      class DescribeCloudNativeAPIGatewayConsumerListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param Limit: <p>页显示条数，最大20</p>
        # @type Limit: Integer
        # @param Offset: <p>起始位置</p>
        # @type Offset: Integer
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPServer： MCP服务</li></ul>
        # @type ResourceType: String
        # @param SyncSourceId: <p>仅查询指定同步源产生的消费者。</p>
        # @type SyncSourceId: String
        # @param WithoutSyncSource: <p>仅查询不属于外部同步源的消费者；不能与 SyncSourceId 同时设置。</p>
        # @type WithoutSyncSource: Boolean
        # @param Origin: <p>消费者来源筛选：manual / sync（小写），与现有控制面校验一致。</p>
        # @type Origin: String
        # @param Status: <p>目录消费者状态筛选：active / disabled / soft_deleted（小写）。</p>
        # @type Status: String

        attr_accessor :GatewayId, :Limit, :Offset, :ResourceId, :ResourceType, :SyncSourceId, :WithoutSyncSource, :Origin, :Status

        def initialize(gatewayid=nil, limit=nil, offset=nil, resourceid=nil, resourcetype=nil, syncsourceid=nil, withoutsyncsource=nil, origin=nil, status=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @SyncSourceId = syncsourceid
          @WithoutSyncSource = withoutsyncsource
          @Origin = origin
          @Status = status
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @SyncSourceId = params['SyncSourceId']
          @WithoutSyncSource = params['WithoutSyncSource']
          @Origin = params['Origin']
          @Status = params['Status']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerList返回参数结构体
      class DescribeCloudNativeAPIGatewayConsumerListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>消费者列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwConsumerList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwConsumerList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumer请求参数结构体
      class DescribeCloudNativeAPIGatewayConsumerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ConsumerId: <p>消费者ID</p>
        # @type ConsumerId: String

        attr_accessor :GatewayId, :ConsumerId

        def initialize(gatewayid=nil, consumerid=nil)
          @GatewayId = gatewayid
          @ConsumerId = consumerid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerId = params['ConsumerId']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumer返回参数结构体
      class DescribeCloudNativeAPIGatewayConsumerResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>消费者详情</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwConsumer`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwConsumer.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayIPRestriction请求参数结构体
      class DescribeCloudNativeAPIGatewayIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String

        attr_accessor :GatewayId, :SourceId, :SourceType

        def initialize(gatewayid=nil, sourceid=nil, sourcetype=nil)
          @GatewayId = gatewayid
          @SourceId = sourceid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
        end
      end

      # DescribeCloudNativeAPIGatewayIPRestriction返回参数结构体
      class DescribeCloudNativeAPIGatewayIPRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param Result: 出参
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeKongIpRestrictionResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeKongIpRestrictionResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCacheList请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param Offset: <p>分页偏移量</p>
        # @type Offset: Integer
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer

        attr_accessor :GatewayId, :Offset, :Limit

        def initialize(gatewayid=nil, offset=nil, limit=nil)
          @GatewayId = gatewayid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCacheList返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>请求结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMCacheConfigList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMCacheConfigList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCacheOverview请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheOverviewRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例</p>
        # @type GatewayId: String

        attr_accessor :GatewayId

        def initialize(gatewayid=nil)
          @GatewayId = gatewayid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCacheOverview返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheOverviewResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>AI缓存配置汇总信息</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMCacheConfigStatistics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMCacheConfigStatistics.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCache请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String

        attr_accessor :GatewayId, :ResourceType, :ResourceId

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMCache返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMCacheResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>AI缓存配置</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMCacheConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMCacheConfig.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelAPI请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelAPIRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelAPIId: <p>模型 API ID，全局唯一标识。</p>
        # @type ModelAPIId: String

        attr_accessor :GatewayId, :ModelAPIId

        def initialize(gatewayid=nil, modelapiid=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelAPI返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelAPIResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型 API 信息。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelAPI`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CloudNativeAPIGatewayLLMModelAPI.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelAPIs请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelAPIsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param Limit: <p>每页条数，范围 [1, 1000]，默认 10。</p>
        # @type Limit: Integer
        # @param Offset: <p>起始位置，从 0 开始。</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件。当前未启用具体字段。</p>
        # @type Filters: Array
        # @param Keyword: <p>模糊匹配模型 API 名称。</p>
        # @type Keyword: String
        # @param ConsumerGroupId: <p>消费者组 ID（以 cg- 开头），与 UseToBind 搭配使用。</p>
        # @type ConsumerGroupId: String
        # @param UseToBind: <p>是否用于绑定场景。true 时仅返回可被绑定到指定消费者组的模型 API。</p>
        # @type UseToBind: Boolean
        # @param ConsumerId: <p>消费者 ID（以 consumer- 开头）。</p>
        # @type ConsumerId: String
        # @param SecretKeyId: <p>密钥ID</p>
        # @type SecretKeyId: String

        attr_accessor :GatewayId, :Limit, :Offset, :Filters, :Keyword, :ConsumerGroupId, :UseToBind, :ConsumerId, :SecretKeyId

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil, keyword=nil, consumergroupid=nil, usetobind=nil, consumerid=nil, secretkeyid=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Keyword = keyword
          @ConsumerGroupId = consumergroupid
          @UseToBind = usetobind
          @ConsumerId = consumerid
          @SecretKeyId = secretkeyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Keyword = params['Keyword']
          @ConsumerGroupId = params['ConsumerGroupId']
          @UseToBind = params['UseToBind']
          @ConsumerId = params['ConsumerId']
          @SecretKeyId = params['SecretKeyId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelAPIs返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelAPIsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型 API 列表。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.ListCloudNativeAPIGatewayLLMModelAPI`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ListCloudNativeAPIGatewayLLMModelAPI.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelPriceList请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelPriceListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Filters: 过滤条件，Name支持Provider、PriceType、PriceUnit、CustomProviderName、CustomProviderId、SceneType；SceneType仅作分类，不改变价格唯一身份。
        # @type Filters: Array
        # @param Keyword: <p>模型服务/模型供应商 关键字模糊查询</p>
        # @type Keyword: String
        # @param Limit: <p>分页查询限制</p>
        # @type Limit: Integer
        # @param Offset: <p>分页查询偏移量</p>
        # @type Offset: Integer
        # @param OnlyApplicableOfficialPrice: 是否仅返回可应用官方价的单价。可选且不设置默认值；显式传入优先于旧拼写OnlyAppliableOfficialPrice，包括false。
        # @type OnlyApplicableOfficialPrice: Boolean

        attr_accessor :GatewayId, :Filters, :Keyword, :Limit, :Offset, :OnlyApplicableOfficialPrice

        def initialize(gatewayid=nil, filters=nil, keyword=nil, limit=nil, offset=nil, onlyapplicableofficialprice=nil)
          @GatewayId = gatewayid
          @Filters = filters
          @Keyword = keyword
          @Limit = limit
          @Offset = offset
          @OnlyApplicableOfficialPrice = onlyapplicableofficialprice
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Keyword = params['Keyword']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OnlyApplicableOfficialPrice = params['OnlyApplicableOfficialPrice']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelPriceList返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelPriceListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型单价配置列表查询结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMModelPriceListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMModelPriceListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelService请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelServiceId: <p>模型服务 ID，全局唯一标识。</p>
        # @type ModelServiceId: String

        attr_accessor :GatewayId, :ModelServiceId

        def initialize(gatewayid=nil, modelserviceid=nil)
          @GatewayId = gatewayid
          @ModelServiceId = modelserviceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelServiceId = params['ModelServiceId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelService返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型服务。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelService`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CloudNativeAPIGatewayLLMModelService.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelServices请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelServicesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param Limit: <p>返回数量，默认为 10，最大值为 1000。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件，多个过滤条件之间是“与”的关系，支持 Name</p>
        # @type Filters: Array
        # @param ModelAPIId: <p>通过模型 API 筛选模型服务</p>
        # @type ModelAPIId: String
        # @param SecretKeyId: <p>通过密匙查询绑定的模型服务</p>
        # @type SecretKeyId: String
        # @param Keyword: <p>搜索关键词，模糊匹配 name 和 description</p>
        # @type Keyword: String

        attr_accessor :GatewayId, :Limit, :Offset, :Filters, :ModelAPIId, :SecretKeyId, :Keyword

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil, modelapiid=nil, secretkeyid=nil, keyword=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @ModelAPIId = modelapiid
          @SecretKeyId = secretkeyid
          @Keyword = keyword
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @ModelAPIId = params['ModelAPIId']
          @SecretKeyId = params['SecretKeyId']
          @Keyword = params['Keyword']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMModelServices返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMModelServicesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>模型服务列表。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.ListCloudNativeAPIGatewayLLMModelService`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ListCloudNativeAPIGatewayLLMModelService.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMParamRewritesV2请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMParamRewritesV2Request < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID。可通过 DescribeCloudNativeAPIGateways 接口获取。</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型。取值：</p><ul><li>ModelAPI：模型 API</li><li>ModelService：模型服务</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源 ID。模型 API 可通过 DescribeCloudNativeAPIGatewayLLMModelAPIs 接口获取，模型服务可通过 DescribeCloudNativeAPIGatewayLLMModelServices 接口获取。</p>
        # @type ResourceId: String

        attr_accessor :GatewayId, :ResourceType, :ResourceId

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMParamRewritesV2返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMParamRewritesV2Response < TencentCloud::Common::AbstractModel
        # @param Result: <p>查询结果。未配置或配置不可读时不返回该字段。资源上仍是旧结构时，本次响应会转换成有序规则，不会改写已保存的配置。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMParamRewriteConfigV2`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMParamRewriteConfigV2.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMTokenUsageList请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMTokenUsageListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param StartTime: <p>查询起始时间戳</p><p>单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>查询结束时间戳</p><p>单位：秒</p>
        # @type EndTime: Integer
        # @param Dimension: <p>聚合维度。枚举值：</p><ul><li>SecretKey：密钥</li><li>Model：模型</li><li>ModelAPI：模型 API</li><li>ModelService：模型服务</li><li>Consumer：消费者</li><li>ConsumerGroup：消费者组（组织节点）</li></ul><p>网关版本不低于 3.9.8 时，ConsumerGroup 表示消费者组（组织节点），按请求发生时的组织归属查询，包含节点自身及全部下属，仅支持 CLS。更早版本的 ConsumerGroup 保留原消费者组查询。OrganizationNode 已移除，传入返回 InvalidParameterValue。</p><p>可选，未传时按消费者与模型服务二维聚合。</p>
        # @type Dimension: String
        # @param Filters: <p>传入 Dimension 时支持：SecretKeyId、SecretKeyName、ModelName、ModelAPIId、ModelAPIName、ModelServiceId、ModelServiceName、ConsumerId、ConsumerName、ConsumerGroupId、ConsumerGroupName。</p><p>网关版本不低于 3.9.8 时，所有支持的 Dimension（包括可选 Dimension 未传）均支持 ConsumerGroupId、ConsumerGroupName，按请求发生时的消费者组及全部下属归属筛选历史日志，仅支持 CLS；不按当前组成员重算历史。ConsumerGroupId 必须为 UUID，允许显式查询已删除节点历史；ConsumerGroupName 从 Kong CP 当前目录按名称子串解析，包含同步、自定义、禁用及保留中的软删节点。同名节点保留各自身份。OrganizationNodeId / OrganizationNodeName 已移除，旧名称返回 InvalidParameterValue。</p><p>最多 10 项，Name 不重复；新版组筛选的每项 Values 为 1～50 个非空字符串，同项多个值为 OR。名称无匹配返回空结果。</p><p>未传 Dimension 时支持 ConsumerId、ConsumerName、ConsumerGroupId、ConsumerGroupName、ModelServiceId、ModelServiceName；新版组筛选同样走历史归属。更早版本保留原筛选及当前成员算法。</p><p>Dimension=ConsumerGroup 时，组 ID 与名称对候选节点求交，名称展开数量不限 50 个；请求 Values 仍最多 50 个。其他维度按历史日志条件 AND，同一请求只计一次，名称展开每项最多 50 个节点，超过返回 InvalidParameterValue。</p><p>未传 Dimension 时也按日志条件 AND，名称展开每项最多 50 个节点。</p>
        # @type Filters: Array
        # @param Limit: <p>分页条件，每页条数</p>
        # @type Limit: Integer
        # @param Offset: <p>分页条件，分页偏移量</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :StartTime, :EndTime, :Dimension, :Filters, :Limit, :Offset

        def initialize(gatewayid=nil, starttime=nil, endtime=nil, dimension=nil, filters=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @StartTime = starttime
          @EndTime = endtime
          @Dimension = dimension
          @Filters = filters
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Dimension = params['Dimension']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMTokenUsageList返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMTokenUsageListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>查询Token用量明细结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMTokenUsageListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMTokenUsageListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayLLMTokenUsageStatistics请求参数结构体
      class DescribeCloudNativeAPIGatewayLLMTokenUsageStatisticsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param StartTime: <p>查询开始时间戳</p><p>单位：秒</p>
        # @type StartTime: Integer
        # @param EndTime: <p>查询结束时间戳</p><p>单位：秒</p>
        # @type EndTime: Integer
        # @param Dimension: <p>聚合维度。枚举值：</p><ul><li>SecretKey：密钥</li><li>Model：模型</li><li>ModelAPI：模型 API</li><li>ModelService：模型服务</li><li>Consumer：消费者</li><li>ConsumerGroup：消费者组（组织节点）</li></ul><p>网关版本不低于 3.9.8 时，ConsumerGroup 表示消费者组（组织节点），按请求发生时的组织归属查询，包含节点自身及全部下属，仅支持 CLS。更早版本的 ConsumerGroup 保留原消费者组查询。OrganizationNode 已移除，传入返回 InvalidParameterValue。</p><p>可选，未传时保留原汇总及 TopConsumers；传入时 TopConsumers 为 []。</p>
        # @type Dimension: String
        # @param Filters: <p>传入 Dimension 时支持：SecretKeyId、SecretKeyName、ModelName、ModelAPIId、ModelAPIName、ModelServiceId、ModelServiceName、ConsumerId、ConsumerName、ConsumerGroupId、ConsumerGroupName。</p><p>网关版本不低于 3.9.8 时，所有支持的 Dimension（包括可选 Dimension 未传）均支持 ConsumerGroupId、ConsumerGroupName，按请求发生时的消费者组及全部下属归属筛选历史日志，仅支持 CLS；不按当前组成员重算历史。ConsumerGroupId 必须为 UUID，允许显式查询已删除节点历史；ConsumerGroupName 从 Kong CP 当前目录按名称子串解析，包含同步、自定义、禁用及保留中的软删节点。同名节点保留各自身份。OrganizationNodeId / OrganizationNodeName 已移除，旧名称返回 InvalidParameterValue。</p><p>最多 10 项，Name 不重复；新版组筛选的每项 Values 为 1～50 个非空字符串，同项多个值为 OR。名称无匹配返回空结果。</p><p>未传 Dimension 时支持 ConsumerId、ConsumerGroupId、ConsumerGroupName；更早版本该模式仍仅支持 ConsumerId、ConsumerGroupId。更早版本组筛选保留当前成员算法。</p><p>组 ID 与组名称分别生成历史日志条件并做 AND；日志同时属于不同组时仍可匹配，不能预先对节点 ID 求交。同一请求只计一次。每个名称筛选最多展开 50 个节点，超过返回 InvalidParameterValue。</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :StartTime, :EndTime, :Dimension, :Filters

        def initialize(gatewayid=nil, starttime=nil, endtime=nil, dimension=nil, filters=nil)
          @GatewayId = gatewayid
          @StartTime = starttime
          @EndTime = endtime
          @Dimension = dimension
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Dimension = params['Dimension']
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

      # DescribeCloudNativeAPIGatewayLLMTokenUsageStatistics返回参数结构体
      class DescribeCloudNativeAPIGatewayLLMTokenUsageStatisticsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>请求结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMTokenUsageStatisticsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWLLMTokenUsageStatisticsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPRouteList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPRouteListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param Limit: <p>分页限制</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :ServerId, :Limit, :Offset

        def initialize(gatewayid=nil, serverid=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPRouteList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPRouteListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>路由列表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPRouteListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPRouteListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerACL请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerACLRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :ServerId

        def initialize(gatewayid=nil, serverid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerACL返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerACLResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP 服务 ACL 列表结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerACLResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPServerACLResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerAuth请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerAuthRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :ServerId

        def initialize(gatewayid=nil, serverid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerAuth返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerAuthResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP服务认证查询结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerAuthResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPServerAuthResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param SecretKeyId: <p>密钥凭证ID</p>
        # @type SecretKeyId: String

        attr_accessor :GatewayId, :Limit, :Offset, :SecretKeyId

        def initialize(gatewayid=nil, limit=nil, offset=nil, secretkeyid=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @SecretKeyId = secretkeyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @SecretKeyId = params['SecretKeyId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServerList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP Server 列表结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPServerList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServer请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>云原生API网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String

        attr_accessor :GatewayId, :ServerId

        def initialize(gatewayid=nil, serverid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPServer返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPServerResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>mcp server详情</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServer`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPServer.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolACLList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolACLListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP 服务ID</p>
        # @type ServerId: String
        # @param Limit: <p>分页大小</p>
        # @type Limit: Integer
        # @param Offset: <p>分页偏移</p>
        # @type Offset: Integer
        # @param Keyword: <p>搜索关键词</p>
        # @type Keyword: String

        attr_accessor :GatewayId, :ServerId, :Limit, :Offset, :Keyword

        def initialize(gatewayid=nil, serverid=nil, limit=nil, offset=nil, keyword=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Limit = limit
          @Offset = offset
          @Keyword = keyword
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Keyword = params['Keyword']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolACLList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolACLListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP 服务 Tool ACL 列表结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPToolACLListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPToolACLListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolGroup请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String

        attr_accessor :GatewayId, :GroupId

        def initialize(gatewayid=nil, groupid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolGroup返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>MCP Tool Group的详情</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWToolGroup`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWToolGroup.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolGroupToolList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolGroupToolListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String
        # @param Keyword: <p>搜索的关键字</p>
        # @type Keyword: String
        # @param Limit: <p>分页参数</p>
        # @type Limit: Integer
        # @param Offset: <p>分页参数</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :GroupId, :Keyword, :Limit, :Offset

        def initialize(gatewayid=nil, groupid=nil, keyword=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @Keyword = keyword
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @Keyword = params['Keyword']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolGroupToolList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolGroupToolListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>查询结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWToolGroupToolListResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWToolGroupToolListResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolImportTask请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolImportTaskRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param MCPServerId: <p>MCP Server ID</p>
        # @type MCPServerId: String

        attr_accessor :GatewayId, :MCPServerId

        def initialize(gatewayid=nil, mcpserverid=nil)
          @GatewayId = gatewayid
          @MCPServerId = mcpserverid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @MCPServerId = params['MCPServerId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolImportTask返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolImportTaskResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>导入任务的进度</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwMCPToolImportTaskResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwMCPToolImportTaskResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务 id</p>
        # @type ServerId: String
        # @param Limit: <p>条数</p><p>取值范围：[1, 100]</p>
        # @type Limit: Integer
        # @param Offset: <p>开始位置</p><p>取值范围：[1, 100000]</p>
        # @type Offset: Integer
        # @param Type: <p>过滤Tool类型（不传为不过滤）</p><p>枚举值：</p><ul><li>DB： 数据库表映射</li><li>HTTP： 其余</li></ul>
        # @type Type: String

        attr_accessor :GatewayId, :ServerId, :Limit, :Offset, :Type

        def initialize(gatewayid=nil, serverid=nil, limit=nil, offset=nil, type=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Limit = limit
          @Offset = offset
          @Type = type
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Type = params['Type']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>tool 列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwMCPToolList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwMCPToolList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPTool请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP Server id</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String

        attr_accessor :GatewayId, :ServerId, :ToolId

        def initialize(gatewayid=nil, serverid=nil, toolid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPTool返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolResponse < TencentCloud::Common::AbstractModel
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

      # DescribeCloudNativeAPIGatewayMCPToolVersionList请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolVersionListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param Limit: <p>分页查询limit</p>
        # @type Limit: Integer
        # @param Offset: <p>分页查询偏移</p>
        # @type Offset: Integer

        attr_accessor :GatewayId, :ServerId, :ToolId, :Limit, :Offset

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolVersionList返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolVersionListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>tool版本列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPToolVersionList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWMCPToolVersionList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolVersion请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolVersionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param ToolVersion: <p>tool版本id</p>
        # @type ToolVersion: String

        attr_accessor :GatewayId, :ServerId, :ToolId, :ToolVersion

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, toolversion=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @ToolVersion = toolversion
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @ToolVersion = params['ToolVersion']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolVersion返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolVersionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>tool版本的json snapshot</p>
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolsFromFile请求参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolsFromFileRequest < TencentCloud::Common::AbstractModel
        # @param Content: <p>OpenAPI文件内容</p>
        # @type Content: String
        # @param Format: <p>文件内容格式</p>
        # @type Format: String
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param MCPServerId: <p>MCP Server ID</p>
        # @type MCPServerId: String

        attr_accessor :Content, :Format, :GatewayId, :MCPServerId

        def initialize(content=nil, format=nil, gatewayid=nil, mcpserverid=nil)
          @Content = content
          @Format = format
          @GatewayId = gatewayid
          @MCPServerId = mcpserverid
        end

        def deserialize(params)
          @Content = params['Content']
          @Format = params['Format']
          @GatewayId = params['GatewayId']
          @MCPServerId = params['MCPServerId']
        end
      end

      # DescribeCloudNativeAPIGatewayMCPToolsFromFile返回参数结构体
      class DescribeCloudNativeAPIGatewayMCPToolsFromFileResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>解析结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwParseMCPToolsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwParseMCPToolsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGateway请求参数结构体
      class DescribeCloudNativeAPIGatewayRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID
        # @type GatewayId: String

        attr_accessor :GatewayId

        def initialize(gatewayid=nil)
          @GatewayId = gatewayid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
        end
      end

      # DescribeCloudNativeAPIGateway返回参数结构体
      class DescribeCloudNativeAPIGatewayResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生API网关基础信息响应结果。
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.DescribeCloudNativeAPIGatewayResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeCloudNativeAPIGatewayResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取云原生API网关基础信息响应结果。
      class DescribeCloudNativeAPIGatewayResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>云原生API网关ID。</p>
        # @type GatewayId: String
        # @param Status: <p>云原生API网关状态。</p>
        # @type Status: String
        # @param Name: <p>云原生API网关名。</p>
        # @type Name: String
        # @param Type: <p>云原生API网关类型。</p>
        # @type Type: String
        # @param GatewayVersion: <p>实例版本：</p><ul><li>2.4.1</li><li>2.5.1</li></ul>
        # @type GatewayVersion: String
        # @param NodeConfig: <p>云原生API网关节点信息。</p>
        # @type NodeConfig: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayNodeConfig`
        # @param VpcConfig: <p>云原生API网关vpc配置。</p>
        # @type VpcConfig: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayVpcConfig`
        # @param Description: <p>云原生API网关描述。</p>
        # @type Description: String
        # @param CreateTime: <p>云原生API网关创建时间。</p>
        # @type CreateTime: String
        # @param Tags: <p>实例的标签信息</p>
        # @type Tags: Array
        # @param EnableCls: <p>是否开启 cls 日志</p>
        # @type EnableCls: Boolean
        # @param TradeType: <p>付费模式，0表示后付费，1预付费</p>
        # @type TradeType: Integer
        # @param FeatureVersion: <p>实例版本，当前支持开发版、标准版、专业版【TRIAL、STANDARD、PROFESSIONAL】</p>
        # @type FeatureVersion: String
        # @param InternetMaxBandwidthOut: <p>公网出流量带宽，[1,2048]Mbps</p>
        # @type InternetMaxBandwidthOut: Integer
        # @param AutoRenewFlag: <p>自动续费标记，0表示默认状态(用户未设置，即初始状态)；<br>1表示自动续费，2表示明确不自动续费(用户设置)，若业务无续费概念或无需自动续费，需要设置为0</p>
        # @type AutoRenewFlag: Integer
        # @param CurDeadline: <p>到期时间，预付费时使用</p>
        # @type CurDeadline: String
        # @param IsolateTime: <p>隔离时间，实例隔离时使用</p>
        # @type IsolateTime: String
        # @param EnableInternet: <p>是否开启客户端公网。</p>
        # @type EnableInternet: Boolean
        # @param EngineRegion: <p>实例实际的地域信息</p>
        # @type EngineRegion: String
        # @param IngressClassName: <p>Ingress class名称</p>
        # @type IngressClassName: String
        # @param InternetPayMode: <p>公网计费方式。可选取值 BANDWIDTH | TRAFFIC ，表示按带宽和按流量计费。</p>
        # @type InternetPayMode: String
        # @param GatewayMinorVersion: <p>云原生API网关小版本号</p>
        # @type GatewayMinorVersion: String
        # @param InstancePort: <p>实例监听的端口信息</p>
        # @type InstancePort: :class:`Tencentcloud::Cngw.v20230418.models.InstancePort`
        # @param LoadBalancerType: <p>公网CLB默认类型</p>
        # @type LoadBalancerType: String
        # @param PublicIpAddresses: <p>公网IP地址列表</p>
        # @type PublicIpAddresses: Array
        # @param DeleteProtect: <p>是否开启删除保护</p>
        # @type DeleteProtect: Boolean
        # @param AvailableVersions: <p>表示可以升级的版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AvailableVersions: Array
        # @param AvailableUpgradeVersions: <p>网关可以升级的版本号列表</p>
        # @type AvailableUpgradeVersions: Array
        # @param AvailableUpgrade: <p>是否提示可升级</p>
        # @type AvailableUpgrade: Boolean
        # @param AvailableRollbackVersion: <p>可回退的版本</p>
        # @type AvailableRollbackVersion: String
        # @param ForceHTTPSRedirect: <p>强制跳转HTTPS开关</p>
        # @type ForceHTTPSRedirect: Boolean
        # @param PrivateIpAddresses: <p>内网IP地址列表</p>
        # @type PrivateIpAddresses: Array

        attr_accessor :GatewayId, :Status, :Name, :Type, :GatewayVersion, :NodeConfig, :VpcConfig, :Description, :CreateTime, :Tags, :EnableCls, :TradeType, :FeatureVersion, :InternetMaxBandwidthOut, :AutoRenewFlag, :CurDeadline, :IsolateTime, :EnableInternet, :EngineRegion, :IngressClassName, :InternetPayMode, :GatewayMinorVersion, :InstancePort, :LoadBalancerType, :PublicIpAddresses, :DeleteProtect, :AvailableVersions, :AvailableUpgradeVersions, :AvailableUpgrade, :AvailableRollbackVersion, :ForceHTTPSRedirect, :PrivateIpAddresses

        def initialize(gatewayid=nil, status=nil, name=nil, type=nil, gatewayversion=nil, nodeconfig=nil, vpcconfig=nil, description=nil, createtime=nil, tags=nil, enablecls=nil, tradetype=nil, featureversion=nil, internetmaxbandwidthout=nil, autorenewflag=nil, curdeadline=nil, isolatetime=nil, enableinternet=nil, engineregion=nil, ingressclassname=nil, internetpaymode=nil, gatewayminorversion=nil, instanceport=nil, loadbalancertype=nil, publicipaddresses=nil, deleteprotect=nil, availableversions=nil, availableupgradeversions=nil, availableupgrade=nil, availablerollbackversion=nil, forcehttpsredirect=nil, privateipaddresses=nil)
          @GatewayId = gatewayid
          @Status = status
          @Name = name
          @Type = type
          @GatewayVersion = gatewayversion
          @NodeConfig = nodeconfig
          @VpcConfig = vpcconfig
          @Description = description
          @CreateTime = createtime
          @Tags = tags
          @EnableCls = enablecls
          @TradeType = tradetype
          @FeatureVersion = featureversion
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @AutoRenewFlag = autorenewflag
          @CurDeadline = curdeadline
          @IsolateTime = isolatetime
          @EnableInternet = enableinternet
          @EngineRegion = engineregion
          @IngressClassName = ingressclassname
          @InternetPayMode = internetpaymode
          @GatewayMinorVersion = gatewayminorversion
          @InstancePort = instanceport
          @LoadBalancerType = loadbalancertype
          @PublicIpAddresses = publicipaddresses
          @DeleteProtect = deleteprotect
          @AvailableVersions = availableversions
          @AvailableUpgradeVersions = availableupgradeversions
          @AvailableUpgrade = availableupgrade
          @AvailableRollbackVersion = availablerollbackversion
          @ForceHTTPSRedirect = forcehttpsredirect
          @PrivateIpAddresses = privateipaddresses
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Status = params['Status']
          @Name = params['Name']
          @Type = params['Type']
          @GatewayVersion = params['GatewayVersion']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
          unless params['VpcConfig'].nil?
            @VpcConfig = CloudNativeAPIGatewayVpcConfig.new
            @VpcConfig.deserialize(params['VpcConfig'])
          end
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @Tags << instancetaginfo_tmp
            end
          end
          @EnableCls = params['EnableCls']
          @TradeType = params['TradeType']
          @FeatureVersion = params['FeatureVersion']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @AutoRenewFlag = params['AutoRenewFlag']
          @CurDeadline = params['CurDeadline']
          @IsolateTime = params['IsolateTime']
          @EnableInternet = params['EnableInternet']
          @EngineRegion = params['EngineRegion']
          @IngressClassName = params['IngressClassName']
          @InternetPayMode = params['InternetPayMode']
          @GatewayMinorVersion = params['GatewayMinorVersion']
          unless params['InstancePort'].nil?
            @InstancePort = InstancePort.new
            @InstancePort.deserialize(params['InstancePort'])
          end
          @LoadBalancerType = params['LoadBalancerType']
          @PublicIpAddresses = params['PublicIpAddresses']
          @DeleteProtect = params['DeleteProtect']
          @AvailableVersions = params['AvailableVersions']
          @AvailableUpgradeVersions = params['AvailableUpgradeVersions']
          @AvailableUpgrade = params['AvailableUpgrade']
          @AvailableRollbackVersion = params['AvailableRollbackVersion']
          @ForceHTTPSRedirect = params['ForceHTTPSRedirect']
          @PrivateIpAddresses = params['PrivateIpAddresses']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKeyList请求参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyListRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param Limit: <p>每页条数，范围 [1, 100]，默认 10。</p>
        # @type Limit: Integer
        # @param Offset: <p>起始位置，从 0 开始。</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件。支持 Status、GenerateType、SecretType、CredentialGenerateType、CreationSource，以及 ExpirationStatus。ExpirationStatus 取 Permanent、Valid、ExpiringSoon、Expired；Values 不能为空，不接受 NotApplicable，仅支持 ResourceType=Consumer 或省略。不同字段 AND，同字段多值 OR。</p>
        # @type Filters: Array
        # @param Keyword: <p>模糊匹配密钥名称。</p>
        # @type Keyword: String
        # @param ResourceId: <p>对应资源的 ID（消费者 ID 或模型服务 ID）。</p>
        # @type ResourceId: String
        # @param ResourceType: <p>密钥归属资源类型。UseToBind=true 时必填。</p><p>枚举值：</p><ul><li>Consumer：消费者</li><li>ModelService：模型服务</li></ul>
        # @type ResourceType: String
        # @param UseToBind: <p>是否用于绑定场景。true 时返回可被绑定到指定资源的密钥。</p>
        # @type UseToBind: Boolean
        # @param IncludeCreationInfo: <p>可选 Boolean，默认 false。仅传 true 且返回记录 ResourceType=Consumer 时，额外返回 CredentialGenerateType、CreationSource、BatchId；省略或 false 时不返回这三个字段，原字段和返回结构保持不变。此参数只控制展示字段，不控制 Filters 是否生效。</p>
        # @type IncludeCreationInfo: Boolean

        attr_accessor :GatewayId, :Limit, :Offset, :Filters, :Keyword, :ResourceId, :ResourceType, :UseToBind, :IncludeCreationInfo

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil, keyword=nil, resourceid=nil, resourcetype=nil, usetobind=nil, includecreationinfo=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @Keyword = keyword
          @ResourceId = resourceid
          @ResourceType = resourcetype
          @UseToBind = usetobind
          @IncludeCreationInfo = includecreationinfo
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @Keyword = params['Keyword']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
          @UseToBind = params['UseToBind']
          @IncludeCreationInfo = params['IncludeCreationInfo']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKeyList返回参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>密钥列表</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwSecretKeyList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwSecretKeyList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKey请求参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param SecretKeyId: <p>密钥id</p>
        # @type SecretKeyId: String
        # @param IncludeCreationInfo: <p>可选 Boolean，默认 false。仅传 true 且返回记录 ResourceType=Consumer 时，额外返回 CredentialGenerateType、CreationSource、BatchId；省略或 false 时不返回这三个字段，原字段和返回结构保持不变。此参数只控制展示字段，不控制 Filters 是否生效。</p>
        # @type IncludeCreationInfo: Boolean

        attr_accessor :GatewayId, :SecretKeyId, :IncludeCreationInfo

        def initialize(gatewayid=nil, secretkeyid=nil, includecreationinfo=nil)
          @GatewayId = gatewayid
          @SecretKeyId = secretkeyid
          @IncludeCreationInfo = includecreationinfo
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SecretKeyId = params['SecretKeyId']
          @IncludeCreationInfo = params['IncludeCreationInfo']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKey返回参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>密钥详情。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwSecretKey`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CNAPIGwSecretKey.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKeyValue请求参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyValueRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 实例 ID
        # @type GatewayId: String
        # @param SecretKeyId: 密钥id
        # @type SecretKeyId: String
        # @param SecretValueType: 指定从 AKSK 或 CAM 成对凭证中返回哪一半。取值：AccessKey（AKSK 返回 AccessKeyId，CAM 返回 SecretId）、SecretKey（AKSK 返回 SecretAccessKey，CAM 返回 SecretKey）。不传则保持原行为，仅返回 AccessKeyId 或 SecretId。
        # @type SecretValueType: String

        attr_accessor :GatewayId, :SecretKeyId, :SecretValueType

        def initialize(gatewayid=nil, secretkeyid=nil, secretvaluetype=nil)
          @GatewayId = gatewayid
          @SecretKeyId = secretkeyid
          @SecretValueType = secretvaluetype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SecretKeyId = params['SecretKeyId']
          @SecretValueType = params['SecretValueType']
        end
      end

      # DescribeCloudNativeAPIGatewaySecretKeyValue返回参数结构体
      class DescribeCloudNativeAPIGatewaySecretKeyValueResponse < TencentCloud::Common::AbstractModel
        # @param Result: 密钥值
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # 查询云原生网关访问控制配置出参
      class DescribeKongIpRestrictionResult < TencentCloud::Common::AbstractModel
        # @param AddressList: cidr｜ip
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AddressList: Array
        # @param Enabled: 是否启用插件
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param RestrictionType: 访问控制类型：whiteList｜blackList
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RestrictionType: String
        # @param SourceId: 路由或服务的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceId: String
        # @param SourceType: 访问控制插件绑定的资源类型：route | service
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceType: String

        attr_accessor :AddressList, :Enabled, :RestrictionType, :SourceId, :SourceType

        def initialize(addresslist=nil, enabled=nil, restrictiontype=nil, sourceid=nil, sourcetype=nil)
          @AddressList = addresslist
          @Enabled = enabled
          @RestrictionType = restrictiontype
          @SourceId = sourceid
          @SourceType = sourcetype
        end

        def deserialize(params)
          @AddressList = params['AddressList']
          @Enabled = params['Enabled']
          @RestrictionType = params['RestrictionType']
          @SourceId = params['SourceId']
          @SourceType = params['SourceType']
        end
      end

      # ExportAIGWCustomGuardrailHits请求参数结构体
      class ExportAIGWCustomGuardrailHitsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param StartTime: <p>导出起始时间，Unix 秒级时间戳</p>
        # @type StartTime: Integer
        # @param EndTime: <p>导出结束时间，Unix 秒级时间戳</p>
        # @type EndTime: Integer
        # @param Filters: <p>审核记录过滤条件</p>
        # @type Filters: Array
        # @param Format: <p>导出格式：csv 或 json；默认 csv</p>
        # @type Format: String

        attr_accessor :GatewayId, :StartTime, :EndTime, :Filters, :Format

        def initialize(gatewayid=nil, starttime=nil, endtime=nil, filters=nil, format=nil)
          @GatewayId = gatewayid
          @StartTime = starttime
          @EndTime = endtime
          @Filters = filters
          @Format = format
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              customguardrailhitfilter_tmp = CustomGuardrailHitFilter.new
              customguardrailhitfilter_tmp.deserialize(i)
              @Filters << customguardrailhitfilter_tmp
            end
          end
          @Format = params['Format']
        end
      end

      # ExportAIGWCustomGuardrailHits返回参数结构体
      class ExportAIGWCustomGuardrailHitsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.ExportAIGWCustomGuardrailHitsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ExportAIGWCustomGuardrailHitsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 导出自定义安全护栏命中记录结果
      class ExportAIGWCustomGuardrailHitsResult < TencentCloud::Common::AbstractModel
        # @param Format: <p>实际导出格式</p>
        # @type Format: String
        # @param RowCount: <p>实际编码进导出内容的审核记录数，最多 1000。</p>
        # @type RowCount: Integer
        # @param Truncated: <p>是否达到单次最多 1000 条的导出截断条件；true 时可能还有更多记录，可缩小时间范围后分别导出。</p>
        # @type Truncated: Boolean
        # @param Content: <p>CSV/JSON 文件内容的 Base64 编码字符串，需 Base64 解码后保存，不是下载 URL。</p>
        # @type Content: String

        attr_accessor :Format, :RowCount, :Truncated, :Content

        def initialize(format=nil, rowcount=nil, truncated=nil, content=nil)
          @Format = format
          @RowCount = rowcount
          @Truncated = truncated
          @Content = content
        end

        def deserialize(params)
          @Format = params['Format']
          @RowCount = params['RowCount']
          @Truncated = params['Truncated']
          @Content = params['Content']
        end
      end

      # 查询过滤通用对象
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: <p>过滤参数名</p>
        # @type Name: String
        # @param Values: <p>过滤参数值</p>
        # @type Values: Array

        attr_accessor :Name, :Values

        def initialize(name=nil, values=nil)
          @Name = name
          @Values = values
        end

        def deserialize(params)
          @Name = params['Name']
          @Values = params['Values']
        end
      end

      # 路由 Host 维度证书状态
      class HostCertStatus < TencentCloud::Common::AbstractModel
        # @param Host: <p>域名</p>
        # @type Host: String
        # @param Status: <p>证书状态</p>
        # @type Status: String
        # @param CertId: <p>证书 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertId: String
        # @param CertSource: <p>证书来源：ssl=可跳 / native=不可跳</p>
        # @type CertSource: String

        attr_accessor :Host, :Status, :CertId, :CertSource

        def initialize(host=nil, status=nil, certid=nil, certsource=nil)
          @Host = host
          @Status = status
          @CertId = certid
          @CertSource = certsource
        end

        def deserialize(params)
          @Host = params['Host']
          @Status = params['Status']
          @CertId = params['CertId']
          @CertSource = params['CertSource']
        end
      end

      # 实例监听端口信息
      class InstancePort < TencentCloud::Common::AbstractModel
        # @param HttpPort: 监听的 http 端口范围。
        # @type HttpPort: String
        # @param HttpsPort: 监听的 https 端口范围。
        # @type HttpsPort: String
        # @param TcpPort: 监听的 tcp 端口范围。
        # @type TcpPort: String
        # @param UdpPort: 监听的 udp 端口范围。
        # @type UdpPort: String

        attr_accessor :HttpPort, :HttpsPort, :TcpPort, :UdpPort

        def initialize(httpport=nil, httpsport=nil, tcpport=nil, udpport=nil)
          @HttpPort = httpport
          @HttpsPort = httpsport
          @TcpPort = tcpport
          @UdpPort = udpport
        end

        def deserialize(params)
          @HttpPort = params['HttpPort']
          @HttpsPort = params['HttpsPort']
          @TcpPort = params['TcpPort']
          @UdpPort = params['UdpPort']
        end
      end

      # 引擎实例的标签信息
      class InstanceTagInfo < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键
        # @type TagKey: String
        # @param TagValue: 标签值
        # @type TagValue: String

        attr_accessor :TagKey, :TagValue

        def initialize(tagkey=nil, tagvalue=nil)
          @TagKey = tagkey
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagKey = params['TagKey']
          @TagValue = params['TagValue']
        end
      end

      # 公网负载均衡配置
      class InternetConfig < TencentCloud::Common::AbstractModel
        # @param InternetAddressVersion: 公网地址版本，可选："IPV4" | "IPV6" 。不填默认 IPV4 。
        # @type InternetAddressVersion: String
        # @param InternetPayMode: 公网付费类型，当前仅可选："BANDWIDTH"。不填默认为 "BANDWIDTH"
        # @type InternetPayMode: String
        # @param InternetMaxBandwidthOut: 公网带宽。
        # @type InternetMaxBandwidthOut: Integer
        # @param Description: 负载均衡描述
        # @type Description: String
        # @param SlaType: 负载均衡的规格类型，支持clb.c2.medium、clb.c3.small、clb.c3.medium、clb.c4.small、clb.c4.medium、clb.c4.large、clb.c4.xlarge，不传为共享型。
        # @type SlaType: String
        # @param MultiZoneFlag: 负载均衡是否多可用区
        # @type MultiZoneFlag: Boolean
        # @param MasterZoneId: 主可用区
        # @type MasterZoneId: String
        # @param SlaveZoneId: 备可用区
        # @type SlaveZoneId: String

        attr_accessor :InternetAddressVersion, :InternetPayMode, :InternetMaxBandwidthOut, :Description, :SlaType, :MultiZoneFlag, :MasterZoneId, :SlaveZoneId

        def initialize(internetaddressversion=nil, internetpaymode=nil, internetmaxbandwidthout=nil, description=nil, slatype=nil, multizoneflag=nil, masterzoneid=nil, slavezoneid=nil)
          @InternetAddressVersion = internetaddressversion
          @InternetPayMode = internetpaymode
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @Description = description
          @SlaType = slatype
          @MultiZoneFlag = multizoneflag
          @MasterZoneId = masterzoneid
          @SlaveZoneId = slavezoneid
        end

        def deserialize(params)
          @InternetAddressVersion = params['InternetAddressVersion']
          @InternetPayMode = params['InternetPayMode']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @Description = params['Description']
          @SlaType = params['SlaType']
          @MultiZoneFlag = params['MultiZoneFlag']
          @MasterZoneId = params['MasterZoneId']
          @SlaveZoneId = params['SlaveZoneId']
        end
      end

      # 键值对
      class KVMapping < TencentCloud::Common::AbstractModel
        # @param Key: 键值映射的键
        # @type Key: String
        # @param Value: 键值映射的值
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

      # Key/Value结构
      class KeyValue < TencentCloud::Common::AbstractModel
        # @param Key: 条件的Key
        # @type Key: String
        # @param Value: 条件的Value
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

      # 云原生网关证书
      class KongCertificate < TencentCloud::Common::AbstractModel
        # @param Cert: 证书预览信息
        # @type Cert: :class:`Tencentcloud::Cngw.v20230418.models.KongCertificatesPreview`

        attr_accessor :Cert

        def initialize(cert=nil)
          @Cert = cert
        end

        def deserialize(params)
          unless params['Cert'].nil?
            @Cert = KongCertificatesPreview.new
            @Cert.deserialize(params['Cert'])
          end
        end
      end

      # kong证书列表
      class KongCertificatesList < TencentCloud::Common::AbstractModel
        # @param CertificatesList: <p>证书列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertificatesList: Array
        # @param Total: <p>证书列表总数</p>
        # @type Total: Integer
        # @param Pages: <p>分页</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Pages: Integer

        attr_accessor :CertificatesList, :Total, :Pages
        extend Gem::Deprecate
        deprecate :Pages, :none, 2026, 12
        deprecate :Pages=, :none, 2026, 12

        def initialize(certificateslist=nil, total=nil, pages=nil)
          @CertificatesList = certificateslist
          @Total = total
          @Pages = pages
        end

        def deserialize(params)
          unless params['CertificatesList'].nil?
            @CertificatesList = []
            params['CertificatesList'].each do |i|
              kongcertificatespreview_tmp = KongCertificatesPreview.new
              kongcertificatespreview_tmp.deserialize(i)
              @CertificatesList << kongcertificatespreview_tmp
            end
          end
          @Total = params['Total']
          @Pages = params['Pages']
        end
      end

      # 云原生网关证书预览信息
      class KongCertificatesPreview < TencentCloud::Common::AbstractModel
        # @param BindDomains: <p>绑定的域名</p>
        # @type BindDomains: Array
        # @param CertId: <p>ssl平台证书Id</p>
        # @type CertId: String
        # @param CertSource: <p>证书来源：native(kong自定义证书)<br>                    ssl(ssl平台证书)</p>
        # @type CertSource: String
        # @param CreateTime: <p>证书上传时间</p>
        # @type CreateTime: String
        # @param Crt: <p>证书pem格式</p>
        # @type Crt: String
        # @param ExpireTime: <p>证书过期时间</p>
        # @type ExpireTime: String
        # @param Id: <p>证书预览ID</p>
        # @type Id: String
        # @param IssueTime: <p>证书签发时间</p>
        # @type IssueTime: String
        # @param Key: <p>证书私钥</p>
        # @type Key: String
        # @param Name: <p>证书名称</p>
        # @type Name: String
        # @param Status: <p>证书状态：expired(已过期)<br>                   active(生效中)</p>
        # @type Status: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>SVR： 服务证书</li><li>CA： CA证书</li></ul>
        # @type CertType: String
        # @param CertUsage: <p>证书用途</p><p>枚举值：</p><ul><li>SERVER： 用作服务端证书</li><li>CLIENT： 用作客户端证书</li></ul><p>默认值：SERVER</p>
        # @type CertUsage: String
        # @param ReferCount: <p>证书被引用的次数</p>
        # @type ReferCount: Integer

        attr_accessor :BindDomains, :CertId, :CertSource, :CreateTime, :Crt, :ExpireTime, :Id, :IssueTime, :Key, :Name, :Status, :CertType, :CertUsage, :ReferCount

        def initialize(binddomains=nil, certid=nil, certsource=nil, createtime=nil, crt=nil, expiretime=nil, id=nil, issuetime=nil, key=nil, name=nil, status=nil, certtype=nil, certusage=nil, refercount=nil)
          @BindDomains = binddomains
          @CertId = certid
          @CertSource = certsource
          @CreateTime = createtime
          @Crt = crt
          @ExpireTime = expiretime
          @Id = id
          @IssueTime = issuetime
          @Key = key
          @Name = name
          @Status = status
          @CertType = certtype
          @CertUsage = certusage
          @ReferCount = refercount
        end

        def deserialize(params)
          @BindDomains = params['BindDomains']
          @CertId = params['CertId']
          @CertSource = params['CertSource']
          @CreateTime = params['CreateTime']
          @Crt = params['Crt']
          @ExpireTime = params['ExpireTime']
          @Id = params['Id']
          @IssueTime = params['IssueTime']
          @Key = params['Key']
          @Name = params['Name']
          @Status = params['Status']
          @CertType = params['CertType']
          @CertUsage = params['CertUsage']
          @ReferCount = params['ReferCount']
        end
      end

      # 云原生网关路由信息
      class KongRoutePreview < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务ID</p>
        # @type ID: String
        # @param Name: <p>服务名字</p>
        # @type Name: String
        # @param Methods: <p>请求方法列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Methods: Array
        # @param Paths: <p>路由Paths列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Paths: Array
        # @param Hosts: <p>路由Hosts列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Hosts: Array
        # @param Protocols: <p>协议列表</p>
        # @type Protocols: Array
        # @param PreserveHost: <p>是否保留Host头</p>
        # @type PreserveHost: Boolean
        # @param HttpsRedirectStatusCode: <p>HTTPS重定向状态码</p>
        # @type HttpsRedirectStatusCode: Integer
        # @param StripPath: <p>是否去除路径前缀</p>
        # @type StripPath: Boolean
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param ForceHttps: <p>强制转换 https</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ForceHttps: Boolean
        # @param ServiceName: <p>服务名</p>
        # @type ServiceName: String
        # @param ServiceID: <p>服务ID</p>
        # @type ServiceID: String
        # @param DestinationPorts: <p>目的端口</p>
        # @type DestinationPorts: Array
        # @param Headers: <p>路由匹配的 Headers 键值列表</p>
        # @type Headers: Array
        # @param RequestBuffering: <p>是否缓存请求body，默认true</p>
        # @type RequestBuffering: Boolean
        # @param ResponseBuffering: <p>是否缓存响应body，默认true</p>
        # @type ResponseBuffering: Boolean
        # @param RegexPriority: <p>正则优先级</p>
        # @type RegexPriority: Integer
        # @param QueryStringParameters: <p>querystring参数</p>
        # @type QueryStringParameters: Array
        # @param RouteSource: <p>路由来源</p>
        # @type RouteSource: String
        # @param Tags: <p>用户绑定的业务标签（路由/服务标签分组能力，不含 Kong 内部 tag）。未绑定时字段为空数组或不返回。关联需求：路由/服务标签分组管理</p>
        # @type Tags: Array
        # @param Timeout: <p>超时时间，单位ms</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Timeout: Integer
        # @param TimeoutSource: <p>路由超时配置的来源。</p>
        # @type TimeoutSource: String
        # @param HostCerts: <p>路由各 Host 的证书状态列表</p>
        # @type HostCerts: Array
        # @param BreakerBadge: <p>熔断标识：路由 route/inherited，服务 service；空串/缺失=无标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BreakerBadge: String

        attr_accessor :ID, :Name, :Methods, :Paths, :Hosts, :Protocols, :PreserveHost, :HttpsRedirectStatusCode, :StripPath, :CreatedTime, :ForceHttps, :ServiceName, :ServiceID, :DestinationPorts, :Headers, :RequestBuffering, :ResponseBuffering, :RegexPriority, :QueryStringParameters, :RouteSource, :Tags, :Timeout, :TimeoutSource, :HostCerts, :BreakerBadge
        extend Gem::Deprecate
        deprecate :ForceHttps, :none, 2026, 12
        deprecate :ForceHttps=, :none, 2026, 12

        def initialize(id=nil, name=nil, methods=nil, paths=nil, hosts=nil, protocols=nil, preservehost=nil, httpsredirectstatuscode=nil, strippath=nil, createdtime=nil, forcehttps=nil, servicename=nil, serviceid=nil, destinationports=nil, headers=nil, requestbuffering=nil, responsebuffering=nil, regexpriority=nil, querystringparameters=nil, routesource=nil, tags=nil, timeout=nil, timeoutsource=nil, hostcerts=nil, breakerbadge=nil)
          @ID = id
          @Name = name
          @Methods = methods
          @Paths = paths
          @Hosts = hosts
          @Protocols = protocols
          @PreserveHost = preservehost
          @HttpsRedirectStatusCode = httpsredirectstatuscode
          @StripPath = strippath
          @CreatedTime = createdtime
          @ForceHttps = forcehttps
          @ServiceName = servicename
          @ServiceID = serviceid
          @DestinationPorts = destinationports
          @Headers = headers
          @RequestBuffering = requestbuffering
          @ResponseBuffering = responsebuffering
          @RegexPriority = regexpriority
          @QueryStringParameters = querystringparameters
          @RouteSource = routesource
          @Tags = tags
          @Timeout = timeout
          @TimeoutSource = timeoutsource
          @HostCerts = hostcerts
          @BreakerBadge = breakerbadge
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Methods = params['Methods']
          @Paths = params['Paths']
          @Hosts = params['Hosts']
          @Protocols = params['Protocols']
          @PreserveHost = params['PreserveHost']
          @HttpsRedirectStatusCode = params['HttpsRedirectStatusCode']
          @StripPath = params['StripPath']
          @CreatedTime = params['CreatedTime']
          @ForceHttps = params['ForceHttps']
          @ServiceName = params['ServiceName']
          @ServiceID = params['ServiceID']
          @DestinationPorts = params['DestinationPorts']
          unless params['Headers'].nil?
            @Headers = []
            params['Headers'].each do |i|
              kvmapping_tmp = KVMapping.new
              kvmapping_tmp.deserialize(i)
              @Headers << kvmapping_tmp
            end
          end
          @RequestBuffering = params['RequestBuffering']
          @ResponseBuffering = params['ResponseBuffering']
          @RegexPriority = params['RegexPriority']
          unless params['QueryStringParameters'].nil?
            @QueryStringParameters = []
            params['QueryStringParameters'].each do |i|
              kvmapping_tmp = KVMapping.new
              kvmapping_tmp.deserialize(i)
              @QueryStringParameters << kvmapping_tmp
            end
          end
          @RouteSource = params['RouteSource']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              kongusertagkv_tmp = KongUserTagKV.new
              kongusertagkv_tmp.deserialize(i)
              @Tags << kongusertagkv_tmp
            end
          end
          @Timeout = params['Timeout']
          @TimeoutSource = params['TimeoutSource']
          unless params['HostCerts'].nil?
            @HostCerts = []
            params['HostCerts'].each do |i|
              hostcertstatus_tmp = HostCertStatus.new
              hostcertstatus_tmp.deserialize(i)
              @HostCerts << hostcertstatus_tmp
            end
          end
          @BreakerBadge = params['BreakerBadge']
        end
      end

      # 云原生网关服务预览信息
      class KongServicePreview < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务ID</p>
        # @type ID: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param Editable: <p>是否可编辑</p>
        # @type Editable: Boolean
        # @param Name: <p>服务名字</p>
        # @type Name: String
        # @param Path: <p>请求路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param UpstreamInfo: <p>后端配置</p>
        # @type UpstreamInfo: :class:`Tencentcloud::Cngw.v20230418.models.KongUpstreamInfo`
        # @param UpstreamType: <p>后端类型</p>
        # @type UpstreamType: String
        # @param BreakerBadge: <p>该服务是否有服务级熔断策略。service=有，前端显示 [熔断]；空字符串=无，不显示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BreakerBadge: String
        # @param FallbackTargetBadge: <p>该服务是否被别的熔断策略当作降级目标。referenced=被至少一个策略引用，前端显示 [降级目标]；空字符串=没有被引用，不显示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FallbackTargetBadge: String

        attr_accessor :ID, :CreatedTime, :Editable, :Name, :Path, :Tags, :UpstreamInfo, :UpstreamType, :BreakerBadge, :FallbackTargetBadge

        def initialize(id=nil, createdtime=nil, editable=nil, name=nil, path=nil, tags=nil, upstreaminfo=nil, upstreamtype=nil, breakerbadge=nil, fallbacktargetbadge=nil)
          @ID = id
          @CreatedTime = createdtime
          @Editable = editable
          @Name = name
          @Path = path
          @Tags = tags
          @UpstreamInfo = upstreaminfo
          @UpstreamType = upstreamtype
          @BreakerBadge = breakerbadge
          @FallbackTargetBadge = fallbacktargetbadge
        end

        def deserialize(params)
          @ID = params['ID']
          @CreatedTime = params['CreatedTime']
          @Editable = params['Editable']
          @Name = params['Name']
          @Path = params['Path']
          @Tags = params['Tags']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @UpstreamType = params['UpstreamType']
          @BreakerBadge = params['BreakerBadge']
          @FallbackTargetBadge = params['FallbackTargetBadge']
        end
      end

      # kong实例的服务和路由列表
      class KongServiceRoute < TencentCloud::Common::AbstractModel
        # @param Service: <p>服务信息</p>
        # @type Service: :class:`Tencentcloud::Cngw.v20230418.models.KongServicePreview`
        # @param RouteTotalCount: <p>路由总数</p>
        # @type RouteTotalCount: Integer
        # @param RouteHasMore: <p>是否还有更多路由</p>
        # @type RouteHasMore: Boolean
        # @param Routes: <p>路由列表</p>
        # @type Routes: Array

        attr_accessor :Service, :RouteTotalCount, :RouteHasMore, :Routes

        def initialize(service=nil, routetotalcount=nil, routehasmore=nil, routes=nil)
          @Service = service
          @RouteTotalCount = routetotalcount
          @RouteHasMore = routehasmore
          @Routes = routes
        end

        def deserialize(params)
          unless params['Service'].nil?
            @Service = KongServicePreview.new
            @Service.deserialize(params['Service'])
          end
          @RouteTotalCount = params['RouteTotalCount']
          @RouteHasMore = params['RouteHasMore']
          unless params['Routes'].nil?
            @Routes = []
            params['Routes'].each do |i|
              kongroutepreview_tmp = KongRoutePreview.new
              kongroutepreview_tmp.deserialize(i)
              @Routes << kongroutepreview_tmp
            end
          end
        end
      end

      # 返回kong的服务和路由列表
      class KongServiceWithRoutes < TencentCloud::Common::AbstractModel
        # @param ServiceList: 服务及路由列表
        # @type ServiceList: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer

        attr_accessor :ServiceList, :TotalCount

        def initialize(servicelist=nil, totalcount=nil)
          @ServiceList = servicelist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['ServiceList'].nil?
            @ServiceList = []
            params['ServiceList'].each do |i|
              kongserviceroute_tmp = KongServiceRoute.new
              kongserviceroute_tmp.deserialize(i)
              @ServiceList << kongserviceroute_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # Kong Upstream中的Target
      class KongTarget < TencentCloud::Common::AbstractModel
        # @param Host: <p>目标主机地址</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param Weight: <p>权重</p>
        # @type Weight: Integer
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param CvmInstanceId: <p>Target 对应的 CVM 实例 ID。查询时由网关按 Target IP 在当前 VPC 反查得到；非 CVM 后端为空。</p>
        # @type CvmInstanceId: String
        # @param CvmInstanceName: <p>CVM实例名称</p>
        # @type CvmInstanceName: String
        # @param Health: <p>健康状态</p>
        # @type Health: String
        # @param Id: <p>Target ID</p>
        # @type Id: String
        # @param Source: <p>Target的来源</p>
        # @type Source: String
        # @param Tags: <p>target标签</p>
        # @type Tags: Array

        attr_accessor :Host, :Port, :Weight, :CreatedTime, :CvmInstanceId, :CvmInstanceName, :Health, :Id, :Source, :Tags

        def initialize(host=nil, port=nil, weight=nil, createdtime=nil, cvminstanceid=nil, cvminstancename=nil, health=nil, id=nil, source=nil, tags=nil)
          @Host = host
          @Port = port
          @Weight = weight
          @CreatedTime = createdtime
          @CvmInstanceId = cvminstanceid
          @CvmInstanceName = cvminstancename
          @Health = health
          @Id = id
          @Source = source
          @Tags = tags
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @Weight = params['Weight']
          @CreatedTime = params['CreatedTime']
          @CvmInstanceId = params['CvmInstanceId']
          @CvmInstanceName = params['CvmInstanceName']
          @Health = params['Health']
          @Id = params['Id']
          @Source = params['Source']
          @Tags = params['Tags']
        end
      end

      # 服务的后端配置
      class KongUpstreamInfo < TencentCloud::Common::AbstractModel
        # @param Algorithm: <p>负载均衡算法，默认为 round-robin，还支持 least-connections、consistent-hashing</p>
        # @type Algorithm: String
        # @param HashOn: <p>一致性哈希依据。取值 ip、header、cookie。仅 Algorithm 为 consistent-hashing 时有效</p>
        # @type HashOn: String
        # @param HashOnHeader: <p>HashOn 为 header 时的请求 Header 名称，字符为数字、大小写字母、下划线和连字符</p>
        # @type HashOnHeader: String
        # @param HashOnCookie: <p>HashOn 为 cookie 时的 Cookie 名称，字符为数字、大小写字母、下划线和连字符</p>
        # @type HashOnCookie: String
        # @param HashOnCookiePath: <p>HashOn 为 cookie 时的 Cookie 路径。不传时为 /，必须以 / 开头</p>
        # @type HashOnCookiePath: String
        # @param Slots: <p>一致性哈希的槽位数，范围 10 到 2147483647。仅 Algorithm 为 consistent-hashing 时有效</p>
        # @type Slots: Integer
        # @param AutoScalingCvmPort: <p>CVM弹性伸缩组端口</p>
        # @type AutoScalingCvmPort: Integer
        # @param AutoScalingGroupID: <p>CVM 弹性伸缩组 ID，仅 UpstreamType 为 IPList 时有效。可通过弹性伸缩控制台或 DescribeAutoScalingGroups 获取，且伸缩组 VPC 须与网关 VPC 一致。</p>
        # @type AutoScalingGroupID: String
        # @param AutoScalingHookStatus: <p>CVM弹性伸缩组生命周期挂钩状态</p>
        # @type AutoScalingHookStatus: String
        # @param AutoScalingTatCmdStatus: <p>CVM弹性伸缩组使用的CVM TAT命令状态</p>
        # @type AutoScalingTatCmdStatus: String
        # @param HealthStatus: <p>upstream健康状态HEALTHY（健康）, UNHEALTHY（异常）, HEALTHCHECKS_OFF（未开启）和NONE（不支持健康检查）</p>
        # @type HealthStatus: String
        # @param Host: <p>IP或域名</p>
        # @type Host: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param RealSourceType: <p>精确的服务来源类型，新建服务来源时候传入的类型</p>
        # @type RealSourceType: String
        # @param ScfCamAuthEnable: <p>云函数是否开启CAM鉴权，不填时默认为开启(true)</p>
        # @type ScfCamAuthEnable: Boolean
        # @param ScfIsBase64Encoded: <p>云函数是否开启Base64编码，默认为false</p>
        # @type ScfIsBase64Encoded: Boolean
        # @param ScfIsIntegratedResponse: <p>云函数是否开启响应集成，默认为false</p>
        # @type ScfIsIntegratedResponse: Boolean
        # @param ScfLambdaName: <p>SCF函数名</p>
        # @type ScfLambdaName: String
        # @param ScfLambdaQualifier: <p>SCF函数版本</p>
        # @type ScfLambdaQualifier: String
        # @param ScfNamespace: <p>SCF函数命名空间</p>
        # @type ScfNamespace: String
        # @param ScfType: <p>SCF函数类型</p>
        # @type ScfType: String
        # @param ServiceName: <p>服务（注册中心或Kubernetes中的服务）名字</p>
        # @type ServiceName: String
        # @param SlowStart: <p>冷启动时间，单位秒</p>
        # @type SlowStart: Integer
        # @param SourceID: <p>服务来源 ID。可通过 DescribeNativeGatewayServiceSources（查询网关服务来源实例列表）获取，或在控制台查看。</p>
        # @type SourceID: String
        # @param SourceName: <p>服务来源的名字</p>
        # @type SourceName: String
        # @param SourceType: <p>服务来源类型</p>
        # @type SourceType: String
        # @param Targets: <p>服务后端类型是IPList时提供</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Targets: Array

        attr_accessor :Algorithm, :HashOn, :HashOnHeader, :HashOnCookie, :HashOnCookiePath, :Slots, :AutoScalingCvmPort, :AutoScalingGroupID, :AutoScalingHookStatus, :AutoScalingTatCmdStatus, :HealthStatus, :Host, :Namespace, :Port, :RealSourceType, :ScfCamAuthEnable, :ScfIsBase64Encoded, :ScfIsIntegratedResponse, :ScfLambdaName, :ScfLambdaQualifier, :ScfNamespace, :ScfType, :ServiceName, :SlowStart, :SourceID, :SourceName, :SourceType, :Targets

        def initialize(algorithm=nil, hashon=nil, hashonheader=nil, hashoncookie=nil, hashoncookiepath=nil, slots=nil, autoscalingcvmport=nil, autoscalinggroupid=nil, autoscalinghookstatus=nil, autoscalingtatcmdstatus=nil, healthstatus=nil, host=nil, namespace=nil, port=nil, realsourcetype=nil, scfcamauthenable=nil, scfisbase64encoded=nil, scfisintegratedresponse=nil, scflambdaname=nil, scflambdaqualifier=nil, scfnamespace=nil, scftype=nil, servicename=nil, slowstart=nil, sourceid=nil, sourcename=nil, sourcetype=nil, targets=nil)
          @Algorithm = algorithm
          @HashOn = hashon
          @HashOnHeader = hashonheader
          @HashOnCookie = hashoncookie
          @HashOnCookiePath = hashoncookiepath
          @Slots = slots
          @AutoScalingCvmPort = autoscalingcvmport
          @AutoScalingGroupID = autoscalinggroupid
          @AutoScalingHookStatus = autoscalinghookstatus
          @AutoScalingTatCmdStatus = autoscalingtatcmdstatus
          @HealthStatus = healthstatus
          @Host = host
          @Namespace = namespace
          @Port = port
          @RealSourceType = realsourcetype
          @ScfCamAuthEnable = scfcamauthenable
          @ScfIsBase64Encoded = scfisbase64encoded
          @ScfIsIntegratedResponse = scfisintegratedresponse
          @ScfLambdaName = scflambdaname
          @ScfLambdaQualifier = scflambdaqualifier
          @ScfNamespace = scfnamespace
          @ScfType = scftype
          @ServiceName = servicename
          @SlowStart = slowstart
          @SourceID = sourceid
          @SourceName = sourcename
          @SourceType = sourcetype
          @Targets = targets
        end

        def deserialize(params)
          @Algorithm = params['Algorithm']
          @HashOn = params['HashOn']
          @HashOnHeader = params['HashOnHeader']
          @HashOnCookie = params['HashOnCookie']
          @HashOnCookiePath = params['HashOnCookiePath']
          @Slots = params['Slots']
          @AutoScalingCvmPort = params['AutoScalingCvmPort']
          @AutoScalingGroupID = params['AutoScalingGroupID']
          @AutoScalingHookStatus = params['AutoScalingHookStatus']
          @AutoScalingTatCmdStatus = params['AutoScalingTatCmdStatus']
          @HealthStatus = params['HealthStatus']
          @Host = params['Host']
          @Namespace = params['Namespace']
          @Port = params['Port']
          @RealSourceType = params['RealSourceType']
          @ScfCamAuthEnable = params['ScfCamAuthEnable']
          @ScfIsBase64Encoded = params['ScfIsBase64Encoded']
          @ScfIsIntegratedResponse = params['ScfIsIntegratedResponse']
          @ScfLambdaName = params['ScfLambdaName']
          @ScfLambdaQualifier = params['ScfLambdaQualifier']
          @ScfNamespace = params['ScfNamespace']
          @ScfType = params['ScfType']
          @ServiceName = params['ServiceName']
          @SlowStart = params['SlowStart']
          @SourceID = params['SourceID']
          @SourceName = params['SourceName']
          @SourceType = params['SourceType']
          unless params['Targets'].nil?
            @Targets = []
            params['Targets'].each do |i|
              kongtarget_tmp = KongTarget.new
              kongtarget_tmp.deserialize(i)
              @Targets << kongtarget_tmp
            end
          end
        end
      end

      # 用户业务标签的 KV 表示（路由/服务标签分组）
      class KongUserTagKV < TencentCloud::Common::AbstractModel
        # @param TagId: <p>标签 ID</p>
        # @type TagId: Integer
        # @param TagKey: <p>标签 Key</p>
        # @type TagKey: String
        # @param TagValue: <p>标签 Value</p>
        # @type TagValue: String

        attr_accessor :TagId, :TagKey, :TagValue

        def initialize(tagid=nil, tagkey=nil, tagvalue=nil)
          @TagId = tagid
          @TagKey = tagkey
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagKey = params['TagKey']
          @TagValue = params['TagValue']
        end
      end

      # LLM 模型 API 列表
      class ListCloudNativeAPIGatewayLLMModelAPI < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param DataList: AI 网关模型 API 列表。
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              cloudnativeapigatewayllmmodelapi_tmp = CloudNativeAPIGatewayLLMModelAPI.new
              cloudnativeapigatewayllmmodelapi_tmp.deserialize(i)
              @DataList << cloudnativeapigatewayllmmodelapi_tmp
            end
          end
        end
      end

      # LLM 模型服务列表
      class ListCloudNativeAPIGatewayLLMModelService < TencentCloud::Common::AbstractModel
        # @param TotalCount: 模型服务数量。
        # @type TotalCount: Integer
        # @param DataList: 模型服务列表。
        # @type DataList: Array

        attr_accessor :TotalCount, :DataList

        def initialize(totalcount=nil, datalist=nil)
          @TotalCount = totalcount
          @DataList = datalist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DataList'].nil?
            @DataList = []
            params['DataList'].each do |i|
              cloudnativeapigatewayllmmodelservice_tmp = CloudNativeAPIGatewayLLMModelService.new
              cloudnativeapigatewayllmmodelservice_tmp.deserialize(i)
              @DataList << cloudnativeapigatewayllmmodelservice_tmp
            end
          end
        end
      end

      # 列表过滤条件，模糊匹配
      class ListFilter < TencentCloud::Common::AbstractModel
        # @param Key: 过滤字段
        # @type Key: String
        # @param Value: 过滤值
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

      # ModifyAIGWCustomGuardrailPolicy请求参数结构体
      class ModifyAIGWCustomGuardrailPolicyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param PolicyId: <p>策略 ID</p>
        # @type PolicyId: String
        # @param Name: <p>策略名称，长度 1～64</p>
        # @type Name: String
        # @param Description: <p>策略描述，最长 200；传空字符串可清空</p>
        # @type Description: String
        # @param Enabled: <p>是否启用策略</p>
        # @type Enabled: Boolean
        # @param ServiceConfig: <p>审核服务局部更新配置</p>
        # @type ServiceConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailServiceConfigPatch`
        # @param AuthConfig: <p>审核服务鉴权局部更新配置</p>
        # @type AuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailAuthConfigPatch`
        # @param DecisionConfig: <p>审核响应判定局部更新配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailDecisionConfigPatch`
        # @param BehaviorConfig: <p>处理行为局部更新配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailBehaviorConfigPatch`
        # @param FilterConfig: <p>过滤与采样局部更新配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailFilterConfigPatch`
        # @param Scope: <p>资源绑定范围，global 或 resource。修改时传入的是新的完整范围，不是增量追加。</p>
        # @type Scope: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailScopeInput`

        attr_accessor :GatewayId, :PolicyId, :Name, :Description, :Enabled, :ServiceConfig, :AuthConfig, :DecisionConfig, :BehaviorConfig, :FilterConfig, :Scope

        def initialize(gatewayid=nil, policyid=nil, name=nil, description=nil, enabled=nil, serviceconfig=nil, authconfig=nil, decisionconfig=nil, behaviorconfig=nil, filterconfig=nil, scope=nil)
          @GatewayId = gatewayid
          @PolicyId = policyid
          @Name = name
          @Description = description
          @Enabled = enabled
          @ServiceConfig = serviceconfig
          @AuthConfig = authconfig
          @DecisionConfig = decisionconfig
          @BehaviorConfig = behaviorconfig
          @FilterConfig = filterconfig
          @Scope = scope
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @PolicyId = params['PolicyId']
          @Name = params['Name']
          @Description = params['Description']
          @Enabled = params['Enabled']
          unless params['ServiceConfig'].nil?
            @ServiceConfig = CustomGuardrailServiceConfigPatch.new
            @ServiceConfig.deserialize(params['ServiceConfig'])
          end
          unless params['AuthConfig'].nil?
            @AuthConfig = CustomGuardrailAuthConfigPatch.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
          unless params['DecisionConfig'].nil?
            @DecisionConfig = CustomGuardrailDecisionConfigPatch.new
            @DecisionConfig.deserialize(params['DecisionConfig'])
          end
          unless params['BehaviorConfig'].nil?
            @BehaviorConfig = CustomGuardrailBehaviorConfigPatch.new
            @BehaviorConfig.deserialize(params['BehaviorConfig'])
          end
          unless params['FilterConfig'].nil?
            @FilterConfig = CustomGuardrailFilterConfigPatch.new
            @FilterConfig.deserialize(params['FilterConfig'])
          end
          unless params['Scope'].nil?
            @Scope = CustomGuardrailScopeInput.new
            @Scope.deserialize(params['Scope'])
          end
        end
      end

      # ModifyAIGWCustomGuardrailPolicy返回参数结构体
      class ModifyAIGWCustomGuardrailPolicyResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>接口业务结果，位于完整云 API 响应 Response.Result。存在 Success 时仍须单独判断；Response.RequestId 是本次云 API 请求标识。</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.ModifyAIGWCustomGuardrailPolicyResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ModifyAIGWCustomGuardrailPolicyResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改自定义安全护栏策略结果
      class ModifyAIGWCustomGuardrailPolicyResult < TencentCloud::Common::AbstractModel
        # @param Success: <p>本次配置同步是否全部成功。即使云 API 未返回 Response.Error，仍须检查此值、SyncStatus 和 FailedResources。</p>
        # @type Success: Boolean
        # @param Policy: <p>变更后的策略</p>
        # @type Policy: :class:`Tencentcloud::Cngw.v20230418.models.CustomGuardrailPolicy`
        # @param AddedResources: <p>本次同步成功的业务资源引用；Modify 返回的不是严格的新增差集。</p>
        # @type AddedResources: Array
        # @param RemovedCount: <p>与修改前相比移除的 Route 绑定数量；一个业务资源可有多条 Route，因此不等于业务资源数量。</p>
        # @type RemovedCount: Integer
        # @param FailedResources: <p>失败资源及原因；非空表示配置同步仍需处理，不要因 HTTP 200 判定全部成功。</p>
        # @type FailedResources: Array
        # @param SyncStatus: <p>同步状态：pending 待同步，synced 已完成本次配置同步，partial 部分失败，failed 失败。需结合 FailedResources/SyncError；synced 不等于已完成所有数据面实例的业务端到端验证。</p>
        # @type SyncStatus: String

        attr_accessor :Success, :Policy, :AddedResources, :RemovedCount, :FailedResources, :SyncStatus

        def initialize(success=nil, policy=nil, addedresources=nil, removedcount=nil, failedresources=nil, syncstatus=nil)
          @Success = success
          @Policy = policy
          @AddedResources = addedresources
          @RemovedCount = removedcount
          @FailedResources = failedresources
          @SyncStatus = syncstatus
        end

        def deserialize(params)
          @Success = params['Success']
          unless params['Policy'].nil?
            @Policy = CustomGuardrailPolicy.new
            @Policy.deserialize(params['Policy'])
          end
          unless params['AddedResources'].nil?
            @AddedResources = []
            params['AddedResources'].each do |i|
              customguardrailresourceref_tmp = CustomGuardrailResourceRef.new
              customguardrailresourceref_tmp.deserialize(i)
              @AddedResources << customguardrailresourceref_tmp
            end
          end
          @RemovedCount = params['RemovedCount']
          unless params['FailedResources'].nil?
            @FailedResources = []
            params['FailedResources'].each do |i|
              customguardrailsyncfailure_tmp = CustomGuardrailSyncFailure.new
              customguardrailsyncfailure_tmp.deserialize(i)
              @FailedResources << customguardrailsyncfailure_tmp
            end
          end
          @SyncStatus = params['SyncStatus']
        end
      end

      # ModifyAIGWLLMModelAPIIPRestriction请求参数结构体
      class ModifyAIGWLLMModelAPIIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ModelAPIId: <p>模型 API ID</p>
        # @type ModelAPIId: String
        # @param Enable: <p>是否启用 IP 黑白名单。省略时默认启用；传 false 表示关闭。启用时须同时传入 RestrictionType 和 AddressList。</p>
        # @type Enable: Boolean
        # @param RestrictionType: <p>限制类型</p><p>枚举值：</p><ul><li>whiteList： 白名单</li><li>blackList： 黑名单</li></ul>
        # @type RestrictionType: String
        # @param AddressList: <p>IP 或 CIDR 列表，每项须为合法 IP/CIDR（支持 IPv4/IPv6），长度 [1,400]</p>
        # @type AddressList: Array

        attr_accessor :GatewayId, :ModelAPIId, :Enable, :RestrictionType, :AddressList

        def initialize(gatewayid=nil, modelapiid=nil, enable=nil, restrictiontype=nil, addresslist=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
          @Enable = enable
          @RestrictionType = restrictiontype
          @AddressList = addresslist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
          @Enable = params['Enable']
          @RestrictionType = params['RestrictionType']
          @AddressList = params['AddressList']
        end
      end

      # ModifyAIGWLLMModelAPIIPRestriction返回参数结构体
      class ModifyAIGWLLMModelAPIIPRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAIGWMAG请求参数结构体
      class ModifyAIGWMAGRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param MagId: <p>MAG ID</p>
        # @type MagId: String
        # @param Name: <p>MAG名称</p>
        # @type Name: String
        # @param ModelNames: <p>模型名称列表</p>
        # @type ModelNames: Array
        # @param Description: <p>MAG描述</p>
        # @type Description: String
        # @param AllowedModels: <p>模型和供应商明细</p>
        # @type AllowedModels: Array

        attr_accessor :GatewayId, :MagId, :Name, :ModelNames, :Description, :AllowedModels

        def initialize(gatewayid=nil, magid=nil, name=nil, modelnames=nil, description=nil, allowedmodels=nil)
          @GatewayId = gatewayid
          @MagId = magid
          @Name = name
          @ModelNames = modelnames
          @Description = description
          @AllowedModels = allowedmodels
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @MagId = params['MagId']
          @Name = params['Name']
          @ModelNames = params['ModelNames']
          @Description = params['Description']
          unless params['AllowedModels'].nil?
            @AllowedModels = []
            params['AllowedModels'].each do |i|
              aigwallowedmodel_tmp = AIGWAllowedModel.new
              aigwallowedmodel_tmp.deserialize(i)
              @AllowedModels << aigwallowedmodel_tmp
            end
          end
        end
      end

      # ModifyAIGWMAG返回参数结构体
      class ModifyAIGWMAGResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayAIQuota请求参数结构体
      class ModifyCloudNativeAPIGatewayAIQuotaRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Id: <p>配额id</p>
        # @type Id: String
        # @param QuotaType: <p>配额类型</p><p>枚举值：</p><ul><li>RequestCount： 请求数</li><li>TotalToken： token 数</li><li>Cost： 成本</li></ul>
        # @type QuotaType: String
        # @param PeriodUnit: <p>配额周期单位</p><p>枚举值：</p><ul><li>Day： 天</li><li>Week： 周</li><li>Month： 月</li></ul>
        # @type PeriodUnit: String
        # @param QuotaLimit: <p>配额</p>
        # @type QuotaLimit: Integer
        # @param Enabled: <p>启用</p>
        # @type Enabled: Boolean
        # @param ExceedAction: <p>配额超限行为</p><p>枚举值：</p><ul><li>Reject： 拒绝请求</li><li>AllowOverage： 允许超支</li></ul>
        # @type ExceedAction: String
        # @param CacheHitStat: <p>缓存是否计入</p>
        # @type CacheHitStat: String
        # @param Scope: <p>某资源的子资源范围</p><p>枚举值：</p><ul><li>All： 某资源的全部子资源</li><li>Specified： 某资源的指定子资源</li></ul><p>默认值：All</p><p>Scope 切换时必传（All / Specified）；不传表示不切换</p>
        # @type Scope: String
        # @param SubResourceType: <p>资源名称</p><p>枚举值：</p><ul><li>ModelService： 模型服务</li></ul>
        # @type SubResourceType: String
        # @param SubResources: <p>子资源信息</p>
        # @type SubResources: Array
        # @param SetExceedPercentage: <p>是否设置超量百分比，仅 Consumer 的 AllowOverage 场景可用；ConsumerGroup 必须为 false。</p>
        # @type SetExceedPercentage: Boolean
        # @param ExceedPercentage: <p>超量百分比，仅 Consumer 开启 SetExceedPercentage 时设置，范围 1～100；ConsumerGroup 不支持超量百分比。</p>
        # @type ExceedPercentage: Integer
        # @param QuotaCarryOverEnabled: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverEnabled: Boolean
        # @param QuotaCarryOverLimit: <p>月度结转开关，默认 false。仅 PeriodUnit=Month 且 ResourceType=Consumer 且 SubResourceType=ModelService 且 Scope=All 时允许传 true。</p>
        # @type QuotaCarryOverLimit: Integer

        attr_accessor :GatewayId, :Id, :QuotaType, :PeriodUnit, :QuotaLimit, :Enabled, :ExceedAction, :CacheHitStat, :Scope, :SubResourceType, :SubResources, :SetExceedPercentage, :ExceedPercentage, :QuotaCarryOverEnabled, :QuotaCarryOverLimit

        def initialize(gatewayid=nil, id=nil, quotatype=nil, periodunit=nil, quotalimit=nil, enabled=nil, exceedaction=nil, cachehitstat=nil, scope=nil, subresourcetype=nil, subresources=nil, setexceedpercentage=nil, exceedpercentage=nil, quotacarryoverenabled=nil, quotacarryoverlimit=nil)
          @GatewayId = gatewayid
          @Id = id
          @QuotaType = quotatype
          @PeriodUnit = periodunit
          @QuotaLimit = quotalimit
          @Enabled = enabled
          @ExceedAction = exceedaction
          @CacheHitStat = cachehitstat
          @Scope = scope
          @SubResourceType = subresourcetype
          @SubResources = subresources
          @SetExceedPercentage = setexceedpercentage
          @ExceedPercentage = exceedpercentage
          @QuotaCarryOverEnabled = quotacarryoverenabled
          @QuotaCarryOverLimit = quotacarryoverlimit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @QuotaType = params['QuotaType']
          @PeriodUnit = params['PeriodUnit']
          @QuotaLimit = params['QuotaLimit']
          @Enabled = params['Enabled']
          @ExceedAction = params['ExceedAction']
          @CacheHitStat = params['CacheHitStat']
          @Scope = params['Scope']
          @SubResourceType = params['SubResourceType']
          unless params['SubResources'].nil?
            @SubResources = []
            params['SubResources'].each do |i|
              aigwquotasubitem_tmp = AIGWQuotaSubItem.new
              aigwquotasubitem_tmp.deserialize(i)
              @SubResources << aigwquotasubitem_tmp
            end
          end
          @SetExceedPercentage = params['SetExceedPercentage']
          @ExceedPercentage = params['ExceedPercentage']
          @QuotaCarryOverEnabled = params['QuotaCarryOverEnabled']
          @QuotaCarryOverLimit = params['QuotaCarryOverLimit']
        end
      end

      # ModifyCloudNativeAPIGatewayAIQuota返回参数结构体
      class ModifyCloudNativeAPIGatewayAIQuotaResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>修改配额响应结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModifyAIQuotaResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWModifyAIQuotaResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayAIServiceSource请求参数结构体
      class ModifyCloudNativeAPIGatewayAIServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param SourceName: <p>服务来源名字</p>
        # @type SourceName: String
        # @param SourceType: <p>服务来源类型</p><p>枚举值：</p><ul><li>Registry： 普通注册中心</li><li>MCPRegistry： MCP注册中心</li><li>DNS： 域名服务</li></ul>
        # @type SourceType: String
        # @param SourceId: <p>服务来源id</p>
        # @type SourceId: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param SourceInfo: <p>来源信息</p>
        # @type SourceInfo: :class:`Tencentcloud::Cngw.v20230418.models.CNAPIGwAIServiceSourceInfo`

        attr_accessor :GatewayId, :SourceName, :SourceType, :SourceId, :Description, :SourceInfo

        def initialize(gatewayid=nil, sourcename=nil, sourcetype=nil, sourceid=nil, description=nil, sourceinfo=nil)
          @GatewayId = gatewayid
          @SourceName = sourcename
          @SourceType = sourcetype
          @SourceId = sourceid
          @Description = description
          @SourceInfo = sourceinfo
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceName = params['SourceName']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
          @Description = params['Description']
          unless params['SourceInfo'].nil?
            @SourceInfo = CNAPIGwAIServiceSourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayAIServiceSource返回参数结构体
      class ModifyCloudNativeAPIGatewayAIServiceSourceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>修改服务来源返回结果</p>
        # @type Result: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModifyAIServiceSourceResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = AIGWModifyAIServiceSourceResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayCertificate请求参数结构体
      class ModifyCloudNativeAPIGatewayCertificateRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID，格式如 gateway-xxxxxxxx。可通过DescribeCloudNativeAPIGateways接口获取。
        # @type GatewayId: String
        # @param Id: 证书ID，用于唯一标识一个证书。可通过DescribeCloudNativeAPIGatewayCertificates接口获取。
        # @type Id: String
        # @param CertId: SSL平台证书ID，当CertSource为ssl时必填。可在SSL证书管理控制台获取证书ID。
        # @type CertId: String
        # @param CertSource: 证书来源类型：
        # - ssl：SSL平台证书（默认值），需同时提供CertId
        # - native：自定义证书，需同时提供Key和Crt
        # @type CertSource: String
        # @param Crt: 证书PEM格式的公钥内容，当CertSource为native时必填。需包含完整的证书链（含BEGIN CERTIFICATE和END CERTIFICATE标记）。
        # @type Crt: String
        # @param Key: 证书私钥内容，当CertSource为native时必填。需包含完整的私钥内容（含BEGIN PRIVATE KEY/END PRIVATE KEY或BEGIN RSA PRIVATE KEY/END RSA PRIVATE KEY标记）。
        # @type Key: String
        # @param BindDomains: 绑定的域名列表（已废弃）。如需修改证书的绑定域名，请使用UpdateCloudNativeAPIGatewayCertificateInfo接口。
        # @type BindDomains: Array
        # @param Name: 证书名称（已废弃）。如需修改证书名称，请使用UpdateCloudNativeAPIGatewayCertificateInfo接口。
        # @type Name: String

        attr_accessor :GatewayId, :Id, :CertId, :CertSource, :Crt, :Key, :BindDomains, :Name
        extend Gem::Deprecate
        deprecate :BindDomains, :none, 2026, 12
        deprecate :BindDomains=, :none, 2026, 12
        deprecate :Name, :none, 2026, 12
        deprecate :Name=, :none, 2026, 12

        def initialize(gatewayid=nil, id=nil, certid=nil, certsource=nil, crt=nil, key=nil, binddomains=nil, name=nil)
          @GatewayId = gatewayid
          @Id = id
          @CertId = certid
          @CertSource = certsource
          @Crt = crt
          @Key = key
          @BindDomains = binddomains
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @CertId = params['CertId']
          @CertSource = params['CertSource']
          @Crt = params['Crt']
          @Key = params['Key']
          @BindDomains = params['BindDomains']
          @Name = params['Name']
        end
      end

      # ModifyCloudNativeAPIGatewayCertificate返回参数结构体
      class ModifyCloudNativeAPIGatewayCertificateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayConsumerGroup请求参数结构体
      class ModifyCloudNativeAPIGatewayConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>消费者组 ID（以 cg- 开头）。</p>
        # @type ConsumerGroupId: String
        # @param Name: <p>消费者组名称，最长 60 字符。</p>
        # @type Name: String
        # @param Status: <p>启用状态。</p><p>枚举值：</p><ul><li>Enable：启用</li><li>Disable：禁用</li></ul>
        # @type Status: String
        # @param Description: <p>消费者组描述。最长 200 字符。</p>
        # @type Description: String

        attr_accessor :GatewayId, :ConsumerGroupId, :Name, :Status, :Description

        def initialize(gatewayid=nil, consumergroupid=nil, name=nil, status=nil, description=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @Name = name
          @Status = status
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @Name = params['Name']
          @Status = params['Status']
          @Description = params['Description']
        end
      end

      # ModifyCloudNativeAPIGatewayConsumerGroup返回参数结构体
      class ModifyCloudNativeAPIGatewayConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayConsumer请求参数结构体
      class ModifyCloudNativeAPIGatewayConsumerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ConsumerId: <p>消费者 ID。</p>
        # @type ConsumerId: String
        # @param Name: <p>消费者名称，最长 60 字符。</p>
        # @type Name: String
        # @param Priority: <p>消费者优先级</p><p>枚举值：</p><ul><li>High： 高优</li><li>Medium： 中优</li><li>Low： 低优</li></ul>
        # @type Priority: String
        # @param Description: <p>消费者描述。最长 200 字符。</p>
        # @type Description: String

        attr_accessor :GatewayId, :ConsumerId, :Name, :Priority, :Description

        def initialize(gatewayid=nil, consumerid=nil, name=nil, priority=nil, description=nil)
          @GatewayId = gatewayid
          @ConsumerId = consumerid
          @Name = name
          @Priority = priority
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerId = params['ConsumerId']
          @Name = params['Name']
          @Priority = params['Priority']
          @Description = params['Description']
        end
      end

      # ModifyCloudNativeAPIGatewayConsumer返回参数结构体
      class ModifyCloudNativeAPIGatewayConsumerResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayLLMModelAPI请求参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelAPIRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelAPIId: <p>模型 API ID，全局唯一标识。</p>
        # @type ModelAPIId: String
        # @param Name: <p>模型 API 名称，最长 60 字符。</p>
        # @type Name: String
        # @param BasePath: <p>统一前缀路径（可选）。例如 /v1/openai。</p>
        # @type BasePath: String
        # @param Description: <p>模型 API 描述。最长 200 字符。</p>
        # @type Description: String
        # @param ListModelServiceId: <p>关联的模型服务 ID 列表，长度 1-10。修改模型服务路由时，须同时传入非空的 ListModelServiceId 和 ModelServiceRoute，两个字段也可同时省略。</p>
        # @type ListModelServiceId: Array
        # @param ModelServiceRoute: <p>多模型服务路由策略。AUTO 智能压缩通过 AutoRouteConfig.CompressionEnabled 控制；修改路由为整体替换，不传此开关视为关闭智能压缩。修改模型服务路由时，须同时传入 ModelServiceRoute 和非空的 ListModelServiceId，两个字段也可同时省略。</p>
        # @type ModelServiceRoute: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>Header 路由匹配规则。当前仅支持 Operator=exact。</p>
        # @type MatchHeaders: Array
        # @param ModelNameRoute: <p>按请求体顶层 model 字段匹配模型 API 的全量最终态配置。要保留现值必须提交完整对象；省略或 null 表示清空。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelNameRoute`
        # @param EnableCrossServiceFallback: <p>是否启用跨服务 Fallback。</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务 Fallback 配置。EnableCrossServiceFallback=true 时必填。</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWCrossServiceFallbackConfig`
        # @param TagFilter: <p>标签过滤策略。需要网关版本 ≥ 3.9.4。</p>
        # @type TagFilter: :class:`Tencentcloud::Cngw.v20230418.models.AIGWTagFilter`
        # @param LogConfig: <p>日志输出配置。需要网关版本 ≥ 3.9.4。</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param MaxDocumentsConfig: <p>AI 网关Rerank场景最大文档数限制配置</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: 敏感信息路由配置。PolicyIds 可选择已启用且生效范围覆盖本模型 API 的内容安全策略，最多 10 个，不得重复。
        # @type SensitiveWordRoute: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSensitiveWordRoute`
        # @param PriorityScheduleConfig: <p>请求优先级配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWPriorityScheduleConfig`
        # @param StandardModelName: <p>单模型 API 的顶层标准模型名称。不传保留原值，传空字符串清空，传非空字符串设置新值；仅单模型场景可设置。已配置顶层标准模型名时，需先清空该字段再切换多模型路由。仅对应 TIONE 模型服务时可配置。非空值最长 256 字节，支持中文、英文、数字、下划线和短横线，须以中文、英文或数字开头。同一网关内不同模型 API 不得使用相同的标准模型名称；同一模型 API 内同一模型服务在多处配置时须保持一致。</p>
        # @type StandardModelName: String

        attr_accessor :GatewayId, :ModelAPIId, :Name, :BasePath, :Description, :ListModelServiceId, :ModelServiceRoute, :MatchHeaders, :ModelNameRoute, :EnableCrossServiceFallback, :CrossServiceFallbackConfig, :TagFilter, :LogConfig, :MaxDocumentsConfig, :SensitiveWordRoute, :PriorityScheduleConfig, :StandardModelName

        def initialize(gatewayid=nil, modelapiid=nil, name=nil, basepath=nil, description=nil, listmodelserviceid=nil, modelserviceroute=nil, matchheaders=nil, modelnameroute=nil, enablecrossservicefallback=nil, crossservicefallbackconfig=nil, tagfilter=nil, logconfig=nil, maxdocumentsconfig=nil, sensitivewordroute=nil, priorityscheduleconfig=nil, standardmodelname=nil)
          @GatewayId = gatewayid
          @ModelAPIId = modelapiid
          @Name = name
          @BasePath = basepath
          @Description = description
          @ListModelServiceId = listmodelserviceid
          @ModelServiceRoute = modelserviceroute
          @MatchHeaders = matchheaders
          @ModelNameRoute = modelnameroute
          @EnableCrossServiceFallback = enablecrossservicefallback
          @CrossServiceFallbackConfig = crossservicefallbackconfig
          @TagFilter = tagfilter
          @LogConfig = logconfig
          @MaxDocumentsConfig = maxdocumentsconfig
          @SensitiveWordRoute = sensitivewordroute
          @PriorityScheduleConfig = priorityscheduleconfig
          @StandardModelName = standardmodelname
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelAPIId = params['ModelAPIId']
          @Name = params['Name']
          @BasePath = params['BasePath']
          @Description = params['Description']
          @ListModelServiceId = params['ListModelServiceId']
          unless params['ModelServiceRoute'].nil?
            @ModelServiceRoute = CloudNativeAPIGatewayLLMModelServiceRoute.new
            @ModelServiceRoute.deserialize(params['ModelServiceRoute'])
          end
          unless params['MatchHeaders'].nil?
            @MatchHeaders = []
            params['MatchHeaders'].each do |i|
              aigwkvmatch_tmp = AIGWKVMatch.new
              aigwkvmatch_tmp.deserialize(i)
              @MatchHeaders << aigwkvmatch_tmp
            end
          end
          unless params['ModelNameRoute'].nil?
            @ModelNameRoute = AIGWModelNameRoute.new
            @ModelNameRoute.deserialize(params['ModelNameRoute'])
          end
          @EnableCrossServiceFallback = params['EnableCrossServiceFallback']
          unless params['CrossServiceFallbackConfig'].nil?
            @CrossServiceFallbackConfig = AIGWCrossServiceFallbackConfig.new
            @CrossServiceFallbackConfig.deserialize(params['CrossServiceFallbackConfig'])
          end
          unless params['TagFilter'].nil?
            @TagFilter = AIGWTagFilter.new
            @TagFilter.deserialize(params['TagFilter'])
          end
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['MaxDocumentsConfig'].nil?
            @MaxDocumentsConfig = AIGWRerankMaxDocumentsConfig.new
            @MaxDocumentsConfig.deserialize(params['MaxDocumentsConfig'])
          end
          unless params['SensitiveWordRoute'].nil?
            @SensitiveWordRoute = AIGWSensitiveWordRoute.new
            @SensitiveWordRoute.deserialize(params['SensitiveWordRoute'])
          end
          unless params['PriorityScheduleConfig'].nil?
            @PriorityScheduleConfig = AIGWPriorityScheduleConfig.new
            @PriorityScheduleConfig.deserialize(params['PriorityScheduleConfig'])
          end
          @StandardModelName = params['StandardModelName']
        end
      end

      # ModifyCloudNativeAPIGatewayLLMModelAPI返回参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelAPIResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功。</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayLLMModelPrice请求参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelPriceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例Id</p>
        # @type GatewayId: String
        # @param Id: <p>模型单价配置Id</p>
        # @type Id: Integer
        # @param ModelPriceId: <p>模型单价配置UUID</p>
        # @type ModelPriceId: String
        # @param InputPrice: <p>模型输入单价</p>
        # @type InputPrice: String
        # @param OutputPrice: <p>模型输出单价</p>
        # @type OutputPrice: String
        # @param PriceType: <p>单价类型支持 Fixed、Tiered、TimeBased，多模态计价仅支持 Fixed。</p>
        # @type PriceType: String
        # @param PriceUnit: <p>计价单位支持 Per1KTokens、Per1MTokens、PerSecond、PerMinute、Per1KCharacters、Per10KCharacters、PerImage、PerRequest、PerCredit（按积分），新格式的所有计费项共用目录 PriceUnits 中的一个单位。</p>
        # @type PriceUnit: String
        # @param Currency: <p>货币单位，当前只支持CNY</p><p>枚举值：</p><ul><li>CNY： 人民币</li></ul>
        # @type Currency: String
        # @param CachedInputPrice: <p>模型命中缓存输入单价</p>
        # @type CachedInputPrice: String
        # @param Tiers: <p>模型阶梯价配置</p>
        # @type Tiers: Array
        # @param Provider: <p>模型供应商type</p>
        # @type Provider: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param CustomProviderName: <p>自定义模型供应商名称</p>
        # @type CustomProviderName: String
        # @param CustomProviderId: <p>自定义供应商 ID。只有 provider- 前缀才绑定；不传或空串表示不绑定。其他取值忽略，不落库、不下发。</p>
        # @type CustomProviderId: String
        # @param ExtParams: <p>额外信息列表</p>
        # @type ExtParams: Array
        # @param TimePeriods: <p>分时段计费单价配置</p>
        # @type TimePeriods: Array
        # @param DefaultPrice: <p>分时段计费为命中任一时段时的默认单价</p>
        # @type DefaultPrice: :class:`Tencentcloud::Cngw.v20230418.models.AIGWModelPriceDefaultPrice`
        # @param SceneType: <p>已有多模态单价的模型场景，传入时须与原值一致。</p>
        # @type SceneType: String
        # @param CatalogId: <p>已有多模态单价绑定的目录 ID，传入时须与原值一致。</p>
        # @type CatalogId: String
        # @param CatalogVersion: <p>已有多模态单价绑定的目录版本，传入时须与原值一致。</p>
        # @type CatalogVersion: Integer
        # @param PriceItems: <p>传入时用 1 至 256 个目录计费项完整替换原列表，序列化后最多 65535 字节。</p>
        # @type PriceItems: Array

        attr_accessor :GatewayId, :Id, :ModelPriceId, :InputPrice, :OutputPrice, :PriceType, :PriceUnit, :Currency, :CachedInputPrice, :Tiers, :Provider, :ModelName, :CustomProviderName, :CustomProviderId, :ExtParams, :TimePeriods, :DefaultPrice, :SceneType, :CatalogId, :CatalogVersion, :PriceItems
        extend Gem::Deprecate
        deprecate :Id, :none, 2026, 12
        deprecate :Id=, :none, 2026, 12

        def initialize(gatewayid=nil, id=nil, modelpriceid=nil, inputprice=nil, outputprice=nil, pricetype=nil, priceunit=nil, currency=nil, cachedinputprice=nil, tiers=nil, provider=nil, modelname=nil, customprovidername=nil, customproviderid=nil, extparams=nil, timeperiods=nil, defaultprice=nil, scenetype=nil, catalogid=nil, catalogversion=nil, priceitems=nil)
          @GatewayId = gatewayid
          @Id = id
          @ModelPriceId = modelpriceid
          @InputPrice = inputprice
          @OutputPrice = outputprice
          @PriceType = pricetype
          @PriceUnit = priceunit
          @Currency = currency
          @CachedInputPrice = cachedinputprice
          @Tiers = tiers
          @Provider = provider
          @ModelName = modelname
          @CustomProviderName = customprovidername
          @CustomProviderId = customproviderid
          @ExtParams = extparams
          @TimePeriods = timeperiods
          @DefaultPrice = defaultprice
          @SceneType = scenetype
          @CatalogId = catalogid
          @CatalogVersion = catalogversion
          @PriceItems = priceitems
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @ModelPriceId = params['ModelPriceId']
          @InputPrice = params['InputPrice']
          @OutputPrice = params['OutputPrice']
          @PriceType = params['PriceType']
          @PriceUnit = params['PriceUnit']
          @Currency = params['Currency']
          @CachedInputPrice = params['CachedInputPrice']
          unless params['Tiers'].nil?
            @Tiers = []
            params['Tiers'].each do |i|
              aigwllmmodelpricetier_tmp = AIGWLLMModelPriceTier.new
              aigwllmmodelpricetier_tmp.deserialize(i)
              @Tiers << aigwllmmodelpricetier_tmp
            end
          end
          @Provider = params['Provider']
          @ModelName = params['ModelName']
          @CustomProviderName = params['CustomProviderName']
          @CustomProviderId = params['CustomProviderId']
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          unless params['TimePeriods'].nil?
            @TimePeriods = []
            params['TimePeriods'].each do |i|
              aigwmodelpricetimeperioditem_tmp = AIGWModelPriceTimePeriodItem.new
              aigwmodelpricetimeperioditem_tmp.deserialize(i)
              @TimePeriods << aigwmodelpricetimeperioditem_tmp
            end
          end
          unless params['DefaultPrice'].nil?
            @DefaultPrice = AIGWModelPriceDefaultPrice.new
            @DefaultPrice.deserialize(params['DefaultPrice'])
          end
          @SceneType = params['SceneType']
          @CatalogId = params['CatalogId']
          @CatalogVersion = params['CatalogVersion']
          unless params['PriceItems'].nil?
            @PriceItems = []
            params['PriceItems'].each do |i|
              aigwllmmodelpricebillingitem_tmp = AIGWLLMModelPriceBillingItem.new
              aigwllmmodelpricebillingitem_tmp.deserialize(i)
              @PriceItems << aigwllmmodelpricebillingitem_tmp
            end
          end
        end
      end

      # ModifyCloudNativeAPIGatewayLLMModelPrice返回参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelPriceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayLLMModelService请求参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关 id。</p>
        # @type GatewayId: String
        # @param ModelServiceId: <p>模型服务 ID，全局唯一标识。</p>
        # @type ModelServiceId: String
        # @param Name: <p>修改服务名称，长度2-50字符，支持中英文、数字、下划线。</p>
        # @type Name: String
        # @param DefaultModel: <p>修改默认模型，模型选择方式为 Specify 时必填。</p>
        # @type DefaultModel: String
        # @param ModelSelector: <p>修改模型选择方式，选项：Specify（指定模型）、PassThrough（透传请求模型）。</p>
        # @type ModelSelector: String
        # @param EnableModelFallback: <p>修改开启模型降级，模型选择方式为 Specify 时必填。</p>
        # @type EnableModelFallback: Boolean
        # @param ModelFallbackRule: <p>修改可以配置备用模型规则，EnableSpecifyModelFallback 为 true 时必填。</p>
        # @type ModelFallbackRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>修改开启模型参数校验，是否校验客户端传递的 model 参数, 模型选择方式为 PassThrough 时必填</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>修改模型检验信息，EnableModelParamCheck 为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Cngw.v20230418.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
        # @param Description: <p>修改描述。</p>
        # @type Description: String
        # @param UpstreamURL: <p>修改模型服务地址</p>
        # @type UpstreamURL: String
        # @param ConnectTimeout: <p>连接超时时间取值范围：[1, 3600000]单位：毫秒默认值：10000</p>
        # @type ConnectTimeout: Integer
        # @param WriteTimeout: <p>写入超时时间取值范围：[1, 3600000]单位：毫秒默认值：60000</p>
        # @type WriteTimeout: Integer
        # @param ReadTimeout: <p>读取超时时间取值范围：[1, 3600000]单位：毫秒默认值：60000</p>
        # @type ReadTimeout: Integer
        # @param Retries: <p>重试次数取值范围：[0, 5]单位：次默认值：0</p>
        # @type Retries: Integer
        # @param UpstreamUrlMode: <p>路径拼接模式枚举值：FixedPath： 固定路径AutoConcat： 自动拼接</p>
        # @type UpstreamUrlMode: String
        # @param SNI: <p>SNI</p>
        # @type SNI: String
        # @param QuotaLimit: <p>模型服务级别的配额上限（RPM/TPM）。需要网关版本 ≥ 3.9.4。</p>
        # @type QuotaLimit: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMQuotaLimit`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param ModelRewriteRules: <p>参数改写规则</p>
        # @type ModelRewriteRules: Array
        # @param ExternalInstanceId: <p>外部服务来源ID</p>
        # @type ExternalInstanceId: String
        # @param ExtParams: <p>其他参数</p>
        # @type ExtParams: Array
        # @param KeyRotationEnabled: <p>密钥轮转开关</p>
        # @type KeyRotationEnabled: Boolean
        # @param KeyRotationPeriodDays: <p>密钥轮转周期单位：天数</p>
        # @type KeyRotationPeriodDays: Integer
        # @param SourceId: <p>来源服务 ID。</p>
        # @type SourceId: String
        # @param Namespace: <p>命名空间。</p>
        # @type Namespace: String
        # @param ServiceName: <p>服务名称。</p>
        # @type ServiceName: String
        # @param Protocol: <p>协议类型，如 OpenAI、Custom。</p>
        # @type Protocol: String
        # @param CustomProviderName: <p>自定义供应商名称</p>
        # @type CustomProviderName: String
        # @param CustomProviderId: <p>模型自定义供应商 ID</p>
        # @type CustomProviderId: String
        # @param LoadBalanceConfig: <p>负载均衡配置</p>
        # @type LoadBalanceConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLoadBalanceConfig`
        # @param SmartBalance: <p>智能负载均衡配置</p>
        # @type SmartBalance: :class:`Tencentcloud::Cngw.v20230418.models.AIGWSmartBalanceConfig`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLengthLimitConfig`

        attr_accessor :GatewayId, :ModelServiceId, :Name, :DefaultModel, :ModelSelector, :EnableModelFallback, :ModelFallbackRule, :EnableModelParamCheck, :ModelParamCheckRule, :Description, :UpstreamURL, :ConnectTimeout, :WriteTimeout, :ReadTimeout, :Retries, :UpstreamUrlMode, :SNI, :QuotaLimit, :Tags, :ModelRewriteRules, :ExternalInstanceId, :ExtParams, :KeyRotationEnabled, :KeyRotationPeriodDays, :SourceId, :Namespace, :ServiceName, :Protocol, :CustomProviderName, :CustomProviderId, :LoadBalanceConfig, :SmartBalance, :LengthLimitConfig

        def initialize(gatewayid=nil, modelserviceid=nil, name=nil, defaultmodel=nil, modelselector=nil, enablemodelfallback=nil, modelfallbackrule=nil, enablemodelparamcheck=nil, modelparamcheckrule=nil, description=nil, upstreamurl=nil, connecttimeout=nil, writetimeout=nil, readtimeout=nil, retries=nil, upstreamurlmode=nil, sni=nil, quotalimit=nil, tags=nil, modelrewriterules=nil, externalinstanceid=nil, extparams=nil, keyrotationenabled=nil, keyrotationperioddays=nil, sourceid=nil, namespace=nil, servicename=nil, protocol=nil, customprovidername=nil, customproviderid=nil, loadbalanceconfig=nil, smartbalance=nil, lengthlimitconfig=nil)
          @GatewayId = gatewayid
          @ModelServiceId = modelserviceid
          @Name = name
          @DefaultModel = defaultmodel
          @ModelSelector = modelselector
          @EnableModelFallback = enablemodelfallback
          @ModelFallbackRule = modelfallbackrule
          @EnableModelParamCheck = enablemodelparamcheck
          @ModelParamCheckRule = modelparamcheckrule
          @Description = description
          @UpstreamURL = upstreamurl
          @ConnectTimeout = connecttimeout
          @WriteTimeout = writetimeout
          @ReadTimeout = readtimeout
          @Retries = retries
          @UpstreamUrlMode = upstreamurlmode
          @SNI = sni
          @QuotaLimit = quotalimit
          @Tags = tags
          @ModelRewriteRules = modelrewriterules
          @ExternalInstanceId = externalinstanceid
          @ExtParams = extparams
          @KeyRotationEnabled = keyrotationenabled
          @KeyRotationPeriodDays = keyrotationperioddays
          @SourceId = sourceid
          @Namespace = namespace
          @ServiceName = servicename
          @Protocol = protocol
          @CustomProviderName = customprovidername
          @CustomProviderId = customproviderid
          @LoadBalanceConfig = loadbalanceconfig
          @SmartBalance = smartbalance
          @LengthLimitConfig = lengthlimitconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ModelServiceId = params['ModelServiceId']
          @Name = params['Name']
          @DefaultModel = params['DefaultModel']
          @ModelSelector = params['ModelSelector']
          @EnableModelFallback = params['EnableModelFallback']
          unless params['ModelFallbackRule'].nil?
            @ModelFallbackRule = CloudNativeAPIGatewayLLMModelFallbackRule.new
            @ModelFallbackRule.deserialize(params['ModelFallbackRule'])
          end
          @EnableModelParamCheck = params['EnableModelParamCheck']
          unless params['ModelParamCheckRule'].nil?
            @ModelParamCheckRule = CloudNativeAPIGatewayLLMModelParamCheckInfo.new
            @ModelParamCheckRule.deserialize(params['ModelParamCheckRule'])
          end
          @Description = params['Description']
          @UpstreamURL = params['UpstreamURL']
          @ConnectTimeout = params['ConnectTimeout']
          @WriteTimeout = params['WriteTimeout']
          @ReadTimeout = params['ReadTimeout']
          @Retries = params['Retries']
          @UpstreamUrlMode = params['UpstreamUrlMode']
          @SNI = params['SNI']
          unless params['QuotaLimit'].nil?
            @QuotaLimit = AIGWLLMQuotaLimit.new
            @QuotaLimit.deserialize(params['QuotaLimit'])
          end
          @Tags = params['Tags']
          unless params['ModelRewriteRules'].nil?
            @ModelRewriteRules = []
            params['ModelRewriteRules'].each do |i|
              aigwmodelrewriterule_tmp = AIGWModelRewriteRule.new
              aigwmodelrewriterule_tmp.deserialize(i)
              @ModelRewriteRules << aigwmodelrewriterule_tmp
            end
          end
          @ExternalInstanceId = params['ExternalInstanceId']
          unless params['ExtParams'].nil?
            @ExtParams = []
            params['ExtParams'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @ExtParams << keyvalue_tmp
            end
          end
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @KeyRotationPeriodDays = params['KeyRotationPeriodDays']
          @SourceId = params['SourceId']
          @Namespace = params['Namespace']
          @ServiceName = params['ServiceName']
          @Protocol = params['Protocol']
          @CustomProviderName = params['CustomProviderName']
          @CustomProviderId = params['CustomProviderId']
          unless params['LoadBalanceConfig'].nil?
            @LoadBalanceConfig = AIGWLoadBalanceConfig.new
            @LoadBalanceConfig.deserialize(params['LoadBalanceConfig'])
          end
          unless params['SmartBalance'].nil?
            @SmartBalance = AIGWSmartBalanceConfig.new
            @SmartBalance.deserialize(params['SmartBalance'])
          end
          unless params['LengthLimitConfig'].nil?
            @LengthLimitConfig = AIGWLengthLimitConfig.new
            @LengthLimitConfig.deserialize(params['LengthLimitConfig'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayLLMModelService返回参数结构体
      class ModifyCloudNativeAPIGatewayLLMModelServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>是否成功</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayLLMParamRewritesV2请求参数结构体
      class ModifyCloudNativeAPIGatewayLLMParamRewritesV2Request < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关Id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源Id</p>
        # @type ResourceId: String
        # @param Config: <p>参数改写配置</p>
        # @type Config: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLLMParamRewriteConfigV2`

        attr_accessor :GatewayId, :ResourceType, :ResourceId, :Config

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil, config=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @Config = config
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          unless params['Config'].nil?
            @Config = AIGWLLMParamRewriteConfigV2.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayLLMParamRewritesV2返回参数结构体
      class ModifyCloudNativeAPIGatewayLLMParamRewritesV2Response < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPRoute请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param RouteId: <p>Route ID</p>
        # @type RouteId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param HeaderMatch: <p>Header 匹配规则</p>
        # @type HeaderMatch: Array
        # @param Methods: <p>http method</p>
        # @type Methods: Array
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param PathMatchType: <p>匹配规则</p><p>枚举值：</p><ul><li>Exact： 精确</li><li>Prefix： 前缀</li><li>Regex： 正则</li></ul>
        # @type PathMatchType: String
        # @param Priority: <p>路由优先级</p>
        # @type Priority: Integer

        attr_accessor :GatewayId, :RouteId, :ServerId, :Description, :HeaderMatch, :Methods, :Path, :PathMatchType, :Priority

        def initialize(gatewayid=nil, routeid=nil, serverid=nil, description=nil, headermatch=nil, methods=nil, path=nil, pathmatchtype=nil, priority=nil)
          @GatewayId = gatewayid
          @RouteId = routeid
          @ServerId = serverid
          @Description = description
          @HeaderMatch = headermatch
          @Methods = methods
          @Path = path
          @PathMatchType = pathmatchtype
          @Priority = priority
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @RouteId = params['RouteId']
          @ServerId = params['ServerId']
          @Description = params['Description']
          unless params['HeaderMatch'].nil?
            @HeaderMatch = []
            params['HeaderMatch'].each do |i|
              aigwheaderrule_tmp = AIGWHeaderRule.new
              aigwheaderrule_tmp.deserialize(i)
              @HeaderMatch << aigwheaderrule_tmp
            end
          end
          @Methods = params['Methods']
          @Path = params['Path']
          @PathMatchType = params['PathMatchType']
          @Priority = params['Priority']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPRoute返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPRouteResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPRouteStatus请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPRouteStatusRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param RouteId: <p>路由ID</p>
        # @type RouteId: String
        # @param ServerId: <p>MCP Server ID</p>
        # @type ServerId: String
        # @param Status: <p>启用/禁用状态</p><p>枚举值：</p><ul><li>Enabled： 启用</li><li>Disabled： 禁用</li></ul>
        # @type Status: String

        attr_accessor :GatewayId, :RouteId, :ServerId, :Status

        def initialize(gatewayid=nil, routeid=nil, serverid=nil, status=nil)
          @GatewayId = gatewayid
          @RouteId = routeid
          @ServerId = serverid
          @Status = status
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @RouteId = params['RouteId']
          @ServerId = params['ServerId']
          @Status = params['Status']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPRouteStatus返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPRouteStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPServerACL请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerACLRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String
        # @param ACLType: <p>ACL类型</p><p>枚举值：</p><ul><li>None： 不开启</li><li>Allow： 白名单</li><li>Deny： 黑名单</li></ul><p>默认值：None</p>
        # @type ACLType: String
        # @param ACLConsumerIds: <p>需要关联的消费者ID列表</p>
        # @type ACLConsumerIds: Array
        # @param ACLConsumerGroupIds: <p>需要关联的消费者组ID列表</p>
        # @type ACLConsumerGroupIds: Array

        attr_accessor :GatewayId, :ServerId, :ACLType, :ACLConsumerIds, :ACLConsumerGroupIds

        def initialize(gatewayid=nil, serverid=nil, acltype=nil, aclconsumerids=nil, aclconsumergroupids=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ACLType = acltype
          @ACLConsumerIds = aclconsumerids
          @ACLConsumerGroupIds = aclconsumergroupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ACLType = params['ACLType']
          @ACLConsumerIds = params['ACLConsumerIds']
          @ACLConsumerGroupIds = params['ACLConsumerGroupIds']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPServerACL返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerACLResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPServerAuth请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerAuthRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String
        # @param AuthType: <p>认证类型</p><p>枚举值：</p><ul><li>None： 无认证</li><li>ApiKey： API Key认证</li></ul>
        # @type AuthType: String
        # @param JWTAuthConfig: <p>JWT认证配置</p>
        # @type JWTAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWJWTAuthPluginConfig`
        # @param OAuthAuthConfig: <p>OAuth认证配置</p>
        # @type OAuthAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOAuthAuthPluginConfig`
        # @param OIDCAuthConfig: <p>OIDC认证配置</p>
        # @type OIDCAuthConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWOIDCAuthPluginConfig`

        attr_accessor :GatewayId, :ServerId, :AuthType, :JWTAuthConfig, :OAuthAuthConfig, :OIDCAuthConfig

        def initialize(gatewayid=nil, serverid=nil, authtype=nil, jwtauthconfig=nil, oauthauthconfig=nil, oidcauthconfig=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @AuthType = authtype
          @JWTAuthConfig = jwtauthconfig
          @OAuthAuthConfig = oauthauthconfig
          @OIDCAuthConfig = oidcauthconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @AuthType = params['AuthType']
          unless params['JWTAuthConfig'].nil?
            @JWTAuthConfig = AIGWJWTAuthPluginConfig.new
            @JWTAuthConfig.deserialize(params['JWTAuthConfig'])
          end
          unless params['OAuthAuthConfig'].nil?
            @OAuthAuthConfig = AIGWOAuthAuthPluginConfig.new
            @OAuthAuthConfig.deserialize(params['OAuthAuthConfig'])
          end
          unless params['OIDCAuthConfig'].nil?
            @OIDCAuthConfig = AIGWOIDCAuthPluginConfig.new
            @OIDCAuthConfig.deserialize(params['OIDCAuthConfig'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayMCPServerAuth返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerAuthResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPServer请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param DisplayName: <p>展示名字</p>
        # @type DisplayName: String
        # @param ServerId: <p>服务 id</p>
        # @type ServerId: String
        # @param UpstreamType: <p>后端类型</p><p>枚举值：</p><ul><li>MCPRegistry： mcp 注册中心</li><li>Registry： 普通注册中心</li><li>HostIP： 域名或ip</li><li>VirtualMCPServer： 虚拟MCPServer</li><li>DNS： 私有域名</li><li>Kubernetes： Kubernetes服务</li><li>Database： 数据库</li></ul>
        # @type UpstreamType: String
        # @param Timeout: <p>超时时间，单位ms，最大60000</p>
        # @type Timeout: Integer
        # @param RetryCount: <p>重试次数，最大3次</p>
        # @type RetryCount: Integer
        # @param UpstreamInfo: <p>注册中心来源信息</p>
        # @type UpstreamInfo: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPUpstreamInfo`
        # @param SessionConfig: <p>会话配置</p>
        # @type SessionConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPSessionConfig`
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param EnableHealthCheck: <p>是否启用健康检查</p>
        # @type EnableHealthCheck: Boolean
        # @param HealthCheck: <p>健康检查配置</p>
        # @type HealthCheck: :class:`Tencentcloud::Cngw.v20230418.models.AIGWHealthCheckSetting`
        # @param PreserveHost: <p>是否开启保留原Host功能</p>
        # @type PreserveHost: Boolean
        # @param LogConfig: <p>日志配置</p>
        # @type LogConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWLogConfig`
        # @param ParamRewriteConfig: <p>服务级参数改写配置</p>
        # @type ParamRewriteConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWMCPServerParamRewriteConfig`
        # @param ResponseContentType: <p>Rest2MCP类型服务，响应格式</p><p>枚举值：</p><ul><li>application/json： json格式</li><li>text/event-stream： 流式传输</li></ul>
        # @type ResponseContentType: String
        # @param MappingConfig: <p>数据库映射配置</p>
        # @type MappingConfig: :class:`Tencentcloud::Cngw.v20230418.models.AIGWDBMappingConfig`

        attr_accessor :GatewayId, :DisplayName, :ServerId, :UpstreamType, :Timeout, :RetryCount, :UpstreamInfo, :SessionConfig, :Description, :EnableHealthCheck, :HealthCheck, :PreserveHost, :LogConfig, :ParamRewriteConfig, :ResponseContentType, :MappingConfig

        def initialize(gatewayid=nil, displayname=nil, serverid=nil, upstreamtype=nil, timeout=nil, retrycount=nil, upstreaminfo=nil, sessionconfig=nil, description=nil, enablehealthcheck=nil, healthcheck=nil, preservehost=nil, logconfig=nil, paramrewriteconfig=nil, responsecontenttype=nil, mappingconfig=nil)
          @GatewayId = gatewayid
          @DisplayName = displayname
          @ServerId = serverid
          @UpstreamType = upstreamtype
          @Timeout = timeout
          @RetryCount = retrycount
          @UpstreamInfo = upstreaminfo
          @SessionConfig = sessionconfig
          @Description = description
          @EnableHealthCheck = enablehealthcheck
          @HealthCheck = healthcheck
          @PreserveHost = preservehost
          @LogConfig = logconfig
          @ParamRewriteConfig = paramrewriteconfig
          @ResponseContentType = responsecontenttype
          @MappingConfig = mappingconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @DisplayName = params['DisplayName']
          @ServerId = params['ServerId']
          @UpstreamType = params['UpstreamType']
          @Timeout = params['Timeout']
          @RetryCount = params['RetryCount']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = AIGWMCPUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          unless params['SessionConfig'].nil?
            @SessionConfig = AIGWMCPSessionConfig.new
            @SessionConfig.deserialize(params['SessionConfig'])
          end
          @Description = params['Description']
          @EnableHealthCheck = params['EnableHealthCheck']
          unless params['HealthCheck'].nil?
            @HealthCheck = AIGWHealthCheckSetting.new
            @HealthCheck.deserialize(params['HealthCheck'])
          end
          @PreserveHost = params['PreserveHost']
          unless params['LogConfig'].nil?
            @LogConfig = AIGWLogConfig.new
            @LogConfig.deserialize(params['LogConfig'])
          end
          unless params['ParamRewriteConfig'].nil?
            @ParamRewriteConfig = AIGWMCPServerParamRewriteConfig.new
            @ParamRewriteConfig.deserialize(params['ParamRewriteConfig'])
          end
          @ResponseContentType = params['ResponseContentType']
          unless params['MappingConfig'].nil?
            @MappingConfig = AIGWDBMappingConfig.new
            @MappingConfig.deserialize(params['MappingConfig'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayMCPServer返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPServerStatus请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerStatusRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>mcp server id</p>
        # @type ServerId: String
        # @param Status: <p>mcp server状态</p><p>枚举值：</p><ul><li>Online： 上线</li><li>Offline： 下线</li></ul>
        # @type Status: String

        attr_accessor :GatewayId, :ServerId, :Status

        def initialize(gatewayid=nil, serverid=nil, status=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Status = status
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Status = params['Status']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPServerStatus返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPServerStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPToolACL请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolACLRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCP服务ID</p>
        # @type ServerId: String
        # @param ToolId: <p>MCP工具ID</p>
        # @type ToolId: String
        # @param ACLType: <p>鉴权类型</p><p>枚举值：</p><ul><li>None： 继承server鉴权类型</li><li>Allow： 白名单</li><li>Deny： 黑名单</li></ul>
        # @type ACLType: String
        # @param ACLConsumerIds: <p>需要关联的消费者ID列表</p>
        # @type ACLConsumerIds: Array
        # @param ACLConsumerGroupIds: <p>需要关联的消费者组ID列表</p>
        # @type ACLConsumerGroupIds: Array

        attr_accessor :GatewayId, :ServerId, :ToolId, :ACLType, :ACLConsumerIds, :ACLConsumerGroupIds

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, acltype=nil, aclconsumerids=nil, aclconsumergroupids=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @ACLType = acltype
          @ACLConsumerIds = aclconsumerids
          @ACLConsumerGroupIds = aclconsumergroupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @ACLType = params['ACLType']
          @ACLConsumerIds = params['ACLConsumerIds']
          @ACLConsumerGroupIds = params['ACLConsumerGroupIds']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPToolACL返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolACLResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPToolGroup请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组ID</p>
        # @type GroupId: String
        # @param ConflictStrategy: <p>MCP Tool分组的命名冲突处理策略</p>
        # @type ConflictStrategy: String
        # @param Description: <p>MCP Tool分组的描述</p>
        # @type Description: String
        # @param DisplayName: <p>MCP Tool分组的展示名称</p>
        # @type DisplayName: String
        # @param ToolCountLimit: <p>MCP Tool分组内的工具数量上限</p>
        # @type ToolCountLimit: Integer

        attr_accessor :GatewayId, :GroupId, :ConflictStrategy, :Description, :DisplayName, :ToolCountLimit

        def initialize(gatewayid=nil, groupid=nil, conflictstrategy=nil, description=nil, displayname=nil, toolcountlimit=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @ConflictStrategy = conflictstrategy
          @Description = description
          @DisplayName = displayname
          @ToolCountLimit = toolcountlimit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @ConflictStrategy = params['ConflictStrategy']
          @Description = params['Description']
          @DisplayName = params['DisplayName']
          @ToolCountLimit = params['ToolCountLimit']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPToolGroup返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>修改结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPTool请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param Name: <p>工具名字</p>
        # @type Name: String
        # @param Path: <p>路径</p>
        # @type Path: String
        # @param ContentType: <p>报文格式</p>
        # @type ContentType: String
        # @param Method: <p>请求方法</p><p>枚举值：</p><ul><li>GET： GET</li><li>PUT： PUT</li><li>POST： POST</li><li>DELETE： DELETE</li><li>PATCH： PATCH</li></ul>
        # @type Method: String
        # @param DisplayName: <p>展示</p>
        # @type DisplayName: String
        # @param InputParams: <p>输入参数</p>
        # @type InputParams: Array
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param ToolVersion: <p>tool版本</p>
        # @type ToolVersion: String

        attr_accessor :GatewayId, :ServerId, :ToolId, :Name, :Path, :ContentType, :Method, :DisplayName, :InputParams, :Description, :ToolVersion

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, name=nil, path=nil, contenttype=nil, method=nil, displayname=nil, inputparams=nil, description=nil, toolversion=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @Name = name
          @Path = path
          @ContentType = contenttype
          @Method = method
          @DisplayName = displayname
          @InputParams = inputparams
          @Description = description
          @ToolVersion = toolversion
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @Name = params['Name']
          @Path = params['Path']
          @ContentType = params['ContentType']
          @Method = params['Method']
          @DisplayName = params['DisplayName']
          unless params['InputParams'].nil?
            @InputParams = []
            params['InputParams'].each do |i|
              cnapigwmcptoolparam_tmp = CNAPIGwMCPToolParam.new
              cnapigwmcptoolparam_tmp.deserialize(i)
              @InputParams << cnapigwmcptoolparam_tmp
            end
          end
          @Description = params['Description']
          @ToolVersion = params['ToolVersion']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPTool返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayMCPToolStatus请求参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolStatusRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param ServerId: <p>mcp server id</p>
        # @type ServerId: String
        # @param Status: <p>mcp tool 状态</p><p>枚举值：</p><ul><li>Enable： 启用</li><li>Disable： 禁用</li></ul>
        # @type Status: String
        # @param ToolId: <p>mcp tool id</p>
        # @type ToolId: String

        attr_accessor :GatewayId, :ServerId, :Status, :ToolId

        def initialize(gatewayid=nil, serverid=nil, status=nil, toolid=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @Status = status
          @ToolId = toolid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @Status = params['Status']
          @ToolId = params['ToolId']
        end
      end

      # ModifyCloudNativeAPIGatewayMCPToolStatus返回参数结构体
      class ModifyCloudNativeAPIGatewayMCPToolStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # ModifyCloudNativeAPIGateway请求参数结构体
      class ModifyCloudNativeAPIGatewayRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param DeleteProtect: 是否开启实例删除保护,默认false
        # @type DeleteProtect: Boolean
        # @param Description: 云原生API网关描述信息, 最多支持120个字符。
        # @type Description: String
        # @param EnableCls: 是否开启 CLS 日志。暂时取值只能是 true，即只能从关闭状态变成开启状态。
        # @type EnableCls: Boolean
        # @param InternetPayMode: 公网计费模式。可选取值 BANDWIDTH | TRAFFIC ，表示按带宽和按流量计费。
        # @type InternetPayMode: String
        # @param Name: 云原生API网关名字, 最多支持60个字符。
        # @type Name: String

        attr_accessor :GatewayId, :DeleteProtect, :Description, :EnableCls, :InternetPayMode, :Name

        def initialize(gatewayid=nil, deleteprotect=nil, description=nil, enablecls=nil, internetpaymode=nil, name=nil)
          @GatewayId = gatewayid
          @DeleteProtect = deleteprotect
          @Description = description
          @EnableCls = enablecls
          @InternetPayMode = internetpaymode
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @DeleteProtect = params['DeleteProtect']
          @Description = params['Description']
          @EnableCls = params['EnableCls']
          @InternetPayMode = params['InternetPayMode']
          @Name = params['Name']
        end
      end

      # ModifyCloudNativeAPIGateway返回参数结构体
      class ModifyCloudNativeAPIGatewayResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewaySecretKey请求参数结构体
      class ModifyCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 实例 ID
        # @type GatewayId: String
        # @param Name: 密钥名字
        # @type Name: String
        # @param SecretKeyId: 密钥id
        # @type SecretKeyId: String
        # @param Description: 描述,200字以内
        # @type Description: String

        attr_accessor :GatewayId, :Name, :SecretKeyId, :Description

        def initialize(gatewayid=nil, name=nil, secretkeyid=nil, description=nil)
          @GatewayId = gatewayid
          @Name = name
          @SecretKeyId = secretkeyid
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @SecretKeyId = params['SecretKeyId']
          @Description = params['Description']
        end
      end

      # ModifyCloudNativeAPIGatewaySecretKey返回参数结构体
      class ModifyCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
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

      # RemoveAIGWAuthResourceFromConsumer请求参数结构体
      class RemoveAIGWAuthResourceFromConsumerRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>消费者ID</p>
        # @type ConsumerId: String
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceIds: <p>资源ID列表</p>
        # @type ResourceIds: Array
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPServer： MCP服务</li></ul>
        # @type ResourceType: String

        attr_accessor :ConsumerId, :GatewayId, :ResourceIds, :ResourceType

        def initialize(consumerid=nil, gatewayid=nil, resourceids=nil, resourcetype=nil)
          @ConsumerId = consumerid
          @GatewayId = gatewayid
          @ResourceIds = resourceids
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @GatewayId = params['GatewayId']
          @ResourceIds = params['ResourceIds']
          @ResourceType = params['ResourceType']
        end
      end

      # RemoveAIGWAuthResourceFromConsumer返回参数结构体
      class RemoveAIGWAuthResourceFromConsumerResponse < TencentCloud::Common::AbstractModel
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

      # RemoveAIGWConsumerAuthFromResource请求参数结构体
      class RemoveAIGWConsumerAuthFromResourceRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerIds: <p>消费者ID列表</p>
        # @type ConsumerIds: Array
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPServer： MCP服务</li></ul>
        # @type ResourceType: String

        attr_accessor :ConsumerIds, :GatewayId, :ResourceId, :ResourceType

        def initialize(consumerids=nil, gatewayid=nil, resourceid=nil, resourcetype=nil)
          @ConsumerIds = consumerids
          @GatewayId = gatewayid
          @ResourceId = resourceid
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @ConsumerIds = params['ConsumerIds']
          @GatewayId = params['GatewayId']
          @ResourceId = params['ResourceId']
          @ResourceType = params['ResourceType']
        end
      end

      # RemoveAIGWConsumerAuthFromResource返回参数结构体
      class RemoveAIGWConsumerAuthFromResourceResponse < TencentCloud::Common::AbstractModel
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

      # RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroup请求参数结构体
      class RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroupId: 分组id
        # @type ConsumerGroupId: String
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ResourceIds: 资源ID列表
        # @type ResourceIds: Array
        # @param ResourceType: 资源类型

        # - ModelAPI: 模型API
        # @type ResourceType: String

        attr_accessor :ConsumerGroupId, :GatewayId, :ResourceIds, :ResourceType

        def initialize(consumergroupid=nil, gatewayid=nil, resourceids=nil, resourcetype=nil)
          @ConsumerGroupId = consumergroupid
          @GatewayId = gatewayid
          @ResourceIds = resourceids
          @ResourceType = resourcetype
        end

        def deserialize(params)
          @ConsumerGroupId = params['ConsumerGroupId']
          @GatewayId = params['GatewayId']
          @ResourceIds = params['ResourceIds']
          @ResourceType = params['ResourceType']
        end
      end

      # RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroup返回参数结构体
      class RemoveCloudNativeAPIGatewayAuthResourceFromConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # RemoveCloudNativeAPIGatewayConsumerGroupAuth请求参数结构体
      class RemoveCloudNativeAPIGatewayConsumerGroupAuthRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>授权资源类型。</p><p>枚举值：</p><ul><li>ModelAPI：模型 API</li><li>MCPServer：MCP Server</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>对应资源的 ID。</p><ul><li>ResourceType=ModelAPI 时是模型 API ID</li><li>ResourceType=MCPServer 时是 MCP Server ID</li></ul>
        # @type ResourceId: String
        # @param ConsumerGroupIds: <p>消费者组 ID 列表（每个 ID 以 cg- 开头），长度 1-10。</p>
        # @type ConsumerGroupIds: Array

        attr_accessor :GatewayId, :ResourceType, :ResourceId, :ConsumerGroupIds

        def initialize(gatewayid=nil, resourcetype=nil, resourceid=nil, consumergroupids=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ConsumerGroupIds = consumergroupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ConsumerGroupIds = params['ConsumerGroupIds']
        end
      end

      # RemoveCloudNativeAPIGatewayConsumerGroupAuth返回参数结构体
      class RemoveCloudNativeAPIGatewayConsumerGroupAuthResponse < TencentCloud::Common::AbstractModel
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

      # RemoveCloudNativeAPIGatewayConsumerInGroup请求参数结构体
      class RemoveCloudNativeAPIGatewayConsumerInGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConsumerGroupId: <p>消费者组 ID（以 cg- 开头）。</p>
        # @type ConsumerGroupId: String
        # @param ConsumerIds: <p>消费者 ID 列表，长度 1-10。</p>
        # @type ConsumerIds: Array

        attr_accessor :GatewayId, :ConsumerGroupId, :ConsumerIds

        def initialize(gatewayid=nil, consumergroupid=nil, consumerids=nil)
          @GatewayId = gatewayid
          @ConsumerGroupId = consumergroupid
          @ConsumerIds = consumerids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ConsumerGroupId = params['ConsumerGroupId']
          @ConsumerIds = params['ConsumerIds']
        end
      end

      # RemoveCloudNativeAPIGatewayConsumerInGroup返回参数结构体
      class RemoveCloudNativeAPIGatewayConsumerInGroupResponse < TencentCloud::Common::AbstractModel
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

      # RemoveCloudNativeAPIGatewayToolsFromMCPToolGroup请求参数结构体
      class RemoveCloudNativeAPIGatewayToolsFromMCPToolGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param GroupId: <p>MCP Tool分组的ID</p>
        # @type GroupId: String
        # @param ToolIdList: <p>待移除的Tools的ID</p>
        # @type ToolIdList: Array

        attr_accessor :GatewayId, :GroupId, :ToolIdList

        def initialize(gatewayid=nil, groupid=nil, toolidlist=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @ToolIdList = toolidlist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @ToolIdList = params['ToolIdList']
        end
      end

      # RemoveCloudNativeAPIGatewayToolsFromMCPToolGroup返回参数结构体
      class RemoveCloudNativeAPIGatewayToolsFromMCPToolGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>Tool移除结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # RollbackCloudNativeAPIGatewayMCPToolVersion请求参数结构体
      class RollbackCloudNativeAPIGatewayMCPToolVersionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 id</p>
        # @type GatewayId: String
        # @param ServerId: <p>MCPserverId</p>
        # @type ServerId: String
        # @param ToolId: <p>工具 id</p>
        # @type ToolId: String
        # @param ToolVersion: <p>mcp tool版本</p>
        # @type ToolVersion: String

        attr_accessor :GatewayId, :ServerId, :ToolId, :ToolVersion

        def initialize(gatewayid=nil, serverid=nil, toolid=nil, toolversion=nil)
          @GatewayId = gatewayid
          @ServerId = serverid
          @ToolId = toolid
          @ToolVersion = toolversion
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServerId = params['ServerId']
          @ToolId = params['ToolId']
          @ToolVersion = params['ToolVersion']
        end
      end

      # RollbackCloudNativeAPIGatewayMCPToolVersion返回参数结构体
      class RollbackCloudNativeAPIGatewayMCPToolVersionResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>操作结果</p>
        # @type Result: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # UnbindCloudNativeAPIGatewaySecretKey请求参数结构体
      class UnbindCloudNativeAPIGatewaySecretKeyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ResourceType: 资源类型
        # @type ResourceType: String
        # @param ResourceIds: 资源ID，当前最多支持一个
        # @type ResourceIds: Array
        # @param SecretKeyId: 密钥id
        # @type SecretKeyId: String

        attr_accessor :GatewayId, :ResourceType, :ResourceIds, :SecretKeyId

        def initialize(gatewayid=nil, resourcetype=nil, resourceids=nil, secretkeyid=nil)
          @GatewayId = gatewayid
          @ResourceType = resourcetype
          @ResourceIds = resourceids
          @SecretKeyId = secretkeyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ResourceType = params['ResourceType']
          @ResourceIds = params['ResourceIds']
          @SecretKeyId = params['SecretKeyId']
        end
      end

      # UnbindCloudNativeAPIGatewaySecretKey返回参数结构体
      class UnbindCloudNativeAPIGatewaySecretKeyResponse < TencentCloud::Common::AbstractModel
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

      # UpdateCloudNativeAPIGatewayMCPTools请求参数结构体
      class UpdateCloudNativeAPIGatewayMCPToolsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例ID</p>
        # @type GatewayId: String
        # @param MCPServerId: <p>MCP Server ID</p>
        # @type MCPServerId: String
        # @param Tools: <p>待导入的MCP Tools列表</p>
        # @type Tools: Array

        attr_accessor :GatewayId, :MCPServerId, :Tools

        def initialize(gatewayid=nil, mcpserverid=nil, tools=nil)
          @GatewayId = gatewayid
          @MCPServerId = mcpserverid
          @Tools = tools
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @MCPServerId = params['MCPServerId']
          unless params['Tools'].nil?
            @Tools = []
            params['Tools'].each do |i|
              cnapigwmcptool_tmp = CNAPIGwMCPTool.new
              cnapigwmcptool_tmp.deserialize(i)
              @Tools << cnapigwmcptool_tmp
            end
          end
        end
      end

      # UpdateCloudNativeAPIGatewayMCPTools返回参数结构体
      class UpdateCloudNativeAPIGatewayMCPToolsResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>导入任务的ID</p>
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

    end
  end
end

