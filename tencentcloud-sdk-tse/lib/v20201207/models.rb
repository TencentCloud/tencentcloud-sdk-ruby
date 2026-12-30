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
  module Tse
    module V20201207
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
        # @type ModelScope: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelScope`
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

      # 跨服务降级配置
      class AIGWCrossServiceFallbackConfig < TencentCloud::Common::AbstractModel
        # @param TriggerConditions: <p>触发条件</p><p>枚举值：</p><ul><li>ServiceUnavailable： 服务不可用</li><li>ConnectionTimeout： 连接超时</li><li>RateLimited： 限流</li></ul>
        # @type TriggerConditions: Array
        # @param FallbackServiceChain: <p>fallback 服务链</p>
        # @type FallbackServiceChain: Array
        # @param QuotaFallbackTrigger: <p>额度降级触发配置</p>
        # @type QuotaFallbackTrigger: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMQuotaFallbackTrigger`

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
        # @type Target: :class:`Tencentcloud::Tse.v20201207.models.AIGWIntentRouteTarget`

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
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLatencyPriorityConfig`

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

      # 模型服务二级路由配置
      class AIGWLLMModelServiceSubRoute < TencentCloud::Common::AbstractModel
        # @param SelectedTypes: <p>生效的路由算法类型：权重路由，模型名称路由、参数路由等Weighted/ModelName/Query (预留多个，暂时只能填写一个)</p>
        # @type SelectedTypes: Array
        # @param WeightedConfig: <p>权重路由配置，最多10个</p>
        # @type WeightedConfig: Array
        # @param LatencyPriorityConfig: <p>延迟路由</p>
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLatencyPriorityConfig`
        # @param ModelServiceConfig: <p>指定模型路由（暂时只用在Token长度路由时的子路由选择）</p>
        # @type ModelServiceConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWRouteModelServiceConfig`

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

      # 延迟优先路由配置
      class AIGWLatencyPriorityConfig < TencentCloud::Common::AbstractModel
        # @param Rules: <p>路由规则列表</p>
        # @type Rules: Array
        # @param LatencyMetric: <p>延迟指标</p><p>枚举值：</p><ul><li>LLMLatency： LLM 延迟</li><li>NetworkLatency： 网络延迟</li></ul>
        # @type LatencyMetric: String
        # @param RouteMode: <p>路由策略</p><p>枚举值：</p><ul><li>FastMode： 快速模式</li><li>BalanceMode： 均衡模式</li></ul>
        # @type RouteMode: String
        # @param ProbeIntervalMs: <p>网络延迟探测间隔</p><p>单位：毫秒</p>
        # @type ProbeIntervalMs: Integer
        # @param ProbeTimeoutMs: <p>网络延迟探测超时时间</p><p>单位：毫秒</p>
        # @type ProbeTimeoutMs: Integer

        attr_accessor :Rules, :LatencyMetric, :RouteMode, :ProbeIntervalMs, :ProbeTimeoutMs

        def initialize(rules=nil, latencymetric=nil, routemode=nil, probeintervalms=nil, probetimeoutms=nil)
          @Rules = rules
          @LatencyMetric = latencymetric
          @RouteMode = routemode
          @ProbeIntervalMs = probeintervalms
          @ProbeTimeoutMs = probetimeoutms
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
          @ProbeIntervalMs = params['ProbeIntervalMs']
          @ProbeTimeoutMs = params['ProbeTimeoutMs']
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
        # @type TimeWindow: :class:`Tencentcloud::Tse.v20201207.models.AIGWTimeWindowConfig`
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
        # @type DefaultTarget: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMModelServiceSubRoute`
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
        # @type Target: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMModelServiceSubRoute`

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

      # 云原生网关限流插件参数限流的精确Qps阈值
      class AccurateQpsThreshold < TencentCloud::Common::AbstractModel
        # @param GlobalConfigId: 全局配置ID
        # @type GlobalConfigId: String
        # @param Unit: qps阈值控制维度,包含:second、minute、hour、day、month、year
        # @type Unit: String

        attr_accessor :GlobalConfigId, :Unit

        def initialize(globalconfigid=nil, unit=nil)
          @GlobalConfigId = globalconfigid
          @Unit = unit
        end

        def deserialize(params)
          @GlobalConfigId = params['GlobalConfigId']
          @Unit = params['Unit']
        end
      end

      # AddCloudNativeAPIGatewayConsumerGroupAuth请求参数结构体
      class AddCloudNativeAPIGatewayConsumerGroupAuthRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例id</p>
        # @type GatewayId: String
        # @param ResourceType: <p>授权资源类型。</p><p>枚举值：</p><ul><li>ModelAPI：模型 API</li><li>MCPServer：MCP Server</li></ul>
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

      # AgentSkill AI Agent 技能定义
      class AgentSkill < TencentCloud::Common::AbstractModel
        # @param Id: <p>agentID</p>
        # @type Id: String
        # @param Name: <p>skill名称</p>
        # @type Name: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param Examples: <p>样例</p>
        # @type Examples: Array
        # @param InputModes: <p>输入模式</p>
        # @type InputModes: Array
        # @param OutputModes: <p>输出模式</p>
        # @type OutputModes: Array
        # @param Version: <p>版本</p>
        # @type Version: String

        attr_accessor :Id, :Name, :Description, :Tags, :Examples, :InputModes, :OutputModes, :Version

        def initialize(id=nil, name=nil, description=nil, tags=nil, examples=nil, inputmodes=nil, outputmodes=nil, version=nil)
          @Id = id
          @Name = name
          @Description = description
          @Tags = tags
          @Examples = examples
          @InputModes = inputmodes
          @OutputModes = outputmodes
          @Version = version
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Description = params['Description']
          @Tags = params['Tags']
          @Examples = params['Examples']
          @InputModes = params['InputModes']
          @OutputModes = params['OutputModes']
          @Version = params['Version']
        end
      end

      # Apollo 环境配置参数
      class ApolloEnvParam < TencentCloud::Common::AbstractModel
        # @param Name: 环境名称
        # @type Name: String
        # @param EngineResourceSpec: 环境内引擎的节点规格 ID
        # -1C2G
        # -2C4G
        # 兼容原spec-xxxxxx形式的规格ID
        # @type EngineResourceSpec: String
        # @param EngineNodeNum: 环境内引擎的节点数量
        # @type EngineNodeNum: Integer
        # @param StorageCapacity: 配置存储空间大小，以GB为单位
        # @type StorageCapacity: Integer
        # @param VpcId: VPC ID。在 VPC 的子网内分配一个 IP 作为 ConfigServer 的访问地址
        # @type VpcId: String
        # @param SubnetId: 子网 ID。在 VPC 的子网内分配一个 IP 作为 ConfigServer 的访问地址
        # @type SubnetId: String
        # @param EnvDesc: 环境描述
        # @type EnvDesc: String

        attr_accessor :Name, :EngineResourceSpec, :EngineNodeNum, :StorageCapacity, :VpcId, :SubnetId, :EnvDesc

        def initialize(name=nil, engineresourcespec=nil, enginenodenum=nil, storagecapacity=nil, vpcid=nil, subnetid=nil, envdesc=nil)
          @Name = name
          @EngineResourceSpec = engineresourcespec
          @EngineNodeNum = enginenodenum
          @StorageCapacity = storagecapacity
          @VpcId = vpcid
          @SubnetId = subnetid
          @EnvDesc = envdesc
        end

        def deserialize(params)
          @Name = params['Name']
          @EngineResourceSpec = params['EngineResourceSpec']
          @EngineNodeNum = params['EngineNodeNum']
          @StorageCapacity = params['StorageCapacity']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @EnvDesc = params['EnvDesc']
        end
      end

      # 路由规则来源服务的请求规则配置详情
      class Argument < TencentCloud::Common::AbstractModel
        # @param Type: 类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Key: key值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 匹配条件参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: :class:`Tencentcloud::Tse.v20201207.models.ArgumentValue`

        attr_accessor :Type, :Key, :Value

        def initialize(type=nil, key=nil, value=nil)
          @Type = type
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Key = params['Key']
          unless params['Value'].nil?
            @Value = ArgumentValue.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # 被调服务配置表达式
      class ArgumentValue < TencentCloud::Common::AbstractModel
        # @param Type: 表达式类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Value: 匹配值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param ValueType: 值类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ValueType: String

        attr_accessor :Type, :Value, :ValueType

        def initialize(type=nil, value=nil, valuetype=nil)
          @Type = type
          @Value = value
          @ValueType = valuetype
        end

        def deserialize(params)
          @Type = params['Type']
          @Value = params['Value']
          @ValueType = params['ValueType']
        end
      end

      # 指标伸缩行为
      class AutoScalerBehavior < TencentCloud::Common::AbstractModel
        # @param ScaleUp: 扩容行为配置
        # @type ScaleUp: :class:`Tencentcloud::Tse.v20201207.models.AutoScalerRules`
        # @param ScaleDown: 缩容行为配置
        # @type ScaleDown: :class:`Tencentcloud::Tse.v20201207.models.AutoScalerRules`

        attr_accessor :ScaleUp, :ScaleDown

        def initialize(scaleup=nil, scaledown=nil)
          @ScaleUp = scaleup
          @ScaleDown = scaledown
        end

        def deserialize(params)
          unless params['ScaleUp'].nil?
            @ScaleUp = AutoScalerRules.new
            @ScaleUp.deserialize(params['ScaleUp'])
          end
          unless params['ScaleDown'].nil?
            @ScaleDown = AutoScalerRules.new
            @ScaleDown.deserialize(params['ScaleDown'])
          end
        end
      end

      # 扩容策略
      class AutoScalerPolicy < TencentCloud::Common::AbstractModel
        # @param Type: 类型，Pods
        # @type Type: String
        # @param Value: 数量
        # @type Value: Integer
        # @param PeriodSeconds: 扩容周期
        # @type PeriodSeconds: Integer

        attr_accessor :Type, :Value, :PeriodSeconds

        def initialize(type=nil, value=nil, periodseconds=nil)
          @Type = type
          @Value = value
          @PeriodSeconds = periodseconds
        end

        def deserialize(params)
          @Type = params['Type']
          @Value = params['Value']
          @PeriodSeconds = params['PeriodSeconds']
        end
      end

      # 指标伸缩的规则
      class AutoScalerRules < TencentCloud::Common::AbstractModel
        # @param StabilizationWindowSeconds: 稳定窗口时间，扩容时默认0，缩容时默认300
        # @type StabilizationWindowSeconds: Integer
        # @param SelectPolicy: 选择策略依据
        # @type SelectPolicy: String
        # @param Policies: 扩缩容策略
        # @type Policies: Array

        attr_accessor :StabilizationWindowSeconds, :SelectPolicy, :Policies

        def initialize(stabilizationwindowseconds=nil, selectpolicy=nil, policies=nil)
          @StabilizationWindowSeconds = stabilizationwindowseconds
          @SelectPolicy = selectpolicy
          @Policies = policies
        end

        def deserialize(params)
          @StabilizationWindowSeconds = params['StabilizationWindowSeconds']
          @SelectPolicy = params['SelectPolicy']
          unless params['Policies'].nil?
            @Policies = []
            params['Policies'].each do |i|
              autoscalerpolicy_tmp = AutoScalerPolicy.new
              autoscalerpolicy_tmp.deserialize(i)
              @Policies << autoscalerpolicy_tmp
            end
          end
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
        # @type Validity: :class:`Tencentcloud::Tse.v20201207.models.APIKeyValidity`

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

      # 灰度命中规则
      class BetaLabel < TencentCloud::Common::AbstractModel
        # @param Key: <p>键</p>
        # @type Key: String
        # @param Value: <p>值</p>
        # @type Value: :class:`Tencentcloud::Tse.v20201207.models.BetaLabelMatchString`

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          unless params['Value'].nil?
            @Value = BetaLabelMatchString.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # 命中匹配方式与值
      class BetaLabelMatchString < TencentCloud::Common::AbstractModel
        # @param Type: <p>类型</p><p>枚举值：</p><ul><li>EXAT： 精确匹配</li></ul>
        # @type Type: String
        # @param Value: <p>值</p>
        # @type Value: String
        # @param ValueType: <p>值类型</p><p>枚举值：</p><ul><li>TEXT： 文本</li></ul>
        # @type ValueType: String

        attr_accessor :Type, :Value, :ValueType

        def initialize(type=nil, value=nil, valuetype=nil)
          @Type = type
          @Value = value
          @ValueType = valuetype
        end

        def deserialize(params)
          @Type = params['Type']
          @Value = params['Value']
          @ValueType = params['ValueType']
        end
      end

      # BindAutoScalerResourceStrategyToGroups请求参数结构体
      class BindAutoScalerResourceStrategyToGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param GroupIds: 网关分组ID列表
        # @type GroupIds: Array

        attr_accessor :GatewayId, :StrategyId, :GroupIds

        def initialize(gatewayid=nil, strategyid=nil, groupids=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
          @GroupIds = groupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
          @GroupIds = params['GroupIds']
        end
      end

      # BindAutoScalerResourceStrategyToGroups返回参数结构体
      class BindAutoScalerResourceStrategyToGroupsResponse < TencentCloud::Common::AbstractModel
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

      # 服务治理引擎绑定的kubernetes信息
      class BoundK8SInfo < TencentCloud::Common::AbstractModel
        # @param BoundClusterId: 绑定的kubernetes集群ID
        # @type BoundClusterId: String
        # @param BoundClusterType: 绑定的kubernetes的集群类型，分tke和eks两种
        # @type BoundClusterType: String
        # @param SyncMode: 服务同步模式，all为全量同步，demand为按需同步
        # @type SyncMode: String
        # @param BindRegion: 绑定的kubernetes集群所在地域
        # @type BindRegion: String

        attr_accessor :BoundClusterId, :BoundClusterType, :SyncMode, :BindRegion

        def initialize(boundclusterid=nil, boundclustertype=nil, syncmode=nil, bindregion=nil)
          @BoundClusterId = boundclusterid
          @BoundClusterType = boundclustertype
          @SyncMode = syncmode
          @BindRegion = bindregion
        end

        def deserialize(params)
          @BoundClusterId = params['BoundClusterId']
          @BoundClusterType = params['BoundClusterType']
          @SyncMode = params['SyncMode']
          @BindRegion = params['BindRegion']
        end
      end

      # CLB多可用区信息
      class CLBMultiRegion < TencentCloud::Common::AbstractModel
        # @param CLBMultiZoneFlag: 是否启用多可用区
        # @type CLBMultiZoneFlag: Boolean
        # @param CLBMasterZone: 主可用区信息
        # @type CLBMasterZone: String
        # @param CLBSlaveZone: 备可用区信息
        # @type CLBSlaveZone: String

        attr_accessor :CLBMultiZoneFlag, :CLBMasterZone, :CLBSlaveZone

        def initialize(clbmultizoneflag=nil, clbmasterzone=nil, clbslavezone=nil)
          @CLBMultiZoneFlag = clbmultizoneflag
          @CLBMasterZone = clbmasterzone
          @CLBSlaveZone = clbslavezone
        end

        def deserialize(params)
          @CLBMultiZoneFlag = params['CLBMultiZoneFlag']
          @CLBMasterZone = params['CLBMasterZone']
          @CLBSlaveZone = params['CLBSlaveZone']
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
        # @type ModelScope: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelScope`
        # @param EffectiveAllowedModels: <p>生效的模型 + 供应商明细</p>
        # @type EffectiveAllowedModels: Array
        # @param ConsumerInheritModelScope: <p>从消费者组继承的模型范围</p>
        # @type ConsumerInheritModelScope: :class:`Tencentcloud::Tse.v20201207.models.AIGWConsumerModelScope`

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
        # @type ModelScope: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelScope`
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
        # @type Probe: :class:`Tencentcloud::Tse.v20201207.models.AIGWAISourceProbeInfo`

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
        # @type JWTCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWJWTCredentialConfig`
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
        # @param OAuthCredentialConfig: <p>OAuth凭证配置</p>
        # @type OAuthCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWOAuthCredentialConfig`
        # @param OIDCCredentialConfig: <p>OIDC凭证配置</p>
        # @type OIDCCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWOIDCCredentialConfig`
        # @param Provider: <p>secret key provider方</p><p>枚举值：</p><ul><li>Dify： Dify</li></ul>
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
        # @param SyncStatus: <p>同步状态</p>
        # @type SyncStatus: String
        # @param SourceType: <p>来源类型</p>
        # @type SourceType: String
        # @param SyncedVersion: <p>已同步版本</p>
        # @type SyncedVersion: String
        # @param AKSKCredentialConfig: <p>AK/SK凭证配置</p>
        # @type AKSKCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWAKSKCredentialConfig`
        # @param CAMCredentialConfig: <p>CAM凭证配置</p>
        # @type CAMCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCAMCredentialConfig`
        # @param BearerTokenCredentialConfig: <p>Bearer Token凭证配置</p>
        # @type BearerTokenCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWBearerTokenCredentialConfig`
        # @param BasicCredentialConfig: <p>Basic Auth凭证配置</p>
        # @type BasicCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWBasicCredentialConfig`
        # @param CustomHeaderCredentialConfig: <p>自定义Header凭证配置</p>
        # @type CustomHeaderCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCustomHeaderCredentialConfig`
        # @param QueryParamCredentialConfig: <p>自定义Query参数凭证配置</p>
        # @type QueryParamCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWQueryParamCredentialConfig`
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

      # 灰度规则 Priority - Rule
      class CanaryPriorityRule < TencentCloud::Common::AbstractModel
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param CanaryRule: 灰度规则配置
        # @type CanaryRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayCanaryRule`

        attr_accessor :Priority, :CanaryRule

        def initialize(priority=nil, canaryrule=nil)
          @Priority = priority
          @CanaryRule = canaryrule
        end

        def deserialize(params)
          @Priority = params['Priority']
          unless params['CanaryRule'].nil?
            @CanaryRule = CloudNativeAPIGatewayCanaryRule.new
            @CanaryRule.deserialize(params['CanaryRule'])
          end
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

      # CloseWafProtection请求参数结构体
      class CloseWafProtectionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Type:  防护资源的类型。
        # - Global  实例
        # - Service  服务
        # - Route  路由
        # - Object  对象
        # @type Type: String
        # @param List: 当资源类型 Type 是 Service 或 Route 的时候，传入的服务或路由的列表
        # @type List: Array

        attr_accessor :GatewayId, :Type, :List

        def initialize(gatewayid=nil, type=nil, list=nil)
          @GatewayId = gatewayid
          @Type = type
          @List = list
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Type = params['Type']
          @List = params['List']
        end
      end

      # CloseWafProtection返回参数结构体
      class CloseWafProtectionResponse < TencentCloud::Common::AbstractModel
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

      # 灰度规则列表
      class CloudAPIGatewayCanaryRuleList < TencentCloud::Common::AbstractModel
        # @param CanaryRuleList: 灰度规则
        # @type CanaryRuleList: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer

        attr_accessor :CanaryRuleList, :TotalCount

        def initialize(canaryrulelist=nil, totalcount=nil)
          @CanaryRuleList = canaryrulelist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['CanaryRuleList'].nil?
            @CanaryRuleList = []
            params['CanaryRuleList'].each do |i|
              cloudnativeapigatewaycanaryrule_tmp = CloudNativeAPIGatewayCanaryRule.new
              cloudnativeapigatewaycanaryrule_tmp.deserialize(i)
              @CanaryRuleList << cloudnativeapigatewaycanaryrule_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 含百分比流量配置的服务
      class CloudNativeAPIGatewayBalancedService < TencentCloud::Common::AbstractModel
        # @param ServiceID: 服务 ID，作为入参时，必填
        # @type ServiceID: String
        # @param ServiceName: 服务名称，作为入参时，无意义
        # @type ServiceName: String
        # @param UpstreamName: Upstream 名称，作为入参时，无意义
        # @type UpstreamName: String
        # @param Percent: 百分比，10 即 10%，范围0-100
        # @type Percent: Float

        attr_accessor :ServiceID, :ServiceName, :UpstreamName, :Percent

        def initialize(serviceid=nil, servicename=nil, upstreamname=nil, percent=nil)
          @ServiceID = serviceid
          @ServiceName = servicename
          @UpstreamName = upstreamname
          @Percent = percent
        end

        def deserialize(params)
          @ServiceID = params['ServiceID']
          @ServiceName = params['ServiceName']
          @UpstreamName = params['UpstreamName']
          @Percent = params['Percent']
        end
      end

      # 灰度规则
      class CloudNativeAPIGatewayCanaryRule < TencentCloud::Common::AbstractModel
        # @param Priority: 优先级，值范围为 0 到 100；值越大，优先级越高；不同规则间优先级不可重复
        # @type Priority: Integer
        # @param Enabled: 是否启用规则
        # @type Enabled: Boolean
        # @param ConditionList: 参数匹配条件
        # @type ConditionList: Array
        # @param BalancedServiceList: 服务的流量百分比配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BalancedServiceList: Array
        # @param ServiceId: 归属服务 ID
        # @type ServiceId: String
        # @param ServiceName: 归属服务名称
        # @type ServiceName: String
        # @param RuleType: 灰度规则类别
        # Standard｜Lane
        # @type RuleType: String
        # @param MatchType: 全链路灰度策略多个条件之间的匹配方式，与AND，或OR
        # @type MatchType: String
        # @param GroupId: 泳道组ID
        # @type GroupId: String
        # @param GroupName: 泳道组名称
        # @type GroupName: String
        # @param LaneId: 泳道ID
        # @type LaneId: String
        # @param LaneName: 泳道名称
        # @type LaneName: String
        # @param MatchMode: 泳道匹配规则：严格STRICT｜宽松PERMISSIVE
        # @type MatchMode: String
        # @param LaneTag: 泳道标签
        # @type LaneTag: String

        attr_accessor :Priority, :Enabled, :ConditionList, :BalancedServiceList, :ServiceId, :ServiceName, :RuleType, :MatchType, :GroupId, :GroupName, :LaneId, :LaneName, :MatchMode, :LaneTag

        def initialize(priority=nil, enabled=nil, conditionlist=nil, balancedservicelist=nil, serviceid=nil, servicename=nil, ruletype=nil, matchtype=nil, groupid=nil, groupname=nil, laneid=nil, lanename=nil, matchmode=nil, lanetag=nil)
          @Priority = priority
          @Enabled = enabled
          @ConditionList = conditionlist
          @BalancedServiceList = balancedservicelist
          @ServiceId = serviceid
          @ServiceName = servicename
          @RuleType = ruletype
          @MatchType = matchtype
          @GroupId = groupid
          @GroupName = groupname
          @LaneId = laneid
          @LaneName = lanename
          @MatchMode = matchmode
          @LaneTag = lanetag
        end

        def deserialize(params)
          @Priority = params['Priority']
          @Enabled = params['Enabled']
          unless params['ConditionList'].nil?
            @ConditionList = []
            params['ConditionList'].each do |i|
              cloudnativeapigatewaycanaryrulecondition_tmp = CloudNativeAPIGatewayCanaryRuleCondition.new
              cloudnativeapigatewaycanaryrulecondition_tmp.deserialize(i)
              @ConditionList << cloudnativeapigatewaycanaryrulecondition_tmp
            end
          end
          unless params['BalancedServiceList'].nil?
            @BalancedServiceList = []
            params['BalancedServiceList'].each do |i|
              cloudnativeapigatewaybalancedservice_tmp = CloudNativeAPIGatewayBalancedService.new
              cloudnativeapigatewaybalancedservice_tmp.deserialize(i)
              @BalancedServiceList << cloudnativeapigatewaybalancedservice_tmp
            end
          end
          @ServiceId = params['ServiceId']
          @ServiceName = params['ServiceName']
          @RuleType = params['RuleType']
          @MatchType = params['MatchType']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @LaneId = params['LaneId']
          @LaneName = params['LaneName']
          @MatchMode = params['MatchMode']
          @LaneTag = params['LaneTag']
        end
      end

      # 灰度规则中的条件配置
      class CloudNativeAPIGatewayCanaryRuleCondition < TencentCloud::Common::AbstractModel
        # @param Type: 条件类型，支持 path, method, query, header, cookie, body 和 system。
        # @type Type: String
        # @param Key: 参数名
        # @type Key: String
        # @param Operator: 操作符，支持 "le", "eq", "lt", "ne", "ge", "gt", "regex", "exists", "in", "not in",  "prefix" ,"exact", "regex" 等
        # @type Operator: String
        # @param Value: 目标参数值
        # @type Value: String
        # @param Delimiter: 分隔符，当 Operator 为 in 或者 not in 时生效。支持值为英文逗号，英文分号，空格，换行符。
        # @type Delimiter: String
        # @param GlobalConfigId: 网关全局配置 Id
        # @type GlobalConfigId: String
        # @param GlobalConfigName: 网关全局配置名称
        # @type GlobalConfigName: String

        attr_accessor :Type, :Key, :Operator, :Value, :Delimiter, :GlobalConfigId, :GlobalConfigName

        def initialize(type=nil, key=nil, operator=nil, value=nil, delimiter=nil, globalconfigid=nil, globalconfigname=nil)
          @Type = type
          @Key = key
          @Operator = operator
          @Value = value
          @Delimiter = delimiter
          @GlobalConfigId = globalconfigid
          @GlobalConfigName = globalconfigname
        end

        def deserialize(params)
          @Type = params['Type']
          @Key = params['Key']
          @Operator = params['Operator']
          @Value = params['Value']
          @Delimiter = params['Delimiter']
          @GlobalConfigId = params['GlobalConfigId']
          @GlobalConfigName = params['GlobalConfigName']
        end
      end

      # 云原生API网关配置信息。
      class CloudNativeAPIGatewayConfig < TencentCloud::Common::AbstractModel
        # @param ConsoleType: <p>控制台类型。</p>
        # @type ConsoleType: String
        # @param HttpUrl: <p>HTTP链接地址。</p>
        # @type HttpUrl: String
        # @param HttpsUrl: <p>HTTPS链接地址。</p>
        # @type HttpsUrl: String
        # @param NetType: <p>网络类型, Open|Internal。</p>
        # @type NetType: String
        # @param AdminUser: <p>管理员用户名。</p>
        # @type AdminUser: String
        # @param AdminPassword: <p>管理员密码。</p>
        # @type AdminPassword: String
        # @param Status: <p>网络状态, Open|Closed|Updating</p>
        # @type Status: String
        # @param AccessControl: <p>网络访问策略</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessControl: :class:`Tencentcloud::Tse.v20201207.models.NetworkAccessControl`
        # @param SubnetId: <p>内网子网 ID</p>
        # @type SubnetId: String
        # @param VpcId: <p>内网VPC ID</p>
        # @type VpcId: String
        # @param Description: <p>负载均衡的描述</p>
        # @type Description: String
        # @param SlaType: <p>负载均衡的规格类型</p>
        # @type SlaType: String
        # @param SlaName: <p>clb规格名称</p>
        # @type SlaName: String
        # @param Vip: <p>clb vip</p>
        # @type Vip: String
        # @param InternetMaxBandwidthOut: <p>带宽</p>
        # @type InternetMaxBandwidthOut: Integer
        # @param MultiZoneFlag: <p>是否多可用区</p>
        # @type MultiZoneFlag: Boolean
        # @param MasterZoneId: <p>主可用区</p>
        # @type MasterZoneId: String
        # @param SlaveZoneId: <p>备可用区</p>
        # @type SlaveZoneId: String
        # @param MasterZoneName: <p>主可用区名称</p>
        # @type MasterZoneName: String
        # @param SlaveZoneName: <p>备可用区名称</p>
        # @type SlaveZoneName: String
        # @param NetworkId: <p>网络 id</p>
        # @type NetworkId: String
        # @param IPV6FullChain: <p>是否为新 ipv6 CLB</p>
        # @type IPV6FullChain: Boolean
        # @param CustomizedConfigContent: <p>负载均衡个性化配置内容</p>
        # @type CustomizedConfigContent: String
        # @param ForceHTTPSRedirect: <p>是否开启了HTTPS强制跳转</p>
        # @type ForceHTTPSRedirect: Boolean
        # @param ForceHTTPSRedirectTaskStatus: <p>HTTPS强制跳转任务的状态</p><p>枚举值：</p><ul><li>Finished： 任务完成</li><li>Updating： 任务更新中</li><li>Failed： 任务失败</li></ul>
        # @type ForceHTTPSRedirectTaskStatus: String
        # @param ForceHTTPSRedirectConfigurable: <p>能否配置HTTPS强制跳转</p>
        # @type ForceHTTPSRedirectConfigurable: Boolean
        # @param CloudFirewallEndPointId: <p>云防火墙终端节点 ID，空表示未绑定。只在公网 IPv4 上回显 ACL，不查询 CLB。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CloudFirewallEndPointId: String
        # @param CloudFirewallEndPointServiceId: <p>云防火墙终端节点服务 ID，空表示未绑定。只在公网 IPv4 上回显 ACL，不查询 CLB。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CloudFirewallEndPointServiceId: String
        # @param LoadBalancerType: <p>内网 CLB 类型：L4 / L7（ResolveAclLoadBalancerType 权威口径）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LoadBalancerType: String
        # @param LoadBalancerTypeEditable: <p>是否可切换类型（云梯=false、状态非 Open=false）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LoadBalancerTypeEditable: Boolean

        attr_accessor :ConsoleType, :HttpUrl, :HttpsUrl, :NetType, :AdminUser, :AdminPassword, :Status, :AccessControl, :SubnetId, :VpcId, :Description, :SlaType, :SlaName, :Vip, :InternetMaxBandwidthOut, :MultiZoneFlag, :MasterZoneId, :SlaveZoneId, :MasterZoneName, :SlaveZoneName, :NetworkId, :IPV6FullChain, :CustomizedConfigContent, :ForceHTTPSRedirect, :ForceHTTPSRedirectTaskStatus, :ForceHTTPSRedirectConfigurable, :CloudFirewallEndPointId, :CloudFirewallEndPointServiceId, :LoadBalancerType, :LoadBalancerTypeEditable

        def initialize(consoletype=nil, httpurl=nil, httpsurl=nil, nettype=nil, adminuser=nil, adminpassword=nil, status=nil, accesscontrol=nil, subnetid=nil, vpcid=nil, description=nil, slatype=nil, slaname=nil, vip=nil, internetmaxbandwidthout=nil, multizoneflag=nil, masterzoneid=nil, slavezoneid=nil, masterzonename=nil, slavezonename=nil, networkid=nil, ipv6fullchain=nil, customizedconfigcontent=nil, forcehttpsredirect=nil, forcehttpsredirecttaskstatus=nil, forcehttpsredirectconfigurable=nil, cloudfirewallendpointid=nil, cloudfirewallendpointserviceid=nil, loadbalancertype=nil, loadbalancertypeeditable=nil)
          @ConsoleType = consoletype
          @HttpUrl = httpurl
          @HttpsUrl = httpsurl
          @NetType = nettype
          @AdminUser = adminuser
          @AdminPassword = adminpassword
          @Status = status
          @AccessControl = accesscontrol
          @SubnetId = subnetid
          @VpcId = vpcid
          @Description = description
          @SlaType = slatype
          @SlaName = slaname
          @Vip = vip
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @MultiZoneFlag = multizoneflag
          @MasterZoneId = masterzoneid
          @SlaveZoneId = slavezoneid
          @MasterZoneName = masterzonename
          @SlaveZoneName = slavezonename
          @NetworkId = networkid
          @IPV6FullChain = ipv6fullchain
          @CustomizedConfigContent = customizedconfigcontent
          @ForceHTTPSRedirect = forcehttpsredirect
          @ForceHTTPSRedirectTaskStatus = forcehttpsredirecttaskstatus
          @ForceHTTPSRedirectConfigurable = forcehttpsredirectconfigurable
          @CloudFirewallEndPointId = cloudfirewallendpointid
          @CloudFirewallEndPointServiceId = cloudfirewallendpointserviceid
          @LoadBalancerType = loadbalancertype
          @LoadBalancerTypeEditable = loadbalancertypeeditable
        end

        def deserialize(params)
          @ConsoleType = params['ConsoleType']
          @HttpUrl = params['HttpUrl']
          @HttpsUrl = params['HttpsUrl']
          @NetType = params['NetType']
          @AdminUser = params['AdminUser']
          @AdminPassword = params['AdminPassword']
          @Status = params['Status']
          unless params['AccessControl'].nil?
            @AccessControl = NetworkAccessControl.new
            @AccessControl.deserialize(params['AccessControl'])
          end
          @SubnetId = params['SubnetId']
          @VpcId = params['VpcId']
          @Description = params['Description']
          @SlaType = params['SlaType']
          @SlaName = params['SlaName']
          @Vip = params['Vip']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @MultiZoneFlag = params['MultiZoneFlag']
          @MasterZoneId = params['MasterZoneId']
          @SlaveZoneId = params['SlaveZoneId']
          @MasterZoneName = params['MasterZoneName']
          @SlaveZoneName = params['SlaveZoneName']
          @NetworkId = params['NetworkId']
          @IPV6FullChain = params['IPV6FullChain']
          @CustomizedConfigContent = params['CustomizedConfigContent']
          @ForceHTTPSRedirect = params['ForceHTTPSRedirect']
          @ForceHTTPSRedirectTaskStatus = params['ForceHTTPSRedirectTaskStatus']
          @ForceHTTPSRedirectConfigurable = params['ForceHTTPSRedirectConfigurable']
          @CloudFirewallEndPointId = params['CloudFirewallEndPointId']
          @CloudFirewallEndPointServiceId = params['CloudFirewallEndPointServiceId']
          @LoadBalancerType = params['LoadBalancerType']
          @LoadBalancerTypeEditable = params['LoadBalancerTypeEditable']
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
        # @type ModelServiceRoute: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>HTTP 请求头匹配规则，用于按请求头路由到不同模型服务。</p>
        # @type MatchHeaders: Array
        # @param EnableCrossServiceFallback: <p>是否开启跨服务fallback</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务fallback配置详情</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCrossServiceFallbackConfig`
        # @param DescribeCloudNativeAPIGatewayLLMModelAPI: <p>是否展示模型API</p>
        # @type DescribeCloudNativeAPIGatewayLLMModelAPI: Boolean
        # @param TagFilter: <p>标签</p>
        # @type TagFilter: :class:`Tencentcloud::Tse.v20201207.models.AIGWTagFilter`
        # @param LogConfig: <p>日志显示相关开关</p>
        # @type LogConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLogConfig`
        # @param LogDesensitizeConfig: <p>日志脱敏规则</p>
        # @type LogDesensitizeConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLogDesensitizeConfig`
        # @param ForwardDesensitizeConfig: <p>转发脱敏规则</p>
        # @type ForwardDesensitizeConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWForwardDesensitizeConfig`
        # @param MaxDocumentsConfig: <p>rerank documents 上限</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: <p>敏感词路由配置</p>
        # @type SensitiveWordRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWSensitiveWordRoute`
        # @param ConsumerGroupModelScopes: <p>消费者组模型范围</p>
        # @type ConsumerGroupModelScopes: Array
        # @param ConsumerInheritModelScope: <p>消费者继承的模型范围</p>
        # @type ConsumerInheritModelScope: :class:`Tencentcloud::Tse.v20201207.models.AIGWConsumerModelScope`
        # @param SecretKeyModelScopes: <p>消费者密钥模型范围</p>
        # @type SecretKeyModelScopes: Array
        # @param PlaygroundAvailable: <p>模型API是否支持Playground调试</p>
        # @type PlaygroundAvailable: Boolean
        # @param PriorityScheduleConfig: <p>请求优先级配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWPriorityScheduleConfig`
        # @param ConsumerDirectModelScopes: <p>消费者模型范围</p>
        # @type ConsumerDirectModelScopes: Array
        # @param ModelNameRoute: <p>模型 API 当前配置的入口模型名路由规则，根据请求体顶层 model 字段匹配 ModelNames 中的名称或别名；未配置时不启用该入口路由规则。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelNameRoute`
        # @param StandardModelName: <p>单模型 API 当前配置的顶层标准模型名称，仅适用于其关联的 TIONE 模型服务；为空表示未配置。多模型场景的标准模型名称在各路由或降级条目中返回。</p>
        # @type StandardModelName: String

        attr_accessor :Id, :CreateTime, :ModifyTime, :Name, :SceneType, :RequestProtocol, :RouteList, :BasePath, :StripPath, :Description, :ModelServiceId, :ModelServiceName, :ModelServiceRoute, :MatchHeaders, :EnableCrossServiceFallback, :CrossServiceFallbackConfig, :DescribeCloudNativeAPIGatewayLLMModelAPI, :TagFilter, :LogConfig, :LogDesensitizeConfig, :ForwardDesensitizeConfig, :MaxDocumentsConfig, :SensitiveWordRoute, :ConsumerGroupModelScopes, :ConsumerInheritModelScope, :SecretKeyModelScopes, :PlaygroundAvailable, :PriorityScheduleConfig, :ConsumerDirectModelScopes, :ModelNameRoute, :StandardModelName

        def initialize(id=nil, createtime=nil, modifytime=nil, name=nil, scenetype=nil, requestprotocol=nil, routelist=nil, basepath=nil, strippath=nil, description=nil, modelserviceid=nil, modelservicename=nil, modelserviceroute=nil, matchheaders=nil, enablecrossservicefallback=nil, crossservicefallbackconfig=nil, describecloudnativeapigatewayllmmodelapi=nil, tagfilter=nil, logconfig=nil, logdesensitizeconfig=nil, forwarddesensitizeconfig=nil, maxdocumentsconfig=nil, sensitivewordroute=nil, consumergroupmodelscopes=nil, consumerinheritmodelscope=nil, secretkeymodelscopes=nil, playgroundavailable=nil, priorityscheduleconfig=nil, consumerdirectmodelscopes=nil, modelnameroute=nil, standardmodelname=nil)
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
          @SecretKeyModelScopes = secretkeymodelscopes
          @PlaygroundAvailable = playgroundavailable
          @PriorityScheduleConfig = priorityscheduleconfig
          @ConsumerDirectModelScopes = consumerdirectmodelscopes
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
          unless params['SecretKeyModelScopes'].nil?
            @SecretKeyModelScopes = []
            params['SecretKeyModelScopes'].each do |i|
              aigwauthmodelscopeitem_tmp = AIGWAuthModelScopeItem.new
              aigwauthmodelscopeitem_tmp.deserialize(i)
              @SecretKeyModelScopes << aigwauthmodelscopeitem_tmp
            end
          end
          @PlaygroundAvailable = params['PlaygroundAvailable']
          unless params['PriorityScheduleConfig'].nil?
            @PriorityScheduleConfig = AIGWPriorityScheduleConfig.new
            @PriorityScheduleConfig.deserialize(params['PriorityScheduleConfig'])
          end
          unless params['ConsumerDirectModelScopes'].nil?
            @ConsumerDirectModelScopes = []
            params['ConsumerDirectModelScopes'].each do |i|
              aigwauthmodelscopeitem_tmp = AIGWAuthModelScopeItem.new
              aigwauthmodelscopeitem_tmp.deserialize(i)
              @ConsumerDirectModelScopes << aigwauthmodelscopeitem_tmp
            end
          end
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
        # @type ModelFallbackRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>开启模型参数校验，是否校验客户端传递的 model 参数,xa0模型选择方式为 PassThrough 时必填。</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>模型检验信息，EnableModelParamCheckxa0为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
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
        # @type QuotaLimit: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMQuotaLimit`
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
        # @type LoadBalanceConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLoadBalanceConfig`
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
        # @type HealthCheck: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMHealthCheckSetting`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLengthLimitConfig`
        # @param SmartBalance: <p>智能负载均衡配置。</p>
        # @type SmartBalance: :class:`Tencentcloud::Tse.v20201207.models.AIGWSmartBalanceConfig`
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
        # @type IntentRouteConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWIntentRoute`
        # @param LatencyPriorityConfig: <p>延迟路由</p>
        # @type LatencyPriorityConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLatencyPriorityConfig`
        # @param CacheAwareRouteConfig: <p>前缀缓存感知路由</p>
        # @type CacheAwareRouteConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCacheAwareRouteConfig`
        # @param TokenLengthRouteConfig: <p>token 长度路</p>
        # @type TokenLengthRouteConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWTokenLengthRoute`
        # @param RouteSessionAffinityConfig: <p>路由会话亲和配置</p>
        # @type RouteSessionAffinityConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWRouteSessionAffinityConfig`
        # @param AutoRouteConfig: <p>AUTO 智能路由配置。SelectedTypes 为 Auto 时必填。</p>
        # @type AutoRouteConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWAutoRouteConfig`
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

      # 云原生API网关节点信息。
      class CloudNativeAPIGatewayNode < TencentCloud::Common::AbstractModel
        # @param NodeId: 云原生网关节点 id
        # @type NodeId: String
        # @param NodeIp: 节点 ip
        # @type NodeIp: String
        # @param ZoneId: Zone id
        # @type ZoneId: String
        # @param Zone: Zone
        # @type Zone: String
        # @param GroupId: 分组ID
        # @type GroupId: String
        # @param GroupName: 分组名
        # @type GroupName: String
        # @param Status: 状态
        # @type Status: String
        # @param Weight: 节点权重
        # @type Weight: Integer
        # @param IsDefaultWeight: 是否默认权重
        # @type IsDefaultWeight: Boolean
        # @param NodeType: 节点类型
        # @type NodeType: String

        attr_accessor :NodeId, :NodeIp, :ZoneId, :Zone, :GroupId, :GroupName, :Status, :Weight, :IsDefaultWeight, :NodeType

        def initialize(nodeid=nil, nodeip=nil, zoneid=nil, zone=nil, groupid=nil, groupname=nil, status=nil, weight=nil, isdefaultweight=nil, nodetype=nil)
          @NodeId = nodeid
          @NodeIp = nodeip
          @ZoneId = zoneid
          @Zone = zone
          @GroupId = groupid
          @GroupName = groupname
          @Status = status
          @Weight = weight
          @IsDefaultWeight = isdefaultweight
          @NodeType = nodetype
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeIp = params['NodeIp']
          @ZoneId = params['ZoneId']
          @Zone = params['Zone']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @Status = params['Status']
          @Weight = params['Weight']
          @IsDefaultWeight = params['IsDefaultWeight']
          @NodeType = params['NodeType']
        end
      end

      # 云原生API网关节点配置。
      class CloudNativeAPIGatewayNodeConfig < TencentCloud::Common::AbstractModel
        # @param Specification: 节点配置, 1c2g|2c4g|4c8g|8c16g。
        # @type Specification: String
        # @param Number: 节点数量，2-9。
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

      # 云原生网关Tse 限流插件配置
      class CloudNativeAPIGatewayRateLimitDetail < TencentCloud::Common::AbstractModel
        # @param Enabled: 插件启用状态
        # @type Enabled: Boolean
        # @param QpsThresholds: qps阈值
        # @type QpsThresholds: Array
        # @param Path: 需要进行流量控制的请求路径
        # @type Path: String
        # @param Header: 需要进行流量控制的请求头Key
        # @type Header: String
        # @param LimitBy: 限流依据
        # ip service consumer credential path header
        # @type LimitBy: String
        # @param ExternalRedis: 外部redis配置
        # @type ExternalRedis: :class:`Tencentcloud::Tse.v20201207.models.ExternalRedis`
        # @param GlobalConfigId: 全局配置中的redis配置
        # @type GlobalConfigId: String
        # @param Policy: 计数器策略
        # local 单机
        # redis  默认redis
        # external_redis 外部redis
        # @type Policy: String
        # @param RateLimitResponse: 响应配置，响应策略为text
        # @type RateLimitResponse: :class:`Tencentcloud::Tse.v20201207.models.RateLimitResponse`
        # @param RateLimitResponseUrl: 请求转发地址
        # @type RateLimitResponseUrl: String
        # @param ResponseType: 响应策略
        # url请求转发
        # text 响应配置
        # default 直接返回
        # @type ResponseType: String
        # @param HideClientHeaders: 是否隐藏限流客户端响应头
        # @type HideClientHeaders: Boolean
        # @param LineUpTime: 排队时间
        # @type LineUpTime: Integer
        # @param IsDelay: 是否开启请求排队
        # @type IsDelay: Boolean
        # @param BasicLimitQpsThresholds: 基础限流
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BasicLimitQpsThresholds: Array
        # @param LimitRules: 参数限流的规则
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitRules: Array

        attr_accessor :Enabled, :QpsThresholds, :Path, :Header, :LimitBy, :ExternalRedis, :GlobalConfigId, :Policy, :RateLimitResponse, :RateLimitResponseUrl, :ResponseType, :HideClientHeaders, :LineUpTime, :IsDelay, :BasicLimitQpsThresholds, :LimitRules

        def initialize(enabled=nil, qpsthresholds=nil, path=nil, header=nil, limitby=nil, externalredis=nil, globalconfigid=nil, policy=nil, ratelimitresponse=nil, ratelimitresponseurl=nil, responsetype=nil, hideclientheaders=nil, lineuptime=nil, isdelay=nil, basiclimitqpsthresholds=nil, limitrules=nil)
          @Enabled = enabled
          @QpsThresholds = qpsthresholds
          @Path = path
          @Header = header
          @LimitBy = limitby
          @ExternalRedis = externalredis
          @GlobalConfigId = globalconfigid
          @Policy = policy
          @RateLimitResponse = ratelimitresponse
          @RateLimitResponseUrl = ratelimitresponseurl
          @ResponseType = responsetype
          @HideClientHeaders = hideclientheaders
          @LineUpTime = lineuptime
          @IsDelay = isdelay
          @BasicLimitQpsThresholds = basiclimitqpsthresholds
          @LimitRules = limitrules
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          unless params['QpsThresholds'].nil?
            @QpsThresholds = []
            params['QpsThresholds'].each do |i|
              qpsthreshold_tmp = QpsThreshold.new
              qpsthreshold_tmp.deserialize(i)
              @QpsThresholds << qpsthreshold_tmp
            end
          end
          @Path = params['Path']
          @Header = params['Header']
          @LimitBy = params['LimitBy']
          unless params['ExternalRedis'].nil?
            @ExternalRedis = ExternalRedis.new
            @ExternalRedis.deserialize(params['ExternalRedis'])
          end
          @GlobalConfigId = params['GlobalConfigId']
          @Policy = params['Policy']
          unless params['RateLimitResponse'].nil?
            @RateLimitResponse = RateLimitResponse.new
            @RateLimitResponse.deserialize(params['RateLimitResponse'])
          end
          @RateLimitResponseUrl = params['RateLimitResponseUrl']
          @ResponseType = params['ResponseType']
          @HideClientHeaders = params['HideClientHeaders']
          @LineUpTime = params['LineUpTime']
          @IsDelay = params['IsDelay']
          unless params['BasicLimitQpsThresholds'].nil?
            @BasicLimitQpsThresholds = []
            params['BasicLimitQpsThresholds'].each do |i|
              qpsthreshold_tmp = QpsThreshold.new
              qpsthreshold_tmp.deserialize(i)
              @BasicLimitQpsThresholds << qpsthreshold_tmp
            end
          end
          unless params['LimitRules'].nil?
            @LimitRules = []
            params['LimitRules'].each do |i|
              limitrule_tmp = LimitRule.new
              limitrule_tmp.deserialize(i)
              @LimitRules << limitrule_tmp
            end
          end
        end
      end

      # 网关实例策略
      class CloudNativeAPIGatewayStrategy < TencentCloud::Common::AbstractModel
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param StrategyName: 策略名称
        # @type StrategyName: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 更新时间
        # @type ModifyTime: String
        # @param Description: 策略描述
        # @type Description: String
        # @param Config: 弹性伸缩配置
        # @type Config: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyAutoScalerConfig`
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param CronConfig: 定时伸缩配置
        # @type CronConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyCronScalerConfig`
        # @param MaxReplicas: 最大节点数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxReplicas: Integer

        attr_accessor :StrategyId, :StrategyName, :CreateTime, :ModifyTime, :Description, :Config, :GatewayId, :CronConfig, :MaxReplicas
        extend Gem::Deprecate
        deprecate :MaxReplicas, :none, 2026, 12
        deprecate :MaxReplicas=, :none, 2026, 12

        def initialize(strategyid=nil, strategyname=nil, createtime=nil, modifytime=nil, description=nil, config=nil, gatewayid=nil, cronconfig=nil, maxreplicas=nil)
          @StrategyId = strategyid
          @StrategyName = strategyname
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Description = description
          @Config = config
          @GatewayId = gatewayid
          @CronConfig = cronconfig
          @MaxReplicas = maxreplicas
        end

        def deserialize(params)
          @StrategyId = params['StrategyId']
          @StrategyName = params['StrategyName']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Description = params['Description']
          unless params['Config'].nil?
            @Config = CloudNativeAPIGatewayStrategyAutoScalerConfig.new
            @Config.deserialize(params['Config'])
          end
          @GatewayId = params['GatewayId']
          unless params['CronConfig'].nil?
            @CronConfig = CloudNativeAPIGatewayStrategyCronScalerConfig.new
            @CronConfig.deserialize(params['CronConfig'])
          end
          @MaxReplicas = params['MaxReplicas']
        end
      end

      # 弹性伸缩策略
      class CloudNativeAPIGatewayStrategyAutoScalerConfig < TencentCloud::Common::AbstractModel
        # @param MaxReplicas: 最大副本数
        # @type MaxReplicas: Integer
        # @param Metrics: 指标列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metrics: Array
        # @param Enabled: 是否开启指标伸缩
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param StrategyId: 弹性策略ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyId: String
        # @param AutoScalerId: 指标配置ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoScalerId: String
        # @param Behavior: 指标伸缩行为配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Behavior: :class:`Tencentcloud::Tse.v20201207.models.AutoScalerBehavior`

        attr_accessor :MaxReplicas, :Metrics, :Enabled, :CreateTime, :ModifyTime, :StrategyId, :AutoScalerId, :Behavior
        extend Gem::Deprecate
        deprecate :Enabled, :none, 2026, 12
        deprecate :Enabled=, :none, 2026, 12
        deprecate :CreateTime, :none, 2026, 12
        deprecate :CreateTime=, :none, 2026, 12
        deprecate :ModifyTime, :none, 2026, 12
        deprecate :ModifyTime=, :none, 2026, 12
        deprecate :StrategyId, :none, 2026, 12
        deprecate :StrategyId=, :none, 2026, 12
        deprecate :AutoScalerId, :none, 2026, 12
        deprecate :AutoScalerId=, :none, 2026, 12

        def initialize(maxreplicas=nil, metrics=nil, enabled=nil, createtime=nil, modifytime=nil, strategyid=nil, autoscalerid=nil, behavior=nil)
          @MaxReplicas = maxreplicas
          @Metrics = metrics
          @Enabled = enabled
          @CreateTime = createtime
          @ModifyTime = modifytime
          @StrategyId = strategyid
          @AutoScalerId = autoscalerid
          @Behavior = behavior
        end

        def deserialize(params)
          @MaxReplicas = params['MaxReplicas']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              cloudnativeapigatewaystrategyautoscalerconfigmetric_tmp = CloudNativeAPIGatewayStrategyAutoScalerConfigMetric.new
              cloudnativeapigatewaystrategyautoscalerconfigmetric_tmp.deserialize(i)
              @Metrics << cloudnativeapigatewaystrategyautoscalerconfigmetric_tmp
            end
          end
          @Enabled = params['Enabled']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @StrategyId = params['StrategyId']
          @AutoScalerId = params['AutoScalerId']
          unless params['Behavior'].nil?
            @Behavior = AutoScalerBehavior.new
            @Behavior.deserialize(params['Behavior'])
          end
        end
      end

      # 弹性伸缩配置指标
      class CloudNativeAPIGatewayStrategyAutoScalerConfigMetric < TencentCloud::Common::AbstractModel
        # @param Type: 指标类型
        # - Resource
        # @type Type: String
        # @param ResourceName: 指标资源名称
        # - cpu
        # - memory
        # @type ResourceName: String
        # @param TargetType: 指标目标类型，目前只支持百分比Utilization
        # @type TargetType: String
        # @param TargetValue: 指标目标值
        # @type TargetValue: Integer

        attr_accessor :Type, :ResourceName, :TargetType, :TargetValue

        def initialize(type=nil, resourcename=nil, targettype=nil, targetvalue=nil)
          @Type = type
          @ResourceName = resourcename
          @TargetType = targettype
          @TargetValue = targetvalue
        end

        def deserialize(params)
          @Type = params['Type']
          @ResourceName = params['ResourceName']
          @TargetType = params['TargetType']
          @TargetValue = params['TargetValue']
        end
      end

      # 策略绑定的网关分组信息
      class CloudNativeAPIGatewayStrategyBindingGroupInfo < TencentCloud::Common::AbstractModel
        # @param GroupId: 网关分组ID
        # @type GroupId: String
        # @param NodeConfig: 节点配置
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`
        # @param BindTime: 绑定时间
        # @type BindTime: String
        # @param GroupName: 网关分组名称
        # @type GroupName: String
        # @param Status: 绑定状态
        # @type Status: String

        attr_accessor :GroupId, :NodeConfig, :BindTime, :GroupName, :Status

        def initialize(groupid=nil, nodeconfig=nil, bindtime=nil, groupname=nil, status=nil)
          @GroupId = groupid
          @NodeConfig = nodeconfig
          @BindTime = bindtime
          @GroupName = groupname
          @Status = status
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
          @BindTime = params['BindTime']
          @GroupName = params['GroupName']
          @Status = params['Status']
        end
      end

      # 定时伸缩策略配置
      class CloudNativeAPIGatewayStrategyCronScalerConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启定时伸缩
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param Params: 定时伸缩配置参数列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Params: Array
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param StrategyId: 弹性策略ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyId: String

        attr_accessor :Enabled, :Params, :CreateTime, :ModifyTime, :StrategyId
        extend Gem::Deprecate
        deprecate :Enabled, :none, 2026, 12
        deprecate :Enabled=, :none, 2026, 12
        deprecate :CreateTime, :none, 2026, 12
        deprecate :CreateTime=, :none, 2026, 12
        deprecate :ModifyTime, :none, 2026, 12
        deprecate :ModifyTime=, :none, 2026, 12
        deprecate :StrategyId, :none, 2026, 12
        deprecate :StrategyId=, :none, 2026, 12

        def initialize(enabled=nil, params=nil, createtime=nil, modifytime=nil, strategyid=nil)
          @Enabled = enabled
          @Params = params
          @CreateTime = createtime
          @ModifyTime = modifytime
          @StrategyId = strategyid
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          unless params['Params'].nil?
            @Params = []
            params['Params'].each do |i|
              cloudnativeapigatewaystrategycronscalerconfigparam_tmp = CloudNativeAPIGatewayStrategyCronScalerConfigParam.new
              cloudnativeapigatewaystrategycronscalerconfigparam_tmp.deserialize(i)
              @Params << cloudnativeapigatewaystrategycronscalerconfigparam_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @StrategyId = params['StrategyId']
        end
      end

      # 定时伸缩配置参数
      class CloudNativeAPIGatewayStrategyCronScalerConfigParam < TencentCloud::Common::AbstractModel
        # @param Period: 定时伸缩周期
        # @type Period: String
        # @param StartAt: 定时伸缩开始时间
        # @type StartAt: String
        # @param TargetReplicas: 定时伸缩目标节点数，不超过指标伸缩中定义的最大节点数
        # @type TargetReplicas: Integer
        # @param Crontab: 定时伸缩cron表达式，无需输入
        # @type Crontab: String

        attr_accessor :Period, :StartAt, :TargetReplicas, :Crontab

        def initialize(period=nil, startat=nil, targetreplicas=nil, crontab=nil)
          @Period = period
          @StartAt = startat
          @TargetReplicas = targetreplicas
          @Crontab = crontab
        end

        def deserialize(params)
          @Period = params['Period']
          @StartAt = params['StartAt']
          @TargetReplicas = params['TargetReplicas']
          @Crontab = params['Crontab']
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

      # 配置文件
      class ConfigFile < TencentCloud::Common::AbstractModel
        # @param Id: <p>配置文件id</p>
        # @type Id: Integer
        # @param Name: <p>配置文件名称</p>
        # @type Name: String
        # @param Namespace: <p>配置文件命名空间</p>
        # @type Namespace: String
        # @param Group: <p>配置文件组</p>
        # @type Group: String
        # @param Content: <p>配置文件内容</p>
        # @type Content: String
        # @param Format: <p>配置文件格式</p>
        # @type Format: String
        # @param Comment: <p>配置文件注释</p>
        # @type Comment: String
        # @param Status: <p>配置文件状态</p>
        # @type Status: String
        # @param Tags: <p>配置文件标签数组</p>
        # @type Tags: Array
        # @param CreateTime: <p>配置文件创建时间</p>
        # @type CreateTime: String
        # @param CreateBy: <p>配置文件创建者</p>
        # @type CreateBy: String
        # @param ModifyTime: <p>配置文件修改时间</p>
        # @type ModifyTime: String
        # @param ModifyBy: <p>配置文件修改者</p>
        # @type ModifyBy: String
        # @param ReleaseTime: <p>配置文件发布时间</p>
        # @type ReleaseTime: String
        # @param ReleaseBy: <p>配置文件发布者</p>
        # @type ReleaseBy: String
        # @param ConfigFileSupportedClient: <p>配置文件类型</p>
        # @type ConfigFileSupportedClient: Integer
        # @param ConfigFilePersistent: <p>配置文件持久化</p>
        # @type ConfigFilePersistent: :class:`Tencentcloud::Tse.v20201207.models.ConfigFilePersistent`
        # @param Encrypted: <p>是否开启加密算法</p>
        # @type Encrypted: Boolean
        # @param EncryptAlgo: <p>加密算法</p>
        # @type EncryptAlgo: String

        attr_accessor :Id, :Name, :Namespace, :Group, :Content, :Format, :Comment, :Status, :Tags, :CreateTime, :CreateBy, :ModifyTime, :ModifyBy, :ReleaseTime, :ReleaseBy, :ConfigFileSupportedClient, :ConfigFilePersistent, :Encrypted, :EncryptAlgo

        def initialize(id=nil, name=nil, namespace=nil, group=nil, content=nil, format=nil, comment=nil, status=nil, tags=nil, createtime=nil, createby=nil, modifytime=nil, modifyby=nil, releasetime=nil, releaseby=nil, configfilesupportedclient=nil, configfilepersistent=nil, encrypted=nil, encryptalgo=nil)
          @Id = id
          @Name = name
          @Namespace = namespace
          @Group = group
          @Content = content
          @Format = format
          @Comment = comment
          @Status = status
          @Tags = tags
          @CreateTime = createtime
          @CreateBy = createby
          @ModifyTime = modifytime
          @ModifyBy = modifyby
          @ReleaseTime = releasetime
          @ReleaseBy = releaseby
          @ConfigFileSupportedClient = configfilesupportedclient
          @ConfigFilePersistent = configfilepersistent
          @Encrypted = encrypted
          @EncryptAlgo = encryptalgo
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Content = params['Content']
          @Format = params['Format']
          @Comment = params['Comment']
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              configfiletag_tmp = ConfigFileTag.new
              configfiletag_tmp.deserialize(i)
              @Tags << configfiletag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @CreateBy = params['CreateBy']
          @ModifyTime = params['ModifyTime']
          @ModifyBy = params['ModifyBy']
          @ReleaseTime = params['ReleaseTime']
          @ReleaseBy = params['ReleaseBy']
          @ConfigFileSupportedClient = params['ConfigFileSupportedClient']
          unless params['ConfigFilePersistent'].nil?
            @ConfigFilePersistent = ConfigFilePersistent.new
            @ConfigFilePersistent.deserialize(params['ConfigFilePersistent'])
          end
          @Encrypted = params['Encrypted']
          @EncryptAlgo = params['EncryptAlgo']
        end
      end

      # 配置文件组
      class ConfigFileGroup < TencentCloud::Common::AbstractModel
        # @param Id: 配置文件组id
        # @type Id: Integer
        # @param Name: 配置文件组名称
        # @type Name: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Comment: 备注
        # @type Comment: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param CreateBy: 创建者
        # @type CreateBy: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param ModifyBy: 修改者
        # @type ModifyBy: String
        # @param FileCount: 文件数
        # @type FileCount: Integer
        # @param UserIds: 关联用户，link_users
        # @type UserIds: Array
        # @param GroupIds: 组id，link_groups
        # @type GroupIds: Array
        # @param RemoveUserIds: remove_link_users
        # @type RemoveUserIds: Array
        # @param RemoveGroupIds: remove_link_groups
        # @type RemoveGroupIds: Array
        # @param Editable: 是否可编辑
        # @type Editable: Boolean
        # @param Owner: 归属者
        # @type Owner: String
        # @param Department: 部门
        # @type Department: String
        # @param Business: 业务
        # @type Business: String
        # @param ConfigFileGroupTags: 配置文件组标签
        # @type ConfigFileGroupTags: Array

        attr_accessor :Id, :Name, :Namespace, :Comment, :CreateTime, :CreateBy, :ModifyTime, :ModifyBy, :FileCount, :UserIds, :GroupIds, :RemoveUserIds, :RemoveGroupIds, :Editable, :Owner, :Department, :Business, :ConfigFileGroupTags

        def initialize(id=nil, name=nil, namespace=nil, comment=nil, createtime=nil, createby=nil, modifytime=nil, modifyby=nil, filecount=nil, userids=nil, groupids=nil, removeuserids=nil, removegroupids=nil, editable=nil, owner=nil, department=nil, business=nil, configfilegrouptags=nil)
          @Id = id
          @Name = name
          @Namespace = namespace
          @Comment = comment
          @CreateTime = createtime
          @CreateBy = createby
          @ModifyTime = modifytime
          @ModifyBy = modifyby
          @FileCount = filecount
          @UserIds = userids
          @GroupIds = groupids
          @RemoveUserIds = removeuserids
          @RemoveGroupIds = removegroupids
          @Editable = editable
          @Owner = owner
          @Department = department
          @Business = business
          @ConfigFileGroupTags = configfilegrouptags
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @CreateBy = params['CreateBy']
          @ModifyTime = params['ModifyTime']
          @ModifyBy = params['ModifyBy']
          @FileCount = params['FileCount']
          @UserIds = params['UserIds']
          @GroupIds = params['GroupIds']
          @RemoveUserIds = params['RemoveUserIds']
          @RemoveGroupIds = params['RemoveGroupIds']
          @Editable = params['Editable']
          @Owner = params['Owner']
          @Department = params['Department']
          @Business = params['Business']
          unless params['ConfigFileGroupTags'].nil?
            @ConfigFileGroupTags = []
            params['ConfigFileGroupTags'].each do |i|
              configfilegrouptag_tmp = ConfigFileGroupTag.new
              configfilegrouptag_tmp.deserialize(i)
              @ConfigFileGroupTags << configfilegrouptag_tmp
            end
          end
        end
      end

      # 配置文件标签
      class ConfigFileGroupTag < TencentCloud::Common::AbstractModel
        # @param Key: key-value 键
        # @type Key: String
        # @param Value: key-value 值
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

      # 配置文件持久化
      class ConfigFilePersistent < TencentCloud::Common::AbstractModel
        # @param Encoding: 文件编码
        # @type Encoding: String
        # @param Path: 文件下发路径
        # @type Path: String
        # @param PostCmd: 文件后置命令
        # @type PostCmd: String

        attr_accessor :Encoding, :Path, :PostCmd

        def initialize(encoding=nil, path=nil, postcmd=nil)
          @Encoding = encoding
          @Path = path
          @PostCmd = postcmd
        end

        def deserialize(params)
          @Encoding = params['Encoding']
          @Path = params['Path']
          @PostCmd = params['PostCmd']
        end
      end

      # 发布详情
      class ConfigFilePublishInfo < TencentCloud::Common::AbstractModel
        # @param ReleaseName: 发布名称
        # @type ReleaseName: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 发布组
        # @type Group: String
        # @param FileName: 文件名
        # @type FileName: String
        # @param Content: 内容
        # @type Content: String
        # @param Comment: 描述
        # @type Comment: String
        # @param Format: 格式
        # @type Format: String
        # @param CreateBy: 创建者
        # @type CreateBy: String
        # @param ModifyBy: 修改者
        # @type ModifyBy: String
        # @param Tags: 标签
        # @type Tags: Array

        attr_accessor :ReleaseName, :Namespace, :Group, :FileName, :Content, :Comment, :Format, :CreateBy, :ModifyBy, :Tags

        def initialize(releasename=nil, namespace=nil, group=nil, filename=nil, content=nil, comment=nil, format=nil, createby=nil, modifyby=nil, tags=nil)
          @ReleaseName = releasename
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @Content = content
          @Comment = comment
          @Format = format
          @CreateBy = createby
          @ModifyBy = modifyby
          @Tags = tags
        end

        def deserialize(params)
          @ReleaseName = params['ReleaseName']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @Content = params['Content']
          @Comment = params['Comment']
          @Format = params['Format']
          @CreateBy = params['CreateBy']
          @ModifyBy = params['ModifyBy']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              configfiletag_tmp = ConfigFileTag.new
              configfiletag_tmp.deserialize(i)
              @Tags << configfiletag_tmp
            end
          end
        end
      end

      # 配置文件发布
      class ConfigFileRelease < TencentCloud::Common::AbstractModel
        # @param Id: <p>配置文件发布id</p>
        # @type Id: Integer
        # @param Name: <p>配置文件发布名称</p>
        # @type Name: String
        # @param Namespace: <p>配置文件发布命名空间</p>
        # @type Namespace: String
        # @param Group: <p>配置文件发布组</p>
        # @type Group: String
        # @param FileName: <p>配置文件发布文件名称</p>
        # @type FileName: String
        # @param Content: <p>配置文件发布内容</p>
        # @type Content: String
        # @param Comment: <p>配置文件发布注释</p>
        # @type Comment: String
        # @param Md5: <p>配置文件发布Md5</p>
        # @type Md5: String
        # @param Version: <p>配置文件发布版本</p>
        # @type Version: Integer
        # @param CreateTime: <p>配置文件发布创建时间</p>
        # @type CreateTime: String
        # @param CreateBy: <p>配置文件发布创建者</p>
        # @type CreateBy: String
        # @param ModifyTime: <p>配置文件发布修改时间</p>
        # @type ModifyTime: String
        # @param ModifyBy: <p>配置文件发布修改者</p>
        # @type ModifyBy: String
        # @param ReleaseDescription: <p>发布描述</p>
        # @type ReleaseDescription: String
        # @param Active: <p>是否生效</p>
        # @type Active: Boolean
        # @param Format: <p>格式</p>
        # @type Format: String
        # @param ConfigFileId: <p>配置文件ID</p>
        # @type ConfigFileId: String
        # @param ConfigFileSupportedClient: <p>配置文件类型</p>
        # @type ConfigFileSupportedClient: Integer
        # @param ConfigFilePersistent: <p>配置文件持久化</p>
        # @type ConfigFilePersistent: :class:`Tencentcloud::Tse.v20201207.models.ConfigFilePersistent`
        # @param BetaLabels: <p>灰度标签</p>
        # @type BetaLabels: Array
        # @param ReleaseType: <p>发布类型</p><p>枚举值：</p><ul><li>gary： 灰度发布</li></ul>
        # @type ReleaseType: String

        attr_accessor :Id, :Name, :Namespace, :Group, :FileName, :Content, :Comment, :Md5, :Version, :CreateTime, :CreateBy, :ModifyTime, :ModifyBy, :ReleaseDescription, :Active, :Format, :ConfigFileId, :ConfigFileSupportedClient, :ConfigFilePersistent, :BetaLabels, :ReleaseType

        def initialize(id=nil, name=nil, namespace=nil, group=nil, filename=nil, content=nil, comment=nil, md5=nil, version=nil, createtime=nil, createby=nil, modifytime=nil, modifyby=nil, releasedescription=nil, active=nil, format=nil, configfileid=nil, configfilesupportedclient=nil, configfilepersistent=nil, betalabels=nil, releasetype=nil)
          @Id = id
          @Name = name
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @Content = content
          @Comment = comment
          @Md5 = md5
          @Version = version
          @CreateTime = createtime
          @CreateBy = createby
          @ModifyTime = modifytime
          @ModifyBy = modifyby
          @ReleaseDescription = releasedescription
          @Active = active
          @Format = format
          @ConfigFileId = configfileid
          @ConfigFileSupportedClient = configfilesupportedclient
          @ConfigFilePersistent = configfilepersistent
          @BetaLabels = betalabels
          @ReleaseType = releasetype
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @Content = params['Content']
          @Comment = params['Comment']
          @Md5 = params['Md5']
          @Version = params['Version']
          @CreateTime = params['CreateTime']
          @CreateBy = params['CreateBy']
          @ModifyTime = params['ModifyTime']
          @ModifyBy = params['ModifyBy']
          @ReleaseDescription = params['ReleaseDescription']
          @Active = params['Active']
          @Format = params['Format']
          @ConfigFileId = params['ConfigFileId']
          @ConfigFileSupportedClient = params['ConfigFileSupportedClient']
          unless params['ConfigFilePersistent'].nil?
            @ConfigFilePersistent = ConfigFilePersistent.new
            @ConfigFilePersistent.deserialize(params['ConfigFilePersistent'])
          end
          unless params['BetaLabels'].nil?
            @BetaLabels = []
            params['BetaLabels'].each do |i|
              betalabel_tmp = BetaLabel.new
              betalabel_tmp.deserialize(i)
              @BetaLabels << betalabel_tmp
            end
          end
          @ReleaseType = params['ReleaseType']
        end
      end

      # 配置发布删除
      class ConfigFileReleaseDeletion < TencentCloud::Common::AbstractModel
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 配置分组
        # @type Group: String
        # @param FileName: 文件名称
        # @type FileName: String
        # @param ReleaseVersion: 发布版本
        # @type ReleaseVersion: String
        # @param Id: 配置发布ID
        # @type Id: Integer

        attr_accessor :Namespace, :Group, :FileName, :ReleaseVersion, :Id

        def initialize(namespace=nil, group=nil, filename=nil, releaseversion=nil, id=nil)
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @ReleaseVersion = releaseversion
          @Id = id
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @ReleaseVersion = params['ReleaseVersion']
          @Id = params['Id']
        end
      end

      # 配置文件发布历史
      class ConfigFileReleaseHistory < TencentCloud::Common::AbstractModel
        # @param Id: <p>配置文件发布历史记录id</p>
        # @type Id: Integer
        # @param Name: <p>配置文件发布历史名称</p>
        # @type Name: String
        # @param Namespace: <p>配置文件发布历史命名空间</p>
        # @type Namespace: String
        # @param Group: <p>配置文件发布历史组</p>
        # @type Group: String
        # @param FileName: <p>配置文件发布历史名称</p>
        # @type FileName: String
        # @param Content: <p>配置文件发布历史内容</p>
        # @type Content: String
        # @param Format: <p>配置文件发布历史格式</p>
        # @type Format: String
        # @param Comment: <p>配置文件发布历史注释</p>
        # @type Comment: String
        # @param Md5: <p>配置文件发布历史Md5</p>
        # @type Md5: String
        # @param Type: <p>配置文件发布历史类型</p>
        # @type Type: String
        # @param Status: <p>配置文件发布历史状态</p>
        # @type Status: String
        # @param Tags: <p>配置文件发布历史标签组</p>
        # @type Tags: Array
        # @param CreateTime: <p>配置文件发布创建时间</p>
        # @type CreateTime: String
        # @param CreateBy: <p>配置文件发布创建者</p>
        # @type CreateBy: String
        # @param ModifyTime: <p>配置文件发布修改时间</p>
        # @type ModifyTime: String
        # @param ModifyBy: <p>配置文件发布修改者</p>
        # @type ModifyBy: String
        # @param ReleaseDescription: <p>发布描述</p>
        # @type ReleaseDescription: String
        # @param ReleaseReason: <p>原因，用于失败时原因展示</p>
        # @type ReleaseReason: String
        # @param ConfigFileSupportedClient: <p>配置文件类型</p>
        # @type ConfigFileSupportedClient: Integer
        # @param ConfigFilePersistent: <p>配置文件持久化</p>
        # @type ConfigFilePersistent: :class:`Tencentcloud::Tse.v20201207.models.ConfigFilePersistent`

        attr_accessor :Id, :Name, :Namespace, :Group, :FileName, :Content, :Format, :Comment, :Md5, :Type, :Status, :Tags, :CreateTime, :CreateBy, :ModifyTime, :ModifyBy, :ReleaseDescription, :ReleaseReason, :ConfigFileSupportedClient, :ConfigFilePersistent

        def initialize(id=nil, name=nil, namespace=nil, group=nil, filename=nil, content=nil, format=nil, comment=nil, md5=nil, type=nil, status=nil, tags=nil, createtime=nil, createby=nil, modifytime=nil, modifyby=nil, releasedescription=nil, releasereason=nil, configfilesupportedclient=nil, configfilepersistent=nil)
          @Id = id
          @Name = name
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @Content = content
          @Format = format
          @Comment = comment
          @Md5 = md5
          @Type = type
          @Status = status
          @Tags = tags
          @CreateTime = createtime
          @CreateBy = createby
          @ModifyTime = modifytime
          @ModifyBy = modifyby
          @ReleaseDescription = releasedescription
          @ReleaseReason = releasereason
          @ConfigFileSupportedClient = configfilesupportedclient
          @ConfigFilePersistent = configfilepersistent
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @Content = params['Content']
          @Format = params['Format']
          @Comment = params['Comment']
          @Md5 = params['Md5']
          @Type = params['Type']
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              configfiletag_tmp = ConfigFileTag.new
              configfiletag_tmp.deserialize(i)
              @Tags << configfiletag_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @CreateBy = params['CreateBy']
          @ModifyTime = params['ModifyTime']
          @ModifyBy = params['ModifyBy']
          @ReleaseDescription = params['ReleaseDescription']
          @ReleaseReason = params['ReleaseReason']
          @ConfigFileSupportedClient = params['ConfigFileSupportedClient']
          unless params['ConfigFilePersistent'].nil?
            @ConfigFilePersistent = ConfigFilePersistent.new
            @ConfigFilePersistent.deserialize(params['ConfigFilePersistent'])
          end
        end
      end

      # 配置文件标签
      class ConfigFileTag < TencentCloud::Common::AbstractModel
        # @param Key: key-value 键
        # @type Key: String
        # @param Value: key-value 值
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

      # 配置文件模板
      class ConfigFileTemplate < TencentCloud::Common::AbstractModel
        # @param Id: <p>配置文件模板id</p>
        # @type Id: Integer
        # @param Name: <p>配置文件模板名称</p>
        # @type Name: String
        # @param Content: <p>配置文件模板内容</p>
        # @type Content: String
        # @param Format: <p>配置文件模板格式</p>
        # @type Format: String
        # @param Comment: <p>配置文件模板注释</p>
        # @type Comment: String
        # @param CreateTime: <p>配置文件模板创建时间</p>
        # @type CreateTime: String
        # @param CreateBy: <p>配置文件模板创建者</p>
        # @type CreateBy: String
        # @param ModifyTime: <p>配置文件模板修改时间</p>
        # @type ModifyTime: String
        # @param ModifyBy: <p>配置文件模板修改者</p>
        # @type ModifyBy: String

        attr_accessor :Id, :Name, :Content, :Format, :Comment, :CreateTime, :CreateBy, :ModifyTime, :ModifyBy

        def initialize(id=nil, name=nil, content=nil, format=nil, comment=nil, createtime=nil, createby=nil, modifytime=nil, modifyby=nil)
          @Id = id
          @Name = name
          @Content = content
          @Format = format
          @Comment = comment
          @CreateTime = createtime
          @CreateBy = createby
          @ModifyTime = modifytime
          @ModifyBy = modifyby
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Content = params['Content']
          @Format = params['Format']
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @CreateBy = params['CreateBy']
          @ModifyTime = params['ModifyTime']
          @ModifyBy = params['ModifyBy']
        end
      end

      # CreateAIGWCustomGuardrailPolicy请求参数结构体
      class CreateAIGWCustomGuardrailPolicyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关实例 ID</p>
        # @type GatewayId: String
        # @param Name: <p>策略名称，同一网关内唯一，长度 1～64</p>
        # @type Name: String
        # @param ServiceConfig: <p>审核服务配置</p>
        # @type ServiceConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailServiceConfigInput`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailDecisionConfigInput`
        # @param Scope: <p>资源绑定范围，global 或 resource。修改时传入的是新的完整范围，不是增量追加。</p>
        # @type Scope: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailScopeInput`
        # @param AuthConfig: <p>必填，必须显式选择鉴权类型；无鉴权填写 {"AuthType":"none"}。</p>
        # @type AuthConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailAuthConfigInput`
        # @param BehaviorConfig: <p>必填，Direction、HandleAction、TimeoutMs、FailureMode 四项均须显式填写。</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailBehaviorConfigInput`
        # @param Description: <p>策略描述，最长 200</p>
        # @type Description: String
        # @param Enabled: <p>是否启用策略，默认 true</p>
        # @type Enabled: Boolean
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFilterConfigInput`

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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CreateAIGWCustomGuardrailPolicyResult`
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

      # CreateAutoScalerResourceStrategy请求参数结构体
      class CreateAutoScalerResourceStrategyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyName: 策略名称
        # @type StrategyName: String
        # @param Description: 策略描述
        # @type Description: String
        # @param Config: 指标伸缩配置
        # @type Config: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyAutoScalerConfig`
        # @param CronScalerConfig: 定时伸缩配置列表
        # @type CronScalerConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyCronScalerConfig`
        # @param MaxReplicas: 最大节点数
        # @type MaxReplicas: Integer
        # @param CronConfig: 定时伸缩配置
        # @type CronConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyCronScalerConfig`

        attr_accessor :GatewayId, :StrategyName, :Description, :Config, :CronScalerConfig, :MaxReplicas, :CronConfig
        extend Gem::Deprecate
        deprecate :CronScalerConfig, :none, 2026, 12
        deprecate :CronScalerConfig=, :none, 2026, 12
        deprecate :MaxReplicas, :none, 2026, 12
        deprecate :MaxReplicas=, :none, 2026, 12

        def initialize(gatewayid=nil, strategyname=nil, description=nil, config=nil, cronscalerconfig=nil, maxreplicas=nil, cronconfig=nil)
          @GatewayId = gatewayid
          @StrategyName = strategyname
          @Description = description
          @Config = config
          @CronScalerConfig = cronscalerconfig
          @MaxReplicas = maxreplicas
          @CronConfig = cronconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyName = params['StrategyName']
          @Description = params['Description']
          unless params['Config'].nil?
            @Config = CloudNativeAPIGatewayStrategyAutoScalerConfig.new
            @Config.deserialize(params['Config'])
          end
          unless params['CronScalerConfig'].nil?
            @CronScalerConfig = CloudNativeAPIGatewayStrategyCronScalerConfig.new
            @CronScalerConfig.deserialize(params['CronScalerConfig'])
          end
          @MaxReplicas = params['MaxReplicas']
          unless params['CronConfig'].nil?
            @CronConfig = CloudNativeAPIGatewayStrategyCronScalerConfig.new
            @CronConfig.deserialize(params['CronConfig'])
          end
        end
      end

      # CreateAutoScalerResourceStrategy返回参数结构体
      class CreateAutoScalerResourceStrategyResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否成功
        # @type Result: Boolean
        # @param StrategyId: 策略Id
        # @type StrategyId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :StrategyId, :RequestId
        extend Gem::Deprecate
        deprecate :Result, :none, 2026, 12
        deprecate :Result=, :none, 2026, 12

        def initialize(result=nil, strategyid=nil, requestid=nil)
          @Result = result
          @StrategyId = strategyid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @StrategyId = params['StrategyId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCloudNativeAPIGatewayCanaryRule请求参数结构体
      class CreateCloudNativeAPIGatewayCanaryRuleRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 ID
        # @type GatewayId: String
        # @param ServiceId: 服务 ID
        # @type ServiceId: String
        # @param CanaryRule: 灰度规则配置
        # @type CanaryRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayCanaryRule`
        # @param CanaryRuleList: 灰度规则配置列表，如果配置了此参数，将以此参数为准，忽略CanaryRule参数
        # @type CanaryRuleList: Array

        attr_accessor :GatewayId, :ServiceId, :CanaryRule, :CanaryRuleList

        def initialize(gatewayid=nil, serviceid=nil, canaryrule=nil, canaryrulelist=nil)
          @GatewayId = gatewayid
          @ServiceId = serviceid
          @CanaryRule = canaryrule
          @CanaryRuleList = canaryrulelist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceId = params['ServiceId']
          unless params['CanaryRule'].nil?
            @CanaryRule = CloudNativeAPIGatewayCanaryRule.new
            @CanaryRule.deserialize(params['CanaryRule'])
          end
          unless params['CanaryRuleList'].nil?
            @CanaryRuleList = []
            params['CanaryRuleList'].each do |i|
              cloudnativeapigatewaycanaryrule_tmp = CloudNativeAPIGatewayCanaryRule.new
              cloudnativeapigatewaycanaryrule_tmp.deserialize(i)
              @CanaryRuleList << cloudnativeapigatewaycanaryrule_tmp
            end
          end
        end
      end

      # CreateCloudNativeAPIGatewayCanaryRule返回参数结构体
      class CreateCloudNativeAPIGatewayCanaryRuleResponse < TencentCloud::Common::AbstractModel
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

      # CreateCloudNativeAPIGatewayCertificate请求参数结构体
      class CreateCloudNativeAPIGatewayCertificateRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param CertId: <p>ssl平台证书 Id</p>
        # @type CertId: String
        # @param BindDomains: <p>绑定的域名</p>
        # @type BindDomains: Array
        # @param Name: <p>证书名称</p>
        # @type Name: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>SVR： 服务证书</li><li>CA： CA证书</li></ul>
        # @type CertType: String
        # @param CertUsage: <p>证书用途</p><p>枚举值：</p><ul><li>SERVER： 用作服务端证书</li><li>CLIENT： 用作客户端证书</li></ul>
        # @type CertUsage: String
        # @param Key: <p>证书私钥</p>
        # @type Key: String
        # @param Crt: <p>证书pem格式</p>
        # @type Crt: String

        attr_accessor :GatewayId, :CertId, :BindDomains, :Name, :CertType, :CertUsage, :Key, :Crt
        extend Gem::Deprecate
        deprecate :Key, :none, 2026, 12
        deprecate :Key=, :none, 2026, 12
        deprecate :Crt, :none, 2026, 12
        deprecate :Crt=, :none, 2026, 12

        def initialize(gatewayid=nil, certid=nil, binddomains=nil, name=nil, certtype=nil, certusage=nil, key=nil, crt=nil)
          @GatewayId = gatewayid
          @CertId = certid
          @BindDomains = binddomains
          @Name = name
          @CertType = certtype
          @CertUsage = certusage
          @Key = key
          @Crt = crt
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @CertId = params['CertId']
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CertificateInfo`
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
        # @param GatewayId: 网关实例id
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwCreateCommonResult`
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
        # @type AutoSecretKey: :class:`Tencentcloud::Tse.v20201207.models.AutoSecretKey`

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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwCreateCommonResult`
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
        # @type ModelServiceRoute: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>Header 路由匹配规则。当前仅支持 Operator=exact。</p>
        # @type MatchHeaders: Array
        # @param EnableCrossServiceFallback: <p>是否启用跨服务 Fallback。开启后需提供 CrossServiceFallbackConfig。</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务 Fallback 配置。EnableCrossServiceFallback=true 时必填。</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCrossServiceFallbackConfig`
        # @param TagFilter: <p>标签过滤策略。需要网关版本 ≥ 3.9.4。</p>
        # @type TagFilter: :class:`Tencentcloud::Tse.v20201207.models.AIGWTagFilter`
        # @param LogConfig: <p>日志输出配置（请求/响应 payload 落 LLM Log）。需要网关版本 ≥ 3.9.4。</p>
        # @type LogConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLogConfig`
        # @param MaxDocumentsConfig: <p>Rerank场景最大文档数高级配置</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: 敏感信息路由配置。PolicyIds 可选择已启用且生效范围覆盖本模型 API 的内容安全策略，最多 10 个，不得重复。
        # @type SensitiveWordRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWSensitiveWordRoute`
        # @param PriorityScheduleConfig: <p>请求优先级调度配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWPriorityScheduleConfig`
        # @param ModelNameRoute: <p>按请求体顶层 model 字段选择模型 API 的入口路由配置。传入对象即启用，ModelNames 须为非空列表；不传表示不启用。仅用于 Chat 场景下受支持的 POST 路由：openai 协议的 /v1/chat/completions、/v1/responses，或 anthropic 协议的 /v1/messages。公有云要求网关版本不低于 3.9.8，TCS 要求不低于 3.9.6。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelNameRoute`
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
        # @type ModelFallbackRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>开启模型参数校验，是否校验客户端传递的 model 参数,xa0模型选择方式为 PassThrough 时必填</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>模型检验信息，EnableModelParamCheckxa0为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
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
        # @type QuotaLimit: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMQuotaLimit`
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
        # @type LoadBalanceConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLoadBalanceConfig`
        # @param SmartBalance: <p>智能负载均衡配置</p>
        # @type SmartBalance: :class:`Tencentcloud::Tse.v20201207.models.AIGWSmartBalanceConfig`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLengthLimitConfig`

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

      # CreateCloudNativeAPIGatewayPublicNetwork请求参数结构体
      class CreateCloudNativeAPIGatewayPublicNetworkRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 分组id。
        # @type GroupId: String
        # @param InternetConfig: 公网负载均衡配置。
        # @type InternetConfig: :class:`Tencentcloud::Tse.v20201207.models.InternetConfig`

        attr_accessor :GatewayId, :GroupId, :InternetConfig

        def initialize(gatewayid=nil, groupid=nil, internetconfig=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @InternetConfig = internetconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          unless params['InternetConfig'].nil?
            @InternetConfig = InternetConfig.new
            @InternetConfig.deserialize(params['InternetConfig'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayPublicNetwork返回参数结构体
      class CreateCloudNativeAPIGatewayPublicNetworkResponse < TencentCloud::Common::AbstractModel
        # @param Result: 返回结果
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CreatePublicNetworkResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CreatePublicNetworkResult.new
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
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`
        # @param VpcConfig: <p>云原生API网关vpc配置。</p>
        # @type VpcConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayVpcConfig`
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
        # @type InternetConfig: :class:`Tencentcloud::Tse.v20201207.models.InternetConfig`
        # @param PromId: <p>关联的prometheus ID</p>
        # @type PromId: String
        # @param EnableHttpPort: <p>是否开启HTTP 80 端口的访问</p>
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CreateCloudNativeAPIGatewayResult`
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

      # CreateCloudNativeAPIGatewayRouteRateLimit请求参数结构体
      class CreateCloudNativeAPIGatewayRouteRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 路由id，或路由名称。
        # 不支持“未命名”
        # @type Id: String
        # @param LimitDetail: 限流配置
        # @type LimitDetail: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`

        attr_accessor :GatewayId, :Id, :LimitDetail

        def initialize(gatewayid=nil, id=nil, limitdetail=nil)
          @GatewayId = gatewayid
          @Id = id
          @LimitDetail = limitdetail
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          unless params['LimitDetail'].nil?
            @LimitDetail = CloudNativeAPIGatewayRateLimitDetail.new
            @LimitDetail.deserialize(params['LimitDetail'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayRouteRateLimit返回参数结构体
      class CreateCloudNativeAPIGatewayRouteRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # CreateCloudNativeAPIGatewayRoute请求参数结构体
      class CreateCloudNativeAPIGatewayRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param ServiceID: <p>所属服务的ID</p>
        # @type ServiceID: String
        # @param RouteName: <p>路由的名字，实例级别唯一，可以不提供</p>
        # @type RouteName: String
        # @param Methods: <p>路由的方法，其中方法可选值：</p><ul><li>GET</li><li>POST</li><li>DELETE</li><li>PUT</li><li>OPTIONS</li><li>PATCH</li><li>HEAD</li><li>ANY</li><li>TRACE</li><li>COPY</li><li>MOVE</li><li>PROPFIND</li><li>PROPPATCH</li><li>MKCOL</li><li>LOCK</li><li>UNLOCK</li></ul>
        # @type Methods: Array
        # @param Hosts: <p>路由的域名</p>
        # @type Hosts: Array
        # @param Paths: <p>路由的路径</p>
        # @type Paths: Array
        # @param Protocols: <p>路由的协议，可选</p><ul><li>https</li><li>http</li></ul>
        # @type Protocols: Array
        # @param PreserveHost: <p>转发到后端时是否保留Host</p>
        # @type PreserveHost: Boolean
        # @param HttpsRedirectStatusCode: <p>https重定向状态码</p>
        # @type HttpsRedirectStatusCode: Integer
        # @param StripPath: <p>转发到后端时是否StripPath</p>
        # @type StripPath: Boolean
        # @param ForceHttps: <p>是否开启强制HTTPS</p>
        # @type ForceHttps: Boolean
        # @param DestinationPorts: <p>四层匹配的目的端口</p>
        # @type DestinationPorts: Array
        # @param Headers: <p>路由的Headers</p>
        # @type Headers: Array
        # @param RequestBuffering: <p>是否缓存请求body，默认true</p>
        # @type RequestBuffering: Boolean
        # @param ResponseBuffering: <p>是否缓存响应body，默认true</p>
        # @type ResponseBuffering: Boolean
        # @param RegexPriority: <p>正则优先级</p>
        # @type RegexPriority: Integer
        # @param QueryStringParameters: <p>queryString参数</p>
        # @type QueryStringParameters: Array
        # @param Timeout: <p>路由级超时时间，单位ms</p>
        # @type Timeout: Integer

        attr_accessor :GatewayId, :ServiceID, :RouteName, :Methods, :Hosts, :Paths, :Protocols, :PreserveHost, :HttpsRedirectStatusCode, :StripPath, :ForceHttps, :DestinationPorts, :Headers, :RequestBuffering, :ResponseBuffering, :RegexPriority, :QueryStringParameters, :Timeout
        extend Gem::Deprecate
        deprecate :ForceHttps, :none, 2026, 12
        deprecate :ForceHttps=, :none, 2026, 12

        def initialize(gatewayid=nil, serviceid=nil, routename=nil, methods=nil, hosts=nil, paths=nil, protocols=nil, preservehost=nil, httpsredirectstatuscode=nil, strippath=nil, forcehttps=nil, destinationports=nil, headers=nil, requestbuffering=nil, responsebuffering=nil, regexpriority=nil, querystringparameters=nil, timeout=nil)
          @GatewayId = gatewayid
          @ServiceID = serviceid
          @RouteName = routename
          @Methods = methods
          @Hosts = hosts
          @Paths = paths
          @Protocols = protocols
          @PreserveHost = preservehost
          @HttpsRedirectStatusCode = httpsredirectstatuscode
          @StripPath = strippath
          @ForceHttps = forcehttps
          @DestinationPorts = destinationports
          @Headers = headers
          @RequestBuffering = requestbuffering
          @ResponseBuffering = responsebuffering
          @RegexPriority = regexpriority
          @QueryStringParameters = querystringparameters
          @Timeout = timeout
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceID = params['ServiceID']
          @RouteName = params['RouteName']
          @Methods = params['Methods']
          @Hosts = params['Hosts']
          @Paths = params['Paths']
          @Protocols = params['Protocols']
          @PreserveHost = params['PreserveHost']
          @HttpsRedirectStatusCode = params['HttpsRedirectStatusCode']
          @StripPath = params['StripPath']
          @ForceHttps = params['ForceHttps']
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
          @Timeout = params['Timeout']
        end
      end

      # CreateCloudNativeAPIGatewayRoute返回参数结构体
      class CreateCloudNativeAPIGatewayRouteResponse < TencentCloud::Common::AbstractModel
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
        # @type JWTCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWJWTCredentialConfig`
        # @param KmsKeyName: <p>KMS 密钥名称。GenerateType=KMS 时必填。</p>
        # @type KmsKeyName: String
        # @param KmsKeyVersion: <p>KMS 密钥版本。GenerateType=KMS 时必填。</p>
        # @type KmsKeyVersion: String
        # @param OAuthCredentialConfig: <p>OAuth2.0凭证配置</p>
        # @type OAuthCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWOAuthCredentialConfig`
        # @param OIDCCredentialConfig: <p>OIDC凭证配置</p>
        # @type OIDCCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWOIDCCredentialConfig`
        # @param Provider: <p>第三方平台类型</p><p>枚举值：</p><ul><li>Dify： Dify平台</li></ul>
        # @type Provider: String
        # @param SecretValue: <p>密钥值，长度 8-256。GenerateType=Custom 时必填。</p>
        # @type SecretValue: String
        # @param AKSKCredentialConfig: <p>AK/SK凭证配置</p>
        # @type AKSKCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWAKSKCredentialConfig`
        # @param CAMCredentialConfig: <p>CAM凭证配置</p>
        # @type CAMCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCAMCredentialConfig`
        # @param BearerTokenCredentialConfig: <p>Bearer Token凭证配置</p>
        # @type BearerTokenCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWBearerTokenCredentialConfig`
        # @param CustomHeaderCredentialConfig: <p>自定义Header凭证配置</p>
        # @type CustomHeaderCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCustomHeaderCredentialConfig`
        # @param QueryParamCredentialConfig: <p>自定义Query参数凭证配置</p>
        # @type QueryParamCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWQueryParamCredentialConfig`
        # @param BasicCredentialConfig: <p>Basic Auth凭证配置</p>
        # @type BasicCredentialConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWBasicCredentialConfig`
        # @param Validity: <p>消费者私有 API Key 有效期配置，仅网关版本 &gt;= 3.9.9 支持。省略时默认 90 天、Asia/Shanghai（可受服务端策略限制）；旧版本省略仍为永久，显式传入则拒绝。不可为 null；不接受客户端过期时间戳。 仅 ResourceType=Consumer 且 SecretType=ApiKey 可配置；KMS 有限期受服务端同步能力限制。</p>
        # @type Validity: :class:`Tencentcloud::Tse.v20201207.models.APIKeyValidity`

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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwCreateCommonResult`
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

      # 创建网关分组信息
      class CreateCloudNativeAPIGatewayServerGroupResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param GroupId: 分组id
        # @type GroupId: String
        # @param Status: 状态
        # @type Status: String
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :GatewayId, :GroupId, :Status, :TaskId

        def initialize(gatewayid=nil, groupid=nil, status=nil, taskid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @Status = status
          @TaskId = taskid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @Status = params['Status']
          @TaskId = params['TaskId']
        end
      end

      # CreateCloudNativeAPIGatewayServiceRateLimit请求参数结构体
      class CreateCloudNativeAPIGatewayServiceRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名称，或服务ID
        # @type Name: String
        # @param LimitDetail: 限流配置
        # @type LimitDetail: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`

        attr_accessor :GatewayId, :Name, :LimitDetail

        def initialize(gatewayid=nil, name=nil, limitdetail=nil)
          @GatewayId = gatewayid
          @Name = name
          @LimitDetail = limitdetail
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          unless params['LimitDetail'].nil?
            @LimitDetail = CloudNativeAPIGatewayRateLimitDetail.new
            @LimitDetail.deserialize(params['LimitDetail'])
          end
        end
      end

      # CreateCloudNativeAPIGatewayServiceRateLimit返回参数结构体
      class CreateCloudNativeAPIGatewayServiceRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # CreateCloudNativeAPIGatewayService请求参数结构体
      class CreateCloudNativeAPIGatewayServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名称
        # @type Name: String
        # @param Protocol: 请求协议：
        # - https
        # - http
        # - tcp
        # - udp
        # @type Protocol: String
        # @param Timeout: 超时时间，单位ms
        # @type Timeout: Integer
        # @param Retries: 重试次数
        # @type Retries: Integer
        # @param UpstreamType: 服务类型:
        # - Kubernetes
        # - Registry
        # - IPList
        # - HostIP
        # - Scf
        # @type UpstreamType: String
        # @param UpstreamInfo: 服务配置信息
        # @type UpstreamInfo: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamInfo`
        # @param Path: 请求路径
        # @type Path: String

        attr_accessor :GatewayId, :Name, :Protocol, :Timeout, :Retries, :UpstreamType, :UpstreamInfo, :Path

        def initialize(gatewayid=nil, name=nil, protocol=nil, timeout=nil, retries=nil, upstreamtype=nil, upstreaminfo=nil, path=nil)
          @GatewayId = gatewayid
          @Name = name
          @Protocol = protocol
          @Timeout = timeout
          @Retries = retries
          @UpstreamType = upstreamtype
          @UpstreamInfo = upstreaminfo
          @Path = path
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @Protocol = params['Protocol']
          @Timeout = params['Timeout']
          @Retries = params['Retries']
          @UpstreamType = params['UpstreamType']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @Path = params['Path']
        end
      end

      # CreateCloudNativeAPIGatewayService返回参数结构体
      class CreateCloudNativeAPIGatewayServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: 网关服务创建结果
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CreateGatewayServiceResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CreateGatewayServiceResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateConfigFileGroup请求参数结构体
      class CreateConfigFileGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例 id
        # @type InstanceId: String
        # @param ConfigFileGroup: 配置文件组实体
        # @type ConfigFileGroup: :class:`Tencentcloud::Tse.v20201207.models.ConfigFileGroup`

        attr_accessor :InstanceId, :ConfigFileGroup

        def initialize(instanceid=nil, configfilegroup=nil)
          @InstanceId = instanceid
          @ConfigFileGroup = configfilegroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFileGroup'].nil?
            @ConfigFileGroup = ConfigFileGroup.new
            @ConfigFileGroup.deserialize(params['ConfigFileGroup'])
          end
        end
      end

      # CreateConfigFileGroup返回参数结构体
      class CreateConfigFileGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否创建成功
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

      # CreateConfigFile请求参数结构体
      class CreateConfigFileRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE 实例id
        # @type InstanceId: String
        # @param ConfigFile: 配置文件列表详情
        # @type ConfigFile: :class:`Tencentcloud::Tse.v20201207.models.ConfigFile`

        attr_accessor :InstanceId, :ConfigFile

        def initialize(instanceid=nil, configfile=nil)
          @InstanceId = instanceid
          @ConfigFile = configfile
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFile'].nil?
            @ConfigFile = ConfigFile.new
            @ConfigFile.deserialize(params['ConfigFile'])
          end
        end
      end

      # CreateConfigFile返回参数结构体
      class CreateConfigFileResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否创建成功
        # @type Result: Boolean
        # @param ConfigFileId: 创建的配置文件Id
        # @type ConfigFileId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :ConfigFileId, :RequestId

        def initialize(result=nil, configfileid=nil, requestid=nil)
          @Result = result
          @ConfigFileId = configfileid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @ConfigFileId = params['ConfigFileId']
          @RequestId = params['RequestId']
        end
      end

      # CreateEngine请求参数结构体
      class CreateEngineRequest < TencentCloud::Common::AbstractModel
        # @param EngineType: <p>引擎类型。参考值：</p><ul><li>zookeeper</li><li>nacos</li><li>consul</li><li>apollo</li><li>eureka</li><li>polaris</li></ul>
        # @type EngineType: String
        # @param EngineVersion: <p>引擎的开源版本。每种引擎支持的开源版本不同，请参考产品文档或者控制台购买页</p>
        # @type EngineVersion: String
        # @param EngineProductVersion: <p>引擎的产品版本。参考值：</p><ul><li>STANDARD： 标准版</li><li>PROFESSIONAL: 专业版（Zookeeper）/企业版（PolarisMesh）</li></ul><p>引擎各版本及可选择的规格、节点数说明：<br>apollo - STANDARD版本<br>规格列表：1C2G、2C4G、4C8G、8C16G、16C32G<br>节点数：1，2，3，4，5</p><p>eureka - STANDARD版本<br>规格列表：1C2G、2C4G、4C8G、8C16G、16C32G<br>节点数：3，4，5</p><p>polarismesh - STANDARD版本<br>规格列表：NUM50、NUM100、NUM200、NUM500、NUM1000、NUM5000、NUM10000、NUM50000</p><p>兼容原spec-xxxxxx形式的规格ID</p>
        # @type EngineProductVersion: String
        # @param EngineRegion: <p>引擎所在地域。参考值说明：<br>中国区 参考值：</p><ul><li>ap-guangzhou：广州</li><li>ap-beijing：北京</li><li>ap-chengdu：成都</li><li>ap-chongqing：重庆</li><li>ap-nanjing：南京</li><li>ap-shanghai：上海</li><li>ap-hongkong：香港</li><li>ap-taipei：台北<br>亚太区 参考值：</li><li>ap-jakarta：雅加达</li><li>ap-singapore：新加坡<br>北美区 参考值</li><li>na-siliconvalley：硅谷</li><li>na-ashburn: 弗吉尼亚<br>金融专区 参考值</li><li>ap-beijing-fsi：北京金融</li><li>ap-shanghai-fsi：上海金融</li><li>ap-shenzhen-fsi：深圳金融</li></ul>
        # @type EngineRegion: String
        # @param EngineName: <p>引擎名称。参考值：</p><ul><li>eurek-test</li></ul>
        # @type EngineName: String
        # @param TradeType: <p>付费类型。参考值：</p><ul><li>0：后付费</li><li>1：预付费（接口暂不支持创建预付费实例）</li></ul>
        # @type TradeType: Integer
        # @param EngineResourceSpec: <p>引擎的节点规格 ID。参见EngineProductVersion字段说明<br>北极星支持的引擎规格ID与节点数对应关系：<br>基础版：<br>spec-c160bas1 500<br>spec-c160bas2 1000<br>spec-c160bas3 2000<br>spec-c160bas4 5000<br>spec-c160bas5 10000<br>spec-c160bas6 20000<br>spec-c160bas7 50000<br>企业版：<br>spec-c160pro50 50<br>spec-c160pro100 100<br>spec-c160pro200 200<br>spec-c160pro500 500<br>spec-c160pro1k 1000<br>spec-c160pro5k 5000<br>spec-c160pro10k 10000<br>spec-c160pro20k 20000<br>spec-c160pro50k 50000<br>开发版：<br>spec-c160dev1 50</p>
        # @type EngineResourceSpec: String
        # @param EngineNodeNum: <p>引擎的节点数量。参见EngineProductVersion字段说明</p>
        # @type EngineNodeNum: Integer
        # @param VpcId: <p>VPC ID。在 VPC 的子网内分配一个 IP 作为引擎的访问地址。参考值：</p><ul><li>vpc-conz6aix</li></ul>
        # @type VpcId: String
        # @param SubnetId: <p>子网 ID。在 VPC 的子网内分配一个 IP 作为引擎的访问地址。参考值：</p><ul><li>subnet-ahde9me9</li></ul>
        # @type SubnetId: String
        # @param ApolloEnvParams: <p>Apollo 环境配置参数列表。参数说明：<br>如果创建Apollo类型，此参数为必填的环境信息列表，最多可选4个环境。环境信息参数说明：</p><ul><li>Name：环境名。参考值：prod, dev, fat, uat</li><li>EngineResourceSpec：环境内引擎的节点规格ID。参见EngineProductVersion参数说明</li><li>EngineNodeNum：环境内引擎的节点数量。参见EngineProductVersion参数说明，其中prod环境支持的节点数为2，3，4，5</li><li>StorageCapacity：配置存储空间大小，以GB为单位，步长为5.参考值：35</li><li>VpcId：VPC ID。参考值：vpc-conz6aix</li><li>SubnetId：子网 ID。参考值：subnet-ahde9me9</li></ul>
        # @type ApolloEnvParams: Array
        # @param EngineTags: <p>引擎的标签列表。用户自定义的key/value形式，无参考值</p>
        # @type EngineTags: Array
        # @param EngineAdmin: <p>引擎的初始账号信息。可设置参数：</p><ul><li>Name：控制台初始用户名</li><li>Password：控制台初始密码</li><li>Token：引擎接口的管理员 Token</li></ul>
        # @type EngineAdmin: :class:`Tencentcloud::Tse.v20201207.models.EngineAdmin`
        # @param PrepaidPeriod: <p>预付费时长，以月为单位</p>
        # @type PrepaidPeriod: Integer
        # @param PrepaidRenewFlag: <p>自动续费标记，仅预付费使用。参考值：</p><ul><li>0：不自动续费</li><li>1：自动续费</li></ul>
        # @type PrepaidRenewFlag: Integer
        # @param EngineRegionInfos: <p>跨地域部署的引擎地域配置详情<br>zk标准版没有跨地域部署，请不要填写<br>zk专业版跨地域部署开启了固定Leader所在地域，需要满足以下条件</p><ul><li>固定Leader所在地域当前仅支持跨两个地域</li><li>leader地域的副本数必须是3/2 + 1，5/2+1，7/2+1，也就是 2，3，4</li></ul>
        # @type EngineRegionInfos: Array
        # @param StorageType: <p>zk标准版请填CLOUD_PREMIUM，zk标准版无法选择磁盘类型和磁盘容量，默认为CLOUD_PREMIUM<br>zk专业版可以为：CLOUD_SSD,CLOUD_SSD_PLUS,CLOUD_PREMIUM</p>
        # @type StorageType: String
        # @param StorageCapacity: <p>zk标准版请填50，zk标准版无法选择磁盘类型和磁盘容量，磁盘容量默认为50</p>
        # @type StorageCapacity: Integer
        # @param StorageOption: <p>zk专业版至多有两个盘，且磁盘的容量在50-3200之间<br>如果只有一个磁盘，storageCapacity与storageOption里面的capacity应该一致</p>
        # @type StorageOption: Array
        # @param AffinityConstraint: <p>ZK引擎实例，可用区分布约束，STRICT:强约束，PERMISSIVE: 弱约束</p>
        # @type AffinityConstraint: String
        # @param ZoneIds: <p>指定zone id列表</p>
        # @type ZoneIds: Array
        # @param EngineRegionTag: <p>地域特殊标签，用于区分相同地域，不通的业务属性</p>
        # @type EngineRegionTag: String
        # @param ZooKeeperConfigInfoList: <p>Zookeeper 环境配置参数列表</p>
        # @type ZooKeeperConfigInfoList: Array

        attr_accessor :EngineType, :EngineVersion, :EngineProductVersion, :EngineRegion, :EngineName, :TradeType, :EngineResourceSpec, :EngineNodeNum, :VpcId, :SubnetId, :ApolloEnvParams, :EngineTags, :EngineAdmin, :PrepaidPeriod, :PrepaidRenewFlag, :EngineRegionInfos, :StorageType, :StorageCapacity, :StorageOption, :AffinityConstraint, :ZoneIds, :EngineRegionTag, :ZooKeeperConfigInfoList

        def initialize(enginetype=nil, engineversion=nil, engineproductversion=nil, engineregion=nil, enginename=nil, tradetype=nil, engineresourcespec=nil, enginenodenum=nil, vpcid=nil, subnetid=nil, apolloenvparams=nil, enginetags=nil, engineadmin=nil, prepaidperiod=nil, prepaidrenewflag=nil, engineregioninfos=nil, storagetype=nil, storagecapacity=nil, storageoption=nil, affinityconstraint=nil, zoneids=nil, engineregiontag=nil, zookeeperconfiginfolist=nil)
          @EngineType = enginetype
          @EngineVersion = engineversion
          @EngineProductVersion = engineproductversion
          @EngineRegion = engineregion
          @EngineName = enginename
          @TradeType = tradetype
          @EngineResourceSpec = engineresourcespec
          @EngineNodeNum = enginenodenum
          @VpcId = vpcid
          @SubnetId = subnetid
          @ApolloEnvParams = apolloenvparams
          @EngineTags = enginetags
          @EngineAdmin = engineadmin
          @PrepaidPeriod = prepaidperiod
          @PrepaidRenewFlag = prepaidrenewflag
          @EngineRegionInfos = engineregioninfos
          @StorageType = storagetype
          @StorageCapacity = storagecapacity
          @StorageOption = storageoption
          @AffinityConstraint = affinityconstraint
          @ZoneIds = zoneids
          @EngineRegionTag = engineregiontag
          @ZooKeeperConfigInfoList = zookeeperconfiginfolist
        end

        def deserialize(params)
          @EngineType = params['EngineType']
          @EngineVersion = params['EngineVersion']
          @EngineProductVersion = params['EngineProductVersion']
          @EngineRegion = params['EngineRegion']
          @EngineName = params['EngineName']
          @TradeType = params['TradeType']
          @EngineResourceSpec = params['EngineResourceSpec']
          @EngineNodeNum = params['EngineNodeNum']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['ApolloEnvParams'].nil?
            @ApolloEnvParams = []
            params['ApolloEnvParams'].each do |i|
              apolloenvparam_tmp = ApolloEnvParam.new
              apolloenvparam_tmp.deserialize(i)
              @ApolloEnvParams << apolloenvparam_tmp
            end
          end
          unless params['EngineTags'].nil?
            @EngineTags = []
            params['EngineTags'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @EngineTags << instancetaginfo_tmp
            end
          end
          unless params['EngineAdmin'].nil?
            @EngineAdmin = EngineAdmin.new
            @EngineAdmin.deserialize(params['EngineAdmin'])
          end
          @PrepaidPeriod = params['PrepaidPeriod']
          @PrepaidRenewFlag = params['PrepaidRenewFlag']
          unless params['EngineRegionInfos'].nil?
            @EngineRegionInfos = []
            params['EngineRegionInfos'].each do |i|
              engineregioninfo_tmp = EngineRegionInfo.new
              engineregioninfo_tmp.deserialize(i)
              @EngineRegionInfos << engineregioninfo_tmp
            end
          end
          @StorageType = params['StorageType']
          @StorageCapacity = params['StorageCapacity']
          unless params['StorageOption'].nil?
            @StorageOption = []
            params['StorageOption'].each do |i|
              storageoption_tmp = StorageOption.new
              storageoption_tmp.deserialize(i)
              @StorageOption << storageoption_tmp
            end
          end
          @AffinityConstraint = params['AffinityConstraint']
          @ZoneIds = params['ZoneIds']
          @EngineRegionTag = params['EngineRegionTag']
          unless params['ZooKeeperConfigInfoList'].nil?
            @ZooKeeperConfigInfoList = []
            params['ZooKeeperConfigInfoList'].each do |i|
              zookeeperconfiginfo_tmp = ZooKeeperConfigInfo.new
              zookeeperconfiginfo_tmp.deserialize(i)
              @ZooKeeperConfigInfoList << zookeeperconfiginfo_tmp
            end
          end
        end
      end

      # CreateEngine返回参数结构体
      class CreateEngineResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>引擎实例 ID</p>
        # @type InstanceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :RequestId

        def initialize(instanceid=nil, requestid=nil)
          @InstanceId = instanceid
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @RequestId = params['RequestId']
        end
      end

      # 创建云原生网关服务结果
      class CreateGatewayServiceResult < TencentCloud::Common::AbstractModel
        # @param ServiceId: 网关服务ID
        # @type ServiceId: String

        attr_accessor :ServiceId

        def initialize(serviceid=nil)
          @ServiceId = serviceid
        end

        def deserialize(params)
          @ServiceId = params['ServiceId']
        end
      end

      # CreateGovernanceAlias请求参数结构体
      class CreateGovernanceAliasRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param Alias: 服务别名
        # @type Alias: String
        # @param AliasNamespace: 服务别名命名空间
        # @type AliasNamespace: String
        # @param Service: 服务别名所指向的服务名
        # @type Service: String
        # @param Namespace: 服务别名所指向的命名空间
        # @type Namespace: String
        # @param Comment: 服务别名描述
        # @type Comment: String

        attr_accessor :InstanceId, :Alias, :AliasNamespace, :Service, :Namespace, :Comment

        def initialize(instanceid=nil, _alias=nil, aliasnamespace=nil, service=nil, namespace=nil, comment=nil)
          @InstanceId = instanceid
          @Alias = _alias
          @AliasNamespace = aliasnamespace
          @Service = service
          @Namespace = namespace
          @Comment = comment
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Alias = params['Alias']
          @AliasNamespace = params['AliasNamespace']
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Comment = params['Comment']
        end
      end

      # CreateGovernanceAlias返回参数结构体
      class CreateGovernanceAliasResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建是否成功。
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

      # CreateGovernanceInstances请求参数结构体
      class CreateGovernanceInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>tse实例id。</p>
        # @type InstanceId: String
        # @param GovernanceInstances: <p>服务实例信息。</p>
        # @type GovernanceInstances: Array

        attr_accessor :InstanceId, :GovernanceInstances

        def initialize(instanceid=nil, governanceinstances=nil)
          @InstanceId = instanceid
          @GovernanceInstances = governanceinstances
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceInstances'].nil?
            @GovernanceInstances = []
            params['GovernanceInstances'].each do |i|
              governanceinstanceinput_tmp = GovernanceInstanceInput.new
              governanceinstanceinput_tmp.deserialize(i)
              @GovernanceInstances << governanceinstanceinput_tmp
            end
          end
        end
      end

      # CreateGovernanceInstances返回参数结构体
      class CreateGovernanceInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>创建是否成功。</p>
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

      # CreateGovernanceLaneGroups请求参数结构体
      class CreateGovernanceLaneGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param LaneGroups: 泳道组规则列表
        # @type LaneGroups: Array

        attr_accessor :InstanceId, :LaneGroups

        def initialize(instanceid=nil, lanegroups=nil)
          @InstanceId = instanceid
          @LaneGroups = lanegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['LaneGroups'].nil?
            @LaneGroups = []
            params['LaneGroups'].each do |i|
              governancelanegroup_tmp = GovernanceLaneGroup.new
              governancelanegroup_tmp.deserialize(i)
              @LaneGroups << governancelanegroup_tmp
            end
          end
        end
      end

      # CreateGovernanceLaneGroups返回参数结构体
      class CreateGovernanceLaneGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否创建成功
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

      # CreateGovernanceNamespaces请求参数结构体
      class CreateGovernanceNamespacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例id。
        # @type InstanceId: String
        # @param GovernanceNamespaces: 命名空间信息。
        # @type GovernanceNamespaces: Array

        attr_accessor :InstanceId, :GovernanceNamespaces

        def initialize(instanceid=nil, governancenamespaces=nil)
          @InstanceId = instanceid
          @GovernanceNamespaces = governancenamespaces
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceNamespaces'].nil?
            @GovernanceNamespaces = []
            params['GovernanceNamespaces'].each do |i|
              governancenamespaceinput_tmp = GovernanceNamespaceInput.new
              governancenamespaceinput_tmp.deserialize(i)
              @GovernanceNamespaces << governancenamespaceinput_tmp
            end
          end
        end
      end

      # CreateGovernanceNamespaces返回参数结构体
      class CreateGovernanceNamespacesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 操作是否成功。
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

      # CreateGovernanceServices请求参数结构体
      class CreateGovernanceServicesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例 id。
        # @type InstanceId: String
        # @param GovernanceServices: 服务信息。
        # @type GovernanceServices: Array

        attr_accessor :InstanceId, :GovernanceServices

        def initialize(instanceid=nil, governanceservices=nil)
          @InstanceId = instanceid
          @GovernanceServices = governanceservices
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceServices'].nil?
            @GovernanceServices = []
            params['GovernanceServices'].each do |i|
              governanceserviceinput_tmp = GovernanceServiceInput.new
              governanceserviceinput_tmp.deserialize(i)
              @GovernanceServices << governanceserviceinput_tmp
            end
          end
        end
      end

      # CreateGovernanceServices返回参数结构体
      class CreateGovernanceServicesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建是否成功。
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

      # CreateNativeGatewayServerGroup请求参数结构体
      class CreateNativeGatewayServerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id。
        # 只支持后付费实例
        # @type GatewayId: String
        # @param Name: 网关分组名
        # @type Name: String
        # @param NodeConfig: 节点配置
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`
        # @param SubnetId: 子网id
        # @type SubnetId: String
        # @param Description: 描述信息
        # @type Description: String
        # @param InternetMaxBandwidthOut: 公网带宽信息
        # @type InternetMaxBandwidthOut: Integer
        # @param InternetConfig: 公网配置。
        # @type InternetConfig: :class:`Tencentcloud::Tse.v20201207.models.InternetConfig`

        attr_accessor :GatewayId, :Name, :NodeConfig, :SubnetId, :Description, :InternetMaxBandwidthOut, :InternetConfig

        def initialize(gatewayid=nil, name=nil, nodeconfig=nil, subnetid=nil, description=nil, internetmaxbandwidthout=nil, internetconfig=nil)
          @GatewayId = gatewayid
          @Name = name
          @NodeConfig = nodeconfig
          @SubnetId = subnetid
          @Description = description
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @InternetConfig = internetconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
          @SubnetId = params['SubnetId']
          @Description = params['Description']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          unless params['InternetConfig'].nil?
            @InternetConfig = InternetConfig.new
            @InternetConfig.deserialize(params['InternetConfig'])
          end
        end
      end

      # CreateNativeGatewayServerGroup返回参数结构体
      class CreateNativeGatewayServerGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: 网关分组创建信息
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CreateCloudNativeAPIGatewayServerGroupResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CreateCloudNativeAPIGatewayServerGroupResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateNativeGatewayServiceSource请求参数结构体
      class CreateNativeGatewayServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayID: 网关实例ID
        # @type GatewayID: String
        # @param SourceType: 服务来源类型，参考值：
        # - TSE-Nacos
        # - TSE-Consul
        # - TSE-PolarisMesh
        # - Customer-Nacos
        # - Customer-Consul
        # - Customer-PolarisMesh
        # - TSF
        # - TKE
        # - EKS
        # - PrivateDNS
        # - Customer-DNS
        # @type SourceType: String
        # @param SourceID: 服务来源实例ID，当SourceType的值不为PrivateDNS或Customer-DNS时，必填
        # @type SourceID: String
        # @param SourceName: 服务来源实例名称，当SourceType的值不为PrivateDNS时，必填
        # @type SourceName: String
        # @param SourceInfo: 服务来源实例额外信息
        # @type SourceInfo: :class:`Tencentcloud::Tse.v20201207.models.SourceInfo`

        attr_accessor :GatewayID, :SourceType, :SourceID, :SourceName, :SourceInfo

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil, sourcename=nil, sourceinfo=nil)
          @GatewayID = gatewayid
          @SourceType = sourcetype
          @SourceID = sourceid
          @SourceName = sourcename
          @SourceInfo = sourceinfo
        end

        def deserialize(params)
          @GatewayID = params['GatewayID']
          @SourceType = params['SourceType']
          @SourceID = params['SourceID']
          @SourceName = params['SourceName']
          unless params['SourceInfo'].nil?
            @SourceInfo = SourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
        end
      end

      # CreateNativeGatewayServiceSource返回参数结构体
      class CreateNativeGatewayServiceSourceResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建是否成功
        # @type Result: Boolean
        # @param SourceID: 服务来源ID
        # @type SourceID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :SourceID, :RequestId

        def initialize(result=nil, sourceid=nil, requestid=nil)
          @Result = result
          @SourceID = sourceid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @SourceID = params['SourceID']
          @RequestId = params['RequestId']
        end
      end

      # CreateOrModifyCloudNativeAPIGatewayCORS请求参数结构体
      class CreateOrModifyCloudNativeAPIGatewayCORSRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceType: 跨域插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String
        # @param Enabled: 是否启用插件
        # @type Enabled: Boolean
        # @param Origins: 跨域 Access-Control-Allow-Origin
        # @type Origins: Array
        # @param Headers: 跨域 Access-Control-Allow-Headers header
        # @type Headers: Array
        # @param Methods: 跨域 Access-Control-Allow-Methods
        # @type Methods: Array
        # @param ExposedHeaders: 跨域 Access-Control-Expose-Headers
        # @type ExposedHeaders: Array
        # @param MaxAge: preflight 请求缓存时间
        # @type MaxAge: Integer
        # @param Credentials: 跨域 Access-Control-Allow-Credentials
        # @type Credentials: Boolean
        # @param PreFlightContinue: 是否把OPTIONS请求透传后端
        # @type PreFlightContinue: Boolean

        attr_accessor :GatewayId, :SourceType, :SourceId, :Enabled, :Origins, :Headers, :Methods, :ExposedHeaders, :MaxAge, :Credentials, :PreFlightContinue

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil, enabled=nil, origins=nil, headers=nil, methods=nil, exposedheaders=nil, maxage=nil, credentials=nil, preflightcontinue=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
          @Enabled = enabled
          @Origins = origins
          @Headers = headers
          @Methods = methods
          @ExposedHeaders = exposedheaders
          @MaxAge = maxage
          @Credentials = credentials
          @PreFlightContinue = preflightcontinue
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
          @Enabled = params['Enabled']
          @Origins = params['Origins']
          @Headers = params['Headers']
          @Methods = params['Methods']
          @ExposedHeaders = params['ExposedHeaders']
          @MaxAge = params['MaxAge']
          @Credentials = params['Credentials']
          @PreFlightContinue = params['PreFlightContinue']
        end
      end

      # CreateOrModifyCloudNativeAPIGatewayCORS返回参数结构体
      class CreateOrModifyCloudNativeAPIGatewayCORSResponse < TencentCloud::Common::AbstractModel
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

      # CreateOrModifyCloudNativeAPIGatewayIPRestriction请求参数结构体
      class CreateOrModifyCloudNativeAPIGatewayIPRestrictionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String
        # @param Enabled: 是否启用插件
        # @type Enabled: Boolean
        # @param RestrictionType: 访问控制类型：whiteList｜blackList
        # @type RestrictionType: String
        # @param AddressList: cidr｜ip
        # @type AddressList: Array

        attr_accessor :GatewayId, :SourceType, :SourceId, :Enabled, :RestrictionType, :AddressList

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil, enabled=nil, restrictiontype=nil, addresslist=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
          @Enabled = enabled
          @RestrictionType = restrictiontype
          @AddressList = addresslist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
          @Enabled = params['Enabled']
          @RestrictionType = params['RestrictionType']
          @AddressList = params['AddressList']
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

      # CreateOrUpdateConfigFileAndRelease请求参数结构体
      class CreateOrUpdateConfigFileAndReleaseRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param ConfigFilePublishInfo: 配置文件列表详情
        # @type ConfigFilePublishInfo: :class:`Tencentcloud::Tse.v20201207.models.ConfigFilePublishInfo`
        # @param StrictEnable: 控制开启校验配置版本是否已经存在
        # @type StrictEnable: Boolean

        attr_accessor :InstanceId, :ConfigFilePublishInfo, :StrictEnable

        def initialize(instanceid=nil, configfilepublishinfo=nil, strictenable=nil)
          @InstanceId = instanceid
          @ConfigFilePublishInfo = configfilepublishinfo
          @StrictEnable = strictenable
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFilePublishInfo'].nil?
            @ConfigFilePublishInfo = ConfigFilePublishInfo.new
            @ConfigFilePublishInfo.deserialize(params['ConfigFilePublishInfo'])
          end
          @StrictEnable = params['StrictEnable']
        end
      end

      # CreateOrUpdateConfigFileAndRelease返回参数结构体
      class CreateOrUpdateConfigFileAndReleaseResponse < TencentCloud::Common::AbstractModel
        # @param Result: 操作是否成功
        # @type Result: Boolean
        # @param ConfigFileReleaseId: 配置发布Id
        # @type ConfigFileReleaseId: String
        # @param ConfigFileId: 配置文件Id
        # @type ConfigFileId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :ConfigFileReleaseId, :ConfigFileId, :RequestId

        def initialize(result=nil, configfilereleaseid=nil, configfileid=nil, requestid=nil)
          @Result = result
          @ConfigFileReleaseId = configfilereleaseid
          @ConfigFileId = configfileid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @ConfigFileReleaseId = params['ConfigFileReleaseId']
          @ConfigFileId = params['ConfigFileId']
          @RequestId = params['RequestId']
        end
      end

      # 创建kong客户端公网结果
      class CreatePublicNetworkResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param GroupId: 分组ID
        # @type GroupId: String
        # @param NetworkId: 客户端公网网络ID
        # @type NetworkId: String

        attr_accessor :GatewayId, :GroupId, :NetworkId

        def initialize(gatewayid=nil, groupid=nil, networkid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @NetworkId = networkid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @NetworkId = params['NetworkId']
        end
      end

      # CreateWafDomains请求参数结构体
      class CreateWafDomainsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Domains: WAF 防护域名列表
        # @type Domains: Array

        attr_accessor :GatewayId, :Domains

        def initialize(gatewayid=nil, domains=nil)
          @GatewayId = gatewayid
          @Domains = domains
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Domains = params['Domains']
        end
      end

      # CreateWafDomains返回参数结构体
      class CreateWafDomainsResponse < TencentCloud::Common::AbstractModel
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
        # @type FieldMapping: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFieldMapping`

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
        # @type FieldMapping: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFieldMappingInput`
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
        # @type FieldMapping: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFieldMappingPatch`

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
        # @type ServiceConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailServiceConfig`
        # @param AuthConfig: <p>审核引擎鉴权的脱敏视图，仅返回鉴权类型、Header 名和密钥存在状态，不返回 ApiKey。</p>
        # @type AuthConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailAuthConfig`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailDecisionConfig`
        # @param BehaviorConfig: <p>处理行为配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailBehaviorConfig`
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFilterConfig`
        # @param Scope: <p>生效范围</p>
        # @type Scope: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailScope`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DeleteAIGWCustomGuardrailPolicyResult`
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

      # DeleteAutoScalerResourceStrategy请求参数结构体
      class DeleteAutoScalerResourceStrategyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String

        attr_accessor :GatewayId, :StrategyId

        def initialize(gatewayid=nil, strategyid=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
        end
      end

      # DeleteAutoScalerResourceStrategy返回参数结构体
      class DeleteAutoScalerResourceStrategyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayCORS请求参数结构体
      class DeleteCloudNativeAPIGatewayCORSRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceType: 跨域插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String

        attr_accessor :GatewayId, :SourceType, :SourceId

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
        end
      end

      # DeleteCloudNativeAPIGatewayCORS返回参数结构体
      class DeleteCloudNativeAPIGatewayCORSResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayCanaryRule请求参数结构体
      class DeleteCloudNativeAPIGatewayCanaryRuleRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 ID
        # @type GatewayId: String
        # @param ServiceId: 服务 ID
        # @type ServiceId: String
        # @param Priority: 优先级
        # @type Priority: Integer
        # @param PriorityList: 优先级列表，如果配置了此参数，将以此参数为准，忽略Priority参数
        # @type PriorityList: Array

        attr_accessor :GatewayId, :ServiceId, :Priority, :PriorityList

        def initialize(gatewayid=nil, serviceid=nil, priority=nil, prioritylist=nil)
          @GatewayId = gatewayid
          @ServiceId = serviceid
          @Priority = priority
          @PriorityList = prioritylist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceId = params['ServiceId']
          @Priority = params['Priority']
          @PriorityList = params['PriorityList']
        end
      end

      # DeleteCloudNativeAPIGatewayCanaryRule返回参数结构体
      class DeleteCloudNativeAPIGatewayCanaryRuleResponse < TencentCloud::Common::AbstractModel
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
        # @param ConsumerGroupId: 消费者组ID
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
        # @param ConsumerId: 消费者ID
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
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String

        attr_accessor :GatewayId, :SourceType, :SourceId

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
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

      # DeleteCloudNativeAPIGatewayPublicNetwork请求参数结构体
      class DeleteCloudNativeAPIGatewayPublicNetworkRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 分组id，kong类型时必填
        # @type GroupId: String
        # @param InternetAddressVersion: 公网类型
        # - IPV4 （默认值）
        # - IPV6
        # @type InternetAddressVersion: String
        # @param Vip: 公网ip，存在多个公网时必填
        # @type Vip: String

        attr_accessor :GatewayId, :GroupId, :InternetAddressVersion, :Vip

        def initialize(gatewayid=nil, groupid=nil, internetaddressversion=nil, vip=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @InternetAddressVersion = internetaddressversion
          @Vip = vip
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @InternetAddressVersion = params['InternetAddressVersion']
          @Vip = params['Vip']
        end
      end

      # DeleteCloudNativeAPIGatewayPublicNetwork返回参数结构体
      class DeleteCloudNativeAPIGatewayPublicNetworkResponse < TencentCloud::Common::AbstractModel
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DeleteCloudNativeAPIGatewayResult`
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

      # DeleteCloudNativeAPIGatewayRouteRateLimit请求参数结构体
      class DeleteCloudNativeAPIGatewayRouteRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关Id
        # @type GatewayId: String
        # @param Id: 路由Id，或路由名称。
        # 不支持“未命名”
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

      # DeleteCloudNativeAPIGatewayRouteRateLimit返回参数结构体
      class DeleteCloudNativeAPIGatewayRouteRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayRoute请求参数结构体
      class DeleteCloudNativeAPIGatewayRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 路由的ID或名字，不支持名称“未命名”
        # @type Name: String

        attr_accessor :GatewayId, :Name

        def initialize(gatewayid=nil, name=nil)
          @GatewayId = gatewayid
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
        end
      end

      # DeleteCloudNativeAPIGatewayRoute返回参数结构体
      class DeleteCloudNativeAPIGatewayRouteResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayServiceRateLimit请求参数结构体
      class DeleteCloudNativeAPIGatewayServiceRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关Id
        # @type GatewayId: String
        # @param Name: 服务名称，或服务ID
        # @type Name: String

        attr_accessor :GatewayId, :Name

        def initialize(gatewayid=nil, name=nil)
          @GatewayId = gatewayid
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
        end
      end

      # DeleteCloudNativeAPIGatewayServiceRateLimit返回参数结构体
      class DeleteCloudNativeAPIGatewayServiceRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudNativeAPIGatewayService请求参数结构体
      class DeleteCloudNativeAPIGatewayServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名字，服务ID
        # @type Name: String
        # @param DeleteRoutes: 是否同步删除服务上绑定的路由
        # @type DeleteRoutes: Boolean

        attr_accessor :GatewayId, :Name, :DeleteRoutes

        def initialize(gatewayid=nil, name=nil, deleteroutes=nil)
          @GatewayId = gatewayid
          @Name = name
          @DeleteRoutes = deleteroutes
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @DeleteRoutes = params['DeleteRoutes']
        end
      end

      # DeleteCloudNativeAPIGatewayService返回参数结构体
      class DeleteCloudNativeAPIGatewayServiceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConfigFileGroup请求参数结构体
      class DeleteConfigFileGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例 id。
        # @type InstanceId: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 组
        # @type Group: String

        attr_accessor :InstanceId, :Namespace, :Group

        def initialize(instanceid=nil, namespace=nil, group=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
        end
      end

      # DeleteConfigFileGroup返回参数结构体
      class DeleteConfigFileGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否删除成功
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

      # DeleteConfigFileReleases请求参数结构体
      class DeleteConfigFileReleasesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param ConfigFileReleases: 待删除配置发布详情
        # @type ConfigFileReleases: Array

        attr_accessor :InstanceId, :ConfigFileReleases

        def initialize(instanceid=nil, configfilereleases=nil)
          @InstanceId = instanceid
          @ConfigFileReleases = configfilereleases
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFileReleases'].nil?
            @ConfigFileReleases = []
            params['ConfigFileReleases'].each do |i|
              configfilereleasedeletion_tmp = ConfigFileReleaseDeletion.new
              configfilereleasedeletion_tmp.deserialize(i)
              @ConfigFileReleases << configfilereleasedeletion_tmp
            end
          end
        end
      end

      # DeleteConfigFileReleases返回参数结构体
      class DeleteConfigFileReleasesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 删除配置发布结果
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

      # DeleteConfigFiles请求参数结构体
      class DeleteConfigFilesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 配置分组名称
        # @type Group: String
        # @param Name: 配置文件名称
        # @type Name: String
        # @param Id: 配置文件Id
        # @type Id: String

        attr_accessor :InstanceId, :Namespace, :Group, :Name, :Id

        def initialize(instanceid=nil, namespace=nil, group=nil, name=nil, id=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @Name = name
          @Id = id
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Name = params['Name']
          @Id = params['Id']
        end
      end

      # DeleteConfigFiles返回参数结构体
      class DeleteConfigFilesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 修改是否成功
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

      # DeleteEngine请求参数结构体
      class DeleteEngineRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例 ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DeleteEngine返回参数结构体
      class DeleteEngineResponse < TencentCloud::Common::AbstractModel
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

      # DeleteGovernanceAliases请求参数结构体
      class DeleteGovernanceAliasesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param GovernanceAliases: 服务别名列表
        # @type GovernanceAliases: Array

        attr_accessor :InstanceId, :GovernanceAliases

        def initialize(instanceid=nil, governancealiases=nil)
          @InstanceId = instanceid
          @GovernanceAliases = governancealiases
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceAliases'].nil?
            @GovernanceAliases = []
            params['GovernanceAliases'].each do |i|
              governancealias_tmp = GovernanceAlias.new
              governancealias_tmp.deserialize(i)
              @GovernanceAliases << governancealias_tmp
            end
          end
        end
      end

      # DeleteGovernanceAliases返回参数结构体
      class DeleteGovernanceAliasesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建是否成功。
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

      # DeleteGovernanceInstancesByHost请求参数结构体
      class DeleteGovernanceInstancesByHostRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param GovernanceInstances: 要删除的服务实例信息。
        # @type GovernanceInstances: Array

        attr_accessor :InstanceId, :GovernanceInstances

        def initialize(instanceid=nil, governanceinstances=nil)
          @InstanceId = instanceid
          @GovernanceInstances = governanceinstances
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceInstances'].nil?
            @GovernanceInstances = []
            params['GovernanceInstances'].each do |i|
              governanceinstanceupdate_tmp = GovernanceInstanceUpdate.new
              governanceinstanceupdate_tmp.deserialize(i)
              @GovernanceInstances << governanceinstanceupdate_tmp
            end
          end
        end
      end

      # DeleteGovernanceInstancesByHost返回参数结构体
      class DeleteGovernanceInstancesByHostResponse < TencentCloud::Common::AbstractModel
        # @param Result: 操作是否成功。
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

      # DeleteGovernanceInstances请求参数结构体
      class DeleteGovernanceInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param GovernanceInstances: 要删除的服务实例信息。
        # @type GovernanceInstances: Array

        attr_accessor :InstanceId, :GovernanceInstances

        def initialize(instanceid=nil, governanceinstances=nil)
          @InstanceId = instanceid
          @GovernanceInstances = governanceinstances
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceInstances'].nil?
            @GovernanceInstances = []
            params['GovernanceInstances'].each do |i|
              governanceinstanceupdate_tmp = GovernanceInstanceUpdate.new
              governanceinstanceupdate_tmp.deserialize(i)
              @GovernanceInstances << governanceinstanceupdate_tmp
            end
          end
        end
      end

      # DeleteGovernanceInstances返回参数结构体
      class DeleteGovernanceInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 操作是否成功。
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

      # 泳道组
      class DeleteGovernanceLaneGroup < TencentCloud::Common::AbstractModel
        # @param Name: 泳道名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param ID: 泳道组ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: String
        # @param TrafficEntries: 泳道入口服务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrafficEntries: Array
        # @param Destinations: 泳道服务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Destinations: Array
        # @param Description: 泳道组描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Revision: 规则内容摘要
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Revision: String
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param Consistency: 规则一致性状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Consistency: String
        # @param Rules: 泳道规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rules: Array

        attr_accessor :Name, :ID, :TrafficEntries, :Destinations, :Description, :Revision, :CreateTime, :ModifyTime, :Consistency, :Rules

        def initialize(name=nil, id=nil, trafficentries=nil, destinations=nil, description=nil, revision=nil, createtime=nil, modifytime=nil, consistency=nil, rules=nil)
          @Name = name
          @ID = id
          @TrafficEntries = trafficentries
          @Destinations = destinations
          @Description = description
          @Revision = revision
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Consistency = consistency
          @Rules = rules
        end

        def deserialize(params)
          @Name = params['Name']
          @ID = params['ID']
          unless params['TrafficEntries'].nil?
            @TrafficEntries = []
            params['TrafficEntries'].each do |i|
              lanetrafficentry_tmp = LaneTrafficEntry.new
              lanetrafficentry_tmp.deserialize(i)
              @TrafficEntries << lanetrafficentry_tmp
            end
          end
          unless params['Destinations'].nil?
            @Destinations = []
            params['Destinations'].each do |i|
              governanceservicedestination_tmp = GovernanceServiceDestination.new
              governanceservicedestination_tmp.deserialize(i)
              @Destinations << governanceservicedestination_tmp
            end
          end
          @Description = params['Description']
          @Revision = params['Revision']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Consistency = params['Consistency']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              governancelanerule_tmp = GovernanceLaneRule.new
              governancelanerule_tmp.deserialize(i)
              @Rules << governancelanerule_tmp
            end
          end
        end
      end

      # DeleteGovernanceLaneGroups请求参数结构体
      class DeleteGovernanceLaneGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param LaneGroups: 泳道组规则列表
        # @type LaneGroups: Array

        attr_accessor :InstanceId, :LaneGroups

        def initialize(instanceid=nil, lanegroups=nil)
          @InstanceId = instanceid
          @LaneGroups = lanegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['LaneGroups'].nil?
            @LaneGroups = []
            params['LaneGroups'].each do |i|
              deletegovernancelanegroup_tmp = DeleteGovernanceLaneGroup.new
              deletegovernancelanegroup_tmp.deserialize(i)
              @LaneGroups << deletegovernancelanegroup_tmp
            end
          end
        end
      end

      # DeleteGovernanceLaneGroups返回参数结构体
      class DeleteGovernanceLaneGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否创建成功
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

      # DeleteGovernanceNamespaces请求参数结构体
      class DeleteGovernanceNamespacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例 id。
        # @type InstanceId: String
        # @param GovernanceNamespaces: 命名空间信息。
        # @type GovernanceNamespaces: Array

        attr_accessor :InstanceId, :GovernanceNamespaces

        def initialize(instanceid=nil, governancenamespaces=nil)
          @InstanceId = instanceid
          @GovernanceNamespaces = governancenamespaces
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceNamespaces'].nil?
            @GovernanceNamespaces = []
            params['GovernanceNamespaces'].each do |i|
              governancenamespaceinput_tmp = GovernanceNamespaceInput.new
              governancenamespaceinput_tmp.deserialize(i)
              @GovernanceNamespaces << governancenamespaceinput_tmp
            end
          end
        end
      end

      # DeleteGovernanceNamespaces返回参数结构体
      class DeleteGovernanceNamespacesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 删除是否成功。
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

      # DeleteGovernanceServices请求参数结构体
      class DeleteGovernanceServicesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param GovernanceServices: 服务信息。
        # @type GovernanceServices: Array

        attr_accessor :InstanceId, :GovernanceServices

        def initialize(instanceid=nil, governanceservices=nil)
          @InstanceId = instanceid
          @GovernanceServices = governanceservices
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceServices'].nil?
            @GovernanceServices = []
            params['GovernanceServices'].each do |i|
              governanceserviceinput_tmp = GovernanceServiceInput.new
              governanceserviceinput_tmp.deserialize(i)
              @GovernanceServices << governanceserviceinput_tmp
            end
          end
        end
      end

      # DeleteGovernanceServices返回参数结构体
      class DeleteGovernanceServicesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 删除服务结果。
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

      # DeleteNativeGatewayServerGroup请求参数结构体
      class DeleteNativeGatewayServerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id。
        # 只支持后付费实例
        # @type GatewayId: String
        # @param GroupId: 网关分组id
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

      # DeleteNativeGatewayServerGroup返回参数结构体
      class DeleteNativeGatewayServerGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: 删除信息
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DeleteNativeGatewayServerGroupResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DeleteNativeGatewayServerGroupResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除网关实例结果
      class DeleteNativeGatewayServerGroupResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param GroupId: 网关分组id
        # @type GroupId: String
        # @param Status: 删除状态
        # @type Status: String
        # @param TaskId: 任务ID
        # @type TaskId: String

        attr_accessor :GatewayId, :GroupId, :Status, :TaskId

        def initialize(gatewayid=nil, groupid=nil, status=nil, taskid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @Status = status
          @TaskId = taskid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @Status = params['Status']
          @TaskId = params['TaskId']
        end
      end

      # DeleteNativeGatewayServiceSource请求参数结构体
      class DeleteNativeGatewayServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayID: 网关实例 ID
        # @type GatewayID: String
        # @param SourceID: 服务来源实例 ID
        # @type SourceID: String

        attr_accessor :GatewayID, :SourceID

        def initialize(gatewayid=nil, sourceid=nil)
          @GatewayID = gatewayid
          @SourceID = sourceid
        end

        def deserialize(params)
          @GatewayID = params['GatewayID']
          @SourceID = params['SourceID']
        end
      end

      # DeleteNativeGatewayServiceSource返回参数结构体
      class DeleteNativeGatewayServiceSourceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteWafDomains请求参数结构体
      class DeleteWafDomainsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Domains: WAF 防护域名列表
        # @type Domains: Array

        attr_accessor :GatewayId, :Domains

        def initialize(gatewayid=nil, domains=nil)
          @GatewayId = gatewayid
          @Domains = domains
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Domains = params['Domains']
        end
      end

      # DeleteWafDomains返回参数结构体
      class DeleteWafDomainsResponse < TencentCloud::Common::AbstractModel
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeAIGWCustomGuardrailBindableResourcesResult`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeAIGWCustomGuardrailCapabilitiesResult`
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
        # @type Limits: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailCapabilityLimits`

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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeAIGWCustomGuardrailHitsResult`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeAIGWCustomGuardrailPolicyListResult`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeAIGWCustomGuardrailPolicyResult`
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
        # @type ServiceConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailServiceConfig`
        # @param AuthConfig: <p>审核引擎鉴权的脱敏视图，仅返回鉴权类型、Header 名和密钥存在状态，不返回 ApiKey。</p>
        # @type AuthConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailAuthConfig`
        # @param DecisionConfig: <p>审核响应判定配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailDecisionConfig`
        # @param BehaviorConfig: <p>处理行为配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailBehaviorConfig`
        # @param FilterConfig: <p>过滤与采样配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFilterConfig`
        # @param Scope: <p>生效范围</p>
        # @type Scope: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailScope`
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

      # DescribeAllConfigFileTemplates请求参数结构体
      class DescribeAllConfigFileTemplatesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAllConfigFileTemplates返回参数结构体
      class DescribeAllConfigFileTemplatesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 数据总数量
        # @type TotalCount: Integer
        # @param ConfigFileTemplates: 配置文件模板列表
        # @type ConfigFileTemplates: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConfigFileTemplates, :RequestId

        def initialize(totalcount=nil, configfiletemplates=nil, requestid=nil)
          @TotalCount = totalcount
          @ConfigFileTemplates = configfiletemplates
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConfigFileTemplates'].nil?
            @ConfigFileTemplates = []
            params['ConfigFileTemplates'].each do |i|
              configfiletemplate_tmp = ConfigFileTemplate.new
              configfiletemplate_tmp.deserialize(i)
              @ConfigFileTemplates << configfiletemplate_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoScalerResourceStrategies请求参数结构体
      class DescribeAutoScalerResourceStrategiesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String

        attr_accessor :GatewayId, :StrategyId

        def initialize(gatewayid=nil, strategyid=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
        end
      end

      # DescribeAutoScalerResourceStrategies返回参数结构体
      class DescribeAutoScalerResourceStrategiesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生API网关实例弹性伸缩策略列表响应结果。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ListCloudNativeAPIGatewayStrategyResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ListCloudNativeAPIGatewayStrategyResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAutoScalerResourceStrategyBindingGroups请求参数结构体
      class DescribeAutoScalerResourceStrategyBindingGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param Offset: 查询偏移量
        # @type Offset: Integer
        # @param Limit: 查询数量限制
        # @type Limit: Integer

        attr_accessor :GatewayId, :StrategyId, :Offset, :Limit

        def initialize(gatewayid=nil, strategyid=nil, offset=nil, limit=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeAutoScalerResourceStrategyBindingGroups返回参数结构体
      class DescribeAutoScalerResourceStrategyBindingGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 云原生API网关实例策略绑定网关分组列表响应结果
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ListCloudNativeAPIGatewayStrategyBindingGroupInfoResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ListCloudNativeAPIGatewayStrategyBindingGroupInfoResult.new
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
        # @param Result: <p>无</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongServiceWithRoutes`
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

      # DescribeCloudNativeAPIGatewayCORS请求参数结构体
      class DescribeCloudNativeAPIGatewayCORSRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param SourceType: 跨域插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String

        attr_accessor :GatewayId, :SourceType, :SourceId

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
        end
      end

      # DescribeCloudNativeAPIGatewayCORS返回参数结构体
      class DescribeCloudNativeAPIGatewayCORSResponse < TencentCloud::Common::AbstractModel
        # @param Result: 出参
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeKongCORSResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeKongCORSResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayCanaryRules请求参数结构体
      class DescribeCloudNativeAPIGatewayCanaryRulesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param ServiceId: <p>服务 ID</p>
        # @type ServiceId: String
        # @param RuleType: <p>灰度规则类别 Standard｜Lane</p>
        # @type RuleType: String
        # @param Limit: <p>列表数量</p>
        # @type Limit: Integer
        # @param Offset: <p>列表offset</p>
        # @type Offset: Integer
        # @param OrderField: <p>排序参数</p><p>枚举值：</p><ul><li>Priority： 优先级</li></ul>
        # @type OrderField: String
        # @param OrderType: <p>排序方式</p><p>枚举值：</p><ul><li>DESC： 降序</li><li>ASC： 升序</li></ul>
        # @type OrderType: String
        # @param Filters: <p>过滤条件，多个过滤条件之间是与的关系，支持 Header,Query,Body,Cookie,System,Method,Path,ServiceID,ServiceName</p>
        # @type Filters: Array

        attr_accessor :GatewayId, :ServiceId, :RuleType, :Limit, :Offset, :OrderField, :OrderType, :Filters

        def initialize(gatewayid=nil, serviceid=nil, ruletype=nil, limit=nil, offset=nil, orderfield=nil, ordertype=nil, filters=nil)
          @GatewayId = gatewayid
          @ServiceId = serviceid
          @RuleType = ruletype
          @Limit = limit
          @Offset = offset
          @OrderField = orderfield
          @OrderType = ordertype
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceId = params['ServiceId']
          @RuleType = params['RuleType']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @OrderField = params['OrderField']
          @OrderType = params['OrderType']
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

      # DescribeCloudNativeAPIGatewayCanaryRules返回参数结构体
      class DescribeCloudNativeAPIGatewayCanaryRulesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>灰度规则列表</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CloudAPIGatewayCanaryRuleList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CloudAPIGatewayCanaryRuleList.new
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
        # @param Result: 无
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongCertificate`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongCertificatesList`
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

      # DescribeCloudNativeAPIGatewayConfig请求参数结构体
      class DescribeCloudNativeAPIGatewayConfigRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 分组id，不填时为默认分组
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

      # DescribeCloudNativeAPIGatewayConfig返回参数结构体
      class DescribeCloudNativeAPIGatewayConfigResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生API网关响应结果。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeCloudNativeAPIGatewayConfigResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeCloudNativeAPIGatewayConfigResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取云原生API网关实例网络配置结果。
      class DescribeCloudNativeAPIGatewayConfigResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID。
        # @type GatewayId: String
        # @param ConfigList: 分组网络配置列表。
        # @type ConfigList: Array
        # @param GroupSubnetId: 分组子网信息
        # @type GroupSubnetId: String
        # @param GroupVpcId: 分组VPC信息
        # @type GroupVpcId: String
        # @param GroupId: 分组ID
        # @type GroupId: String

        attr_accessor :GatewayId, :ConfigList, :GroupSubnetId, :GroupVpcId, :GroupId

        def initialize(gatewayid=nil, configlist=nil, groupsubnetid=nil, groupvpcid=nil, groupid=nil)
          @GatewayId = gatewayid
          @ConfigList = configlist
          @GroupSubnetId = groupsubnetid
          @GroupVpcId = groupvpcid
          @GroupId = groupid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          unless params['ConfigList'].nil?
            @ConfigList = []
            params['ConfigList'].each do |i|
              cloudnativeapigatewayconfig_tmp = CloudNativeAPIGatewayConfig.new
              cloudnativeapigatewayconfig_tmp.deserialize(i)
              @ConfigList << cloudnativeapigatewayconfig_tmp
            end
          end
          @GroupSubnetId = params['GroupSubnetId']
          @GroupVpcId = params['GroupVpcId']
          @GroupId = params['GroupId']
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwConsumerGroupList`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwConsumerGroup`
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
        # @param ResourceType: <p>资源类型</p><p>枚举值：</p><ul><li>ModelAPI： 模型API</li><li>MCPServer： MCP服务</li></ul>
        # @type ResourceType: String
        # @param ResourceId: <p>资源ID</p>
        # @type ResourceId: String
        # @param Origin: <p>消费者来源筛选：manual / sync（小写），与现有控制面校验一致。</p>
        # @type Origin: String
        # @param Status: <p>目录消费者状态筛选：active / disabled / soft_deleted（小写）。</p>
        # @type Status: String
        # @param SyncSourceId: <p>仅查询指定同步源产生的消费者。</p>
        # @type SyncSourceId: String
        # @param WithoutSyncSource: <p>仅查询不属于外部同步源的消费者；不能与 SyncSourceId 同时设置。</p>
        # @type WithoutSyncSource: Boolean

        attr_accessor :GatewayId, :Limit, :Offset, :ResourceType, :ResourceId, :Origin, :Status, :SyncSourceId, :WithoutSyncSource

        def initialize(gatewayid=nil, limit=nil, offset=nil, resourcetype=nil, resourceid=nil, origin=nil, status=nil, syncsourceid=nil, withoutsyncsource=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @Origin = origin
          @Status = status
          @SyncSourceId = syncsourceid
          @WithoutSyncSource = withoutsyncsource
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @Origin = params['Origin']
          @Status = params['Status']
          @SyncSourceId = params['SyncSourceId']
          @WithoutSyncSource = params['WithoutSyncSource']
        end
      end

      # DescribeCloudNativeAPIGatewayConsumerList返回参数结构体
      class DescribeCloudNativeAPIGatewayConsumerListResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>消费者列表</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwConsumerList`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwConsumer`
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
        # @param SourceType: 访问控制插件绑定的资源类型：route|service
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # @type SourceId: String

        attr_accessor :GatewayId, :SourceType, :SourceId

        def initialize(gatewayid=nil, sourcetype=nil, sourceid=nil)
          @GatewayId = gatewayid
          @SourceType = sourcetype
          @SourceId = sourceid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
        end
      end

      # DescribeCloudNativeAPIGatewayIPRestriction返回参数结构体
      class DescribeCloudNativeAPIGatewayIPRestrictionResponse < TencentCloud::Common::AbstractModel
        # @param Result: 出参
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeKongIpRestrictionResult`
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

      # DescribeCloudNativeAPIGatewayInfoByIp请求参数结构体
      class DescribeCloudNativeAPIGatewayInfoByIpRequest < TencentCloud::Common::AbstractModel
        # @param PublicNetworkIP: 云原生网关的公网ip
        # @type PublicNetworkIP: String

        attr_accessor :PublicNetworkIP

        def initialize(publicnetworkip=nil)
          @PublicNetworkIP = publicnetworkip
        end

        def deserialize(params)
          @PublicNetworkIP = params['PublicNetworkIP']
        end
      end

      # DescribeCloudNativeAPIGatewayInfoByIp返回参数结构体
      class DescribeCloudNativeAPIGatewayInfoByIpResponse < TencentCloud::Common::AbstractModel
        # @param Result: 出参
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeInstanceInfoByIpResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeInstanceInfoByIpResult.new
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelAPI`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ListCloudNativeAPIGatewayLLMModelAPI`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelService`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ListCloudNativeAPIGatewayLLMModelService`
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

      # DescribeCloudNativeAPIGatewayNodes请求参数结构体
      class DescribeCloudNativeAPIGatewayNodesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 实例分组id
        # @type GroupId: String
        # @param Limit: 翻页获取多少个
        # @type Limit: Integer
        # @param Offset: 翻页从第几个开始获取
        # @type Offset: Integer

        attr_accessor :GatewayId, :GroupId, :Limit, :Offset

        def initialize(gatewayid=nil, groupid=nil, limit=nil, offset=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeCloudNativeAPIGatewayNodes返回参数结构体
      class DescribeCloudNativeAPIGatewayNodesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生网关节点列表结果。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeCloudNativeAPIGatewayNodesResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeCloudNativeAPIGatewayNodesResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取网关节点信息
      class DescribeCloudNativeAPIGatewayNodesResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: 获取云原生API网关节点列表响应结果。
        # @type TotalCount: Integer
        # @param NodeList: 云原生API网关节点列表。
        # @type NodeList: Array

        attr_accessor :TotalCount, :NodeList

        def initialize(totalcount=nil, nodelist=nil)
          @TotalCount = totalcount
          @NodeList = nodelist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['NodeList'].nil?
            @NodeList = []
            params['NodeList'].each do |i|
              cloudnativeapigatewaynode_tmp = CloudNativeAPIGatewayNode.new
              cloudnativeapigatewaynode_tmp.deserialize(i)
              @NodeList << cloudnativeapigatewaynode_tmp
            end
          end
        end
      end

      # DescribeCloudNativeAPIGatewayPorts请求参数结构体
      class DescribeCloudNativeAPIGatewayPortsRequest < TencentCloud::Common::AbstractModel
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

      # DescribeCloudNativeAPIGatewayPorts返回参数结构体
      class DescribeCloudNativeAPIGatewayPortsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 云原生API网关实例协议端口列表响应结果
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeGatewayInstancePortResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeGatewayInstancePortResult.new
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeCloudNativeAPIGatewayResult`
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
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`
        # @param VpcConfig: <p>云原生API网关vpc配置。</p>
        # @type VpcConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayVpcConfig`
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
        # @type InstancePort: :class:`Tencentcloud::Tse.v20201207.models.InstancePort`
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

      # DescribeCloudNativeAPIGatewayRouteRateLimit请求参数结构体
      class DescribeCloudNativeAPIGatewayRouteRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关Id
        # @type GatewayId: String
        # @param Id: 路由Id，或路由名称。
        # 不支持“未命名”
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

      # DescribeCloudNativeAPIGatewayRouteRateLimit返回参数结构体
      class DescribeCloudNativeAPIGatewayRouteRateLimitResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生网关限流插件(路由)
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CloudNativeAPIGatewayRateLimitDetail.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayRoutes请求参数结构体
      class DescribeCloudNativeAPIGatewayRoutesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param Limit: <p>翻页单页查询限制数量[0,1000], 默认值0</p>
        # @type Limit: Integer
        # @param Offset: <p>翻页单页偏移量，默认值0</p>
        # @type Offset: Integer
        # @param ServiceId: <p>按服务 ID 查询路由。</p>
        # @type ServiceId: String
        # @param ServiceName: <p>服务的名字，精确匹配</p>
        # @type ServiceName: String
        # @param RouteName: <p>路由的名字，精确匹配</p>
        # @type RouteName: String
        # @param Filters: <p>过滤条件，多个过滤条件之间是与的关系，支持 name, path, host, method, service, protocol</p>
        # @type Filters: Array
        # @param RouteTypes: <p>路由类型</p>
        # @type RouteTypes: Array
        # @param GrayRoutesFirst: <p>是否将灰度规则可能带来的路由排在原始路由前</p>
        # @type GrayRoutesFirst: Boolean
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: String
        # @param OrderType: <p>排序方式</p><p>枚举值：</p><ul><li>DESC： 降序</li><li>ASC： 升序</li></ul>
        # @type OrderType: String
        # @param TagIds: <p>按标签 ID 过滤路由（AND 语义，需同时命中所有传入的 tag），最多 10 个。关联需求：路由/服务标签分组管理</p>
        # @type TagIds: Array
        # @param TagFilters: <p>按标签 K:V 过滤路由（AND 语义，前端下拉直传场景），最多 10 个。与 TagIds 同时传时取交集</p>
        # @type TagFilters: Array
        # @param RouteNameOrID: <p>按路由名称或路由 ID 模糊查询。</p>
        # @type RouteNameOrID: String

        attr_accessor :GatewayId, :Limit, :Offset, :ServiceId, :ServiceName, :RouteName, :Filters, :RouteTypes, :GrayRoutesFirst, :OrderField, :OrderType, :TagIds, :TagFilters, :RouteNameOrID

        def initialize(gatewayid=nil, limit=nil, offset=nil, serviceid=nil, servicename=nil, routename=nil, filters=nil, routetypes=nil, grayroutesfirst=nil, orderfield=nil, ordertype=nil, tagids=nil, tagfilters=nil, routenameorid=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @ServiceId = serviceid
          @ServiceName = servicename
          @RouteName = routename
          @Filters = filters
          @RouteTypes = routetypes
          @GrayRoutesFirst = grayroutesfirst
          @OrderField = orderfield
          @OrderType = ordertype
          @TagIds = tagids
          @TagFilters = tagfilters
          @RouteNameOrID = routenameorid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @ServiceId = params['ServiceId']
          @ServiceName = params['ServiceName']
          @RouteName = params['RouteName']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              listfilter_tmp = ListFilter.new
              listfilter_tmp.deserialize(i)
              @Filters << listfilter_tmp
            end
          end
          @RouteTypes = params['RouteTypes']
          @GrayRoutesFirst = params['GrayRoutesFirst']
          @OrderField = params['OrderField']
          @OrderType = params['OrderType']
          @TagIds = params['TagIds']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagkvfilter_tmp = TagKVFilter.new
              tagkvfilter_tmp.deserialize(i)
              @TagFilters << tagkvfilter_tmp
            end
          end
          @RouteNameOrID = params['RouteNameOrID']
        end
      end

      # DescribeCloudNativeAPIGatewayRoutes返回参数结构体
      class DescribeCloudNativeAPIGatewayRoutesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>云原生网关路由列表。</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongServiceRouteList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongServiceRouteList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwSecretKeyList`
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CNAPIGwSecretKey`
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

      # DescribeCloudNativeAPIGatewayServiceRateLimit请求参数结构体
      class DescribeCloudNativeAPIGatewayServiceRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关Id
        # @type GatewayId: String
        # @param Name: 服务名称，或服务ID。
        # @type Name: String

        attr_accessor :GatewayId, :Name

        def initialize(gatewayid=nil, name=nil)
          @GatewayId = gatewayid
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
        end
      end

      # DescribeCloudNativeAPIGatewayServiceRateLimit返回参数结构体
      class DescribeCloudNativeAPIGatewayServiceRateLimitResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生网关限流插件(服务)
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = CloudNativeAPIGatewayRateLimitDetail.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayServicesLight请求参数结构体
      class DescribeCloudNativeAPIGatewayServicesLightRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Limit: 列表数量
        # @type Limit: Integer
        # @param Offset: 列表 offset
        # @type Offset: Integer
        # @param Filters: 过滤条件，多个过滤条件之间是与的关系，支持 id、name、upstreamType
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

      # DescribeCloudNativeAPIGatewayServicesLight返回参数结构体
      class DescribeCloudNativeAPIGatewayServicesLightResponse < TencentCloud::Common::AbstractModel
        # @param Result: 无
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.GatewayServices`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = GatewayServices.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayServices请求参数结构体
      class DescribeCloudNativeAPIGatewayServicesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param Limit: <p>列表数量</p>
        # @type Limit: Integer
        # @param Offset: <p>列表 offset</p>
        # @type Offset: Integer
        # @param Filters: <p>过滤条件，多个过滤条件之间是与的关系，支持 name,upstreamType</p>
        # @type Filters: Array
        # @param OrderField: <p>排序字段</p>
        # @type OrderField: String
        # @param OrderType: <p>排序方式</p><p>枚举值：</p><ul><li>DESC： 降序</li><li>ASC： 升序</li></ul>
        # @type OrderType: String

        attr_accessor :GatewayId, :Limit, :Offset, :Filters, :OrderField, :OrderType

        def initialize(gatewayid=nil, limit=nil, offset=nil, filters=nil, orderfield=nil, ordertype=nil)
          @GatewayId = gatewayid
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @OrderField = orderfield
          @OrderType = ordertype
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
          @OrderField = params['OrderField']
          @OrderType = params['OrderType']
        end
      end

      # DescribeCloudNativeAPIGatewayServices返回参数结构体
      class DescribeCloudNativeAPIGatewayServicesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>无</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongServices`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongServices.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGatewayUpstream请求参数结构体
      class DescribeCloudNativeAPIGatewayUpstreamRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param ServiceName: 服务名字
        # @type ServiceName: String

        attr_accessor :GatewayId, :ServiceName

        def initialize(gatewayid=nil, servicename=nil)
          @GatewayId = gatewayid
          @ServiceName = servicename
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceName = params['ServiceName']
        end
      end

      # DescribeCloudNativeAPIGatewayUpstream返回参数结构体
      class DescribeCloudNativeAPIGatewayUpstreamResponse < TencentCloud::Common::AbstractModel
        # @param Result: 无
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamList`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongUpstreamList.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudNativeAPIGateways请求参数结构体
      class DescribeCloudNativeAPIGatewaysRequest < TencentCloud::Common::AbstractModel
        # @param Limit: <p>返回数量，默认为 20，最大值为 100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为 0。</p>
        # @type Offset: Integer
        # @param Filters: <p>请求过滤参数，支持按照实例名称、ID和标签键值（Name、GatewayId、Tag）筛选</p>
        # @type Filters: Array
        # @param EnableRegionFilter: <p>是否按照地域进行过滤</p>
        # @type EnableRegionFilter: Boolean

        attr_accessor :Limit, :Offset, :Filters, :EnableRegionFilter

        def initialize(limit=nil, offset=nil, filters=nil, enableregionfilter=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
          @EnableRegionFilter = enableregionfilter
        end

        def deserialize(params)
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
          @EnableRegionFilter = params['EnableRegionFilter']
        end
      end

      # DescribeCloudNativeAPIGateways返回参数结构体
      class DescribeCloudNativeAPIGatewaysResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>获取云原生API网关实例列表响应结果。</p>
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ListCloudNativeAPIGatewayResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = ListCloudNativeAPIGatewayResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFileGroups请求参数结构体
      class DescribeConfigFileGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id
        # @type InstanceId: String
        # @param Namespace: 根据命名空间过滤
        # @type Namespace: String
        # @param Group: 根据配置文件组名过滤
        # @type Group: String
        # @param FileName: 根据配置文件组名过滤
        # @type FileName: String
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :Namespace, :Group, :FileName, :Limit, :Offset

        def initialize(instanceid=nil, namespace=nil, group=nil, filename=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeConfigFileGroups返回参数结构体
      class DescribeConfigFileGroupsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 列表总数量
        # @type TotalCount: Integer
        # @param ConfigFileGroups: 配置文件组列表
        # @type ConfigFileGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConfigFileGroups, :RequestId

        def initialize(totalcount=nil, configfilegroups=nil, requestid=nil)
          @TotalCount = totalcount
          @ConfigFileGroups = configfilegroups
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConfigFileGroups'].nil?
            @ConfigFileGroups = []
            params['ConfigFileGroups'].each do |i|
              configfilegroup_tmp = ConfigFileGroup.new
              configfilegroup_tmp.deserialize(i)
              @ConfigFileGroups << configfilegroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFileReleaseHistories请求参数结构体
      class DescribeConfigFileReleaseHistoriesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>TSE实例id</p>
        # @type InstanceId: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param Group: <p>组</p>
        # @type Group: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param EndId: <p>发布历史记录id，用于分页优化，一般指定 EndId，就不用指定 Offset，否则分页可能不连续</p>
        # @type EndId: Integer
        # @param ConfigFileId: <p>配置文件ID</p>
        # @type ConfigFileId: String
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer

        attr_accessor :InstanceId, :Namespace, :Group, :Name, :EndId, :ConfigFileId, :Limit, :Offset

        def initialize(instanceid=nil, namespace=nil, group=nil, name=nil, endid=nil, configfileid=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @Name = name
          @EndId = endid
          @ConfigFileId = configfileid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Name = params['Name']
          @EndId = params['EndId']
          @ConfigFileId = params['ConfigFileId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeConfigFileReleaseHistories返回参数结构体
      class DescribeConfigFileReleaseHistoriesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>数据总数量</p>
        # @type TotalCount: Integer
        # @param ConfigFileReleaseHistories: <p>配置文件发布历史列表</p>
        # @type ConfigFileReleaseHistories: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConfigFileReleaseHistories, :RequestId

        def initialize(totalcount=nil, configfilereleasehistories=nil, requestid=nil)
          @TotalCount = totalcount
          @ConfigFileReleaseHistories = configfilereleasehistories
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConfigFileReleaseHistories'].nil?
            @ConfigFileReleaseHistories = []
            params['ConfigFileReleaseHistories'].each do |i|
              configfilereleasehistory_tmp = ConfigFileReleaseHistory.new
              configfilereleasehistory_tmp.deserialize(i)
              @ConfigFileReleaseHistories << configfilereleasehistory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFileRelease请求参数结构体
      class DescribeConfigFileReleaseRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param Namespace: 命名空间名称
        # @type Namespace: String
        # @param Group: 配置分组名称
        # @type Group: String
        # @param Name: 配置文件名称
        # @type Name: String
        # @param ReleaseName: 配置文件发布名称
        # @type ReleaseName: String
        # @param Id: 配置文件发布Id
        # @type Id: String

        attr_accessor :InstanceId, :Namespace, :Group, :Name, :ReleaseName, :Id

        def initialize(instanceid=nil, namespace=nil, group=nil, name=nil, releasename=nil, id=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @Name = name
          @ReleaseName = releasename
          @Id = id
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Name = params['Name']
          @ReleaseName = params['ReleaseName']
          @Id = params['Id']
        end
      end

      # DescribeConfigFileRelease返回参数结构体
      class DescribeConfigFileReleaseResponse < TencentCloud::Common::AbstractModel
        # @param ConfigFileRelease: 配置文件发布详情
        # @type ConfigFileRelease: :class:`Tencentcloud::Tse.v20201207.models.ConfigFileRelease`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigFileRelease, :RequestId

        def initialize(configfilerelease=nil, requestid=nil)
          @ConfigFileRelease = configfilerelease
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConfigFileRelease'].nil?
            @ConfigFileRelease = ConfigFileRelease.new
            @ConfigFileRelease.deserialize(params['ConfigFileRelease'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFileReleaseVersions请求参数结构体
      class DescribeConfigFileReleaseVersionsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 配置分组
        # @type Group: String
        # @param FileName: 文件名称
        # @type FileName: String
        # @param ConfigFileId: 配置文件ID
        # @type ConfigFileId: String

        attr_accessor :InstanceId, :Namespace, :Group, :FileName, :ConfigFileId

        def initialize(instanceid=nil, namespace=nil, group=nil, filename=nil, configfileid=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @ConfigFileId = configfileid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @ConfigFileId = params['ConfigFileId']
        end
      end

      # DescribeConfigFileReleaseVersions返回参数结构体
      class DescribeConfigFileReleaseVersionsResponse < TencentCloud::Common::AbstractModel
        # @param ReleaseVersions: 版本信息
        # @type ReleaseVersions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReleaseVersions, :RequestId

        def initialize(releaseversions=nil, requestid=nil)
          @ReleaseVersions = releaseversions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReleaseVersions'].nil?
            @ReleaseVersions = []
            params['ReleaseVersions'].each do |i|
              releaseversion_tmp = ReleaseVersion.new
              releaseversion_tmp.deserialize(i)
              @ReleaseVersions << releaseversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFileReleases请求参数结构体
      class DescribeConfigFileReleasesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Limit: 条数
        # @type Limit: Integer
        # @param Offset: 偏移量
        # @type Offset: Integer
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 配置分组
        # @type Group: String
        # @param FileName: 文件名称
        # @type FileName: String
        # @param OnlyUse: 只保护处于使用状态
        # @type OnlyUse: Boolean
        # @param ReleaseName: 发布名称
        # @type ReleaseName: String
        # @param OrderField: 排序字段，mtime/version/name
        # ，默认version
        # @type OrderField: String
        # @param OrderDesc: 排序，asc/desc，默认 desc
        # @type OrderDesc: String
        # @param Id: 配置发布ID
        # @type Id: String

        attr_accessor :InstanceId, :Limit, :Offset, :Namespace, :Group, :FileName, :OnlyUse, :ReleaseName, :OrderField, :OrderDesc, :Id

        def initialize(instanceid=nil, limit=nil, offset=nil, namespace=nil, group=nil, filename=nil, onlyuse=nil, releasename=nil, orderfield=nil, orderdesc=nil, id=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
          @Namespace = namespace
          @Group = group
          @FileName = filename
          @OnlyUse = onlyuse
          @ReleaseName = releasename
          @OrderField = orderfield
          @OrderDesc = orderdesc
          @Id = id
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
          @OnlyUse = params['OnlyUse']
          @ReleaseName = params['ReleaseName']
          @OrderField = params['OrderField']
          @OrderDesc = params['OrderDesc']
          @Id = params['Id']
        end
      end

      # DescribeConfigFileReleases返回参数结构体
      class DescribeConfigFileReleasesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param Releases: 发布列表
        # @type Releases: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Releases, :RequestId

        def initialize(totalcount=nil, releases=nil, requestid=nil)
          @TotalCount = totalcount
          @Releases = releases
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Releases'].nil?
            @Releases = []
            params['Releases'].each do |i|
              configfilerelease_tmp = ConfigFileRelease.new
              configfilerelease_tmp.deserialize(i)
              @Releases << configfilerelease_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFile请求参数结构体
      class DescribeConfigFileRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Group: 组
        # @type Group: String
        # @param Name: 配置文件名称
        # @type Name: String
        # @param Id: 配置文件Id
        # @type Id: String

        attr_accessor :InstanceId, :Namespace, :Group, :Name, :Id

        def initialize(instanceid=nil, namespace=nil, group=nil, name=nil, id=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @Name = name
          @Id = id
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Name = params['Name']
          @Id = params['Id']
        end
      end

      # DescribeConfigFile返回参数结构体
      class DescribeConfigFileResponse < TencentCloud::Common::AbstractModel
        # @param ConfigFile: 配置文件
        # @type ConfigFile: :class:`Tencentcloud::Tse.v20201207.models.ConfigFile`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigFile, :RequestId

        def initialize(configfile=nil, requestid=nil)
          @ConfigFile = configfile
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConfigFile'].nil?
            @ConfigFile = ConfigFile.new
            @ConfigFile.deserialize(params['ConfigFile'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFilesByGroup请求参数结构体
      class DescribeConfigFilesByGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param Namespace: 命名空间名
        # @type Namespace: String
        # @param Group: 组名
        # @type Group: String
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :Namespace, :Group, :Limit, :Offset

        def initialize(instanceid=nil, namespace=nil, group=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Group = group
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeConfigFilesByGroup返回参数结构体
      class DescribeConfigFilesByGroupResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 记录总数量
        # @type TotalCount: Integer
        # @param ConfigFiles: 配置文件列表
        # @type ConfigFiles: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConfigFiles, :RequestId

        def initialize(totalcount=nil, configfiles=nil, requestid=nil)
          @TotalCount = totalcount
          @ConfigFiles = configfiles
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConfigFiles'].nil?
            @ConfigFiles = []
            params['ConfigFiles'].each do |i|
              configfile_tmp = ConfigFile.new
              configfile_tmp.deserialize(i)
              @ConfigFiles << configfile_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigFiles请求参数结构体
      class DescribeConfigFilesRequest < TencentCloud::Common::AbstractModel
        # @param Namespace: 命名空间名称
        # @type Namespace: String
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param Group: 组名
        # @type Group: String
        # @param Name: 配置文件名称
        # @type Name: String
        # @param Tags: 标签列表
        # @type Tags: Array
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Id: 配置文件ID
        # @type Id: String

        attr_accessor :Namespace, :InstanceId, :Group, :Name, :Tags, :Limit, :Offset, :Id

        def initialize(namespace=nil, instanceid=nil, group=nil, name=nil, tags=nil, limit=nil, offset=nil, id=nil)
          @Namespace = namespace
          @InstanceId = instanceid
          @Group = group
          @Name = name
          @Tags = tags
          @Limit = limit
          @Offset = offset
          @Id = id
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          @Name = params['Name']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              configfiletag_tmp = ConfigFileTag.new
              configfiletag_tmp.deserialize(i)
              @Tags << configfiletag_tmp
            end
          end
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Id = params['Id']
        end
      end

      # DescribeConfigFiles返回参数结构体
      class DescribeConfigFilesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 分页总数量
        # @type TotalCount: Integer
        # @param ConfigFiles: 配置文件列表
        # @type ConfigFiles: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConfigFiles, :RequestId

        def initialize(totalcount=nil, configfiles=nil, requestid=nil)
          @TotalCount = totalcount
          @ConfigFiles = configfiles
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConfigFiles'].nil?
            @ConfigFiles = []
            params['ConfigFiles'].each do |i|
              configfile_tmp = ConfigFile.new
              configfile_tmp.deserialize(i)
              @ConfigFiles << configfile_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取云原生API网关实例协议端口列表响应结果
      class DescribeGatewayInstancePortResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关ID
        # @type GatewayId: String
        # @param GatewayInstancePortList: 网关实例协议端口列表
        # @type GatewayInstancePortList: Array

        attr_accessor :GatewayId, :GatewayInstancePortList

        def initialize(gatewayid=nil, gatewayinstanceportlist=nil)
          @GatewayId = gatewayid
          @GatewayInstancePortList = gatewayinstanceportlist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          unless params['GatewayInstancePortList'].nil?
            @GatewayInstancePortList = []
            params['GatewayInstancePortList'].each do |i|
              gatewayinstanceschemeandports_tmp = GatewayInstanceSchemeAndPorts.new
              gatewayinstanceschemeandports_tmp.deserialize(i)
              @GatewayInstancePortList << gatewayinstanceschemeandports_tmp
            end
          end
        end
      end

      # DescribeGovernanceAliases请求参数结构体
      class DescribeGovernanceAliasesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param Service: 服务别名所指向的服务名。
        # @type Service: String
        # @param Namespace: 服务别名所指向的命名空间名。
        # @type Namespace: String
        # @param Alias: 服务别名。
        # @type Alias: String
        # @param AliasNamespace: 服务别名命名空间。
        # @type AliasNamespace: String
        # @param Comment: 服务别名描述。
        # @type Comment: String
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer

        attr_accessor :InstanceId, :Service, :Namespace, :Alias, :AliasNamespace, :Comment, :Offset, :Limit

        def initialize(instanceid=nil, service=nil, namespace=nil, _alias=nil, aliasnamespace=nil, comment=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @Service = service
          @Namespace = namespace
          @Alias = _alias
          @AliasNamespace = aliasnamespace
          @Comment = comment
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Alias = params['Alias']
          @AliasNamespace = params['AliasNamespace']
          @Comment = params['Comment']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeGovernanceAliases返回参数结构体
      class DescribeGovernanceAliasesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 服务别名总数量。
        # @type TotalCount: Integer
        # @param Content: 服务别名列表。
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              governancealias_tmp = GovernanceAlias.new
              governancealias_tmp.deserialize(i)
              @Content << governancealias_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceInstances请求参数结构体
      class DescribeGovernanceInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Service: <p>实例所在的服务名。</p>
        # @type Service: String
        # @param Namespace: <p>实例所在命名空间名。</p>
        # @type Namespace: String
        # @param InstanceId: <p>tse实例id。</p>
        # @type InstanceId: String
        # @param Host: <p>根据实例ip过滤，多个ip使用英文逗号分隔。</p>
        # @type Host: String
        # @param InstanceVersion: <p>根据实例版本过滤。</p>
        # @type InstanceVersion: String
        # @param Protocol: <p>根据实例协议过滤。</p>
        # @type Protocol: String
        # @param HealthStatus: <p>根据实例健康状态过滤。false：表示不健康，true：表示健康。</p>
        # @type HealthStatus: Boolean
        # @param Isolate: <p>根据实例隔离状态过滤。false：表示非隔离，true：表示隔离中。</p>
        # @type Isolate: Boolean
        # @param Metadatas: <p>根据元数据信息过滤。目前只支持一组元数据键值，若传了多个键值对，只会以第一个过滤。</p>
        # @type Metadatas: Array
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param Location: <p>地域</p>
        # @type Location: :class:`Tencentcloud::Tse.v20201207.models.Location`

        attr_accessor :Service, :Namespace, :InstanceId, :Host, :InstanceVersion, :Protocol, :HealthStatus, :Isolate, :Metadatas, :Offset, :Limit, :Location

        def initialize(service=nil, namespace=nil, instanceid=nil, host=nil, instanceversion=nil, protocol=nil, healthstatus=nil, isolate=nil, metadatas=nil, offset=nil, limit=nil, location=nil)
          @Service = service
          @Namespace = namespace
          @InstanceId = instanceid
          @Host = host
          @InstanceVersion = instanceversion
          @Protocol = protocol
          @HealthStatus = healthstatus
          @Isolate = isolate
          @Metadatas = metadatas
          @Offset = offset
          @Limit = limit
          @Location = location
        end

        def deserialize(params)
          @Service = params['Service']
          @Namespace = params['Namespace']
          @InstanceId = params['InstanceId']
          @Host = params['Host']
          @InstanceVersion = params['InstanceVersion']
          @Protocol = params['Protocol']
          @HealthStatus = params['HealthStatus']
          @Isolate = params['Isolate']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          unless params['Location'].nil?
            @Location = Location.new
            @Location.deserialize(params['Location'])
          end
        end
      end

      # DescribeGovernanceInstances返回参数结构体
      class DescribeGovernanceInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>服务实例总数量。</p>
        # @type TotalCount: Integer
        # @param Content: <p>服务里实例列表。</p>
        # @type Content: Array
        # @param Location: <p>地域</p>
        # @type Location: :class:`Tencentcloud::Tse.v20201207.models.Location`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :Location, :RequestId

        def initialize(totalcount=nil, content=nil, location=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @Location = location
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              governanceinstance_tmp = GovernanceInstance.new
              governanceinstance_tmp.deserialize(i)
              @Content << governanceinstance_tmp
            end
          end
          unless params['Location'].nil?
            @Location = Location.new
            @Location.deserialize(params['Location'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceLaneGroups请求参数结构体
      class DescribeGovernanceLaneGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param Offset: 分页查询偏移量
        # @type Offset: Integer
        # @param Limit: 分页条数
        # @type Limit: Integer
        # @param Name: 泳道名称
        # @type Name: String
        # @param GroupID: 泳道ID
        # @type GroupID: String
        # @param Brief: 是否展示泳道规则列表
        # @type Brief: Boolean

        attr_accessor :InstanceId, :Offset, :Limit, :Name, :GroupID, :Brief

        def initialize(instanceid=nil, offset=nil, limit=nil, name=nil, groupid=nil, brief=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @Name = name
          @GroupID = groupid
          @Brief = brief
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Name = params['Name']
          @GroupID = params['GroupID']
          @Brief = params['Brief']
        end
      end

      # DescribeGovernanceLaneGroups返回参数结构体
      class DescribeGovernanceLaneGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总数
        # @type Total: Integer
        # @param LaneGroups: 泳道规则列表
        # @type LaneGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :LaneGroups, :RequestId

        def initialize(total=nil, lanegroups=nil, requestid=nil)
          @Total = total
          @LaneGroups = lanegroups
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['LaneGroups'].nil?
            @LaneGroups = []
            params['LaneGroups'].each do |i|
              governancelanegroup_tmp = GovernanceLaneGroup.new
              governancelanegroup_tmp.deserialize(i)
              @LaneGroups << governancelanegroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceNamespaces请求参数结构体
      class DescribeGovernanceNamespacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id
        # @type InstanceId: String
        # @param Name: 根据命名空间名称过滤。
        # @type Name: String
        # @param SyncToGlobalRegistry: 是否开启同步到全局注册中心
        # @type SyncToGlobalRegistry: String
        # @param Offset: 偏移量，默认为0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为20，最大值为100。
        # @type Limit: Integer

        attr_accessor :InstanceId, :Name, :SyncToGlobalRegistry, :Offset, :Limit

        def initialize(instanceid=nil, name=nil, synctoglobalregistry=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @Name = name
          @SyncToGlobalRegistry = synctoglobalregistry
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeGovernanceNamespaces返回参数结构体
      class DescribeGovernanceNamespacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 列表总数量。
        # @type TotalCount: Integer
        # @param Content: 治理中心命名空间实例列表。
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              governancenamespace_tmp = GovernanceNamespace.new
              governancenamespace_tmp.deserialize(i)
              @Content << governancenamespace_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceServiceContractVersions请求参数结构体
      class DescribeGovernanceServiceContractVersionsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Service: 服务名
        # @type Service: String

        attr_accessor :InstanceId, :Namespace, :Service

        def initialize(instanceid=nil, namespace=nil, service=nil)
          @InstanceId = instanceid
          @Namespace = namespace
          @Service = service
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Namespace = params['Namespace']
          @Service = params['Service']
        end
      end

      # DescribeGovernanceServiceContractVersions返回参数结构体
      class DescribeGovernanceServiceContractVersionsResponse < TencentCloud::Common::AbstractModel
        # @param GovernanceServiceContractVersions: 服务契约版本列表
        # @type GovernanceServiceContractVersions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GovernanceServiceContractVersions, :RequestId

        def initialize(governanceservicecontractversions=nil, requestid=nil)
          @GovernanceServiceContractVersions = governanceservicecontractversions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['GovernanceServiceContractVersions'].nil?
            @GovernanceServiceContractVersions = []
            params['GovernanceServiceContractVersions'].each do |i|
              governanceservicecontractversion_tmp = GovernanceServiceContractVersion.new
              governanceservicecontractversion_tmp.deserialize(i)
              @GovernanceServiceContractVersions << governanceservicecontractversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceServiceContracts请求参数结构体
      class DescribeGovernanceServiceContractsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 北极星引擎实例ID
        # @type InstanceId: String
        # @param Offset: 分页偏移量
        # @type Offset: Integer
        # @param Limit: 分页条数
        # @type Limit: Integer
        # @param Namespace: 命名空间
        # @type Namespace: String
        # @param Service: 服务名
        # @type Service: String
        # @param Name: 契约名称
        # @type Name: String
        # @param ContractVersion: 契约版本
        # @type ContractVersion: String
        # @param Protocol: 契约协议
        # @type Protocol: String
        # @param Brief: 是否只展示基本信息
        # @type Brief: Boolean

        attr_accessor :InstanceId, :Offset, :Limit, :Namespace, :Service, :Name, :ContractVersion, :Protocol, :Brief

        def initialize(instanceid=nil, offset=nil, limit=nil, namespace=nil, service=nil, name=nil, contractversion=nil, protocol=nil, brief=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @Namespace = namespace
          @Service = service
          @Name = name
          @ContractVersion = contractversion
          @Protocol = protocol
          @Brief = brief
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Namespace = params['Namespace']
          @Service = params['Service']
          @Name = params['Name']
          @ContractVersion = params['ContractVersion']
          @Protocol = params['Protocol']
          @Brief = params['Brief']
        end
      end

      # DescribeGovernanceServiceContracts返回参数结构体
      class DescribeGovernanceServiceContractsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param Size: 返回条数
        # @type Size: Integer
        # @param ServiceContracts: 契约定义列表
        # @type ServiceContracts: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Size, :ServiceContracts, :RequestId

        def initialize(totalcount=nil, size=nil, servicecontracts=nil, requestid=nil)
          @TotalCount = totalcount
          @Size = size
          @ServiceContracts = servicecontracts
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @Size = params['Size']
          unless params['ServiceContracts'].nil?
            @ServiceContracts = []
            params['ServiceContracts'].each do |i|
              governanceservicecontract_tmp = GovernanceServiceContract.new
              governanceservicecontract_tmp.deserialize(i)
              @ServiceContracts << governanceservicecontract_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeGovernanceServices请求参数结构体
      class DescribeGovernanceServicesRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>按照服务名过滤，精确匹配。</p>
        # @type Name: String
        # @param Namespace: <p>按照命名空间过滤，精确匹配。</p>
        # @type Namespace: String
        # @param Metadatas: <p>使用元数据过滤，目前只支持一组元组数，若传了多条，只会使用第一条元数据过滤。</p>
        # @type Metadatas: Array
        # @param Offset: <p>偏移量，默认为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>返回数量，默认为20，最大值为100。</p>
        # @type Limit: Integer
        # @param InstanceId: <p>tse 实例 id。</p>
        # @type InstanceId: String
        # @param Department: <p>服务所属部门。</p>
        # @type Department: String
        # @param Business: <p>服务所属业务。</p>
        # @type Business: String
        # @param Host: <p>服务中实例的ip，用来过滤服务。</p>
        # @type Host: String
        # @param OnlyExistHealthyInstance: <p>是否只查询存在健康实例的服务</p>
        # @type OnlyExistHealthyInstance: Boolean
        # @param SyncToGlobalRegistry: <p>是否开启同步到全局注册中心</p>
        # @type SyncToGlobalRegistry: String
        # @param StatusFilter: <p>过滤筛选条件</p>
        # @type StatusFilter: Array
        # @param Type: <p>服务类型</p><p>枚举值：</p><ul><li>0： 微服务（默认）</li><li>1： MCP Server</li><li>2： AI Agent</li></ul>
        # @type Type: Integer

        attr_accessor :Name, :Namespace, :Metadatas, :Offset, :Limit, :InstanceId, :Department, :Business, :Host, :OnlyExistHealthyInstance, :SyncToGlobalRegistry, :StatusFilter, :Type

        def initialize(name=nil, namespace=nil, metadatas=nil, offset=nil, limit=nil, instanceid=nil, department=nil, business=nil, host=nil, onlyexisthealthyinstance=nil, synctoglobalregistry=nil, statusfilter=nil, type=nil)
          @Name = name
          @Namespace = namespace
          @Metadatas = metadatas
          @Offset = offset
          @Limit = limit
          @InstanceId = instanceid
          @Department = department
          @Business = business
          @Host = host
          @OnlyExistHealthyInstance = onlyexisthealthyinstance
          @SyncToGlobalRegistry = synctoglobalregistry
          @StatusFilter = statusfilter
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Namespace = params['Namespace']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
          @InstanceId = params['InstanceId']
          @Department = params['Department']
          @Business = params['Business']
          @Host = params['Host']
          @OnlyExistHealthyInstance = params['OnlyExistHealthyInstance']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
          unless params['StatusFilter'].nil?
            @StatusFilter = []
            params['StatusFilter'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @StatusFilter << filter_tmp
            end
          end
          @Type = params['Type']
        end
      end

      # DescribeGovernanceServices返回参数结构体
      class DescribeGovernanceServicesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>服务数总量。</p>
        # @type TotalCount: Integer
        # @param Content: <p>服务信息详情。</p>
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              governanceservice_tmp = GovernanceService.new
              governanceservice_tmp.deserialize(i)
              @Content << governanceservice_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 根据公网IP查询云原生网关实例信息出参
      class DescribeInstanceInfoByIpResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 实例id
        # @type GatewayId: String
        # @param GroupId: 分组id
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

      # 实例地域信息描述
      class DescribeInstanceRegionInfo < TencentCloud::Common::AbstractModel
        # @param EngineRegion: 引擎部署地域信息
        # @type EngineRegion: String
        # @param Replica: 引擎在该地域的副本数
        # @type Replica: Integer
        # @param SpecId: 引擎在该地域的规格id
        # @type SpecId: String
        # @param IntranetVpcInfos: 客户端内网的网络信息
        # @type IntranetVpcInfos: Array
        # @param ConsoleIntranetVpcInfos: 控制台内网的网络信息
        # @type ConsoleIntranetVpcInfos: Array
        # @param EnableClientInternet: 是否开公网
        # @type EnableClientInternet: Boolean
        # @param LimiterIntranetVpcInfos: 限流客户端内网的网络信息
        # @type LimiterIntranetVpcInfos: Array
        # @param MainRegion: 是否为主地域，仅在服务治理中心多地域有效
        # @type MainRegion: Boolean
        # @param EKSClusterID: 该地域所在的EKS集群
        # @type EKSClusterID: String

        attr_accessor :EngineRegion, :Replica, :SpecId, :IntranetVpcInfos, :ConsoleIntranetVpcInfos, :EnableClientInternet, :LimiterIntranetVpcInfos, :MainRegion, :EKSClusterID

        def initialize(engineregion=nil, replica=nil, specid=nil, intranetvpcinfos=nil, consoleintranetvpcinfos=nil, enableclientinternet=nil, limiterintranetvpcinfos=nil, mainregion=nil, eksclusterid=nil)
          @EngineRegion = engineregion
          @Replica = replica
          @SpecId = specid
          @IntranetVpcInfos = intranetvpcinfos
          @ConsoleIntranetVpcInfos = consoleintranetvpcinfos
          @EnableClientInternet = enableclientinternet
          @LimiterIntranetVpcInfos = limiterintranetvpcinfos
          @MainRegion = mainregion
          @EKSClusterID = eksclusterid
        end

        def deserialize(params)
          @EngineRegion = params['EngineRegion']
          @Replica = params['Replica']
          @SpecId = params['SpecId']
          unless params['IntranetVpcInfos'].nil?
            @IntranetVpcInfos = []
            params['IntranetVpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @IntranetVpcInfos << vpcinfo_tmp
            end
          end
          unless params['ConsoleIntranetVpcInfos'].nil?
            @ConsoleIntranetVpcInfos = []
            params['ConsoleIntranetVpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @ConsoleIntranetVpcInfos << vpcinfo_tmp
            end
          end
          @EnableClientInternet = params['EnableClientInternet']
          unless params['LimiterIntranetVpcInfos'].nil?
            @LimiterIntranetVpcInfos = []
            params['LimiterIntranetVpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @LimiterIntranetVpcInfos << vpcinfo_tmp
            end
          end
          @MainRegion = params['MainRegion']
          @EKSClusterID = params['EKSClusterID']
        end
      end

      # DescribeInstanceTagInfos请求参数结构体
      class DescribeInstanceTagInfosRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstanceTagInfos返回参数结构体
      class DescribeInstanceTagInfosResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param TagInfos: 实例标签集合
        # @type TagInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :TagInfos, :RequestId

        def initialize(instanceid=nil, taginfos=nil, requestid=nil)
          @InstanceId = instanceid
          @TagInfos = taginfos
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @TagInfos << instancetaginfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询跨域配置出参
      class DescribeKongCORSResult < TencentCloud::Common::AbstractModel
        # @param SourceType: 资源类型
        # @type SourceType: String
        # @param SourceId: 资源id
        # @type SourceId: String
        # @param Enabled: 是否启用
        # @type Enabled: Boolean
        # @param Origins: 跨域 Origins
        # @type Origins: Array
        # @param Headers: 跨域 Headers
        # @type Headers: Array
        # @param Methods: 跨域 Methods
        # @type Methods: Array
        # @param ExposedHeaders: 跨域 ExposedHeaders
        # @type ExposedHeaders: Array
        # @param MaxAge: 跨域OPTIONS请求缓存时间
        # @type MaxAge: Integer
        # @param Credentials: 跨域请求是否允许携带身份信息
        # @type Credentials: Boolean
        # @param PreFlightContinue: 跨域请求是否透传后端
        # @type PreFlightContinue: Boolean

        attr_accessor :SourceType, :SourceId, :Enabled, :Origins, :Headers, :Methods, :ExposedHeaders, :MaxAge, :Credentials, :PreFlightContinue

        def initialize(sourcetype=nil, sourceid=nil, enabled=nil, origins=nil, headers=nil, methods=nil, exposedheaders=nil, maxage=nil, credentials=nil, preflightcontinue=nil)
          @SourceType = sourcetype
          @SourceId = sourceid
          @Enabled = enabled
          @Origins = origins
          @Headers = headers
          @Methods = methods
          @ExposedHeaders = exposedheaders
          @MaxAge = maxage
          @Credentials = credentials
          @PreFlightContinue = preflightcontinue
        end

        def deserialize(params)
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
          @Enabled = params['Enabled']
          @Origins = params['Origins']
          @Headers = params['Headers']
          @Methods = params['Methods']
          @ExposedHeaders = params['ExposedHeaders']
          @MaxAge = params['MaxAge']
          @Credentials = params['Credentials']
          @PreFlightContinue = params['PreFlightContinue']
        end
      end

      # 查询云原生网关访问控制配置出参
      class DescribeKongIpRestrictionResult < TencentCloud::Common::AbstractModel
        # @param SourceType: 访问控制插件绑定的资源类型：route | service
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceType: String
        # @param SourceId: 路由或服务的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceId: String
        # @param Enabled: 是否启用插件
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param RestrictionType: 访问控制类型：whiteList｜blackList
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RestrictionType: String
        # @param AddressList: cidr｜ip
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AddressList: Array

        attr_accessor :SourceType, :SourceId, :Enabled, :RestrictionType, :AddressList

        def initialize(sourcetype=nil, sourceid=nil, enabled=nil, restrictiontype=nil, addresslist=nil)
          @SourceType = sourcetype
          @SourceId = sourceid
          @Enabled = enabled
          @RestrictionType = restrictiontype
          @AddressList = addresslist
        end

        def deserialize(params)
          @SourceType = params['SourceType']
          @SourceId = params['SourceId']
          @Enabled = params['Enabled']
          @RestrictionType = params['RestrictionType']
          @AddressList = params['AddressList']
        end
      end

      # DescribeNacosReplicas请求参数结构体
      class DescribeNacosReplicasRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param Limit: 副本列表Limit
        # @type Limit: Integer
        # @param Offset: 副本列表Offset
        # @type Offset: Integer

        attr_accessor :InstanceId, :Limit, :Offset

        def initialize(instanceid=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeNacosReplicas返回参数结构体
      class DescribeNacosReplicasResponse < TencentCloud::Common::AbstractModel
        # @param Replicas: 引擎实例副本信息
        # @type Replicas: Array
        # @param TotalCount: 副本个数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Replicas, :TotalCount, :RequestId

        def initialize(replicas=nil, totalcount=nil, requestid=nil)
          @Replicas = replicas
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Replicas'].nil?
            @Replicas = []
            params['Replicas'].each do |i|
              nacosreplica_tmp = NacosReplica.new
              nacosreplica_tmp.deserialize(i)
              @Replicas << nacosreplica_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNacosServerInterfaces请求参数结构体
      class DescribeNacosServerInterfacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Limit: 返回的列表个数
        # @type Limit: Integer
        # @param Offset: 返回的列表起始偏移量
        # @type Offset: Integer

        attr_accessor :InstanceId, :Limit, :Offset

        def initialize(instanceid=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeNacosServerInterfaces返回参数结构体
      class DescribeNacosServerInterfacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 接口总个数
        # @type TotalCount: Integer
        # @param Content: 接口列表
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              nacosserverinterface_tmp = NacosServerInterface.new
              nacosserverinterface_tmp.deserialize(i)
              @Content << nacosserverinterface_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNativeGatewayServerGroups请求参数结构体
      class DescribeNativeGatewayServerGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param Offset: 偏移量，默认为 0。
        # @type Offset: Integer
        # @param Limit: 返回数量，默认为 20。
        # @type Limit: Integer
        # @param Filters: 过滤参数，支持按照分组名称、分组ID（Name、GroupId）筛选
        # @type Filters: Array

        attr_accessor :GatewayId, :Offset, :Limit, :Filters

        def initialize(gatewayid=nil, offset=nil, limit=nil, filters=nil)
          @GatewayId = gatewayid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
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

      # DescribeNativeGatewayServerGroups返回参数结构体
      class DescribeNativeGatewayServerGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 分组列表信息
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.NativeGatewayServerGroups`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = NativeGatewayServerGroups.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNativeGatewayServiceSources请求参数结构体
      class DescribeNativeGatewayServiceSourcesRequest < TencentCloud::Common::AbstractModel
        # @param GatewayID: 网关实例ID
        # @type GatewayID: String
        # @param Limit: 单页条数，最大100
        # @type Limit: Integer
        # @param Offset: 分页偏移量
        # @type Offset: Integer
        # @param SourceID: 服务来源ID
        # @type SourceID: String
        # @param SourceName: 服务来源实例名称，模糊搜索
        # @type SourceName: String
        # @param SourceTypes: 微服务引擎类型：TSE-Nacos｜TSE-Consul｜TSE-PolarisMesh｜Customer-Nacos｜Customer-Consul｜Customer-PolarisMesh
        # @type SourceTypes: Array
        # @param OrderField: 排序字段类型，当前仅支持SourceName
        # @type OrderField: String
        # @param OrderType: 排序类型，AES/DESC
        # @type OrderType: String

        attr_accessor :GatewayID, :Limit, :Offset, :SourceID, :SourceName, :SourceTypes, :OrderField, :OrderType

        def initialize(gatewayid=nil, limit=nil, offset=nil, sourceid=nil, sourcename=nil, sourcetypes=nil, orderfield=nil, ordertype=nil)
          @GatewayID = gatewayid
          @Limit = limit
          @Offset = offset
          @SourceID = sourceid
          @SourceName = sourcename
          @SourceTypes = sourcetypes
          @OrderField = orderfield
          @OrderType = ordertype
        end

        def deserialize(params)
          @GatewayID = params['GatewayID']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @SourceID = params['SourceID']
          @SourceName = params['SourceName']
          @SourceTypes = params['SourceTypes']
          @OrderField = params['OrderField']
          @OrderType = params['OrderType']
        end
      end

      # DescribeNativeGatewayServiceSources返回参数结构体
      class DescribeNativeGatewayServiceSourcesResponse < TencentCloud::Common::AbstractModel
        # @param Total: 总实例数
        # @type Total: Integer
        # @param List: 服务来源实例列表
        # @type List: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Total, :List, :RequestId

        def initialize(total=nil, list=nil, requestid=nil)
          @Total = total
          @List = list
          @RequestId = requestid
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              nativegatewayservicesourceitem_tmp = NativeGatewayServiceSourceItem.new
              nativegatewayservicesourceitem_tmp.deserialize(i)
              @List << nativegatewayservicesourceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeOneCloudNativeAPIGatewayService请求参数结构体
      class DescribeOneCloudNativeAPIGatewayServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名字，或服务ID
        # @type Name: String

        attr_accessor :GatewayId, :Name

        def initialize(gatewayid=nil, name=nil)
          @GatewayId = gatewayid
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
        end
      end

      # DescribeOneCloudNativeAPIGatewayService返回参数结构体
      class DescribeOneCloudNativeAPIGatewayServiceResponse < TencentCloud::Common::AbstractModel
        # @param Result: 无
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.KongServiceDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = KongServiceDetail.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePublicAddressConfig请求参数结构体
      class DescribePublicAddressConfigRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param GroupId: 查询该分组的公网信息，不传则查询实例所有的公网负载均衡信息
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

      # DescribePublicAddressConfig返回参数结构体
      class DescribePublicAddressConfigResponse < TencentCloud::Common::AbstractModel
        # @param Result: 公网地址信息
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribePublicAddressConfigResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribePublicAddressConfigResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取云原生api网关公网地址信息响应结果
      class DescribePublicAddressConfigResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例id
        # @type GatewayId: String
        # @param ConfigList: 公网地址信息
        # @type ConfigList: Array
        # @param TotalCount: 总个数
        # @type TotalCount: Integer

        attr_accessor :GatewayId, :ConfigList, :TotalCount

        def initialize(gatewayid=nil, configlist=nil, totalcount=nil)
          @GatewayId = gatewayid
          @ConfigList = configlist
          @TotalCount = totalcount
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          unless params['ConfigList'].nil?
            @ConfigList = []
            params['ConfigList'].each do |i|
              publicaddressconfig_tmp = PublicAddressConfig.new
              publicaddressconfig_tmp.deserialize(i)
              @ConfigList << publicaddressconfig_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # DescribePublicNetwork请求参数结构体
      class DescribePublicNetworkRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 网关分组ID
        # @type GroupId: String
        # @param NetworkId: 网络ID
        # @type NetworkId: String

        attr_accessor :GatewayId, :GroupId, :NetworkId

        def initialize(gatewayid=nil, groupid=nil, networkid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @NetworkId = networkid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @NetworkId = params['NetworkId']
        end
      end

      # DescribePublicNetwork返回参数结构体
      class DescribePublicNetworkResponse < TencentCloud::Common::AbstractModel
        # @param Result: 获取云原生API网关公网详情响应结果。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribePublicNetworkResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribePublicNetworkResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询客户端公网信息
      class DescribePublicNetworkResult < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param GroupId: 网关分组ID
        # @type GroupId: String
        # @param PublicNetwork: 客户端公网信息
        # @type PublicNetwork: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayConfig`

        attr_accessor :GatewayId, :GroupId, :PublicNetwork

        def initialize(gatewayid=nil, groupid=nil, publicnetwork=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @PublicNetwork = publicnetwork
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          unless params['PublicNetwork'].nil?
            @PublicNetwork = CloudNativeAPIGatewayConfig.new
            @PublicNetwork.deserialize(params['PublicNetwork'])
          end
        end
      end

      # DescribeSREInstanceAccessAddress请求参数结构体
      class DescribeSREInstanceAccessAddressRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 注册引擎实例Id
        # @type InstanceId: String
        # @param VpcId: VPC ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Workload: 引擎其他组件名称（pushgateway、polaris-limiter）
        # @type Workload: String
        # @param EngineRegion: 部署地域
        # @type EngineRegion: String

        attr_accessor :InstanceId, :VpcId, :SubnetId, :Workload, :EngineRegion

        def initialize(instanceid=nil, vpcid=nil, subnetid=nil, workload=nil, engineregion=nil)
          @InstanceId = instanceid
          @VpcId = vpcid
          @SubnetId = subnetid
          @Workload = workload
          @EngineRegion = engineregion
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Workload = params['Workload']
          @EngineRegion = params['EngineRegion']
        end
      end

      # DescribeSREInstanceAccessAddress返回参数结构体
      class DescribeSREInstanceAccessAddressResponse < TencentCloud::Common::AbstractModel
        # @param IntranetAddress: 内网访问地址
        # @type IntranetAddress: String
        # @param InternetAddress: 公网访问地址
        # @type InternetAddress: String
        # @param EnvAddressInfos: apollo多环境公网ip
        # @type EnvAddressInfos: Array
        # @param ConsoleInternetAddress: 控制台公网访问地址
        # @type ConsoleInternetAddress: String
        # @param ConsoleIntranetAddress: 控制台内网访问地址
        # @type ConsoleIntranetAddress: String
        # @param InternetBandWidth: 客户端公网带宽
        # @type InternetBandWidth: Integer
        # @param ConsoleInternetBandWidth: 控制台公网带宽
        # @type ConsoleInternetBandWidth: Integer
        # @param LimiterAddressInfos: 北极星限流server节点接入IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimiterAddressInfos: Array
        # @param CLBMultiRegion: InternetAddress 的公网 CLB 多可用区信息
        # @type CLBMultiRegion: :class:`Tencentcloud::Tse.v20201207.models.CLBMultiRegion`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IntranetAddress, :InternetAddress, :EnvAddressInfos, :ConsoleInternetAddress, :ConsoleIntranetAddress, :InternetBandWidth, :ConsoleInternetBandWidth, :LimiterAddressInfos, :CLBMultiRegion, :RequestId

        def initialize(intranetaddress=nil, internetaddress=nil, envaddressinfos=nil, consoleinternetaddress=nil, consoleintranetaddress=nil, internetbandwidth=nil, consoleinternetbandwidth=nil, limiteraddressinfos=nil, clbmultiregion=nil, requestid=nil)
          @IntranetAddress = intranetaddress
          @InternetAddress = internetaddress
          @EnvAddressInfos = envaddressinfos
          @ConsoleInternetAddress = consoleinternetaddress
          @ConsoleIntranetAddress = consoleintranetaddress
          @InternetBandWidth = internetbandwidth
          @ConsoleInternetBandWidth = consoleinternetbandwidth
          @LimiterAddressInfos = limiteraddressinfos
          @CLBMultiRegion = clbmultiregion
          @RequestId = requestid
        end

        def deserialize(params)
          @IntranetAddress = params['IntranetAddress']
          @InternetAddress = params['InternetAddress']
          unless params['EnvAddressInfos'].nil?
            @EnvAddressInfos = []
            params['EnvAddressInfos'].each do |i|
              envaddressinfo_tmp = EnvAddressInfo.new
              envaddressinfo_tmp.deserialize(i)
              @EnvAddressInfos << envaddressinfo_tmp
            end
          end
          @ConsoleInternetAddress = params['ConsoleInternetAddress']
          @ConsoleIntranetAddress = params['ConsoleIntranetAddress']
          @InternetBandWidth = params['InternetBandWidth']
          @ConsoleInternetBandWidth = params['ConsoleInternetBandWidth']
          unless params['LimiterAddressInfos'].nil?
            @LimiterAddressInfos = []
            params['LimiterAddressInfos'].each do |i|
              polarislimiteraddress_tmp = PolarisLimiterAddress.new
              polarislimiteraddress_tmp.deserialize(i)
              @LimiterAddressInfos << polarislimiteraddress_tmp
            end
          end
          unless params['CLBMultiRegion'].nil?
            @CLBMultiRegion = CLBMultiRegion.new
            @CLBMultiRegion.deserialize(params['CLBMultiRegion'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSREInstances请求参数结构体
      class DescribeSREInstancesRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 请求过滤参数
        # @type Filters: Array
        # @param Limit: 翻页单页查询限制数量[0,1000], 默认值0
        # @type Limit: Integer
        # @param Offset: 翻页单页偏移量，默认值0
        # @type Offset: Integer
        # @param QueryType: 查询类型
        # @type QueryType: String
        # @param QuerySource: 调用方来源
        # @type QuerySource: String

        attr_accessor :Filters, :Limit, :Offset, :QueryType, :QuerySource

        def initialize(filters=nil, limit=nil, offset=nil, querytype=nil, querysource=nil)
          @Filters = filters
          @Limit = limit
          @Offset = offset
          @QueryType = querytype
          @QuerySource = querysource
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
          @Limit = params['Limit']
          @Offset = params['Offset']
          @QueryType = params['QueryType']
          @QuerySource = params['QuerySource']
        end
      end

      # DescribeSREInstances返回参数结构体
      class DescribeSREInstancesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param Content: 实例记录
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              sreinstance_tmp = SREInstance.new
              sreinstance_tmp.deserialize(i)
              @Content << sreinstance_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUpstreamHealthCheckConfig请求参数结构体
      class DescribeUpstreamHealthCheckConfigRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 网关服务名称
        # @type Name: String

        attr_accessor :GatewayId, :Name

        def initialize(gatewayid=nil, name=nil)
          @GatewayId = gatewayid
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
        end
      end

      # DescribeUpstreamHealthCheckConfig返回参数结构体
      class DescribeUpstreamHealthCheckConfigResponse < TencentCloud::Common::AbstractModel
        # @param Result: 健康检查配置
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.UpstreamHealthCheckConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = UpstreamHealthCheckConfig.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWafDomains请求参数结构体
      class DescribeWafDomainsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String

        attr_accessor :GatewayId

        def initialize(gatewayid=nil)
          @GatewayId = gatewayid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
        end
      end

      # DescribeWafDomains返回参数结构体
      class DescribeWafDomainsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 已被 WAF 防护域名
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeWafDomainsResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeWafDomainsResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取WAF保护域名列表
      class DescribeWafDomainsResult < TencentCloud::Common::AbstractModel
        # @param Domains: WAF防护域名列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domains: Array

        attr_accessor :Domains

        def initialize(domains=nil)
          @Domains = domains
        end

        def deserialize(params)
          @Domains = params['Domains']
        end
      end

      # DescribeWafProtection请求参数结构体
      class DescribeWafProtectionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Type:  防护资源的类型。
        # - Global  实例
        # - Service  服务
        # - Route  路由
        # - Object  对象
        # @type Type: String
        # @param TypeList: 防护资源类型列表，支持查询多个类型（Global、Service、Route、Object）。为空时，默认查询Global类型。
        # @type TypeList: Array

        attr_accessor :GatewayId, :Type, :TypeList
        extend Gem::Deprecate
        deprecate :Type, :none, 2026, 12
        deprecate :Type=, :none, 2026, 12

        def initialize(gatewayid=nil, type=nil, typelist=nil)
          @GatewayId = gatewayid
          @Type = type
          @TypeList = typelist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Type = params['Type']
          @TypeList = params['TypeList']
        end
      end

      # DescribeWafProtection返回参数结构体
      class DescribeWafProtectionResponse < TencentCloud::Common::AbstractModel
        # @param Result: 保护状态
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.DescribeWafProtectionResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = DescribeWafProtectionResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取WAF保护资源状态
      class DescribeWafProtectionResult < TencentCloud::Common::AbstractModel
        # @param GlobalStatus: 全局防护状态
        # @type GlobalStatus: String
        # @param ServicesStatus: 服务防护状态
        # @type ServicesStatus: Array
        # @param RouteStatus: 路由防护状态
        # @type RouteStatus: Array
        # @param ObjectStatus: 对象防护状态
        # @type ObjectStatus: String

        attr_accessor :GlobalStatus, :ServicesStatus, :RouteStatus, :ObjectStatus

        def initialize(globalstatus=nil, servicesstatus=nil, routestatus=nil, objectstatus=nil)
          @GlobalStatus = globalstatus
          @ServicesStatus = servicesstatus
          @RouteStatus = routestatus
          @ObjectStatus = objectstatus
        end

        def deserialize(params)
          @GlobalStatus = params['GlobalStatus']
          unless params['ServicesStatus'].nil?
            @ServicesStatus = []
            params['ServicesStatus'].each do |i|
              servicewafstatus_tmp = ServiceWafStatus.new
              servicewafstatus_tmp.deserialize(i)
              @ServicesStatus << servicewafstatus_tmp
            end
          end
          unless params['RouteStatus'].nil?
            @RouteStatus = []
            params['RouteStatus'].each do |i|
              routewafstatus_tmp = RouteWafStatus.new
              routewafstatus_tmp.deserialize(i)
              @RouteStatus << routewafstatus_tmp
            end
          end
          @ObjectStatus = params['ObjectStatus']
        end
      end

      # DescribeZookeeperReplicas请求参数结构体
      class DescribeZookeeperReplicasRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 注册引擎实例ID
        # @type InstanceId: String
        # @param Limit: 副本列表Limit
        # @type Limit: Integer
        # @param Offset: 副本列表Offset
        # @type Offset: Integer

        attr_accessor :InstanceId, :Limit, :Offset

        def initialize(instanceid=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeZookeeperReplicas返回参数结构体
      class DescribeZookeeperReplicasResponse < TencentCloud::Common::AbstractModel
        # @param Replicas: 注册引擎实例副本信息
        # @type Replicas: Array
        # @param TotalCount: 副本个数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Replicas, :TotalCount, :RequestId

        def initialize(replicas=nil, totalcount=nil, requestid=nil)
          @Replicas = replicas
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Replicas'].nil?
            @Replicas = []
            params['Replicas'].each do |i|
              zookeeperreplica_tmp = ZookeeperReplica.new
              zookeeperreplica_tmp.deserialize(i)
              @Replicas << zookeeperreplica_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeZookeeperServerInterfaces请求参数结构体
      class DescribeZookeeperServerInterfacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例id
        # @type InstanceId: String
        # @param Limit: 返回的列表个数
        # @type Limit: Integer
        # @param Offset: 返回的列表起始偏移量
        # @type Offset: Integer

        attr_accessor :InstanceId, :Limit, :Offset

        def initialize(instanceid=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Limit = params['Limit']
          @Offset = params['Offset']
        end
      end

      # DescribeZookeeperServerInterfaces返回参数结构体
      class DescribeZookeeperServerInterfacesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 接口总个数
        # @type TotalCount: Integer
        # @param Content: 接口列表
        # @type Content: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Content, :RequestId

        def initialize(totalcount=nil, content=nil, requestid=nil)
          @TotalCount = totalcount
          @Content = content
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Content'].nil?
            @Content = []
            params['Content'].each do |i|
              zookeeperserverinterface_tmp = ZookeeperServerInterface.new
              zookeeperserverinterface_tmp.deserialize(i)
              @Content << zookeeperserverinterface_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 引擎的初始管理账号，当前仅支持Apollo引擎
      class EngineAdmin < TencentCloud::Common::AbstractModel
        # @param Name: 控制台初始用户名
        # @type Name: String
        # @param Password: 控制台初始密码
        # @type Password: String
        # @param Token: 引擎接口的管理员 Token
        # @type Token: String

        attr_accessor :Name, :Password, :Token

        def initialize(name=nil, password=nil, token=nil)
          @Name = name
          @Password = password
          @Token = token
        end

        def deserialize(params)
          @Name = params['Name']
          @Password = params['Password']
          @Token = params['Token']
        end
      end

      # 引擎地域配置详情
      class EngineRegionInfo < TencentCloud::Common::AbstractModel
        # @param EngineRegion: 引擎节点所在地域
        # @type EngineRegion: String
        # @param Replica: 此地域节点分配数量
        # @type Replica: Integer
        # @param VpcInfos: 集群网络信息
        # @type VpcInfos: Array
        # @param MainRegion: Polaris: 是否为主地域
        # Zookeeper: 是否为Leader固定地域
        # @type MainRegion: Boolean
        # @param SpecId: 引擎规格ID
        # @type SpecId: String

        attr_accessor :EngineRegion, :Replica, :VpcInfos, :MainRegion, :SpecId

        def initialize(engineregion=nil, replica=nil, vpcinfos=nil, mainregion=nil, specid=nil)
          @EngineRegion = engineregion
          @Replica = replica
          @VpcInfos = vpcinfos
          @MainRegion = mainregion
          @SpecId = specid
        end

        def deserialize(params)
          @EngineRegion = params['EngineRegion']
          @Replica = params['Replica']
          unless params['VpcInfos'].nil?
            @VpcInfos = []
            params['VpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfos << vpcinfo_tmp
            end
          end
          @MainRegion = params['MainRegion']
          @SpecId = params['SpecId']
        end
      end

      # 多环境网络信息
      class EnvAddressInfo < TencentCloud::Common::AbstractModel
        # @param EnvName: 环境名
        # @type EnvName: String
        # @param EnableConfigInternet: 是否开启config公网
        # @type EnableConfigInternet: Boolean
        # @param ConfigInternetServiceIp: config公网ip
        # @type ConfigInternetServiceIp: String
        # @param ConfigIntranetAddress: config内网访问地址
        # @type ConfigIntranetAddress: String
        # @param EnableConfigIntranet: 是否开启config内网clb
        # @type EnableConfigIntranet: Boolean
        # @param InternetBandWidth: 客户端公网带宽
        # @type InternetBandWidth: Integer
        # @param CLBMultiRegion: 客户端公网CLB多可用区信息
        # @type CLBMultiRegion: :class:`Tencentcloud::Tse.v20201207.models.CLBMultiRegion`

        attr_accessor :EnvName, :EnableConfigInternet, :ConfigInternetServiceIp, :ConfigIntranetAddress, :EnableConfigIntranet, :InternetBandWidth, :CLBMultiRegion

        def initialize(envname=nil, enableconfiginternet=nil, configinternetserviceip=nil, configintranetaddress=nil, enableconfigintranet=nil, internetbandwidth=nil, clbmultiregion=nil)
          @EnvName = envname
          @EnableConfigInternet = enableconfiginternet
          @ConfigInternetServiceIp = configinternetserviceip
          @ConfigIntranetAddress = configintranetaddress
          @EnableConfigIntranet = enableconfigintranet
          @InternetBandWidth = internetbandwidth
          @CLBMultiRegion = clbmultiregion
        end

        def deserialize(params)
          @EnvName = params['EnvName']
          @EnableConfigInternet = params['EnableConfigInternet']
          @ConfigInternetServiceIp = params['ConfigInternetServiceIp']
          @ConfigIntranetAddress = params['ConfigIntranetAddress']
          @EnableConfigIntranet = params['EnableConfigIntranet']
          @InternetBandWidth = params['InternetBandWidth']
          unless params['CLBMultiRegion'].nil?
            @CLBMultiRegion = CLBMultiRegion.new
            @CLBMultiRegion.deserialize(params['CLBMultiRegion'])
          end
        end
      end

      # 环境具体信息
      class EnvInfo < TencentCloud::Common::AbstractModel
        # @param EnvName: 环境名称
        # @type EnvName: String
        # @param VpcInfos: 环境对应的网络信息
        # @type VpcInfos: Array
        # @param StorageCapacity: 云硬盘容量
        # @type StorageCapacity: Integer
        # @param Status: 运行状态
        # @type Status: String
        # @param AdminServiceIp: Admin service 访问地址
        # @type AdminServiceIp: String
        # @param ConfigServiceIp: Config service访问地址
        # @type ConfigServiceIp: String
        # @param EnableConfigInternet: 是否开启config-server公网
        # @type EnableConfigInternet: Boolean
        # @param ConfigInternetServiceIp: config-server公网访问地址
        # @type ConfigInternetServiceIp: String
        # @param SpecId: 规格ID
        # @type SpecId: String
        # @param EnvReplica: 环境的节点数
        # @type EnvReplica: Integer
        # @param RunningCount: 环境运行的节点数
        # @type RunningCount: Integer
        # @param AliasEnvName: 环境别名
        # @type AliasEnvName: String
        # @param EnvDesc: 环境描述
        # @type EnvDesc: String
        # @param ClientBandWidth: 客户端带宽
        # @type ClientBandWidth: Integer
        # @param EnableConfigIntranet: 客户端内网开关
        # @type EnableConfigIntranet: Boolean

        attr_accessor :EnvName, :VpcInfos, :StorageCapacity, :Status, :AdminServiceIp, :ConfigServiceIp, :EnableConfigInternet, :ConfigInternetServiceIp, :SpecId, :EnvReplica, :RunningCount, :AliasEnvName, :EnvDesc, :ClientBandWidth, :EnableConfigIntranet

        def initialize(envname=nil, vpcinfos=nil, storagecapacity=nil, status=nil, adminserviceip=nil, configserviceip=nil, enableconfiginternet=nil, configinternetserviceip=nil, specid=nil, envreplica=nil, runningcount=nil, aliasenvname=nil, envdesc=nil, clientbandwidth=nil, enableconfigintranet=nil)
          @EnvName = envname
          @VpcInfos = vpcinfos
          @StorageCapacity = storagecapacity
          @Status = status
          @AdminServiceIp = adminserviceip
          @ConfigServiceIp = configserviceip
          @EnableConfigInternet = enableconfiginternet
          @ConfigInternetServiceIp = configinternetserviceip
          @SpecId = specid
          @EnvReplica = envreplica
          @RunningCount = runningcount
          @AliasEnvName = aliasenvname
          @EnvDesc = envdesc
          @ClientBandWidth = clientbandwidth
          @EnableConfigIntranet = enableconfigintranet
        end

        def deserialize(params)
          @EnvName = params['EnvName']
          unless params['VpcInfos'].nil?
            @VpcInfos = []
            params['VpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfos << vpcinfo_tmp
            end
          end
          @StorageCapacity = params['StorageCapacity']
          @Status = params['Status']
          @AdminServiceIp = params['AdminServiceIp']
          @ConfigServiceIp = params['ConfigServiceIp']
          @EnableConfigInternet = params['EnableConfigInternet']
          @ConfigInternetServiceIp = params['ConfigInternetServiceIp']
          @SpecId = params['SpecId']
          @EnvReplica = params['EnvReplica']
          @RunningCount = params['RunningCount']
          @AliasEnvName = params['AliasEnvName']
          @EnvDesc = params['EnvDesc']
          @ClientBandWidth = params['ClientBandWidth']
          @EnableConfigIntranet = params['EnableConfigIntranet']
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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ExportAIGWCustomGuardrailHitsResult`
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

      # 服务扩展元数据
      class ExtendedMetadata < TencentCloud::Common::AbstractModel
        # @param Type: <p>枚举类型</p>
        # @type Type: String
        # @param AgentSkill: <p>agent参数</p>
        # @type AgentSkill: :class:`Tencentcloud::Tse.v20201207.models.AgentSkill`

        attr_accessor :Type, :AgentSkill

        def initialize(type=nil, agentskill=nil)
          @Type = type
          @AgentSkill = agentskill
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['AgentSkill'].nil?
            @AgentSkill = AgentSkill.new
            @AgentSkill.deserialize(params['AgentSkill'])
          end
        end
      end

      # 云原生网关限流插件外部redis配置
      class ExternalRedis < TencentCloud::Common::AbstractModel
        # @param RedisHost: redis ip
        # @type RedisHost: String
        # @param RedisPassword: redis密码
        # @type RedisPassword: String
        # @param RedisPort: redis端口
        # @type RedisPort: Integer
        # @param RedisTimeout: 超时时间  ms
        # @type RedisTimeout: Integer

        attr_accessor :RedisHost, :RedisPassword, :RedisPort, :RedisTimeout

        def initialize(redishost=nil, redispassword=nil, redisport=nil, redistimeout=nil)
          @RedisHost = redishost
          @RedisPassword = redispassword
          @RedisPort = redisport
          @RedisTimeout = redistimeout
        end

        def deserialize(params)
          @RedisHost = params['RedisHost']
          @RedisPassword = params['RedisPassword']
          @RedisPort = params['RedisPort']
          @RedisTimeout = params['RedisTimeout']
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

      # 网关实例协议端口列表
      class GatewayInstanceSchemeAndPorts < TencentCloud::Common::AbstractModel
        # @param Scheme: 端口协议，可选HTTP、HTTPS、TCP和UDP
        # @type Scheme: String
        # @param PortList: 端口列表
        # @type PortList: Array

        attr_accessor :Scheme, :PortList

        def initialize(scheme=nil, portlist=nil)
          @Scheme = scheme
          @PortList = portlist
        end

        def deserialize(params)
          @Scheme = params['Scheme']
          @PortList = params['PortList']
        end
      end

      # 轻量查询网关服务列表出参
      class GatewayServices < TencentCloud::Common::AbstractModel
        # @param ServiceList: 服务列表
        # @type ServiceList: Array
        # @param TotalCount: 结果总数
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
              kongservicelightpreview_tmp = KongServiceLightPreview.new
              kongservicelightpreview_tmp.deserialize(i)
              @ServiceList << kongservicelightpreview_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 服务别名结构信息
      class GovernanceAlias < TencentCloud::Common::AbstractModel
        # @param Alias: 服务别名
        # @type Alias: String
        # @param AliasNamespace: 服务别名命名空间
        # @type AliasNamespace: String
        # @param Service: 服务别名指向的服务名
        # @type Service: String
        # @param Namespace: 服务别名指向的服务命名空间
        # @type Namespace: String
        # @param Comment: 服务别名的描述信息
        # @type Comment: String
        # @param CreateTime: 服务别名创建时间
        # @type CreateTime: String
        # @param ModifyTime: 服务别名修改时间
        # @type ModifyTime: String
        # @param Id: 服务别名ID
        # @type Id: String
        # @param Editable: 该服务别名是否可以编辑
        # @type Editable: Boolean
        # @param Metadatas: 元数据信息
        # @type Metadatas: Array

        attr_accessor :Alias, :AliasNamespace, :Service, :Namespace, :Comment, :CreateTime, :ModifyTime, :Id, :Editable, :Metadatas

        def initialize(_alias=nil, aliasnamespace=nil, service=nil, namespace=nil, comment=nil, createtime=nil, modifytime=nil, id=nil, editable=nil, metadatas=nil)
          @Alias = _alias
          @AliasNamespace = aliasnamespace
          @Service = service
          @Namespace = namespace
          @Comment = comment
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Id = id
          @Editable = editable
          @Metadatas = metadatas
        end

        def deserialize(params)
          @Alias = params['Alias']
          @AliasNamespace = params['AliasNamespace']
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Id = params['Id']
          @Editable = params['Editable']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
        end
      end

      # 治理中心实例信息。
      class GovernanceInstance < TencentCloud::Common::AbstractModel
        # @param Id: 实例id。
        # @type Id: String
        # @param Service: 实例所在服务名。
        # @type Service: String
        # @param Namespace: 实例所在命名空间名。
        # @type Namespace: String
        # @param Host: 实例ip地址。
        # @type Host: String
        # @param Port: 实例端口信息。
        # @type Port: Integer
        # @param Protocol: 通信协议。
        # @type Protocol: String
        # @param Version: 版本信息。
        # @type Version: String
        # @param Weight: 负载均衡权重。
        # @type Weight: Integer
        # @param EnableHealthCheck: 是否开启健康检查。
        # @type EnableHealthCheck: Boolean
        # @param Healthy: 实例是否健康。
        # @type Healthy: Boolean
        # @param Isolate: 实例是否隔离。
        # @type Isolate: Boolean
        # @param CreateTime: 实例创建时间。
        # @type CreateTime: String
        # @param ModifyTime: 实例修改时间。
        # @type ModifyTime: String
        # @param Metadatas: 元数据数组。
        # @type Metadatas: Array
        # @param Ttl: 上报心跳间隔。
        # @type Ttl: Integer
        # @param InstanceVersion: 版本信息。
        # @type InstanceVersion: String
        # @param HealthStatus: 状态信息
        # @type HealthStatus: String
        # @param Comment: 描述
        # @type Comment: String

        attr_accessor :Id, :Service, :Namespace, :Host, :Port, :Protocol, :Version, :Weight, :EnableHealthCheck, :Healthy, :Isolate, :CreateTime, :ModifyTime, :Metadatas, :Ttl, :InstanceVersion, :HealthStatus, :Comment

        def initialize(id=nil, service=nil, namespace=nil, host=nil, port=nil, protocol=nil, version=nil, weight=nil, enablehealthcheck=nil, healthy=nil, isolate=nil, createtime=nil, modifytime=nil, metadatas=nil, ttl=nil, instanceversion=nil, healthstatus=nil, comment=nil)
          @Id = id
          @Service = service
          @Namespace = namespace
          @Host = host
          @Port = port
          @Protocol = protocol
          @Version = version
          @Weight = weight
          @EnableHealthCheck = enablehealthcheck
          @Healthy = healthy
          @Isolate = isolate
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Metadatas = metadatas
          @Ttl = ttl
          @InstanceVersion = instanceversion
          @HealthStatus = healthstatus
          @Comment = comment
        end

        def deserialize(params)
          @Id = params['Id']
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Host = params['Host']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @Version = params['Version']
          @Weight = params['Weight']
          @EnableHealthCheck = params['EnableHealthCheck']
          @Healthy = params['Healthy']
          @Isolate = params['Isolate']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
          @Ttl = params['Ttl']
          @InstanceVersion = params['InstanceVersion']
          @HealthStatus = params['HealthStatus']
          @Comment = params['Comment']
        end
      end

      # 实例信息
      class GovernanceInstanceInput < TencentCloud::Common::AbstractModel
        # @param Service: 实例所在服务名。
        # @type Service: String
        # @param Namespace: 实例服务所在命名空间。
        # @type Namespace: String
        # @param Weight: 实例负载均衡权重信息。不填默认为100。
        # @type Weight: Integer
        # @param Healthy: 实例默认健康信息。不填默认为健康。
        # @type Healthy: Boolean
        # @param Isolate: 实例隔离信息。不填默认为非隔离。
        # @type Isolate: Boolean
        # @param Host: 实例ip。
        # @type Host: String
        # @param Port: 实例监听端口。
        # @type Port: Integer
        # @param Protocol: 实例使用协议。不填默认为空。
        # @type Protocol: String
        # @param InstanceVersion: 实例版本。不填默认为空。
        # @type InstanceVersion: String
        # @param EnableHealthCheck: 是否启用健康检查。不填默认不启用。
        # @type EnableHealthCheck: Boolean
        # @param Ttl: 上报心跳时间间隔。若 EnableHealthCheck 为不启用，则此参数不生效；若 EnableHealthCheck 启用，此参数不填，则默认 ttl 为 5s。
        # @type Ttl: Integer

        attr_accessor :Service, :Namespace, :Weight, :Healthy, :Isolate, :Host, :Port, :Protocol, :InstanceVersion, :EnableHealthCheck, :Ttl

        def initialize(service=nil, namespace=nil, weight=nil, healthy=nil, isolate=nil, host=nil, port=nil, protocol=nil, instanceversion=nil, enablehealthcheck=nil, ttl=nil)
          @Service = service
          @Namespace = namespace
          @Weight = weight
          @Healthy = healthy
          @Isolate = isolate
          @Host = host
          @Port = port
          @Protocol = protocol
          @InstanceVersion = instanceversion
          @EnableHealthCheck = enablehealthcheck
          @Ttl = ttl
        end

        def deserialize(params)
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Weight = params['Weight']
          @Healthy = params['Healthy']
          @Isolate = params['Isolate']
          @Host = params['Host']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @InstanceVersion = params['InstanceVersion']
          @EnableHealthCheck = params['EnableHealthCheck']
          @Ttl = params['Ttl']
        end
      end

      # 实例信息
      class GovernanceInstanceUpdate < TencentCloud::Common::AbstractModel
        # @param Service: 实例所在服务名。
        # @type Service: String
        # @param Namespace: 实例服务所在命名空间。
        # @type Namespace: String
        # @param Weight: 实例负载均衡权重信息。不填默认为100。
        # @type Weight: Integer
        # @param Healthy: 实例默认健康信息。不填默认为健康。
        # @type Healthy: Boolean
        # @param Isolate: 实例隔离信息。不填默认为非隔离。
        # @type Isolate: Boolean
        # @param Host: 实例ip。
        # @type Host: String
        # @param Port: 实例监听端口。
        # @type Port: Integer
        # @param Protocol: 实例使用协议。不填默认为空。
        # @type Protocol: String
        # @param InstanceVersion: 实例版本。不填默认为空。
        # @type InstanceVersion: String
        # @param EnableHealthCheck: 是否启用健康检查。不填默认不启用。
        # @type EnableHealthCheck: Boolean
        # @param Ttl: 上报心跳时间间隔。若 EnableHealthCheck 为不启用，则此参数不生效；若 EnableHealthCheck 启用，此参数不填，则默认 ttl 为 5s。
        # @type Ttl: Integer
        # @param Id: 治理中心服务实例id。
        # @type Id: String
        # @param Metadatas: 元数据信息。
        # @type Metadatas: Array

        attr_accessor :Service, :Namespace, :Weight, :Healthy, :Isolate, :Host, :Port, :Protocol, :InstanceVersion, :EnableHealthCheck, :Ttl, :Id, :Metadatas

        def initialize(service=nil, namespace=nil, weight=nil, healthy=nil, isolate=nil, host=nil, port=nil, protocol=nil, instanceversion=nil, enablehealthcheck=nil, ttl=nil, id=nil, metadatas=nil)
          @Service = service
          @Namespace = namespace
          @Weight = weight
          @Healthy = healthy
          @Isolate = isolate
          @Host = host
          @Port = port
          @Protocol = protocol
          @InstanceVersion = instanceversion
          @EnableHealthCheck = enablehealthcheck
          @Ttl = ttl
          @Id = id
          @Metadatas = metadatas
        end

        def deserialize(params)
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Weight = params['Weight']
          @Healthy = params['Healthy']
          @Isolate = params['Isolate']
          @Host = params['Host']
          @Port = params['Port']
          @Protocol = params['Protocol']
          @InstanceVersion = params['InstanceVersion']
          @EnableHealthCheck = params['EnableHealthCheck']
          @Ttl = params['Ttl']
          @Id = params['Id']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
        end
      end

      # 服务契约接口定义
      class GovernanceInterfaceDescription < TencentCloud::Common::AbstractModel
        # @param ID: 契约接口ID
        # @type ID: String
        # @param Method: 方法名称
        # @type Method: String
        # @param Path: 路径/接口名称
        # @type Path: String
        # @param Content: 内容
        # @type Content: String
        # @param Source: 创建来源
        # @type Source: String
        # @param Revision: 信息摘要
        # @type Revision: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param Name: 接口名称
        # @type Name: String

        attr_accessor :ID, :Method, :Path, :Content, :Source, :Revision, :CreateTime, :ModifyTime, :Name

        def initialize(id=nil, method=nil, path=nil, content=nil, source=nil, revision=nil, createtime=nil, modifytime=nil, name=nil)
          @ID = id
          @Method = method
          @Path = path
          @Content = content
          @Source = source
          @Revision = revision
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Name = name
        end

        def deserialize(params)
          @ID = params['ID']
          @Method = params['Method']
          @Path = params['Path']
          @Content = params['Content']
          @Source = params['Source']
          @Revision = params['Revision']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Name = params['Name']
        end
      end

      # 泳道组
      class GovernanceLaneGroup < TencentCloud::Common::AbstractModel
        # @param Name: 泳道名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param ID: 泳道组ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: String
        # @param TrafficEntries: 泳道入口服务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrafficEntries: Array
        # @param Destinations: 泳道服务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Destinations: Array
        # @param Description: 泳道组描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Rules: 该泳道组下的所有泳道规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rules: Array
        # @param Revision: 规则内容摘要
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Revision: String
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param Consistency: 规则一致性状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Consistency: String

        attr_accessor :Name, :ID, :TrafficEntries, :Destinations, :Description, :Rules, :Revision, :CreateTime, :ModifyTime, :Consistency

        def initialize(name=nil, id=nil, trafficentries=nil, destinations=nil, description=nil, rules=nil, revision=nil, createtime=nil, modifytime=nil, consistency=nil)
          @Name = name
          @ID = id
          @TrafficEntries = trafficentries
          @Destinations = destinations
          @Description = description
          @Rules = rules
          @Revision = revision
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Consistency = consistency
        end

        def deserialize(params)
          @Name = params['Name']
          @ID = params['ID']
          unless params['TrafficEntries'].nil?
            @TrafficEntries = []
            params['TrafficEntries'].each do |i|
              lanetrafficentry_tmp = LaneTrafficEntry.new
              lanetrafficentry_tmp.deserialize(i)
              @TrafficEntries << lanetrafficentry_tmp
            end
          end
          unless params['Destinations'].nil?
            @Destinations = []
            params['Destinations'].each do |i|
              governanceservicedestination_tmp = GovernanceServiceDestination.new
              governanceservicedestination_tmp.deserialize(i)
              @Destinations << governanceservicedestination_tmp
            end
          end
          @Description = params['Description']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              governancelanerule_tmp = GovernanceLaneRule.new
              governancelanerule_tmp.deserialize(i)
              @Rules << governancelanerule_tmp
            end
          end
          @Revision = params['Revision']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Consistency = params['Consistency']
        end
      end

      # 泳道规则
      class GovernanceLaneRule < TencentCloud::Common::AbstractModel
        # @param ID: 泳道规则ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ID: String
        # @param Name: 泳道名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param LaneGroup: 泳道所属泳道组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LaneGroup: String
        # @param Enable: 泳道规则启用状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Boolean
        # @param TrafficLabels: 流量标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrafficLabels: Array
        # @param TrafficMatchMode: 多个流量标签匹配方式
        # AND：与
        # OR：或
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TrafficMatchMode: String
        # @param LaneMatchMode: 泳道匹配方式
        # STRICT：严格匹配
        # PERMISSIVE：宽松匹配
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LaneMatchMode: String
        # @param TrafficGray: 泳道灰度规则
        # @type TrafficGray: :class:`Tencentcloud::Tse.v20201207.models.TrafficGray`
        # @param Description: 泳道规则描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param LaneLabelValue: 泳道标签内容
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LaneLabelValue: String
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param EnableTime: 启用时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableTime: String
        # @param ModifyTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param Priority: 泳道规则优先级
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Priority: Integer
        # @param Revision: 规则摘要
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Revision: String

        attr_accessor :ID, :Name, :LaneGroup, :Enable, :TrafficLabels, :TrafficMatchMode, :LaneMatchMode, :TrafficGray, :Description, :LaneLabelValue, :CreateTime, :EnableTime, :ModifyTime, :Priority, :Revision

        def initialize(id=nil, name=nil, lanegroup=nil, enable=nil, trafficlabels=nil, trafficmatchmode=nil, lanematchmode=nil, trafficgray=nil, description=nil, lanelabelvalue=nil, createtime=nil, enabletime=nil, modifytime=nil, priority=nil, revision=nil)
          @ID = id
          @Name = name
          @LaneGroup = lanegroup
          @Enable = enable
          @TrafficLabels = trafficlabels
          @TrafficMatchMode = trafficmatchmode
          @LaneMatchMode = lanematchmode
          @TrafficGray = trafficgray
          @Description = description
          @LaneLabelValue = lanelabelvalue
          @CreateTime = createtime
          @EnableTime = enabletime
          @ModifyTime = modifytime
          @Priority = priority
          @Revision = revision
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @LaneGroup = params['LaneGroup']
          @Enable = params['Enable']
          unless params['TrafficLabels'].nil?
            @TrafficLabels = []
            params['TrafficLabels'].each do |i|
              argument_tmp = Argument.new
              argument_tmp.deserialize(i)
              @TrafficLabels << argument_tmp
            end
          end
          @TrafficMatchMode = params['TrafficMatchMode']
          @LaneMatchMode = params['LaneMatchMode']
          unless params['TrafficGray'].nil?
            @TrafficGray = TrafficGray.new
            @TrafficGray.deserialize(params['TrafficGray'])
          end
          @Description = params['Description']
          @LaneLabelValue = params['LaneLabelValue']
          @CreateTime = params['CreateTime']
          @EnableTime = params['EnableTime']
          @ModifyTime = params['ModifyTime']
          @Priority = params['Priority']
          @Revision = params['Revision']
        end
      end

      # 治理中心命名空间
      class GovernanceNamespace < TencentCloud::Common::AbstractModel
        # @param Name: <p>命名空间名称。</p>
        # @type Name: String
        # @param Comment: <p>命名空间描述信息。</p>
        # @type Comment: String
        # @param CreateTime: <p>创建时间。</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>修改时间。</p>
        # @type ModifyTime: String
        # @param TotalServiceCount: <p>命名空间下总服务数据量</p>
        # @type TotalServiceCount: Integer
        # @param TotalHealthInstanceCount: <p>命名空间下总健康实例数量</p>
        # @type TotalHealthInstanceCount: Integer
        # @param TotalInstanceCount: <p>命名空间下总实例数量</p>
        # @type TotalInstanceCount: Integer
        # @param Id: <p>命名空间ID</p>
        # @type Id: String
        # @param Editable: <p>是否可以编辑</p>
        # @type Editable: Boolean
        # @param UserIds: <p>可以操作此命名空间的用户ID列表</p>
        # @type UserIds: Array
        # @param GroupIds: <p>可以操作此命名空间的用户组ID列表</p>
        # @type GroupIds: Array
        # @param RemoveUserIds: <p>移除可以操作此命名空间的用户ID列表</p>
        # @type RemoveUserIds: Array
        # @param RemoveGroupIds: <p>移除可以操作此命名空间的用户组ID列表</p>
        # @type RemoveGroupIds: Array
        # @param ServiceExportTo: <p>该命名空间下的服务对哪些命名空间可见</p>
        # @type ServiceExportTo: Array
        # @param SyncToGlobalRegistry: <p>是否开启同步到全局注册中心</p>
        # @type SyncToGlobalRegistry: Boolean
        # @param Metadatas: <p>元数据</p>
        # @type Metadatas: Array

        attr_accessor :Name, :Comment, :CreateTime, :ModifyTime, :TotalServiceCount, :TotalHealthInstanceCount, :TotalInstanceCount, :Id, :Editable, :UserIds, :GroupIds, :RemoveUserIds, :RemoveGroupIds, :ServiceExportTo, :SyncToGlobalRegistry, :Metadatas

        def initialize(name=nil, comment=nil, createtime=nil, modifytime=nil, totalservicecount=nil, totalhealthinstancecount=nil, totalinstancecount=nil, id=nil, editable=nil, userids=nil, groupids=nil, removeuserids=nil, removegroupids=nil, serviceexportto=nil, synctoglobalregistry=nil, metadatas=nil)
          @Name = name
          @Comment = comment
          @CreateTime = createtime
          @ModifyTime = modifytime
          @TotalServiceCount = totalservicecount
          @TotalHealthInstanceCount = totalhealthinstancecount
          @TotalInstanceCount = totalinstancecount
          @Id = id
          @Editable = editable
          @UserIds = userids
          @GroupIds = groupids
          @RemoveUserIds = removeuserids
          @RemoveGroupIds = removegroupids
          @ServiceExportTo = serviceexportto
          @SyncToGlobalRegistry = synctoglobalregistry
          @Metadatas = metadatas
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @TotalServiceCount = params['TotalServiceCount']
          @TotalHealthInstanceCount = params['TotalHealthInstanceCount']
          @TotalInstanceCount = params['TotalInstanceCount']
          @Id = params['Id']
          @Editable = params['Editable']
          @UserIds = params['UserIds']
          @GroupIds = params['GroupIds']
          @RemoveUserIds = params['RemoveUserIds']
          @RemoveGroupIds = params['RemoveGroupIds']
          @ServiceExportTo = params['ServiceExportTo']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
        end
      end

      # 治理中心命名空间输入参数
      class GovernanceNamespaceInput < TencentCloud::Common::AbstractModel
        # @param Name: <p>命名空间名。</p>
        # @type Name: String
        # @param Comment: <p>描述信息。</p>
        # @type Comment: String
        # @param UserIds: <p>新增的可以操作此命名空间的用户ID列表</p>
        # @type UserIds: Array
        # @param GroupIds: <p>新增的可以操作此命名空间的用户组ID列表</p>
        # @type GroupIds: Array
        # @param RemoveUserIds: <p>移除可以操作此命名空间的用户ID列表</p>
        # @type RemoveUserIds: Array
        # @param RemoveGroupIds: <p>移除可以操作此命名空间的用户组ID列表</p>
        # @type RemoveGroupIds: Array
        # @param ServiceExportTo: <p>该命名空间下的服务对哪些命名空间下可见，<br>1、为空或者不填写，表示仅当前命名空间可见<br>2、列表内容仅一个元素，且为字符 *，表示所有命名空间可见（包括新增）<br>3、列表内容为部份命名空间名称，则只对这些命名空间下可见</p>
        # @type ServiceExportTo: Array
        # @param SyncToGlobalRegistry: <p>是否开启同步到全局注册中心</p>
        # @type SyncToGlobalRegistry: Boolean

        attr_accessor :Name, :Comment, :UserIds, :GroupIds, :RemoveUserIds, :RemoveGroupIds, :ServiceExportTo, :SyncToGlobalRegistry

        def initialize(name=nil, comment=nil, userids=nil, groupids=nil, removeuserids=nil, removegroupids=nil, serviceexportto=nil, synctoglobalregistry=nil)
          @Name = name
          @Comment = comment
          @UserIds = userids
          @GroupIds = groupids
          @RemoveUserIds = removeuserids
          @RemoveGroupIds = removegroupids
          @ServiceExportTo = serviceexportto
          @SyncToGlobalRegistry = synctoglobalregistry
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          @UserIds = params['UserIds']
          @GroupIds = params['GroupIds']
          @RemoveUserIds = params['RemoveUserIds']
          @RemoveGroupIds = params['RemoveGroupIds']
          @ServiceExportTo = params['ServiceExportTo']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
        end
      end

      # 治理中心服务信息。
      class GovernanceService < TencentCloud::Common::AbstractModel
        # @param Name: <p>服务名称。</p>
        # @type Name: String
        # @param Namespace: <p>命名空间名称。</p>
        # @type Namespace: String
        # @param Metadatas: <p>元数据信息数组。</p>
        # @type Metadatas: Array
        # @param Comment: <p>描述信息。</p>
        # @type Comment: String
        # @param CreateTime: <p>创建时间。</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>修改时间。</p>
        # @type ModifyTime: String
        # @param Department: <p>服务所属部门。</p>
        # @type Department: String
        # @param Business: <p>服务所属业务。</p>
        # @type Business: String
        # @param HealthyInstanceCount: <p>健康服务实例数</p>
        # @type HealthyInstanceCount: Integer
        # @param TotalInstanceCount: <p>服务实例总数</p>
        # @type TotalInstanceCount: Integer
        # @param Id: <p>服务ID</p>
        # @type Id: String
        # @param Editable: <p>是否可以编辑</p>
        # @type Editable: Boolean
        # @param UserIds: <p>可以编辑该资源的用户ID</p>
        # @type UserIds: Array
        # @param GroupIds: <p>可以编辑该资源的用户组ID</p>
        # @type GroupIds: Array
        # @param RemoveUserIds: <p>移除可以编辑该资源的用户ID</p>
        # @type RemoveUserIds: Array
        # @param RemoveGroupIds: <p>移除可以编辑该资源的用户组ID</p>
        # @type RemoveGroupIds: Array
        # @param ExportTo: <p>该服务对哪些命名空间可见</p>
        # @type ExportTo: Array
        # @param Revision: <p>该服务信息摘要签名</p>
        # @type Revision: String
        # @param SyncToGlobalRegistry: <p>是否开启同步到全局注册中心</p>
        # @type SyncToGlobalRegistry: Boolean
        # @param IsolateInstanceCount: <p>隔离实例数</p>
        # @type IsolateInstanceCount: Integer
        # @param ServiceStatus: <p>服务健康状态</p>
        # @type ServiceStatus: Integer
        # @param Type: <p>服务类型</p><p>枚举值：</p><ul><li>0： 微服务（默认）</li><li>1： MCP Server</li><li>2： AI Agent</li></ul>
        # @type Type: Integer
        # @param ExtendedMetadata: <p>服务元数据</p>
        # @type ExtendedMetadata: Array

        attr_accessor :Name, :Namespace, :Metadatas, :Comment, :CreateTime, :ModifyTime, :Department, :Business, :HealthyInstanceCount, :TotalInstanceCount, :Id, :Editable, :UserIds, :GroupIds, :RemoveUserIds, :RemoveGroupIds, :ExportTo, :Revision, :SyncToGlobalRegistry, :IsolateInstanceCount, :ServiceStatus, :Type, :ExtendedMetadata

        def initialize(name=nil, namespace=nil, metadatas=nil, comment=nil, createtime=nil, modifytime=nil, department=nil, business=nil, healthyinstancecount=nil, totalinstancecount=nil, id=nil, editable=nil, userids=nil, groupids=nil, removeuserids=nil, removegroupids=nil, exportto=nil, revision=nil, synctoglobalregistry=nil, isolateinstancecount=nil, servicestatus=nil, type=nil, extendedmetadata=nil)
          @Name = name
          @Namespace = namespace
          @Metadatas = metadatas
          @Comment = comment
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Department = department
          @Business = business
          @HealthyInstanceCount = healthyinstancecount
          @TotalInstanceCount = totalinstancecount
          @Id = id
          @Editable = editable
          @UserIds = userids
          @GroupIds = groupids
          @RemoveUserIds = removeuserids
          @RemoveGroupIds = removegroupids
          @ExportTo = exportto
          @Revision = revision
          @SyncToGlobalRegistry = synctoglobalregistry
          @IsolateInstanceCount = isolateinstancecount
          @ServiceStatus = servicestatus
          @Type = type
          @ExtendedMetadata = extendedmetadata
        end

        def deserialize(params)
          @Name = params['Name']
          @Namespace = params['Namespace']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
          @Comment = params['Comment']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @Department = params['Department']
          @Business = params['Business']
          @HealthyInstanceCount = params['HealthyInstanceCount']
          @TotalInstanceCount = params['TotalInstanceCount']
          @Id = params['Id']
          @Editable = params['Editable']
          @UserIds = params['UserIds']
          @GroupIds = params['GroupIds']
          @RemoveUserIds = params['RemoveUserIds']
          @RemoveGroupIds = params['RemoveGroupIds']
          @ExportTo = params['ExportTo']
          @Revision = params['Revision']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
          @IsolateInstanceCount = params['IsolateInstanceCount']
          @ServiceStatus = params['ServiceStatus']
          @Type = params['Type']
          unless params['ExtendedMetadata'].nil?
            @ExtendedMetadata = []
            params['ExtendedMetadata'].each do |i|
              extendedmetadata_tmp = ExtendedMetadata.new
              extendedmetadata_tmp.deserialize(i)
              @ExtendedMetadata << extendedmetadata_tmp
            end
          end
        end
      end

      # 服务契约定义
      class GovernanceServiceContract < TencentCloud::Common::AbstractModel
        # @param Name: 契约名称
        # @type Name: String
        # @param Namespace: 所属服务命名空间
        # @type Namespace: String
        # @param Protocol: 协议
        # @type Protocol: String
        # @param ID: 契约ID
        # @type ID: String
        # @param Service: 所属服务名称
        # @type Service: String
        # @param Version: 版本
        # @type Version: String
        # @param Revision: 信息摘要
        # @type Revision: String
        # @param Content: 额外内容描述
        # @type Content: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param Interfaces: 契约接口列表
        # @type Interfaces: Array
        # @param Metadatas: 元数据
        # @type Metadatas: Array

        attr_accessor :Name, :Namespace, :Protocol, :ID, :Service, :Version, :Revision, :Content, :CreateTime, :ModifyTime, :Interfaces, :Metadatas

        def initialize(name=nil, namespace=nil, protocol=nil, id=nil, service=nil, version=nil, revision=nil, content=nil, createtime=nil, modifytime=nil, interfaces=nil, metadatas=nil)
          @Name = name
          @Namespace = namespace
          @Protocol = protocol
          @ID = id
          @Service = service
          @Version = version
          @Revision = revision
          @Content = content
          @CreateTime = createtime
          @ModifyTime = modifytime
          @Interfaces = interfaces
          @Metadatas = metadatas
        end

        def deserialize(params)
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Protocol = params['Protocol']
          @ID = params['ID']
          @Service = params['Service']
          @Version = params['Version']
          @Revision = params['Revision']
          @Content = params['Content']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          unless params['Interfaces'].nil?
            @Interfaces = []
            params['Interfaces'].each do |i|
              governanceinterfacedescription_tmp = GovernanceInterfaceDescription.new
              governanceinterfacedescription_tmp.deserialize(i)
              @Interfaces << governanceinterfacedescription_tmp
            end
          end
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
        end
      end

      # 服务契约版本信息
      class GovernanceServiceContractVersion < TencentCloud::Common::AbstractModel
        # @param Version: 契约版本
        # @type Version: String
        # @param Name: 契约名称
        # @type Name: String
        # @param Key: 唯一名称
        # @type Key: String

        attr_accessor :Version, :Name, :Key

        def initialize(version=nil, name=nil, key=nil)
          @Version = version
          @Name = name
          @Key = key
        end

        def deserialize(params)
          @Version = params['Version']
          @Name = params['Name']
          @Key = params['Key']
        end
      end

      # 服务实例组
      class GovernanceServiceDestination < TencentCloud::Common::AbstractModel
        # @param Namespace: 命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param Service: 服务
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Service: String
        # @param Labels: 实例标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Labels: Array

        attr_accessor :Namespace, :Service, :Labels

        def initialize(namespace=nil, service=nil, labels=nil)
          @Namespace = namespace
          @Service = service
          @Labels = labels
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Service = params['Service']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              routingdestinationrulelabel_tmp = RoutingDestinationRuleLabel.new
              routingdestinationrulelabel_tmp.deserialize(i)
              @Labels << routingdestinationrulelabel_tmp
            end
          end
        end
      end

      # 治理中心服务入参
      class GovernanceServiceInput < TencentCloud::Common::AbstractModel
        # @param Name: <p>服务名。</p>
        # @type Name: String
        # @param Namespace: <p>服务所属命名空间。</p>
        # @type Namespace: String
        # @param Comment: <p>服务描述信息。</p>
        # @type Comment: String
        # @param Metadatas: <p>服务元数据。</p>
        # @type Metadatas: Array
        # @param Department: <p>服务所属部门。</p>
        # @type Department: String
        # @param Business: <p>服务所属业务。</p>
        # @type Business: String
        # @param UserIds: <p>被添加进来可以操作此命名空间的用户ID列表</p>
        # @type UserIds: Array
        # @param GroupIds: <p>被添加进来可以操作此命名空间的用户组ID列表</p>
        # @type GroupIds: Array
        # @param RemoveUserIds: <p>从操作此命名空间的用户组ID列表被移除的ID列表</p>
        # @type RemoveUserIds: Array
        # @param RemoveGroupIds: <p>从可以操作此命名空间的用户组ID列表中被移除的ID列表</p>
        # @type RemoveGroupIds: Array
        # @param ExportTo: <p>该服务对哪些命名空间可见</p>
        # @type ExportTo: Array
        # @param SyncToGlobalRegistry: <p>是否开启同步到全局注册中心</p>
        # @type SyncToGlobalRegistry: Boolean
        # @param Type: <p>服务类型</p><p>枚举值：</p><ul><li>0： 微服务（默认）</li><li>1： MCP Server</li><li>2： AI Agent</li></ul><p>默认值：0</p>
        # @type Type: Integer
        # @param ExtendedMetadata: <p>拓展服务元数据</p>
        # @type ExtendedMetadata: Array

        attr_accessor :Name, :Namespace, :Comment, :Metadatas, :Department, :Business, :UserIds, :GroupIds, :RemoveUserIds, :RemoveGroupIds, :ExportTo, :SyncToGlobalRegistry, :Type, :ExtendedMetadata

        def initialize(name=nil, namespace=nil, comment=nil, metadatas=nil, department=nil, business=nil, userids=nil, groupids=nil, removeuserids=nil, removegroupids=nil, exportto=nil, synctoglobalregistry=nil, type=nil, extendedmetadata=nil)
          @Name = name
          @Namespace = namespace
          @Comment = comment
          @Metadatas = metadatas
          @Department = department
          @Business = business
          @UserIds = userids
          @GroupIds = groupids
          @RemoveUserIds = removeuserids
          @RemoveGroupIds = removegroupids
          @ExportTo = exportto
          @SyncToGlobalRegistry = synctoglobalregistry
          @Type = type
          @ExtendedMetadata = extendedmetadata
        end

        def deserialize(params)
          @Name = params['Name']
          @Namespace = params['Namespace']
          @Comment = params['Comment']
          unless params['Metadatas'].nil?
            @Metadatas = []
            params['Metadatas'].each do |i|
              metadata_tmp = Metadata.new
              metadata_tmp.deserialize(i)
              @Metadatas << metadata_tmp
            end
          end
          @Department = params['Department']
          @Business = params['Business']
          @UserIds = params['UserIds']
          @GroupIds = params['GroupIds']
          @RemoveUserIds = params['RemoveUserIds']
          @RemoveGroupIds = params['RemoveGroupIds']
          @ExportTo = params['ExportTo']
          @SyncToGlobalRegistry = params['SyncToGlobalRegistry']
          @Type = params['Type']
          unless params['ExtendedMetadata'].nil?
            @ExtendedMetadata = []
            params['ExtendedMetadata'].each do |i|
              extendedmetadata_tmp = ExtendedMetadata.new
              extendedmetadata_tmp.deserialize(i)
              @ExtendedMetadata << extendedmetadata_tmp
            end
          end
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

      # 键值对
      class KVPair < TencentCloud::Common::AbstractModel
        # @param Key: 键
        # @type Key: String
        # @param Value: 值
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

      # Kong网关主动健康检查配置
      class KongActiveHealthCheck < TencentCloud::Common::AbstractModel
        # @param HealthyInterval: <p>主动健康检查健康探测间隔，单位：秒，0表示不开启</p>
        # @type HealthyInterval: Integer
        # @param UnHealthyInterval: <p>主动健康检查异常探测间隔，单位：秒，0表示不开启</p>
        # @type UnHealthyInterval: Integer
        # @param HttpPath: <p>在 GET HTTP 请求中使用的路径，以作为主动运行状况检查的探测器运行。默认： ”/”。</p>
        # @type HttpPath: String
        # @param Timeout: <p>GET HTTP 请求的超时时间，单位：秒。默认 60。</p>
        # @type Timeout: Float
        # @param HostHeader: <p>Host头</p>
        # @type HostHeader: String

        attr_accessor :HealthyInterval, :UnHealthyInterval, :HttpPath, :Timeout, :HostHeader

        def initialize(healthyinterval=nil, unhealthyinterval=nil, httppath=nil, timeout=nil, hostheader=nil)
          @HealthyInterval = healthyinterval
          @UnHealthyInterval = unhealthyinterval
          @HttpPath = httppath
          @Timeout = timeout
          @HostHeader = hostheader
        end

        def deserialize(params)
          @HealthyInterval = params['HealthyInterval']
          @UnHealthyInterval = params['UnHealthyInterval']
          @HttpPath = params['HttpPath']
          @Timeout = params['Timeout']
          @HostHeader = params['HostHeader']
        end
      end

      # 云原生网关证书
      class KongCertificate < TencentCloud::Common::AbstractModel
        # @param Cert: 无
        # @type Cert: :class:`Tencentcloud::Tse.v20201207.models.KongCertificatesPreview`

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
        # @param Total: 证书列表总数
        # @type Total: Integer
        # @param CertificatesList: 无
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CertificatesList: Array
        # @param Pages: 证书列表总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Pages: Integer

        attr_accessor :Total, :CertificatesList, :Pages
        extend Gem::Deprecate
        deprecate :Pages, :none, 2026, 12
        deprecate :Pages=, :none, 2026, 12

        def initialize(total=nil, certificateslist=nil, pages=nil)
          @Total = total
          @CertificatesList = certificateslist
          @Pages = pages
        end

        def deserialize(params)
          @Total = params['Total']
          unless params['CertificatesList'].nil?
            @CertificatesList = []
            params['CertificatesList'].each do |i|
              kongcertificatespreview_tmp = KongCertificatesPreview.new
              kongcertificatespreview_tmp.deserialize(i)
              @CertificatesList << kongcertificatespreview_tmp
            end
          end
          @Pages = params['Pages']
        end
      end

      # 云原生网关证书预览信息
      class KongCertificatesPreview < TencentCloud::Common::AbstractModel
        # @param Name: <p>证书名称</p>
        # @type Name: String
        # @param Id: <p>Id</p>
        # @type Id: String
        # @param BindDomains: <p>绑定的域名</p>
        # @type BindDomains: Array
        # @param Status: <p>证书状态：expired(已过期)<br>                   active(生效中)</p>
        # @type Status: String
        # @param Crt: <p>证书pem格式</p>
        # @type Crt: String
        # @param Key: <p>证书私钥</p>
        # @type Key: String
        # @param ExpireTime: <p>证书过期时间</p>
        # @type ExpireTime: String
        # @param CreateTime: <p>证书上传时间</p>
        # @type CreateTime: String
        # @param IssueTime: <p>证书签发时间</p>
        # @type IssueTime: String
        # @param CertSource: <p>证书来源：native(kong自定义证书)<br>                    ssl(ssl平台证书)</p>
        # @type CertSource: String
        # @param CertId: <p>ssl平台证书Id</p>
        # @type CertId: String
        # @param CertType: <p>证书类型</p><p>枚举值：</p><ul><li>SVR： 服务证书</li><li>CA： CA证书</li></ul>
        # @type CertType: String
        # @param CertUsage: <p>证书用途</p><p>枚举值：</p><ul><li>SERVER： 用作服务端证书</li><li>CLIENT： 用作客户端证书</li></ul>
        # @type CertUsage: String
        # @param ReferCount: <p>证书被引用的次数</p>
        # @type ReferCount: Integer

        attr_accessor :Name, :Id, :BindDomains, :Status, :Crt, :Key, :ExpireTime, :CreateTime, :IssueTime, :CertSource, :CertId, :CertType, :CertUsage, :ReferCount

        def initialize(name=nil, id=nil, binddomains=nil, status=nil, crt=nil, key=nil, expiretime=nil, createtime=nil, issuetime=nil, certsource=nil, certid=nil, certtype=nil, certusage=nil, refercount=nil)
          @Name = name
          @Id = id
          @BindDomains = binddomains
          @Status = status
          @Crt = crt
          @Key = key
          @ExpireTime = expiretime
          @CreateTime = createtime
          @IssueTime = issuetime
          @CertSource = certsource
          @CertId = certid
          @CertType = certtype
          @CertUsage = certusage
          @ReferCount = refercount
        end

        def deserialize(params)
          @Name = params['Name']
          @Id = params['Id']
          @BindDomains = params['BindDomains']
          @Status = params['Status']
          @Crt = params['Crt']
          @Key = params['Key']
          @ExpireTime = params['ExpireTime']
          @CreateTime = params['CreateTime']
          @IssueTime = params['IssueTime']
          @CertSource = params['CertSource']
          @CertId = params['CertId']
          @CertType = params['CertType']
          @CertUsage = params['CertUsage']
          @ReferCount = params['ReferCount']
        end
      end

      # Kong网关被动健康检查配置
      class KongPassiveHealthCheck < TencentCloud::Common::AbstractModel
        # @param Type: 后端target协议类型，被动健康检查支持http和tcp，主动健康检查支持http
        # @type Type: String

        attr_accessor :Type

        def initialize(type=nil)
          @Type = type
        end

        def deserialize(params)
          @Type = params['Type']
        end
      end

      # 云原生网关路由信息
      class KongRoutePreview < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务ID</p>
        # @type ID: String
        # @param Name: <p>服务名字</p>
        # @type Name: String
        # @param Methods: <p>HTTP 方法列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Methods: Array
        # @param Paths: <p>路径列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Paths: Array
        # @param Hosts: <p>域名列表。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Hosts: Array
        # @param Protocols: <p>协议列表。</p>
        # @type Protocols: Array
        # @param PreserveHost: <p>是否保留 Host 头。</p>
        # @type PreserveHost: Boolean
        # @param HttpsRedirectStatusCode: <p>HTTPS 重定向状态码。</p>
        # @type HttpsRedirectStatusCode: Integer
        # @param StripPath: <p>是否去除匹配的路径前缀。</p>
        # @type StripPath: Boolean
        # @param CreatedTime: <p>创建时间。</p>
        # @type CreatedTime: String
        # @param ForceHttps: <p>是否开启了强制HTTPS</p>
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
        # @param Timeout: <p>超时时间</p>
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

      # 云原生网关服务详细信息
      class KongServiceDetail < TencentCloud::Common::AbstractModel
        # @param ID: 服务ID
        # @type ID: String
        # @param Name: 服务名字
        # @type Name: String
        # @param Protocol: 后端协议
        # @type Protocol: String
        # @param Path: 后端路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Timeout: 后端延时，单位ms
        # @type Timeout: Integer
        # @param Retries: 重试次数
        # @type Retries: Integer
        # @param Tags: 标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param UpstreamInfo: 后端配置
        # @type UpstreamInfo: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamInfo`
        # @param UpstreamType: 后端类型
        # @type UpstreamType: String
        # @param Editable: 是否可编辑
        # @type Editable: Boolean
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String

        attr_accessor :ID, :Name, :Protocol, :Path, :Timeout, :Retries, :Tags, :UpstreamInfo, :UpstreamType, :Editable, :CreatedTime

        def initialize(id=nil, name=nil, protocol=nil, path=nil, timeout=nil, retries=nil, tags=nil, upstreaminfo=nil, upstreamtype=nil, editable=nil, createdtime=nil)
          @ID = id
          @Name = name
          @Protocol = protocol
          @Path = path
          @Timeout = timeout
          @Retries = retries
          @Tags = tags
          @UpstreamInfo = upstreaminfo
          @UpstreamType = upstreamtype
          @Editable = editable
          @CreatedTime = createdtime
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Protocol = params['Protocol']
          @Path = params['Path']
          @Timeout = params['Timeout']
          @Retries = params['Retries']
          @Tags = params['Tags']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @UpstreamType = params['UpstreamType']
          @Editable = params['Editable']
          @CreatedTime = params['CreatedTime']
        end
      end

      # 云原生网关服务简洁预览信息
      class KongServiceLightPreview < TencentCloud::Common::AbstractModel
        # @param ID: 服务ID
        # @type ID: String
        # @param Name: 服务名字
        # @type Name: String
        # @param UpstreamInfo: 后端配置
        # @type UpstreamInfo: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamInfo`
        # @param UpstreamType: 后端类型
        # @type UpstreamType: String
        # @param CreatedTime: 创建时间
        # @type CreatedTime: String
        # @param Path: 请求路径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Protocol: 后端协议
        # @type Protocol: String
        # @param Retries: 重试次数
        # @type Retries: Integer
        # @param Timeout: 后端延时，单位ms
        # @type Timeout: Integer

        attr_accessor :ID, :Name, :UpstreamInfo, :UpstreamType, :CreatedTime, :Path, :Protocol, :Retries, :Timeout

        def initialize(id=nil, name=nil, upstreaminfo=nil, upstreamtype=nil, createdtime=nil, path=nil, protocol=nil, retries=nil, timeout=nil)
          @ID = id
          @Name = name
          @UpstreamInfo = upstreaminfo
          @UpstreamType = upstreamtype
          @CreatedTime = createdtime
          @Path = path
          @Protocol = protocol
          @Retries = retries
          @Timeout = timeout
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @UpstreamType = params['UpstreamType']
          @CreatedTime = params['CreatedTime']
          @Path = params['Path']
          @Protocol = params['Protocol']
          @Retries = params['Retries']
          @Timeout = params['Timeout']
        end
      end

      # 云原生网关服务预览信息
      class KongServicePreview < TencentCloud::Common::AbstractModel
        # @param ID: <p>服务ID</p>
        # @type ID: String
        # @param Name: <p>服务名字</p>
        # @type Name: String
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param UpstreamInfo: <p>后端配置</p>
        # @type UpstreamInfo: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamInfo`
        # @param UpstreamType: <p>后端类型</p>
        # @type UpstreamType: String
        # @param CreatedTime: <p>创建时间</p>
        # @type CreatedTime: String
        # @param Editable: <p>是否可编辑</p>
        # @type Editable: Boolean
        # @param Path: <p>请求路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param BreakerBadge: <p>该服务是否有服务级熔断策略。service=有，前端显示 [熔断]；空字符串=无，不显示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BreakerBadge: String
        # @param FallbackTargetBadge: <p>该服务是否被别的熔断策略当作降级目标。referenced=被至少一个策略引用，前端显示 [降级目标]；空字符串=没有被引用，不显示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FallbackTargetBadge: String

        attr_accessor :ID, :Name, :Tags, :UpstreamInfo, :UpstreamType, :CreatedTime, :Editable, :Path, :BreakerBadge, :FallbackTargetBadge

        def initialize(id=nil, name=nil, tags=nil, upstreaminfo=nil, upstreamtype=nil, createdtime=nil, editable=nil, path=nil, breakerbadge=nil, fallbacktargetbadge=nil)
          @ID = id
          @Name = name
          @Tags = tags
          @UpstreamInfo = upstreaminfo
          @UpstreamType = upstreamtype
          @CreatedTime = createdtime
          @Editable = editable
          @Path = path
          @BreakerBadge = breakerbadge
          @FallbackTargetBadge = fallbacktargetbadge
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          @Tags = params['Tags']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @UpstreamType = params['UpstreamType']
          @CreatedTime = params['CreatedTime']
          @Editable = params['Editable']
          @Path = params['Path']
          @BreakerBadge = params['BreakerBadge']
          @FallbackTargetBadge = params['FallbackTargetBadge']
        end
      end

      # kong实例的服务和路由列表
      class KongServiceRoute < TencentCloud::Common::AbstractModel
        # @param Service: <p>服务信息</p>
        # @type Service: :class:`Tencentcloud::Tse.v20201207.models.KongServicePreview`
        # @param RouteTotalCount: <p>路由总条数</p>
        # @type RouteTotalCount: Integer
        # @param RouteHasMore: <p>是否有未返回的路由</p>
        # @type RouteHasMore: Boolean
        # @param Routes: <p>路由信息</p>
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

      # kong服务路由列表
      class KongServiceRouteList < TencentCloud::Common::AbstractModel
        # @param RouteList: 路由列表。
        # @type RouteList: Array
        # @param TotalCount: 总数
        # @type TotalCount: Integer

        attr_accessor :RouteList, :TotalCount

        def initialize(routelist=nil, totalcount=nil)
          @RouteList = routelist
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['RouteList'].nil?
            @RouteList = []
            params['RouteList'].each do |i|
              kongroutepreview_tmp = KongRoutePreview.new
              kongroutepreview_tmp.deserialize(i)
              @RouteList << kongroutepreview_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # 返回kong的服务和路由列表
      class KongServiceWithRoutes < TencentCloud::Common::AbstractModel
        # @param ServiceList: <p>服务及路由列表</p>
        # @type ServiceList: Array
        # @param TotalCount: <p>总数</p>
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

      # kong实例的服务列表
      class KongServices < TencentCloud::Common::AbstractModel
        # @param ServiceList: kong实例的服务列表
        # @type ServiceList: Array
        # @param TotalCount: 列表总数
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
              kongservicepreview_tmp = KongServicePreview.new
              kongservicepreview_tmp.deserialize(i)
              @ServiceList << kongservicepreview_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # Kong Upstream中的Target
      class KongTarget < TencentCloud::Common::AbstractModel
        # @param Host: <p>Host</p>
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
        # @param Host: <p>IP或域名</p>
        # @type Host: String
        # @param Port: <p>端口</p>
        # @type Port: Integer
        # @param SourceID: <p>服务来源 ID。可通过 DescribeNativeGatewayServiceSources（查询网关服务来源实例列表）获取，或在控制台查看。</p>
        # @type SourceID: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param ServiceName: <p>服务（注册中心或Kubernetes中的服务）名字</p>
        # @type ServiceName: String
        # @param Targets: <p>服务后端类型是IPList时提供</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Targets: Array
        # @param SourceType: <p>服务来源类型</p>
        # @type SourceType: String
        # @param ScfType: <p>SCF函数类型</p>
        # @type ScfType: String
        # @param ScfNamespace: <p>SCF函数命名空间</p>
        # @type ScfNamespace: String
        # @param ScfLambdaName: <p>SCF函数名</p>
        # @type ScfLambdaName: String
        # @param ScfLambdaQualifier: <p>SCF函数版本</p>
        # @type ScfLambdaQualifier: String
        # @param SlowStart: <p>冷启动时间，单位秒</p>
        # @type SlowStart: Integer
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
        # @param AutoScalingGroupID: <p>CVM 弹性伸缩组 ID，仅 UpstreamType 为 IPList 时有效。可通过弹性伸缩控制台或 DescribeAutoScalingGroups 获取，且伸缩组 VPC 须与网关 VPC 一致。</p>
        # @type AutoScalingGroupID: String
        # @param AutoScalingCvmPort: <p>CVM弹性伸缩组端口</p>
        # @type AutoScalingCvmPort: Integer
        # @param AutoScalingTatCmdStatus: <p>CVM弹性伸缩组使用的CVM TAT命令状态</p>
        # @type AutoScalingTatCmdStatus: String
        # @param AutoScalingHookStatus: <p>CVM弹性伸缩组生命周期挂钩状态</p>
        # @type AutoScalingHookStatus: String
        # @param SourceName: <p>服务来源的名字</p>
        # @type SourceName: String
        # @param RealSourceType: <p>精确的服务来源类型，新建服务来源时候传入的类型</p>
        # @type RealSourceType: String
        # @param HealthStatus: <p>upstream健康状态HEALTHY（健康）, UNHEALTHY（异常）, HEALTHCHECKS_OFF（未开启）和NONE（不支持健康检查）</p>
        # @type HealthStatus: String
        # @param ScfCamAuthEnable: <p>云函数是否开启CAM鉴权，不填时默认为开启(true)</p>
        # @type ScfCamAuthEnable: Boolean
        # @param ScfIsBase64Encoded: <p>云函数是否开启Base64编码，默认为false</p>
        # @type ScfIsBase64Encoded: Boolean
        # @param ScfIsIntegratedResponse: <p>云函数是否开启响应集成，默认为false</p>
        # @type ScfIsIntegratedResponse: Boolean

        attr_accessor :Host, :Port, :SourceID, :Namespace, :ServiceName, :Targets, :SourceType, :ScfType, :ScfNamespace, :ScfLambdaName, :ScfLambdaQualifier, :SlowStart, :Algorithm, :HashOn, :HashOnHeader, :HashOnCookie, :HashOnCookiePath, :Slots, :AutoScalingGroupID, :AutoScalingCvmPort, :AutoScalingTatCmdStatus, :AutoScalingHookStatus, :SourceName, :RealSourceType, :HealthStatus, :ScfCamAuthEnable, :ScfIsBase64Encoded, :ScfIsIntegratedResponse

        def initialize(host=nil, port=nil, sourceid=nil, namespace=nil, servicename=nil, targets=nil, sourcetype=nil, scftype=nil, scfnamespace=nil, scflambdaname=nil, scflambdaqualifier=nil, slowstart=nil, algorithm=nil, hashon=nil, hashonheader=nil, hashoncookie=nil, hashoncookiepath=nil, slots=nil, autoscalinggroupid=nil, autoscalingcvmport=nil, autoscalingtatcmdstatus=nil, autoscalinghookstatus=nil, sourcename=nil, realsourcetype=nil, healthstatus=nil, scfcamauthenable=nil, scfisbase64encoded=nil, scfisintegratedresponse=nil)
          @Host = host
          @Port = port
          @SourceID = sourceid
          @Namespace = namespace
          @ServiceName = servicename
          @Targets = targets
          @SourceType = sourcetype
          @ScfType = scftype
          @ScfNamespace = scfnamespace
          @ScfLambdaName = scflambdaname
          @ScfLambdaQualifier = scflambdaqualifier
          @SlowStart = slowstart
          @Algorithm = algorithm
          @HashOn = hashon
          @HashOnHeader = hashonheader
          @HashOnCookie = hashoncookie
          @HashOnCookiePath = hashoncookiepath
          @Slots = slots
          @AutoScalingGroupID = autoscalinggroupid
          @AutoScalingCvmPort = autoscalingcvmport
          @AutoScalingTatCmdStatus = autoscalingtatcmdstatus
          @AutoScalingHookStatus = autoscalinghookstatus
          @SourceName = sourcename
          @RealSourceType = realsourcetype
          @HealthStatus = healthstatus
          @ScfCamAuthEnable = scfcamauthenable
          @ScfIsBase64Encoded = scfisbase64encoded
          @ScfIsIntegratedResponse = scfisintegratedresponse
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @SourceID = params['SourceID']
          @Namespace = params['Namespace']
          @ServiceName = params['ServiceName']
          unless params['Targets'].nil?
            @Targets = []
            params['Targets'].each do |i|
              kongtarget_tmp = KongTarget.new
              kongtarget_tmp.deserialize(i)
              @Targets << kongtarget_tmp
            end
          end
          @SourceType = params['SourceType']
          @ScfType = params['ScfType']
          @ScfNamespace = params['ScfNamespace']
          @ScfLambdaName = params['ScfLambdaName']
          @ScfLambdaQualifier = params['ScfLambdaQualifier']
          @SlowStart = params['SlowStart']
          @Algorithm = params['Algorithm']
          @HashOn = params['HashOn']
          @HashOnHeader = params['HashOnHeader']
          @HashOnCookie = params['HashOnCookie']
          @HashOnCookiePath = params['HashOnCookiePath']
          @Slots = params['Slots']
          @AutoScalingGroupID = params['AutoScalingGroupID']
          @AutoScalingCvmPort = params['AutoScalingCvmPort']
          @AutoScalingTatCmdStatus = params['AutoScalingTatCmdStatus']
          @AutoScalingHookStatus = params['AutoScalingHookStatus']
          @SourceName = params['SourceName']
          @RealSourceType = params['RealSourceType']
          @HealthStatus = params['HealthStatus']
          @ScfCamAuthEnable = params['ScfCamAuthEnable']
          @ScfIsBase64Encoded = params['ScfIsBase64Encoded']
          @ScfIsIntegratedResponse = params['ScfIsIntegratedResponse']
        end
      end

      # kong后端upstream列表
      class KongUpstreamList < TencentCloud::Common::AbstractModel
        # @param UpstreamList: 无
        # @type UpstreamList: Array

        attr_accessor :UpstreamList

        def initialize(upstreamlist=nil)
          @UpstreamList = upstreamlist
        end

        def deserialize(params)
          unless params['UpstreamList'].nil?
            @UpstreamList = []
            params['UpstreamList'].each do |i|
              kongupstreampreview_tmp = KongUpstreamPreview.new
              kongupstreampreview_tmp.deserialize(i)
              @UpstreamList << kongupstreampreview_tmp
            end
          end
        end
      end

      # 云原生网关Upstream信息
      class KongUpstreamPreview < TencentCloud::Common::AbstractModel
        # @param ID: 服务ID
        # @type ID: String
        # @param Name: 服务名字
        # @type Name: String
        # @param Target: 后端配置
        # @type Target: Array

        attr_accessor :ID, :Name, :Target

        def initialize(id=nil, name=nil, target=nil)
          @ID = id
          @Name = name
          @Target = target
        end

        def deserialize(params)
          @ID = params['ID']
          @Name = params['Name']
          unless params['Target'].nil?
            @Target = []
            params['Target'].each do |i|
              kongtarget_tmp = KongTarget.new
              kongtarget_tmp.deserialize(i)
              @Target << kongtarget_tmp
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

      # 标签
      class Label < TencentCloud::Common::AbstractModel
        # @param Key: 标签键名称
        # @type Key: String
        # @param Value: 标签值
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

      # 泳道入口信息
      class LaneTrafficEntry < TencentCloud::Common::AbstractModel
        # @param EntryType:    // type == "polarismesh.cn/gateway/tse-gateway, 则 selector 为 TSEGatewaySelector
        #    // type == "polarismesh.cn/gateway/spring-cloud-gateway", 则 selector 为 ServiceGatewaySelector
        #    // type == "polarismesh.cn/service, 则 selector 为 ServiceSelector
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EntryType: String
        # @param TSEGatewaySelector: TSE云原生网关选择器
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TSEGatewaySelector: :class:`Tencentcloud::Tse.v20201207.models.TSEGatewaySelector`
        # @param ServiceGatewaySelector: 微服务网关选择器
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceGatewaySelector: :class:`Tencentcloud::Tse.v20201207.models.ServiceGatewaySelector`
        # @param ServiceSelector: 普通微服务选择器
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceSelector: :class:`Tencentcloud::Tse.v20201207.models.ServiceSelector`

        attr_accessor :EntryType, :TSEGatewaySelector, :ServiceGatewaySelector, :ServiceSelector

        def initialize(entrytype=nil, tsegatewayselector=nil, servicegatewayselector=nil, serviceselector=nil)
          @EntryType = entrytype
          @TSEGatewaySelector = tsegatewayselector
          @ServiceGatewaySelector = servicegatewayselector
          @ServiceSelector = serviceselector
        end

        def deserialize(params)
          @EntryType = params['EntryType']
          unless params['TSEGatewaySelector'].nil?
            @TSEGatewaySelector = TSEGatewaySelector.new
            @TSEGatewaySelector.deserialize(params['TSEGatewaySelector'])
          end
          unless params['ServiceGatewaySelector'].nil?
            @ServiceGatewaySelector = ServiceGatewaySelector.new
            @ServiceGatewaySelector.deserialize(params['ServiceGatewaySelector'])
          end
          unless params['ServiceSelector'].nil?
            @ServiceSelector = ServiceSelector.new
            @ServiceSelector.deserialize(params['ServiceSelector'])
          end
        end
      end

      # 参数限流的规则
      class LimitRule < TencentCloud::Common::AbstractModel
        # @param AccurateQpsThresholds: 精确限流阈值
        # @type AccurateQpsThresholds: Array
        # @param Filters: 请求匹配条件
        # @type Filters: Array
        # @param LimitBy: 参数限流依据组合
        # @type LimitBy: Array
        # @param QpsThresholds: 限流阈值
        # @type QpsThresholds: Array
        # @param Enabled: 是否启用该条参数限流规则。不传或 true 表示启用；false 表示禁用，配置保留但不对流量生效。与 LimitDetail.Enabled（整个限流插件开关）相互独立。
        # @type Enabled: Boolean

        attr_accessor :AccurateQpsThresholds, :Filters, :LimitBy, :QpsThresholds, :Enabled

        def initialize(accurateqpsthresholds=nil, filters=nil, limitby=nil, qpsthresholds=nil, enabled=nil)
          @AccurateQpsThresholds = accurateqpsthresholds
          @Filters = filters
          @LimitBy = limitby
          @QpsThresholds = qpsthresholds
          @Enabled = enabled
        end

        def deserialize(params)
          unless params['AccurateQpsThresholds'].nil?
            @AccurateQpsThresholds = []
            params['AccurateQpsThresholds'].each do |i|
              accurateqpsthreshold_tmp = AccurateQpsThreshold.new
              accurateqpsthreshold_tmp.deserialize(i)
              @AccurateQpsThresholds << accurateqpsthreshold_tmp
            end
          end
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              rulefilter_tmp = RuleFilter.new
              rulefilter_tmp.deserialize(i)
              @Filters << rulefilter_tmp
            end
          end
          unless params['LimitBy'].nil?
            @LimitBy = []
            params['LimitBy'].each do |i|
              keyvalue_tmp = KeyValue.new
              keyvalue_tmp.deserialize(i)
              @LimitBy << keyvalue_tmp
            end
          end
          unless params['QpsThresholds'].nil?
            @QpsThresholds = []
            params['QpsThresholds'].each do |i|
              qpsthreshold_tmp = QpsThreshold.new
              qpsthreshold_tmp.deserialize(i)
              @QpsThresholds << qpsthreshold_tmp
            end
          end
          @Enabled = params['Enabled']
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

      # 获取云原生API网关实例列表响应结果。
      class ListCloudNativeAPIGatewayResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数。
        # @type TotalCount: Integer
        # @param GatewayList: 云原生API网关实例列表。
        # @type GatewayList: Array

        attr_accessor :TotalCount, :GatewayList

        def initialize(totalcount=nil, gatewaylist=nil)
          @TotalCount = totalcount
          @GatewayList = gatewaylist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['GatewayList'].nil?
            @GatewayList = []
            params['GatewayList'].each do |i|
              describecloudnativeapigatewayresult_tmp = DescribeCloudNativeAPIGatewayResult.new
              describecloudnativeapigatewayresult_tmp.deserialize(i)
              @GatewayList << describecloudnativeapigatewayresult_tmp
            end
          end
        end
      end

      # 获取云原生API网关实例策略绑定网关分组列表响应结果。
      class ListCloudNativeAPIGatewayStrategyBindingGroupInfoResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: 数量
        # @type TotalCount: Integer
        # @param GroupInfos: 云原生API网关实例策略绑定网关分组列表
        # @type GroupInfos: Array

        attr_accessor :TotalCount, :GroupInfos

        def initialize(totalcount=nil, groupinfos=nil)
          @TotalCount = totalcount
          @GroupInfos = groupinfos
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['GroupInfos'].nil?
            @GroupInfos = []
            params['GroupInfos'].each do |i|
              cloudnativeapigatewaystrategybindinggroupinfo_tmp = CloudNativeAPIGatewayStrategyBindingGroupInfo.new
              cloudnativeapigatewaystrategybindinggroupinfo_tmp.deserialize(i)
              @GroupInfos << cloudnativeapigatewaystrategybindinggroupinfo_tmp
            end
          end
        end
      end

      # 获取云原生API网关实例策略响应结果。
      class ListCloudNativeAPIGatewayStrategyResult < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数。
        # @type TotalCount: Integer
        # @param StrategyList: 云原生API网关实例策略列表。
        # @type StrategyList: Array

        attr_accessor :TotalCount, :StrategyList

        def initialize(totalcount=nil, strategylist=nil)
          @TotalCount = totalcount
          @StrategyList = strategylist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['StrategyList'].nil?
            @StrategyList = []
            params['StrategyList'].each do |i|
              cloudnativeapigatewaystrategy_tmp = CloudNativeAPIGatewayStrategy.new
              cloudnativeapigatewaystrategy_tmp.deserialize(i)
              @StrategyList << cloudnativeapigatewaystrategy_tmp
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

      # 新增Location字段，展示zone/region/campus
      class Location < TencentCloud::Common::AbstractModel
        # @param Region: 大区
        # @type Region: String
        # @param Zone: 可用区
        # @type Zone: String
        # @param Campus: 机房
        # @type Campus: String

        attr_accessor :Region, :Zone, :Campus

        def initialize(region=nil, zone=nil, campus=nil)
          @Region = region
          @Zone = zone
          @Campus = campus
        end

        def deserialize(params)
          @Region = params['Region']
          @Zone = params['Zone']
          @Campus = params['Campus']
        end
      end

      # 引擎实例维护窗口
      class MaintenanceWindow < TencentCloud::Common::AbstractModel
        # @param TimeZone: <p>时区</p>
        # @type TimeZone: String
        # @param DayOfWeek: <p>星期</p>
        # @type DayOfWeek: Integer
        # @param StartTime: <p>开始时间</p><p>参数格式：hh:mm</p>
        # @type StartTime: String
        # @param EndTime: <p>结束时间</p><p>参数格式：hh:mm</p>
        # @type EndTime: String

        attr_accessor :TimeZone, :DayOfWeek, :StartTime, :EndTime

        def initialize(timezone=nil, dayofweek=nil, starttime=nil, endtime=nil)
          @TimeZone = timezone
          @DayOfWeek = dayofweek
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @TimeZone = params['TimeZone']
          @DayOfWeek = params['DayOfWeek']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 元数据信息
      class Metadata < TencentCloud::Common::AbstractModel
        # @param Key: 元数据键名。
        # @type Key: String
        # @param Value: 元数据键值。不填则默认为空字符串。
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
        # @type ServiceConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailServiceConfigPatch`
        # @param AuthConfig: <p>审核服务鉴权局部更新配置</p>
        # @type AuthConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailAuthConfigPatch`
        # @param DecisionConfig: <p>审核响应判定局部更新配置</p>
        # @type DecisionConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailDecisionConfigPatch`
        # @param BehaviorConfig: <p>处理行为局部更新配置</p>
        # @type BehaviorConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailBehaviorConfigPatch`
        # @param FilterConfig: <p>过滤与采样局部更新配置</p>
        # @type FilterConfig: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailFilterConfigPatch`
        # @param Scope: <p>资源绑定范围，global 或 resource。修改时传入的是新的完整范围，不是增量追加。</p>
        # @type Scope: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailScopeInput`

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
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.ModifyAIGWCustomGuardrailPolicyResult`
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
        # @type Policy: :class:`Tencentcloud::Tse.v20201207.models.CustomGuardrailPolicy`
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

      # ModifyAutoScalerResourceStrategy请求参数结构体
      class ModifyAutoScalerResourceStrategyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param StrategyName: 策略名称
        # @type StrategyName: String
        # @param Description: 策略描述
        # @type Description: String
        # @param Config: 指标伸缩配置
        # @type Config: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyAutoScalerConfig`
        # @param CronScalerConfig: 定时伸缩配置
        # @type CronScalerConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyCronScalerConfig`
        # @param MaxReplicas: 最大节点数
        # @type MaxReplicas: Integer
        # @param CronConfig: 指标伸缩配置
        # @type CronConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategyCronScalerConfig`

        attr_accessor :GatewayId, :StrategyId, :StrategyName, :Description, :Config, :CronScalerConfig, :MaxReplicas, :CronConfig
        extend Gem::Deprecate
        deprecate :CronScalerConfig, :none, 2026, 12
        deprecate :CronScalerConfig=, :none, 2026, 12
        deprecate :MaxReplicas, :none, 2026, 12
        deprecate :MaxReplicas=, :none, 2026, 12

        def initialize(gatewayid=nil, strategyid=nil, strategyname=nil, description=nil, config=nil, cronscalerconfig=nil, maxreplicas=nil, cronconfig=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
          @StrategyName = strategyname
          @Description = description
          @Config = config
          @CronScalerConfig = cronscalerconfig
          @MaxReplicas = maxreplicas
          @CronConfig = cronconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
          @StrategyName = params['StrategyName']
          @Description = params['Description']
          unless params['Config'].nil?
            @Config = CloudNativeAPIGatewayStrategyAutoScalerConfig.new
            @Config.deserialize(params['Config'])
          end
          unless params['CronScalerConfig'].nil?
            @CronScalerConfig = CloudNativeAPIGatewayStrategyCronScalerConfig.new
            @CronScalerConfig.deserialize(params['CronScalerConfig'])
          end
          @MaxReplicas = params['MaxReplicas']
          unless params['CronConfig'].nil?
            @CronConfig = CloudNativeAPIGatewayStrategyCronScalerConfig.new
            @CronConfig.deserialize(params['CronConfig'])
          end
        end
      end

      # ModifyAutoScalerResourceStrategy返回参数结构体
      class ModifyAutoScalerResourceStrategyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayCanaryRule请求参数结构体
      class ModifyCloudNativeAPIGatewayCanaryRuleRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关 ID
        # @type GatewayId: String
        # @param ServiceId: 服务 ID
        # @type ServiceId: String
        # @param Priority: 优先级，同一个服务的灰度规则优先级是唯一的
        # @type Priority: Integer
        # @param CanaryRule: 灰度规则配置
        # @type CanaryRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayCanaryRule`
        # @param CanaryRuleList: 灰度规则配置列表，如果配置了此参数，将以此参数为准，忽略Priority和CanaryRule参数
        # @type CanaryRuleList: Array

        attr_accessor :GatewayId, :ServiceId, :Priority, :CanaryRule, :CanaryRuleList

        def initialize(gatewayid=nil, serviceid=nil, priority=nil, canaryrule=nil, canaryrulelist=nil)
          @GatewayId = gatewayid
          @ServiceId = serviceid
          @Priority = priority
          @CanaryRule = canaryrule
          @CanaryRuleList = canaryrulelist
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceId = params['ServiceId']
          @Priority = params['Priority']
          unless params['CanaryRule'].nil?
            @CanaryRule = CloudNativeAPIGatewayCanaryRule.new
            @CanaryRule.deserialize(params['CanaryRule'])
          end
          unless params['CanaryRuleList'].nil?
            @CanaryRuleList = []
            params['CanaryRuleList'].each do |i|
              canarypriorityrule_tmp = CanaryPriorityRule.new
              canarypriorityrule_tmp.deserialize(i)
              @CanaryRuleList << canarypriorityrule_tmp
            end
          end
        end
      end

      # ModifyCloudNativeAPIGatewayCanaryRule返回参数结构体
      class ModifyCloudNativeAPIGatewayCanaryRuleResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayCertificate请求参数结构体
      class ModifyCloudNativeAPIGatewayCertificateRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 证书id
        # @type Id: String
        # @param Name: 证书名称，即将废弃
        # @type Name: String
        # @param Key: 证书私钥，CertSource为native时必填。
        # @type Key: String
        # @param Crt: 证书pem格式，CertSource为native时必填。
        # @type Crt: String
        # @param BindDomains: 绑定的域名，即将废弃
        # @type BindDomains: Array
        # @param CertId: ssl平台证书 Id，CertSource为ssl时必填。
        # @type CertId: String
        # @param CertSource: 证书来源
        # - ssl (ssl平台证书)，默认值
        # - native (kong自定义证书)
        # @type CertSource: String

        attr_accessor :GatewayId, :Id, :Name, :Key, :Crt, :BindDomains, :CertId, :CertSource
        extend Gem::Deprecate
        deprecate :Name, :none, 2026, 12
        deprecate :Name=, :none, 2026, 12
        deprecate :BindDomains, :none, 2026, 12
        deprecate :BindDomains=, :none, 2026, 12

        def initialize(gatewayid=nil, id=nil, name=nil, key=nil, crt=nil, binddomains=nil, certid=nil, certsource=nil)
          @GatewayId = gatewayid
          @Id = id
          @Name = name
          @Key = key
          @Crt = crt
          @BindDomains = binddomains
          @CertId = certid
          @CertSource = certsource
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @Name = params['Name']
          @Key = params['Key']
          @Crt = params['Crt']
          @BindDomains = params['BindDomains']
          @CertId = params['CertId']
          @CertSource = params['CertSource']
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
        # @param Priority: <p>优先级，默认Medium</p><p>枚举值：</p><ul><li>Low： 低优先级</li><li>Medium： 中优先级</li><li>High： 高优先级</li></ul>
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
        # @type ModelServiceRoute: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelServiceRoute`
        # @param MatchHeaders: <p>Header 路由匹配规则。当前仅支持 Operator=exact。</p>
        # @type MatchHeaders: Array
        # @param ModelNameRoute: <p>按请求体顶层 model 字段匹配模型 API 的全量最终态配置。要保留现值必须提交完整对象；省略或 null 表示清空。</p>
        # @type ModelNameRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWModelNameRoute`
        # @param EnableCrossServiceFallback: <p>是否启用跨服务 Fallback。</p>
        # @type EnableCrossServiceFallback: Boolean
        # @param CrossServiceFallbackConfig: <p>跨服务 Fallback 配置。EnableCrossServiceFallback=true 时必填。</p>
        # @type CrossServiceFallbackConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWCrossServiceFallbackConfig`
        # @param TagFilter: <p>标签过滤策略。需要网关版本 ≥ 3.9.4。</p>
        # @type TagFilter: :class:`Tencentcloud::Tse.v20201207.models.AIGWTagFilter`
        # @param LogConfig: <p>日志输出配置。需要网关版本 ≥ 3.9.4。</p>
        # @type LogConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLogConfig`
        # @param MaxDocumentsConfig: <p>AI 网关Rerank场景最大文档数限制配置</p>
        # @type MaxDocumentsConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWRerankMaxDocumentsConfig`
        # @param SensitiveWordRoute: 敏感信息路由配置。PolicyIds 可选择已启用且生效范围覆盖本模型 API 的内容安全策略，最多 10 个，不得重复。
        # @type SensitiveWordRoute: :class:`Tencentcloud::Tse.v20201207.models.AIGWSensitiveWordRoute`
        # @param PriorityScheduleConfig: <p>请求优先级配置</p>
        # @type PriorityScheduleConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWPriorityScheduleConfig`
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
        # @type ModelFallbackRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelFallbackRule`
        # @param EnableModelParamCheck: <p>修改开启模型参数校验，是否校验客户端传递的 model 参数, 模型选择方式为 PassThrough 时必填</p>
        # @type EnableModelParamCheck: Boolean
        # @param ModelParamCheckRule: <p>修改模型检验信息，EnableModelParamCheck 为 true 时必填。</p>
        # @type ModelParamCheckRule: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayLLMModelParamCheckInfo`
        # @param Description: <p>修改描述。</p>
        # @type Description: String
        # @param UpstreamURL: <p>修改模型服务地址</p>
        # @type UpstreamURL: String
        # @param ConnectTimeout: <p>连接超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p><p>默认值：10000</p>
        # @type ConnectTimeout: Integer
        # @param WriteTimeout: <p>写入超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p><p>默认值：60000</p>
        # @type WriteTimeout: Integer
        # @param ReadTimeout: <p>读取超时时间</p><p>取值范围：[1, 3600000]</p><p>单位：毫秒</p><p>默认值：60000</p>
        # @type ReadTimeout: Integer
        # @param Retries: <p>重试次数</p><p>取值范围：[0, 5]</p><p>单位：次</p><p>默认值：0</p>
        # @type Retries: Integer
        # @param UpstreamUrlMode: <p>路径拼接模式</p><p>枚举值：</p><ul><li>FixedPath： 固定路径</li><li>AutoConcat： 自动拼接</li></ul>
        # @type UpstreamUrlMode: String
        # @param SNI: <p>SNI</p>
        # @type SNI: String
        # @param QuotaLimit: <p>模型服务级别的配额上限（RPM/TPM）。需要网关版本 ≥ 3.9.4。</p>
        # @type QuotaLimit: :class:`Tencentcloud::Tse.v20201207.models.AIGWLLMQuotaLimit`
        # @param Tags: <p>标签</p>
        # @type Tags: Array
        # @param ModelRewriteRules: <p>模型改写规则</p>
        # @type ModelRewriteRules: Array
        # @param SourceId: <p>来源 id</p>
        # @type SourceId: String
        # @param Namespace: <p>命名空间</p>
        # @type Namespace: String
        # @param ServiceName: <p>服务名字</p>
        # @type ServiceName: String
        # @param Protocol: <p>协议</p>
        # @type Protocol: String
        # @param ExtParams: <p>扩展参数</p>
        # @type ExtParams: Array
        # @param KeyRotationEnabled: <p>密钥轮转开关</p>
        # @type KeyRotationEnabled: Boolean
        # @param KeyRotationPeriodDays: <p>密钥轮转天数</p>
        # @type KeyRotationPeriodDays: Integer
        # @param ExternalInstanceId: <p>外部服务来源ID</p>
        # @type ExternalInstanceId: String
        # @param CustomProviderName: <p>自定义供应商名称</p><p>仅当Provider值为&quot;custom&quot;时允许填写</p>
        # @type CustomProviderName: String
        # @param LoadBalanceConfig: <p>负载均衡配置</p>
        # @type LoadBalanceConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLoadBalanceConfig`
        # @param LengthLimitConfig: <p>内容长度限制配置</p>
        # @type LengthLimitConfig: :class:`Tencentcloud::Tse.v20201207.models.AIGWLengthLimitConfig`
        # @param SmartBalance: <p>智能负载均衡配置</p>
        # @type SmartBalance: :class:`Tencentcloud::Tse.v20201207.models.AIGWSmartBalanceConfig`
        # @param CustomProviderId: <p>模型自定义供应商 ID</p>
        # @type CustomProviderId: String

        attr_accessor :GatewayId, :ModelServiceId, :Name, :DefaultModel, :ModelSelector, :EnableModelFallback, :ModelFallbackRule, :EnableModelParamCheck, :ModelParamCheckRule, :Description, :UpstreamURL, :ConnectTimeout, :WriteTimeout, :ReadTimeout, :Retries, :UpstreamUrlMode, :SNI, :QuotaLimit, :Tags, :ModelRewriteRules, :SourceId, :Namespace, :ServiceName, :Protocol, :ExtParams, :KeyRotationEnabled, :KeyRotationPeriodDays, :ExternalInstanceId, :CustomProviderName, :LoadBalanceConfig, :LengthLimitConfig, :SmartBalance, :CustomProviderId

        def initialize(gatewayid=nil, modelserviceid=nil, name=nil, defaultmodel=nil, modelselector=nil, enablemodelfallback=nil, modelfallbackrule=nil, enablemodelparamcheck=nil, modelparamcheckrule=nil, description=nil, upstreamurl=nil, connecttimeout=nil, writetimeout=nil, readtimeout=nil, retries=nil, upstreamurlmode=nil, sni=nil, quotalimit=nil, tags=nil, modelrewriterules=nil, sourceid=nil, namespace=nil, servicename=nil, protocol=nil, extparams=nil, keyrotationenabled=nil, keyrotationperioddays=nil, externalinstanceid=nil, customprovidername=nil, loadbalanceconfig=nil, lengthlimitconfig=nil, smartbalance=nil, customproviderid=nil)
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
          @SourceId = sourceid
          @Namespace = namespace
          @ServiceName = servicename
          @Protocol = protocol
          @ExtParams = extparams
          @KeyRotationEnabled = keyrotationenabled
          @KeyRotationPeriodDays = keyrotationperioddays
          @ExternalInstanceId = externalinstanceid
          @CustomProviderName = customprovidername
          @LoadBalanceConfig = loadbalanceconfig
          @LengthLimitConfig = lengthlimitconfig
          @SmartBalance = smartbalance
          @CustomProviderId = customproviderid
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
          @KeyRotationEnabled = params['KeyRotationEnabled']
          @KeyRotationPeriodDays = params['KeyRotationPeriodDays']
          @ExternalInstanceId = params['ExternalInstanceId']
          @CustomProviderName = params['CustomProviderName']
          unless params['LoadBalanceConfig'].nil?
            @LoadBalanceConfig = AIGWLoadBalanceConfig.new
            @LoadBalanceConfig.deserialize(params['LoadBalanceConfig'])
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

      # ModifyCloudNativeAPIGateway请求参数结构体
      class ModifyCloudNativeAPIGatewayRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param Name: 云原生API网关名字, 最多支持60个字符。
        # @type Name: String
        # @param Description: 云原生API网关描述信息, 最多支持120个字符。
        # @type Description: String
        # @param EnableCls: 是否开启 CLS 日志。暂时取值只能是 true，即只能从关闭状态变成开启状态。
        # @type EnableCls: Boolean
        # @param InternetPayMode: 公网计费模式。可选取值 BANDWIDTH | TRAFFIC ，表示按带宽和按流量计费。
        # @type InternetPayMode: String
        # @param DeleteProtect: 是否开启实例删除保护,默认false
        # @type DeleteProtect: Boolean

        attr_accessor :GatewayId, :Name, :Description, :EnableCls, :InternetPayMode, :DeleteProtect

        def initialize(gatewayid=nil, name=nil, description=nil, enablecls=nil, internetpaymode=nil, deleteprotect=nil)
          @GatewayId = gatewayid
          @Name = name
          @Description = description
          @EnableCls = enablecls
          @InternetPayMode = internetpaymode
          @DeleteProtect = deleteprotect
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @Description = params['Description']
          @EnableCls = params['EnableCls']
          @InternetPayMode = params['InternetPayMode']
          @DeleteProtect = params['DeleteProtect']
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

      # ModifyCloudNativeAPIGatewayRouteRateLimit请求参数结构体
      class ModifyCloudNativeAPIGatewayRouteRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 路由id，或路由名称。
        # 不支持“未命名”
        # @type Id: String
        # @param LimitDetail: 限流配置
        # @type LimitDetail: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`

        attr_accessor :GatewayId, :Id, :LimitDetail

        def initialize(gatewayid=nil, id=nil, limitdetail=nil)
          @GatewayId = gatewayid
          @Id = id
          @LimitDetail = limitdetail
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          unless params['LimitDetail'].nil?
            @LimitDetail = CloudNativeAPIGatewayRateLimitDetail.new
            @LimitDetail.deserialize(params['LimitDetail'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayRouteRateLimit返回参数结构体
      class ModifyCloudNativeAPIGatewayRouteRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayRoute请求参数结构体
      class ModifyCloudNativeAPIGatewayRouteRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>网关ID</p>
        # @type GatewayId: String
        # @param ServiceID: <p>所属服务的ID</p>
        # @type ServiceID: String
        # @param RouteID: <p>路由的ID，实例级别唯一</p>
        # @type RouteID: String
        # @param RouteName: <p>路由的名字，实例级别唯一，可以不提供</p>
        # @type RouteName: String
        # @param Methods: <p>路由的方法，其中方法可选值：</p><ul><li>GET</li><li>POST</li><li>DELETE</li><li>PUT</li><li>OPTIONS</li><li>PATCH</li><li>HEAD</li><li>ANY</li><li>TRACE</li><li>COPY</li><li>MOVE</li><li>PROPFIND</li><li>PROPPATCH</li><li>MKCOL</li><li>LOCK</li><li>UNLOCK</li></ul>
        # @type Methods: Array
        # @param Hosts: <p>路由的域名</p>
        # @type Hosts: Array
        # @param Paths: <p>路由的路径</p>
        # @type Paths: Array
        # @param Protocols: <p>路由的协议，可选</p><ul><li>https</li><li>http</li></ul>
        # @type Protocols: Array
        # @param PreserveHost: <p>转发到后端时是否保留Host</p>
        # @type PreserveHost: Boolean
        # @param HttpsRedirectStatusCode: <p>https重定向状态码</p>
        # @type HttpsRedirectStatusCode: Integer
        # @param StripPath: <p>转发到后端时是否StripPath</p>
        # @type StripPath: Boolean
        # @param ForceHttps: <p>是否开启强制HTTPS</p>
        # @type ForceHttps: Boolean
        # @param DestinationPorts: <p>四层匹配的目的端口</p>
        # @type DestinationPorts: Array
        # @param Headers: <p>路由的Headers</p>
        # @type Headers: Array
        # @param RequestBuffering: <p>是否缓存请求body，默认true</p>
        # @type RequestBuffering: Boolean
        # @param ResponseBuffering: <p>是否缓存响应body，默认true</p>
        # @type ResponseBuffering: Boolean
        # @param RegexPriority: <p>增加优先级</p>
        # @type RegexPriority: Integer
        # @param QueryStringParameters: <p>querysring参数</p>
        # @type QueryStringParameters: Array
        # @param Timeout: <p>路由级超时时间，单位ms</p>
        # @type Timeout: Integer

        attr_accessor :GatewayId, :ServiceID, :RouteID, :RouteName, :Methods, :Hosts, :Paths, :Protocols, :PreserveHost, :HttpsRedirectStatusCode, :StripPath, :ForceHttps, :DestinationPorts, :Headers, :RequestBuffering, :ResponseBuffering, :RegexPriority, :QueryStringParameters, :Timeout
        extend Gem::Deprecate
        deprecate :ForceHttps, :none, 2026, 12
        deprecate :ForceHttps=, :none, 2026, 12

        def initialize(gatewayid=nil, serviceid=nil, routeid=nil, routename=nil, methods=nil, hosts=nil, paths=nil, protocols=nil, preservehost=nil, httpsredirectstatuscode=nil, strippath=nil, forcehttps=nil, destinationports=nil, headers=nil, requestbuffering=nil, responsebuffering=nil, regexpriority=nil, querystringparameters=nil, timeout=nil)
          @GatewayId = gatewayid
          @ServiceID = serviceid
          @RouteID = routeid
          @RouteName = routename
          @Methods = methods
          @Hosts = hosts
          @Paths = paths
          @Protocols = protocols
          @PreserveHost = preservehost
          @HttpsRedirectStatusCode = httpsredirectstatuscode
          @StripPath = strippath
          @ForceHttps = forcehttps
          @DestinationPorts = destinationports
          @Headers = headers
          @RequestBuffering = requestbuffering
          @ResponseBuffering = responsebuffering
          @RegexPriority = regexpriority
          @QueryStringParameters = querystringparameters
          @Timeout = timeout
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceID = params['ServiceID']
          @RouteID = params['RouteID']
          @RouteName = params['RouteName']
          @Methods = params['Methods']
          @Hosts = params['Hosts']
          @Paths = params['Paths']
          @Protocols = params['Protocols']
          @PreserveHost = params['PreserveHost']
          @HttpsRedirectStatusCode = params['HttpsRedirectStatusCode']
          @StripPath = params['StripPath']
          @ForceHttps = params['ForceHttps']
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
          @Timeout = params['Timeout']
        end
      end

      # ModifyCloudNativeAPIGatewayRoute返回参数结构体
      class ModifyCloudNativeAPIGatewayRouteResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewaySecretKeyStatus请求参数结构体
      class ModifyCloudNativeAPIGatewaySecretKeyStatusRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>实例 ID</p>
        # @type GatewayId: String
        # @param SecretKeyId: <p>密钥 ID（以 secret- 开头）。</p>
        # @type SecretKeyId: String
        # @param Status: <p>密钥状态。</p><p>枚举值：</p><ul><li>Enable：启用</li><li>Disable：禁用</li></ul>
        # @type Status: String

        attr_accessor :GatewayId, :SecretKeyId, :Status

        def initialize(gatewayid=nil, secretkeyid=nil, status=nil)
          @GatewayId = gatewayid
          @SecretKeyId = secretkeyid
          @Status = status
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @SecretKeyId = params['SecretKeyId']
          @Status = params['Status']
        end
      end

      # ModifyCloudNativeAPIGatewaySecretKeyStatus返回参数结构体
      class ModifyCloudNativeAPIGatewaySecretKeyStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayServiceRateLimit请求参数结构体
      class ModifyCloudNativeAPIGatewayServiceRateLimitRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名称，或服务ID
        # @type Name: String
        # @param LimitDetail: 限流配置
        # @type LimitDetail: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayRateLimitDetail`

        attr_accessor :GatewayId, :Name, :LimitDetail

        def initialize(gatewayid=nil, name=nil, limitdetail=nil)
          @GatewayId = gatewayid
          @Name = name
          @LimitDetail = limitdetail
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          unless params['LimitDetail'].nil?
            @LimitDetail = CloudNativeAPIGatewayRateLimitDetail.new
            @LimitDetail.deserialize(params['LimitDetail'])
          end
        end
      end

      # ModifyCloudNativeAPIGatewayServiceRateLimit返回参数结构体
      class ModifyCloudNativeAPIGatewayServiceRateLimitResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudNativeAPIGatewayService请求参数结构体
      class ModifyCloudNativeAPIGatewayServiceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 服务名称
        # @type Name: String
        # @param Protocol: 请求协议：
        # - https
        # - http
        # - tcp
        # - udp
        # @type Protocol: String
        # @param Timeout: 超时时间，单位ms
        # @type Timeout: Integer
        # @param Retries: 重试次数
        # @type Retries: Integer
        # @param UpstreamType: 服务类型:
        # - Kubernetes
        # - Registry
        # - IPList
        # - HostIP
        # - Scf
        # @type UpstreamType: String
        # @param UpstreamInfo: 服务配置
        # @type UpstreamInfo: :class:`Tencentcloud::Tse.v20201207.models.KongUpstreamInfo`
        # @param ID: 服务ID
        # @type ID: String
        # @param Path: 请求路径
        # @type Path: String

        attr_accessor :GatewayId, :Name, :Protocol, :Timeout, :Retries, :UpstreamType, :UpstreamInfo, :ID, :Path

        def initialize(gatewayid=nil, name=nil, protocol=nil, timeout=nil, retries=nil, upstreamtype=nil, upstreaminfo=nil, id=nil, path=nil)
          @GatewayId = gatewayid
          @Name = name
          @Protocol = protocol
          @Timeout = timeout
          @Retries = retries
          @UpstreamType = upstreamtype
          @UpstreamInfo = upstreaminfo
          @ID = id
          @Path = path
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          @Protocol = params['Protocol']
          @Timeout = params['Timeout']
          @Retries = params['Retries']
          @UpstreamType = params['UpstreamType']
          unless params['UpstreamInfo'].nil?
            @UpstreamInfo = KongUpstreamInfo.new
            @UpstreamInfo.deserialize(params['UpstreamInfo'])
          end
          @ID = params['ID']
          @Path = params['Path']
        end
      end

      # ModifyCloudNativeAPIGatewayService返回参数结构体
      class ModifyCloudNativeAPIGatewayServiceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConfigFileGroup请求参数结构体
      class ModifyConfigFileGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id
        # @type InstanceId: String
        # @param ConfigFileGroup: 配置文件组
        # @type ConfigFileGroup: :class:`Tencentcloud::Tse.v20201207.models.ConfigFileGroup`

        attr_accessor :InstanceId, :ConfigFileGroup

        def initialize(instanceid=nil, configfilegroup=nil)
          @InstanceId = instanceid
          @ConfigFileGroup = configfilegroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFileGroup'].nil?
            @ConfigFileGroup = ConfigFileGroup.new
            @ConfigFileGroup.deserialize(params['ConfigFileGroup'])
          end
        end
      end

      # ModifyConfigFileGroup返回参数结构体
      class ModifyConfigFileGroupResponse < TencentCloud::Common::AbstractModel
        # @param Result: 修改是否成功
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

      # ModifyConfigFiles请求参数结构体
      class ModifyConfigFilesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: ins-df344df5
        # @type InstanceId: String
        # @param ConfigFile: 配置文件列表
        # @type ConfigFile: :class:`Tencentcloud::Tse.v20201207.models.ConfigFile`

        attr_accessor :InstanceId, :ConfigFile

        def initialize(instanceid=nil, configfile=nil)
          @InstanceId = instanceid
          @ConfigFile = configfile
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFile'].nil?
            @ConfigFile = ConfigFile.new
            @ConfigFile.deserialize(params['ConfigFile'])
          end
        end
      end

      # ModifyConfigFiles返回参数结构体
      class ModifyConfigFilesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 修改是否成功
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

      # ModifyConsoleNetwork请求参数结构体
      class ModifyConsoleNetworkRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param NetworkType: 网络类型：
        # - Open 公网
        # - Internal 内网（暂不支持）
        # @type NetworkType: String
        # @param Operate: 开启Konga网络，不填时默认为Open
        # - Open，开启
        # - Close，关闭
        # @type Operate: String
        # @param AccessControl: 访问控制策略
        # @type AccessControl: :class:`Tencentcloud::Tse.v20201207.models.NetworkAccessControl`

        attr_accessor :GatewayId, :NetworkType, :Operate, :AccessControl

        def initialize(gatewayid=nil, networktype=nil, operate=nil, accesscontrol=nil)
          @GatewayId = gatewayid
          @NetworkType = networktype
          @Operate = operate
          @AccessControl = accesscontrol
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @NetworkType = params['NetworkType']
          @Operate = params['Operate']
          unless params['AccessControl'].nil?
            @AccessControl = NetworkAccessControl.new
            @AccessControl.deserialize(params['AccessControl'])
          end
        end
      end

      # ModifyConsoleNetwork返回参数结构体
      class ModifyConsoleNetworkResponse < TencentCloud::Common::AbstractModel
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

      # ModifyGovernanceAlias请求参数结构体
      class ModifyGovernanceAliasRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param Alias: 服务别名
        # @type Alias: String
        # @param AliasNamespace: 服务别名命名空间
        # @type AliasNamespace: String
        # @param Service: 服务别名所指向的服务名
        # @type Service: String
        # @param Namespace: 服务别名所指向的命名空间
        # @type Namespace: String
        # @param Comment: 服务别名描述
        # @type Comment: String

        attr_accessor :InstanceId, :Alias, :AliasNamespace, :Service, :Namespace, :Comment

        def initialize(instanceid=nil, _alias=nil, aliasnamespace=nil, service=nil, namespace=nil, comment=nil)
          @InstanceId = instanceid
          @Alias = _alias
          @AliasNamespace = aliasnamespace
          @Service = service
          @Namespace = namespace
          @Comment = comment
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Alias = params['Alias']
          @AliasNamespace = params['AliasNamespace']
          @Service = params['Service']
          @Namespace = params['Namespace']
          @Comment = params['Comment']
        end
      end

      # ModifyGovernanceAlias返回参数结构体
      class ModifyGovernanceAliasResponse < TencentCloud::Common::AbstractModel
        # @param Result: 创建是否成功。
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

      # ModifyGovernanceInstances请求参数结构体
      class ModifyGovernanceInstancesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>tse实例id。</p>
        # @type InstanceId: String
        # @param GovernanceInstances: <p>服务实例信息。</p>
        # @type GovernanceInstances: Array

        attr_accessor :InstanceId, :GovernanceInstances

        def initialize(instanceid=nil, governanceinstances=nil)
          @InstanceId = instanceid
          @GovernanceInstances = governanceinstances
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceInstances'].nil?
            @GovernanceInstances = []
            params['GovernanceInstances'].each do |i|
              governanceinstanceupdate_tmp = GovernanceInstanceUpdate.new
              governanceinstanceupdate_tmp.deserialize(i)
              @GovernanceInstances << governanceinstanceupdate_tmp
            end
          end
        end
      end

      # ModifyGovernanceInstances返回参数结构体
      class ModifyGovernanceInstancesResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>修改是否成功。</p>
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

      # ModifyGovernanceLaneGroups请求参数结构体
      class ModifyGovernanceLaneGroupsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎实例ID
        # @type InstanceId: String
        # @param LaneGroups: 泳道组规则列表
        # @type LaneGroups: Array

        attr_accessor :InstanceId, :LaneGroups

        def initialize(instanceid=nil, lanegroups=nil)
          @InstanceId = instanceid
          @LaneGroups = lanegroups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['LaneGroups'].nil?
            @LaneGroups = []
            params['LaneGroups'].each do |i|
              governancelanegroup_tmp = GovernanceLaneGroup.new
              governancelanegroup_tmp.deserialize(i)
              @LaneGroups << governancelanegroup_tmp
            end
          end
        end
      end

      # ModifyGovernanceLaneGroups返回参数结构体
      class ModifyGovernanceLaneGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否创建成功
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

      # ModifyGovernanceNamespaces请求参数结构体
      class ModifyGovernanceNamespacesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse实例id。
        # @type InstanceId: String
        # @param GovernanceNamespaces: 命名空间信息。
        # @type GovernanceNamespaces: Array

        attr_accessor :InstanceId, :GovernanceNamespaces

        def initialize(instanceid=nil, governancenamespaces=nil)
          @InstanceId = instanceid
          @GovernanceNamespaces = governancenamespaces
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceNamespaces'].nil?
            @GovernanceNamespaces = []
            params['GovernanceNamespaces'].each do |i|
              governancenamespaceinput_tmp = GovernanceNamespaceInput.new
              governancenamespaceinput_tmp.deserialize(i)
              @GovernanceNamespaces << governancenamespaceinput_tmp
            end
          end
        end
      end

      # ModifyGovernanceNamespaces返回参数结构体
      class ModifyGovernanceNamespacesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 操作是否成功。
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

      # ModifyGovernanceServices请求参数结构体
      class ModifyGovernanceServicesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: tse 实例 id。
        # @type InstanceId: String
        # @param GovernanceServices: 服务信息。
        # @type GovernanceServices: Array

        attr_accessor :InstanceId, :GovernanceServices

        def initialize(instanceid=nil, governanceservices=nil)
          @InstanceId = instanceid
          @GovernanceServices = governanceservices
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['GovernanceServices'].nil?
            @GovernanceServices = []
            params['GovernanceServices'].each do |i|
              governanceserviceinput_tmp = GovernanceServiceInput.new
              governanceserviceinput_tmp.deserialize(i)
              @GovernanceServices << governanceserviceinput_tmp
            end
          end
        end
      end

      # ModifyGovernanceServices返回参数结构体
      class ModifyGovernanceServicesResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNativeGatewayServerGroup请求参数结构体
      class ModifyNativeGatewayServerGroupRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 网关分组 id
        # @type GroupId: String
        # @param Name: 云原生API网关名字, 最多支持60个字符。
        # @type Name: String
        # @param Description: 云原生API网关描述信息, 最多支持120个字符。
        # @type Description: String

        attr_accessor :GatewayId, :GroupId, :Name, :Description

        def initialize(gatewayid=nil, groupid=nil, name=nil, description=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # ModifyNativeGatewayServerGroup返回参数结构体
      class ModifyNativeGatewayServerGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNativeGatewayServiceSource请求参数结构体
      class ModifyNativeGatewayServiceSourceRequest < TencentCloud::Common::AbstractModel
        # @param GatewayID: 网关实例ID
        # @type GatewayID: String
        # @param SourceID: 服务来源实例ID
        # @type SourceID: String
        # @param SourceName: 服务来源名称
        # @type SourceName: String
        # @param SourceInfo: 服务来源实例额外信息
        # @type SourceInfo: :class:`Tencentcloud::Tse.v20201207.models.SourceInfo`

        attr_accessor :GatewayID, :SourceID, :SourceName, :SourceInfo

        def initialize(gatewayid=nil, sourceid=nil, sourcename=nil, sourceinfo=nil)
          @GatewayID = gatewayid
          @SourceID = sourceid
          @SourceName = sourcename
          @SourceInfo = sourceinfo
        end

        def deserialize(params)
          @GatewayID = params['GatewayID']
          @SourceID = params['SourceID']
          @SourceName = params['SourceName']
          unless params['SourceInfo'].nil?
            @SourceInfo = SourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
        end
      end

      # ModifyNativeGatewayServiceSource返回参数结构体
      class ModifyNativeGatewayServiceSourceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNetworkAccessStrategy请求参数结构体
      class ModifyNetworkAccessStrategyRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: <p>云原生API网关实例ID。</p>
        # @type GatewayId: String
        # @param GroupId: <p>分组id</p>
        # @type GroupId: String
        # @param NetworkType: <p>网络类型： </p><ul><li>Open 公网</li><li>Internal 内网    （暂不支持）</li></ul>
        # @type NetworkType: String
        # @param Vip: <p>ip地址</p>
        # @type Vip: String
        # @param AccessControl: <p>访问控制策略</p>
        # @type AccessControl: :class:`Tencentcloud::Tse.v20201207.models.NetworkAccessControl`
        # @param AccessControlSource: <p>GlobalConfig / Custom；不传默认 Custom</p>
        # @type AccessControlSource: String
        # @param GlobalConfigId: <p>全局配置ID</p>
        # @type GlobalConfigId: String

        attr_accessor :GatewayId, :GroupId, :NetworkType, :Vip, :AccessControl, :AccessControlSource, :GlobalConfigId

        def initialize(gatewayid=nil, groupid=nil, networktype=nil, vip=nil, accesscontrol=nil, accesscontrolsource=nil, globalconfigid=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @NetworkType = networktype
          @Vip = vip
          @AccessControl = accesscontrol
          @AccessControlSource = accesscontrolsource
          @GlobalConfigId = globalconfigid
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @NetworkType = params['NetworkType']
          @Vip = params['Vip']
          unless params['AccessControl'].nil?
            @AccessControl = NetworkAccessControl.new
            @AccessControl.deserialize(params['AccessControl'])
          end
          @AccessControlSource = params['AccessControlSource']
          @GlobalConfigId = params['GlobalConfigId']
        end
      end

      # ModifyNetworkAccessStrategy返回参数结构体
      class ModifyNetworkAccessStrategyResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNetworkBasicInfo请求参数结构体
      class ModifyNetworkBasicInfoRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # @type GatewayId: String
        # @param GroupId: 分组id
        # @type GroupId: String
        # @param NetworkType: 网络类型：
        # - Open 公网ipv4
        # - Open-IPv6 公网ipv6
        # - Internal 内网
        # @type NetworkType: String
        # @param Vip: ip地址
        # @type Vip: String
        # @param InternetMaxBandwidthOut: 公网出流量带宽[1,2048]Mbps
        # @type InternetMaxBandwidthOut: Integer
        # @param Description: 负载均衡描述
        # @type Description: String
        # @param SlaType: 负载均衡的规格类型，支持：
        # - 不传为共享型。
        # - clb.c2.medium：标准型规格
        # - clb.c3.small：高阶型1规格
        # - clb.c3.medium：高阶型2规格
        # - clb.c4.small：超强型1规格
        # - clb.c4.medium：超强型2规格
        # - clb.c4.large：超强型3规格
        # - clb.c4.xlarge：超强型4规格
        # @type SlaType: String

        attr_accessor :GatewayId, :GroupId, :NetworkType, :Vip, :InternetMaxBandwidthOut, :Description, :SlaType

        def initialize(gatewayid=nil, groupid=nil, networktype=nil, vip=nil, internetmaxbandwidthout=nil, description=nil, slatype=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @NetworkType = networktype
          @Vip = vip
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @Description = description
          @SlaType = slatype
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          @NetworkType = params['NetworkType']
          @Vip = params['Vip']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @Description = params['Description']
          @SlaType = params['SlaType']
        end
      end

      # ModifyNetworkBasicInfo返回参数结构体
      class ModifyNetworkBasicInfoResponse < TencentCloud::Common::AbstractModel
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

      # ModifyUpstreamNodeStatus请求参数结构体
      class ModifyUpstreamNodeStatusRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param ServiceName: 服务名称
        # @type ServiceName: String
        # @param Host: 访问IP地址或域名
        # @type Host: String
        # @param Port: 访问端口
        # @type Port: Integer
        # @param Status: HEALTHY或UNHEALTHY
        # @type Status: String

        attr_accessor :GatewayId, :ServiceName, :Host, :Port, :Status

        def initialize(gatewayid=nil, servicename=nil, host=nil, port=nil, status=nil)
          @GatewayId = gatewayid
          @ServiceName = servicename
          @Host = host
          @Port = port
          @Status = status
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @ServiceName = params['ServiceName']
          @Host = params['Host']
          @Port = params['Port']
          @Status = params['Status']
        end
      end

      # ModifyUpstreamNodeStatus返回参数结构体
      class ModifyUpstreamNodeStatusResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否成功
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

      # Nacos副本信息
      class NacosReplica < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param Role: 角色
        # @type Role: String
        # @param Status: 状态
        # @type Status: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Zone: 可用区ID
        # @type Zone: String
        # @param ZoneId: 可用区ID
        # @type ZoneId: String
        # @param VpcId: VPC ID
        # @type VpcId: String

        attr_accessor :Name, :Role, :Status, :SubnetId, :Zone, :ZoneId, :VpcId

        def initialize(name=nil, role=nil, status=nil, subnetid=nil, zone=nil, zoneid=nil, vpcid=nil)
          @Name = name
          @Role = role
          @Status = status
          @SubnetId = subnetid
          @Zone = zone
          @ZoneId = zoneid
          @VpcId = vpcid
        end

        def deserialize(params)
          @Name = params['Name']
          @Role = params['Role']
          @Status = params['Status']
          @SubnetId = params['SubnetId']
          @Zone = params['Zone']
          @ZoneId = params['ZoneId']
          @VpcId = params['VpcId']
        end
      end

      # nacos服务端接口列表，用于云监控
      class NacosServerInterface < TencentCloud::Common::AbstractModel
        # @param Interface: 接口名
        # @type Interface: String

        attr_accessor :Interface

        def initialize(interface=nil)
          @Interface = interface
        end

        def deserialize(params)
          @Interface = params['Interface']
        end
      end

      # 云原生网关分组信息
      class NativeGatewayServerGroup < TencentCloud::Common::AbstractModel
        # @param GroupId: 云原生网关分组唯一id
        # @type GroupId: String
        # @param Name: 分组名
        # @type Name: String
        # @param Description: 描述信息
        # @type Description: String
        # @param NodeConfig: 节点规格、节点数信息
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`
        # @param Status: 网关分组状态。
        # @type Status: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param IsFirstGroup: 是否是默认分组。
        # 0：否。
        # 1：是。
        # @type IsFirstGroup: Integer
        # @param BindingStrategy: 关联策略信息
        # @type BindingStrategy: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayStrategy`
        # @param GatewayId: 网关实例 id
        # @type GatewayId: String
        # @param InternetMaxBandwidthOut: 带宽
        # @type InternetMaxBandwidthOut: Integer
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String
        # @param SubnetIds: 子网id
        # @type SubnetIds: String
        # @param DefaultWeight: 分组默认权重
        # @type DefaultWeight: Integer
        # @param ElasticNumber: 弹性节点
        # @type ElasticNumber: Integer
        # @param SupportTOA: 是否支持TOA
        # @type SupportTOA: Boolean
        # @param SupportIPV6: 是否支持IPV6
        # @type SupportIPV6: Boolean

        attr_accessor :GroupId, :Name, :Description, :NodeConfig, :Status, :CreateTime, :IsFirstGroup, :BindingStrategy, :GatewayId, :InternetMaxBandwidthOut, :ModifyTime, :SubnetIds, :DefaultWeight, :ElasticNumber, :SupportTOA, :SupportIPV6

        def initialize(groupid=nil, name=nil, description=nil, nodeconfig=nil, status=nil, createtime=nil, isfirstgroup=nil, bindingstrategy=nil, gatewayid=nil, internetmaxbandwidthout=nil, modifytime=nil, subnetids=nil, defaultweight=nil, elasticnumber=nil, supporttoa=nil, supportipv6=nil)
          @GroupId = groupid
          @Name = name
          @Description = description
          @NodeConfig = nodeconfig
          @Status = status
          @CreateTime = createtime
          @IsFirstGroup = isfirstgroup
          @BindingStrategy = bindingstrategy
          @GatewayId = gatewayid
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @ModifyTime = modifytime
          @SubnetIds = subnetids
          @DefaultWeight = defaultweight
          @ElasticNumber = elasticnumber
          @SupportTOA = supporttoa
          @SupportIPV6 = supportipv6
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @Name = params['Name']
          @Description = params['Description']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @IsFirstGroup = params['IsFirstGroup']
          unless params['BindingStrategy'].nil?
            @BindingStrategy = CloudNativeAPIGatewayStrategy.new
            @BindingStrategy.deserialize(params['BindingStrategy'])
          end
          @GatewayId = params['GatewayId']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @ModifyTime = params['ModifyTime']
          @SubnetIds = params['SubnetIds']
          @DefaultWeight = params['DefaultWeight']
          @ElasticNumber = params['ElasticNumber']
          @SupportTOA = params['SupportTOA']
          @SupportIPV6 = params['SupportIPV6']
        end
      end

      # 网关分组列表
      class NativeGatewayServerGroups < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: Integer
        # @param GatewayGroupList: 分组信息数组。
        # @type GatewayGroupList: Array

        attr_accessor :TotalCount, :GatewayGroupList

        def initialize(totalcount=nil, gatewaygrouplist=nil)
          @TotalCount = totalcount
          @GatewayGroupList = gatewaygrouplist
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['GatewayGroupList'].nil?
            @GatewayGroupList = []
            params['GatewayGroupList'].each do |i|
              nativegatewayservergroup_tmp = NativeGatewayServerGroup.new
              nativegatewayservergroup_tmp.deserialize(i)
              @GatewayGroupList << nativegatewayservergroup_tmp
            end
          end
        end
      end

      # 网关数据来源单个描述
      class NativeGatewayServiceSourceItem < TencentCloud::Common::AbstractModel
        # @param GatewayID: 网关实例ID
        # @type GatewayID: String
        # @param SourceID: 服务来源ID
        # @type SourceID: String
        # @param SourceName: 服务来源名称
        # @type SourceName: String
        # @param SourceType: 服务来源类型
        # @type SourceType: String
        # @param SourceInfo: 服务来源额外信息
        # @type SourceInfo: :class:`Tencentcloud::Tse.v20201207.models.SourceInfo`
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifyTime: 修改时间
        # @type ModifyTime: String

        attr_accessor :GatewayID, :SourceID, :SourceName, :SourceType, :SourceInfo, :CreateTime, :ModifyTime

        def initialize(gatewayid=nil, sourceid=nil, sourcename=nil, sourcetype=nil, sourceinfo=nil, createtime=nil, modifytime=nil)
          @GatewayID = gatewayid
          @SourceID = sourceid
          @SourceName = sourcename
          @SourceType = sourcetype
          @SourceInfo = sourceinfo
          @CreateTime = createtime
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @GatewayID = params['GatewayID']
          @SourceID = params['SourceID']
          @SourceName = params['SourceName']
          @SourceType = params['SourceType']
          unless params['SourceInfo'].nil?
            @SourceInfo = SourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 网络访问策略
      class NetworkAccessControl < TencentCloud::Common::AbstractModel
        # @param Mode: 访问模式：Whitelist|Blacklist
        # @type Mode: String
        # @param CidrWhiteList: 白名单列表
        # @type CidrWhiteList: Array
        # @param CidrBlackList: 黑名单列表
        # @type CidrBlackList: Array
        # @param AccessControlSource: 访问策略来源：GlobalConfig / Custom。Describe 回填；Modify 入参不传默认 Custom。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessControlSource: String
        # @param GlobalConfigId: 全局配置ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GlobalConfigId: String
        # @param ConfigName: 引用配置名（Describe 回填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigName: String
        # @param ConfigType: 引用配置的 Type（Describe 回填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigType: String
        # @param SyncStatus: 同步状态：pushing / synced / failed（Describe 回填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SyncStatus: String
        # @param SyncMessage: 同步失败原因（Describe 回填）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SyncMessage: String

        attr_accessor :Mode, :CidrWhiteList, :CidrBlackList, :AccessControlSource, :GlobalConfigId, :ConfigName, :ConfigType, :SyncStatus, :SyncMessage

        def initialize(mode=nil, cidrwhitelist=nil, cidrblacklist=nil, accesscontrolsource=nil, globalconfigid=nil, configname=nil, configtype=nil, syncstatus=nil, syncmessage=nil)
          @Mode = mode
          @CidrWhiteList = cidrwhitelist
          @CidrBlackList = cidrblacklist
          @AccessControlSource = accesscontrolsource
          @GlobalConfigId = globalconfigid
          @ConfigName = configname
          @ConfigType = configtype
          @SyncStatus = syncstatus
          @SyncMessage = syncmessage
        end

        def deserialize(params)
          @Mode = params['Mode']
          @CidrWhiteList = params['CidrWhiteList']
          @CidrBlackList = params['CidrBlackList']
          @AccessControlSource = params['AccessControlSource']
          @GlobalConfigId = params['GlobalConfigId']
          @ConfigName = params['ConfigName']
          @ConfigType = params['ConfigType']
          @SyncStatus = params['SyncStatus']
          @SyncMessage = params['SyncMessage']
        end
      end

      # OpenWafProtection请求参数结构体
      class OpenWafProtectionRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Type:  防护资源的类型。
        # - Global  实例
        # - Service  服务
        # - Route  路由
        # - Object  对象（接口暂不支持）
        # @type Type: String
        # @param List: 当资源类型 Type 是 Service 或 Route 的时候，传入的服务或路由的列表
        # @type List: Array

        attr_accessor :GatewayId, :Type, :List

        def initialize(gatewayid=nil, type=nil, list=nil)
          @GatewayId = gatewayid
          @Type = type
          @List = list
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Type = params['Type']
          @List = params['List']
        end
      end

      # OpenWafProtection返回参数结构体
      class OpenWafProtectionResponse < TencentCloud::Common::AbstractModel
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

      # 北极星日志主题信息
      class PolarisCLSTopicInfo < TencentCloud::Common::AbstractModel
        # @param LogSetId: 日志集ID
        # @type LogSetId: String
        # @param LogSetName: 日志集名称
        # @type LogSetName: String
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param TopicName: 日志主题名称
        # @type TopicName: String

        attr_accessor :LogSetId, :LogSetName, :TopicId, :TopicName

        def initialize(logsetid=nil, logsetname=nil, topicid=nil, topicname=nil)
          @LogSetId = logsetid
          @LogSetName = logsetname
          @TopicId = topicid
          @TopicName = topicname
        end

        def deserialize(params)
          @LogSetId = params['LogSetId']
          @LogSetName = params['LogSetName']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
        end
      end

      # 查询Limiter的接入地址
      class PolarisLimiterAddress < TencentCloud::Common::AbstractModel
        # @param IntranetAddress: VPC接入IP列表
        # @type IntranetAddress: String

        attr_accessor :IntranetAddress

        def initialize(intranetaddress=nil)
          @IntranetAddress = intranetaddress
        end

        def deserialize(params)
          @IntranetAddress = params['IntranetAddress']
        end
      end

      # 公网地址信息
      class PublicAddressConfig < TencentCloud::Common::AbstractModel
        # @param Vip: 公网 ip
        # @type Vip: String
        # @param InternetMaxBandwidthOut: 公网最大带宽
        # @type InternetMaxBandwidthOut: Integer
        # @param GroupId: 公网所属分组 id
        # @type GroupId: String
        # @param GroupName: 公网所属分组名
        # @type GroupName: String
        # @param NetworkId: 公网负载均衡 id
        # @type NetworkId: String
        # @param Description: 公网负载均衡描述
        # @type Description: String

        attr_accessor :Vip, :InternetMaxBandwidthOut, :GroupId, :GroupName, :NetworkId, :Description

        def initialize(vip=nil, internetmaxbandwidthout=nil, groupid=nil, groupname=nil, networkid=nil, description=nil)
          @Vip = vip
          @InternetMaxBandwidthOut = internetmaxbandwidthout
          @GroupId = groupid
          @GroupName = groupname
          @NetworkId = networkid
          @Description = description
        end

        def deserialize(params)
          @Vip = params['Vip']
          @InternetMaxBandwidthOut = params['InternetMaxBandwidthOut']
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          @NetworkId = params['NetworkId']
          @Description = params['Description']
        end
      end

      # PublishConfigFiles请求参数结构体
      class PublishConfigFilesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param ConfigFileReleases: 配置文件发布
        # @type ConfigFileReleases: :class:`Tencentcloud::Tse.v20201207.models.ConfigFileRelease`
        # @param StrictEnable: 控制开启校验配置版本是否已经存在
        # @type StrictEnable: Boolean

        attr_accessor :InstanceId, :ConfigFileReleases, :StrictEnable

        def initialize(instanceid=nil, configfilereleases=nil, strictenable=nil)
          @InstanceId = instanceid
          @ConfigFileReleases = configfilereleases
          @StrictEnable = strictenable
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['ConfigFileReleases'].nil?
            @ConfigFileReleases = ConfigFileRelease.new
            @ConfigFileReleases.deserialize(params['ConfigFileReleases'])
          end
          @StrictEnable = params['StrictEnable']
        end
      end

      # PublishConfigFiles返回参数结构体
      class PublishConfigFilesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 配置文件发布是否成功
        # @type Result: Boolean
        # @param ConfigFileReleaseId: 配置文件发布Id
        # @type ConfigFileReleaseId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :ConfigFileReleaseId, :RequestId

        def initialize(result=nil, configfilereleaseid=nil, requestid=nil)
          @Result = result
          @ConfigFileReleaseId = configfilereleaseid
          @RequestId = requestid
        end

        def deserialize(params)
          @Result = params['Result']
          @ConfigFileReleaseId = params['ConfigFileReleaseId']
          @RequestId = params['RequestId']
        end
      end

      # 云原生网关限流插件Qps阈值
      class QpsThreshold < TencentCloud::Common::AbstractModel
        # @param Max: 阈值
        # @type Max: Integer
        # @param Unit: qps阈值控制维度,包含:second、minute、hour、day、month、year
        # @type Unit: String

        attr_accessor :Max, :Unit

        def initialize(max=nil, unit=nil)
          @Max = max
          @Unit = unit
        end

        def deserialize(params)
          @Max = params['Max']
          @Unit = params['Unit']
        end
      end

      # 云原生网关限流插件自定义响应
      class RateLimitResponse < TencentCloud::Common::AbstractModel
        # @param Body: 自定义响应体
        # @type Body: String
        # @param Headers: Headers
        # @type Headers: Array
        # @param HttpStatus: http状态码
        # @type HttpStatus: Integer

        attr_accessor :Body, :Headers, :HttpStatus

        def initialize(body=nil, headers=nil, httpstatus=nil)
          @Body = body
          @Headers = headers
          @HttpStatus = httpstatus
        end

        def deserialize(params)
          @Body = params['Body']
          unless params['Headers'].nil?
            @Headers = []
            params['Headers'].each do |i|
              kvmapping_tmp = KVMapping.new
              kvmapping_tmp.deserialize(i)
              @Headers << kvmapping_tmp
            end
          end
          @HttpStatus = params['HttpStatus']
        end
      end

      # 配置发布版本信息
      class ReleaseVersion < TencentCloud::Common::AbstractModel
        # @param Name: 配置发布的版本
        # @type Name: String
        # @param Active: 是否生效
        # @type Active: Boolean
        # @param Id: 配置发布的ID
        # @type Id: String
        # @param Namespace: 配置发布的命名空间
        # @type Namespace: String
        # @param Group: 配置发布的分组
        # @type Group: String
        # @param FileName: 配置发布的文件名
        # @type FileName: String

        attr_accessor :Name, :Active, :Id, :Namespace, :Group, :FileName

        def initialize(name=nil, active=nil, id=nil, namespace=nil, group=nil, filename=nil)
          @Name = name
          @Active = active
          @Id = id
          @Namespace = namespace
          @Group = group
          @FileName = filename
        end

        def deserialize(params)
          @Name = params['Name']
          @Active = params['Active']
          @Id = params['Id']
          @Namespace = params['Namespace']
          @Group = params['Group']
          @FileName = params['FileName']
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

      # RestartSREInstance请求参数结构体
      class RestartSREInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 微服务引擎实例Id
        # @type InstanceId: String
        # @param EnvTypes: 重启的环境类型（PROD，DEV，UAT等）
        # @type EnvTypes: Array
        # @param NodeName: 指定需要重启的实例节点（当前仅支持zk单节点重启）
        # @type NodeName: String

        attr_accessor :InstanceId, :EnvTypes, :NodeName

        def initialize(instanceid=nil, envtypes=nil, nodename=nil)
          @InstanceId = instanceid
          @EnvTypes = envtypes
          @NodeName = nodename
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EnvTypes = params['EnvTypes']
          @NodeName = params['NodeName']
        end
      end

      # RestartSREInstance返回参数结构体
      class RestartSREInstanceResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :RequestId

        def initialize(taskid=nil, requestid=nil)
          @TaskId = taskid
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @RequestId = params['RequestId']
        end
      end

      # RollbackConfigFileReleases请求参数结构体
      class RollbackConfigFileReleasesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: TSE实例id
        # @type InstanceId: String
        # @param RollbackConfigFileReleases: 回滚发布
        # @type RollbackConfigFileReleases: Array

        attr_accessor :InstanceId, :RollbackConfigFileReleases

        def initialize(instanceid=nil, rollbackconfigfilereleases=nil)
          @InstanceId = instanceid
          @RollbackConfigFileReleases = rollbackconfigfilereleases
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['RollbackConfigFileReleases'].nil?
            @RollbackConfigFileReleases = []
            params['RollbackConfigFileReleases'].each do |i|
              configfilerelease_tmp = ConfigFileRelease.new
              configfilerelease_tmp.deserialize(i)
              @RollbackConfigFileReleases << configfilerelease_tmp
            end
          end
        end
      end

      # RollbackConfigFileReleases返回参数结构体
      class RollbackConfigFileReleasesResponse < TencentCloud::Common::AbstractModel
        # @param Result: 回滚结果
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

      # 路由 WAF 状态
      class RouteWafStatus < TencentCloud::Common::AbstractModel
        # @param Name: 路由的名字
        # @type Name: String
        # @param Id: 路由的 ID
        # @type Id: String
        # @param Status:  路由是否开启 WAF 防护
        # @type Status: String
        # @param Methods: 方法
        # @type Methods: Array
        # @param Paths: 路径
        # @type Paths: Array
        # @param Hosts: 域名
        # @type Hosts: Array
        # @param ServiceName: 路由对应服务的名字
        # @type ServiceName: String
        # @param ServiceId: 路由对应服务的ID
        # @type ServiceId: String

        attr_accessor :Name, :Id, :Status, :Methods, :Paths, :Hosts, :ServiceName, :ServiceId

        def initialize(name=nil, id=nil, status=nil, methods=nil, paths=nil, hosts=nil, servicename=nil, serviceid=nil)
          @Name = name
          @Id = id
          @Status = status
          @Methods = methods
          @Paths = paths
          @Hosts = hosts
          @ServiceName = servicename
          @ServiceId = serviceid
        end

        def deserialize(params)
          @Name = params['Name']
          @Id = params['Id']
          @Status = params['Status']
          @Methods = params['Methods']
          @Paths = params['Paths']
          @Hosts = params['Hosts']
          @ServiceName = params['ServiceName']
          @ServiceId = params['ServiceId']
        end
      end

      # 目标服务实例实例标签信息
      class RoutingDestinationRuleLabel < TencentCloud::Common::AbstractModel
        # @param LabelKey: 标签键
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelKey: String
        # @param LabelValue: 标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValue: String
        # @param LabelType: 表达式类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelType: String
        # @param LabelValueType: 值类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValueType: String

        attr_accessor :LabelKey, :LabelValue, :LabelType, :LabelValueType

        def initialize(labelkey=nil, labelvalue=nil, labeltype=nil, labelvaluetype=nil)
          @LabelKey = labelkey
          @LabelValue = labelvalue
          @LabelType = labeltype
          @LabelValueType = labelvaluetype
        end

        def deserialize(params)
          @LabelKey = params['LabelKey']
          @LabelValue = params['LabelValue']
          @LabelType = params['LabelType']
          @LabelValueType = params['LabelValueType']
        end
      end

      # 限流规则的Filter
      class RuleFilter < TencentCloud::Common::AbstractModel
        # @param Key: 限流条件的Key
        # @type Key: String
        # @param Name: header或query对应的name
        # @type Name: String
        # @param Operator: 操作符
        # @type Operator: String
        # @param Values: 限流条件的Values
        # @type Values: Array

        attr_accessor :Key, :Name, :Operator, :Values

        def initialize(key=nil, name=nil, operator=nil, values=nil)
          @Key = key
          @Name = name
          @Operator = operator
          @Values = values
        end

        def deserialize(params)
          @Key = params['Key']
          @Name = params['Name']
          @Operator = params['Operator']
          @Values = params['Values']
        end
      end

      # 微服务注册引擎实例
      class SREInstance < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param Edition: <p>版本号</p>
        # @type Edition: String
        # @param Status: <p>状态, 枚举值:creating/create_fail/running/updating/update_fail/restarting/restart_fail/destroying/destroy_fail</p>
        # @type Status: String
        # @param SpecId: <p>规格ID</p>
        # @type SpecId: String
        # @param Replica: <p>副本数</p>
        # @type Replica: Integer
        # @param Type: <p>类型</p>
        # @type Type: String
        # @param VpcId: <p>Vpc iD</p>
        # @type VpcId: String
        # @param SubnetIds: <p>子网ID</p>
        # @type SubnetIds: Array
        # @param EnableStorage: <p>是否开启持久化存储</p>
        # @type EnableStorage: Boolean
        # @param StorageType: <p>数据存储方式</p>
        # @type StorageType: String
        # @param StorageCapacity: <p>云硬盘容量</p>
        # @type StorageCapacity: Integer
        # @param Paymode: <p>计费方式</p>
        # @type Paymode: String
        # @param EKSClusterID: <p>EKS集群的ID</p>
        # @type EKSClusterID: String
        # @param CreateTime: <p>集群创建时间</p>
        # @type CreateTime: String
        # @param EnvInfos: <p>环境配置信息列表</p>
        # @type EnvInfos: Array
        # @param EngineRegion: <p>引擎所在的区域</p>
        # @type EngineRegion: String
        # @param EnableInternet: <p>注册引擎是否开启公网</p>
        # @type EnableInternet: Boolean
        # @param VpcInfos: <p>私有网络列表信息</p>
        # @type VpcInfos: Array
        # @param ServiceGovernanceInfos: <p>服务治理相关信息列表</p>
        # @type ServiceGovernanceInfos: Array
        # @param Tags: <p>实例的标签信息</p>
        # @type Tags: Array
        # @param EnableConsoleInternet: <p>引擎实例是否开启控制台公网访问地址</p>
        # @type EnableConsoleInternet: Boolean
        # @param EnableConsoleIntranet: <p>引擎实例是否开启控制台内网访问地址</p>
        # @type EnableConsoleIntranet: Boolean
        # @param ConfigInfoVisible: <p>引擎实例是否展示参数配置页面</p>
        # @type ConfigInfoVisible: Boolean
        # @param ConsoleDefaultPwd: <p>引擎实例控制台默认密码</p>
        # @type ConsoleDefaultPwd: String
        # @param TradeType: <p>交易付费类型，0后付费/1预付费</p>
        # @type TradeType: Integer
        # @param AutoRenewFlag: <p>自动续费标记：0表示默认状态(用户未设置，即初始状态)， 1表示自动续费，2表示明确不自动续费</p>
        # @type AutoRenewFlag: Integer
        # @param CurDeadline: <p>预付费到期时间</p>
        # @type CurDeadline: String
        # @param IsolateTime: <p>隔离开始时间</p>
        # @type IsolateTime: String
        # @param RegionInfos: <p>实例地域相关的描述信息</p>
        # @type RegionInfos: Array
        # @param EKSType: <p>所在EKS环境，分为common和yunti</p>
        # @type EKSType: String
        # @param FeatureVersion: <p>引擎的产品版本</p>
        # @type FeatureVersion: String
        # @param EnableClientIntranet: <p>引擎实例是否开启客户端内网访问地址</p>
        # @type EnableClientIntranet: Boolean
        # @param StorageOption: <p>存储额外配置选项</p>
        # @type StorageOption: Array
        # @param ZookeeperRegionInfo: <p>Zookeeper的额外环境数据信息</p>
        # @type ZookeeperRegionInfo: :class:`Tencentcloud::Tse.v20201207.models.ZookeeperRegionInfo`
        # @param DeployMode: <p>部署架构</p>
        # @type DeployMode: String
        # @param GlobalType: <p>全局属性</p>
        # @type GlobalType: String
        # @param GroupType: <p>所属组类型</p>
        # @type GroupType: String
        # @param GroupId: <p>组id</p>
        # @type GroupId: Array
        # @param IsMainRegion: <p>是否为主地域</p>
        # @type IsMainRegion: Boolean
        # @param MutationEnabled: <p>是否禁止变更</p>
        # @type MutationEnabled: Boolean
        # @param MaxCapacityLimitEnabled: <p>禁止限流</p>
        # @type MaxCapacityLimitEnabled: Boolean
        # @param MaintenanceWindow: <p>维护窗口</p>
        # @type MaintenanceWindow: Array
        # @param TagInfos: <p>标签信息</p>
        # @type TagInfos: Array

        attr_accessor :InstanceId, :Name, :Edition, :Status, :SpecId, :Replica, :Type, :VpcId, :SubnetIds, :EnableStorage, :StorageType, :StorageCapacity, :Paymode, :EKSClusterID, :CreateTime, :EnvInfos, :EngineRegion, :EnableInternet, :VpcInfos, :ServiceGovernanceInfos, :Tags, :EnableConsoleInternet, :EnableConsoleIntranet, :ConfigInfoVisible, :ConsoleDefaultPwd, :TradeType, :AutoRenewFlag, :CurDeadline, :IsolateTime, :RegionInfos, :EKSType, :FeatureVersion, :EnableClientIntranet, :StorageOption, :ZookeeperRegionInfo, :DeployMode, :GlobalType, :GroupType, :GroupId, :IsMainRegion, :MutationEnabled, :MaxCapacityLimitEnabled, :MaintenanceWindow, :TagInfos

        def initialize(instanceid=nil, name=nil, edition=nil, status=nil, specid=nil, replica=nil, type=nil, vpcid=nil, subnetids=nil, enablestorage=nil, storagetype=nil, storagecapacity=nil, paymode=nil, eksclusterid=nil, createtime=nil, envinfos=nil, engineregion=nil, enableinternet=nil, vpcinfos=nil, servicegovernanceinfos=nil, tags=nil, enableconsoleinternet=nil, enableconsoleintranet=nil, configinfovisible=nil, consoledefaultpwd=nil, tradetype=nil, autorenewflag=nil, curdeadline=nil, isolatetime=nil, regioninfos=nil, ekstype=nil, featureversion=nil, enableclientintranet=nil, storageoption=nil, zookeeperregioninfo=nil, deploymode=nil, globaltype=nil, grouptype=nil, groupid=nil, ismainregion=nil, mutationenabled=nil, maxcapacitylimitenabled=nil, maintenancewindow=nil, taginfos=nil)
          @InstanceId = instanceid
          @Name = name
          @Edition = edition
          @Status = status
          @SpecId = specid
          @Replica = replica
          @Type = type
          @VpcId = vpcid
          @SubnetIds = subnetids
          @EnableStorage = enablestorage
          @StorageType = storagetype
          @StorageCapacity = storagecapacity
          @Paymode = paymode
          @EKSClusterID = eksclusterid
          @CreateTime = createtime
          @EnvInfos = envinfos
          @EngineRegion = engineregion
          @EnableInternet = enableinternet
          @VpcInfos = vpcinfos
          @ServiceGovernanceInfos = servicegovernanceinfos
          @Tags = tags
          @EnableConsoleInternet = enableconsoleinternet
          @EnableConsoleIntranet = enableconsoleintranet
          @ConfigInfoVisible = configinfovisible
          @ConsoleDefaultPwd = consoledefaultpwd
          @TradeType = tradetype
          @AutoRenewFlag = autorenewflag
          @CurDeadline = curdeadline
          @IsolateTime = isolatetime
          @RegionInfos = regioninfos
          @EKSType = ekstype
          @FeatureVersion = featureversion
          @EnableClientIntranet = enableclientintranet
          @StorageOption = storageoption
          @ZookeeperRegionInfo = zookeeperregioninfo
          @DeployMode = deploymode
          @GlobalType = globaltype
          @GroupType = grouptype
          @GroupId = groupid
          @IsMainRegion = ismainregion
          @MutationEnabled = mutationenabled
          @MaxCapacityLimitEnabled = maxcapacitylimitenabled
          @MaintenanceWindow = maintenancewindow
          @TagInfos = taginfos
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Edition = params['Edition']
          @Status = params['Status']
          @SpecId = params['SpecId']
          @Replica = params['Replica']
          @Type = params['Type']
          @VpcId = params['VpcId']
          @SubnetIds = params['SubnetIds']
          @EnableStorage = params['EnableStorage']
          @StorageType = params['StorageType']
          @StorageCapacity = params['StorageCapacity']
          @Paymode = params['Paymode']
          @EKSClusterID = params['EKSClusterID']
          @CreateTime = params['CreateTime']
          unless params['EnvInfos'].nil?
            @EnvInfos = []
            params['EnvInfos'].each do |i|
              envinfo_tmp = EnvInfo.new
              envinfo_tmp.deserialize(i)
              @EnvInfos << envinfo_tmp
            end
          end
          @EngineRegion = params['EngineRegion']
          @EnableInternet = params['EnableInternet']
          unless params['VpcInfos'].nil?
            @VpcInfos = []
            params['VpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfos << vpcinfo_tmp
            end
          end
          unless params['ServiceGovernanceInfos'].nil?
            @ServiceGovernanceInfos = []
            params['ServiceGovernanceInfos'].each do |i|
              servicegovernanceinfo_tmp = ServiceGovernanceInfo.new
              servicegovernanceinfo_tmp.deserialize(i)
              @ServiceGovernanceInfos << servicegovernanceinfo_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Tags << kvpair_tmp
            end
          end
          @EnableConsoleInternet = params['EnableConsoleInternet']
          @EnableConsoleIntranet = params['EnableConsoleIntranet']
          @ConfigInfoVisible = params['ConfigInfoVisible']
          @ConsoleDefaultPwd = params['ConsoleDefaultPwd']
          @TradeType = params['TradeType']
          @AutoRenewFlag = params['AutoRenewFlag']
          @CurDeadline = params['CurDeadline']
          @IsolateTime = params['IsolateTime']
          unless params['RegionInfos'].nil?
            @RegionInfos = []
            params['RegionInfos'].each do |i|
              describeinstanceregioninfo_tmp = DescribeInstanceRegionInfo.new
              describeinstanceregioninfo_tmp.deserialize(i)
              @RegionInfos << describeinstanceregioninfo_tmp
            end
          end
          @EKSType = params['EKSType']
          @FeatureVersion = params['FeatureVersion']
          @EnableClientIntranet = params['EnableClientIntranet']
          unless params['StorageOption'].nil?
            @StorageOption = []
            params['StorageOption'].each do |i|
              storageoption_tmp = StorageOption.new
              storageoption_tmp.deserialize(i)
              @StorageOption << storageoption_tmp
            end
          end
          unless params['ZookeeperRegionInfo'].nil?
            @ZookeeperRegionInfo = ZookeeperRegionInfo.new
            @ZookeeperRegionInfo.deserialize(params['ZookeeperRegionInfo'])
          end
          @DeployMode = params['DeployMode']
          @GlobalType = params['GlobalType']
          @GroupType = params['GroupType']
          @GroupId = params['GroupId']
          @IsMainRegion = params['IsMainRegion']
          @MutationEnabled = params['MutationEnabled']
          @MaxCapacityLimitEnabled = params['MaxCapacityLimitEnabled']
          unless params['MaintenanceWindow'].nil?
            @MaintenanceWindow = []
            params['MaintenanceWindow'].each do |i|
              maintenancewindow_tmp = MaintenanceWindow.new
              maintenancewindow_tmp.deserialize(i)
              @MaintenanceWindow << maintenancewindow_tmp
            end
          end
          unless params['TagInfos'].nil?
            @TagInfos = []
            params['TagInfos'].each do |i|
              instancetaginfo_tmp = InstanceTagInfo.new
              instancetaginfo_tmp.deserialize(i)
              @TagInfos << instancetaginfo_tmp
            end
          end
        end
      end

      # 微服务网关选择器
      class ServiceGatewaySelector < TencentCloud::Common::AbstractModel
        # @param Namespace: 命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param Service: 服务
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Service: String
        # @param Labels: 实例标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Labels: Array

        attr_accessor :Namespace, :Service, :Labels

        def initialize(namespace=nil, service=nil, labels=nil)
          @Namespace = namespace
          @Service = service
          @Labels = labels
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Service = params['Service']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              label_tmp = Label.new
              label_tmp.deserialize(i)
              @Labels << label_tmp
            end
          end
        end
      end

      # 服务治理相关的信息
      class ServiceGovernanceInfo < TencentCloud::Common::AbstractModel
        # @param EngineRegion: <p>引擎所在的地域</p>
        # @type EngineRegion: String
        # @param BoundK8SInfos: <p>服务治理引擎绑定的kubernetes集群信息</p>
        # @type BoundK8SInfos: Array
        # @param VpcInfos: <p>服务治理引擎绑定的网络信息</p>
        # @type VpcInfos: Array
        # @param AuthOpen: <p>当前实例鉴权是否开启</p>
        # @type AuthOpen: Boolean
        # @param Features: <p>该实例支持的功能，鉴权就是 Auth</p>
        # @type Features: Array
        # @param MainPassword: <p>主账户名默认为 polaris，该值为主账户的默认密码</p>
        # @type MainPassword: String
        # @param PgwVpcInfos: <p>服务治理pushgateway引擎绑定的网络信息</p>
        # @type PgwVpcInfos: Array
        # @param LimiterVpcInfos: <p>服务治理限流server引擎绑定的网络信息</p>
        # @type LimiterVpcInfos: Array
        # @param CLSTopics: <p>引擎关联CLS日志主题信息</p>
        # @type CLSTopics: Array
        # @param SubPassword: <p>子用户密码</p>
        # @type SubPassword: String
        # @param DisableMutation: <p>是否允许变更</p>
        # @type DisableMutation: Boolean
        # @param MaxCapacityLimitEnabled: <p>是否开启限流</p>
        # @type MaxCapacityLimitEnabled: Boolean

        attr_accessor :EngineRegion, :BoundK8SInfos, :VpcInfos, :AuthOpen, :Features, :MainPassword, :PgwVpcInfos, :LimiterVpcInfos, :CLSTopics, :SubPassword, :DisableMutation, :MaxCapacityLimitEnabled

        def initialize(engineregion=nil, boundk8sinfos=nil, vpcinfos=nil, authopen=nil, features=nil, mainpassword=nil, pgwvpcinfos=nil, limitervpcinfos=nil, clstopics=nil, subpassword=nil, disablemutation=nil, maxcapacitylimitenabled=nil)
          @EngineRegion = engineregion
          @BoundK8SInfos = boundk8sinfos
          @VpcInfos = vpcinfos
          @AuthOpen = authopen
          @Features = features
          @MainPassword = mainpassword
          @PgwVpcInfos = pgwvpcinfos
          @LimiterVpcInfos = limitervpcinfos
          @CLSTopics = clstopics
          @SubPassword = subpassword
          @DisableMutation = disablemutation
          @MaxCapacityLimitEnabled = maxcapacitylimitenabled
        end

        def deserialize(params)
          @EngineRegion = params['EngineRegion']
          unless params['BoundK8SInfos'].nil?
            @BoundK8SInfos = []
            params['BoundK8SInfos'].each do |i|
              boundk8sinfo_tmp = BoundK8SInfo.new
              boundk8sinfo_tmp.deserialize(i)
              @BoundK8SInfos << boundk8sinfo_tmp
            end
          end
          unless params['VpcInfos'].nil?
            @VpcInfos = []
            params['VpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcInfos << vpcinfo_tmp
            end
          end
          @AuthOpen = params['AuthOpen']
          @Features = params['Features']
          @MainPassword = params['MainPassword']
          unless params['PgwVpcInfos'].nil?
            @PgwVpcInfos = []
            params['PgwVpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @PgwVpcInfos << vpcinfo_tmp
            end
          end
          unless params['LimiterVpcInfos'].nil?
            @LimiterVpcInfos = []
            params['LimiterVpcInfos'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @LimiterVpcInfos << vpcinfo_tmp
            end
          end
          unless params['CLSTopics'].nil?
            @CLSTopics = []
            params['CLSTopics'].each do |i|
              polarisclstopicinfo_tmp = PolarisCLSTopicInfo.new
              polarisclstopicinfo_tmp.deserialize(i)
              @CLSTopics << polarisclstopicinfo_tmp
            end
          end
          @SubPassword = params['SubPassword']
          @DisableMutation = params['DisableMutation']
          @MaxCapacityLimitEnabled = params['MaxCapacityLimitEnabled']
        end
      end

      # 普通服务选择器
      class ServiceSelector < TencentCloud::Common::AbstractModel
        # @param Namespace: 命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param Service: 服务
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Service: String
        # @param Labels: 实例标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Labels: Array

        attr_accessor :Namespace, :Service, :Labels

        def initialize(namespace=nil, service=nil, labels=nil)
          @Namespace = namespace
          @Service = service
          @Labels = labels
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Service = params['Service']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              label_tmp = Label.new
              label_tmp.deserialize(i)
              @Labels << label_tmp
            end
          end
        end
      end

      # 服务的 WAF 状态
      class ServiceWafStatus < TencentCloud::Common::AbstractModel
        # @param Name:  服务的名字
        # @type Name: String
        # @param Id: 服务的 ID
        # @type Id: String
        # @param Type: 服务的类型
        # @type Type: String
        # @param Status:  服务是否开启 WAF 防护
        # @type Status: String

        attr_accessor :Name, :Id, :Type, :Status

        def initialize(name=nil, id=nil, type=nil, status=nil)
          @Name = name
          @Id = id
          @Type = type
          @Status = status
        end

        def deserialize(params)
          @Name = params['Name']
          @Id = params['Id']
          @Type = params['Type']
          @Status = params['Status']
        end
      end

      # 服务来源
      class SourceInfo < TencentCloud::Common::AbstractModel
        # @param Addresses: 微服务引擎接入IP地址信息
        # @type Addresses: Array
        # @param VpcInfo: 微服务引擎VPC信息
        # @type VpcInfo: :class:`Tencentcloud::Tse.v20201207.models.SourceInstanceVpcInfo`
        # @param Auth: 微服务引擎鉴权信息
        # @type Auth: :class:`Tencentcloud::Tse.v20201207.models.SourceInstanceAuth`

        attr_accessor :Addresses, :VpcInfo, :Auth

        def initialize(addresses=nil, vpcinfo=nil, auth=nil)
          @Addresses = addresses
          @VpcInfo = vpcinfo
          @Auth = auth
        end

        def deserialize(params)
          @Addresses = params['Addresses']
          unless params['VpcInfo'].nil?
            @VpcInfo = SourceInstanceVpcInfo.new
            @VpcInfo.deserialize(params['VpcInfo'])
          end
          unless params['Auth'].nil?
            @Auth = SourceInstanceAuth.new
            @Auth.deserialize(params['Auth'])
          end
        end
      end

      # 实例鉴权信息
      class SourceInstanceAuth < TencentCloud::Common::AbstractModel
        # @param Username: 用户名
        # @type Username: String
        # @param Password: 账户密码
        # @type Password: String
        # @param AccessToken: 访问凭据 token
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

      # 微服务引擎实例的VPC信息
      class SourceInstanceVpcInfo < TencentCloud::Common::AbstractModel
        # @param VpcID: 微服务引擎VPC信息
        # @type VpcID: String
        # @param SubnetID: 微服务引擎子网信息
        # @type SubnetID: String

        attr_accessor :VpcID, :SubnetID

        def initialize(vpcid=nil, subnetid=nil)
          @VpcID = vpcid
          @SubnetID = subnetid
        end

        def deserialize(params)
          @VpcID = params['VpcID']
          @SubnetID = params['SubnetID']
        end
      end

      # 存储的额外选项
      class StorageOption < TencentCloud::Common::AbstractModel
        # @param Name: 存储对象，分为snap和txn两种
        # @type Name: String
        # @param Type: 存储类型，分为三类CLOUD_PREMIUM/CLOUD_SSD/CLOUD_SSD_PLUS，分别对应高性能云硬盘、SSD云硬盘、增强型SSD云硬盘
        # @type Type: String
        # @param Capacity: 存储容量，[50, 3200]的范围
        # @type Capacity: Integer

        attr_accessor :Name, :Type, :Capacity

        def initialize(name=nil, type=nil, capacity=nil)
          @Name = name
          @Type = type
          @Capacity = capacity
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Capacity = params['Capacity']
        end
      end

      # 网关服务信息匹配条件
      class TSEGatewaySelector < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关引擎实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GatewayId: String
        # @param Services: 网关服务
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Services: Array

        attr_accessor :GatewayId, :Services

        def initialize(gatewayid=nil, services=nil)
          @GatewayId = gatewayid
          @Services = services
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Services = params['Services']
        end
      end

      # 按标签 K:V 过滤条件（关联需求：路由/服务标签分组管理）
      class TagKVFilter < TencentCloud::Common::AbstractModel
        # @param TagKey: <p>标签 Key，长度 1~64</p>
        # @type TagKey: String
        # @param TagValue: <p>标签 Value，长度 1~128</p>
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

      # 泳道流量灰度规则
      class TrafficGray < TencentCloud::Common::AbstractModel
        # @param Mode: 流量灰度规则，按比例灰度或预热方式
        # @type Mode: String
        # @param Percent: 按比例灰度的百分比值1-100
        # @type Percent: Integer
        # @param IntervalSecond: 预热的间隔
        # @type IntervalSecond: Integer
        # @param Curvature: 预热的曲度
        # @type Curvature: Integer

        attr_accessor :Mode, :Percent, :IntervalSecond, :Curvature

        def initialize(mode=nil, percent=nil, intervalsecond=nil, curvature=nil)
          @Mode = mode
          @Percent = percent
          @IntervalSecond = intervalsecond
          @Curvature = curvature
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Percent = params['Percent']
          @IntervalSecond = params['IntervalSecond']
          @Curvature = params['Curvature']
        end
      end

      # UnbindAutoScalerResourceStrategyFromGroups请求参数结构体
      class UnbindAutoScalerResourceStrategyFromGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param GroupIds: 网关分组ID列表
        # @type GroupIds: Array

        attr_accessor :GatewayId, :StrategyId, :GroupIds

        def initialize(gatewayid=nil, strategyid=nil, groupids=nil)
          @GatewayId = gatewayid
          @StrategyId = strategyid
          @GroupIds = groupids
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @StrategyId = params['StrategyId']
          @GroupIds = params['GroupIds']
        end
      end

      # UnbindAutoScalerResourceStrategyFromGroups返回参数结构体
      class UnbindAutoScalerResourceStrategyFromGroupsResponse < TencentCloud::Common::AbstractModel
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

      # UpdateCloudNativeAPIGatewayCertificateInfo请求参数结构体
      class UpdateCloudNativeAPIGatewayCertificateInfoRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Id: 证书id
        # @type Id: String
        # @param BindDomains: 绑定的域名列表
        # @type BindDomains: Array
        # @param Name: 证书名称
        # @type Name: String

        attr_accessor :GatewayId, :Id, :BindDomains, :Name

        def initialize(gatewayid=nil, id=nil, binddomains=nil, name=nil)
          @GatewayId = gatewayid
          @Id = id
          @BindDomains = binddomains
          @Name = name
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Id = params['Id']
          @BindDomains = params['BindDomains']
          @Name = params['Name']
        end
      end

      # UpdateCloudNativeAPIGatewayCertificateInfo返回参数结构体
      class UpdateCloudNativeAPIGatewayCertificateInfoResponse < TencentCloud::Common::AbstractModel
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

      # 更新云原生API网关响应结果。
      class UpdateCloudNativeAPIGatewayResult < TencentCloud::Common::AbstractModel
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

      # UpdateCloudNativeAPIGatewaySpec请求参数结构体
      class UpdateCloudNativeAPIGatewaySpecRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 云原生API网关实例ID。
        # 只支持后付费实例
        # @type GatewayId: String
        # @param GroupId: 网关分组id
        # @type GroupId: String
        # @param NodeConfig: 网关分组节点规格配置。
        # @type NodeConfig: :class:`Tencentcloud::Tse.v20201207.models.CloudNativeAPIGatewayNodeConfig`

        attr_accessor :GatewayId, :GroupId, :NodeConfig

        def initialize(gatewayid=nil, groupid=nil, nodeconfig=nil)
          @GatewayId = gatewayid
          @GroupId = groupid
          @NodeConfig = nodeconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @GroupId = params['GroupId']
          unless params['NodeConfig'].nil?
            @NodeConfig = CloudNativeAPIGatewayNodeConfig.new
            @NodeConfig.deserialize(params['NodeConfig'])
          end
        end
      end

      # UpdateCloudNativeAPIGatewaySpec返回参数结构体
      class UpdateCloudNativeAPIGatewaySpecResponse < TencentCloud::Common::AbstractModel
        # @param Result: 更新云原生API网关实例规格的响应结果。
        # @type Result: :class:`Tencentcloud::Tse.v20201207.models.UpdateCloudNativeAPIGatewayResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Result, :RequestId

        def initialize(result=nil, requestid=nil)
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Result'].nil?
            @Result = UpdateCloudNativeAPIGatewayResult.new
            @Result.deserialize(params['Result'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateEngineInternetAccess请求参数结构体
      class UpdateEngineInternetAccessRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 引擎ID
        # @type InstanceId: String
        # @param EngineType: 引擎类型
        # @type EngineType: String
        # @param EnableClientInternetAccess: 是否开启客户端公网访问，true开 false关
        # @type EnableClientInternetAccess: Boolean

        attr_accessor :InstanceId, :EngineType, :EnableClientInternetAccess

        def initialize(instanceid=nil, enginetype=nil, enableclientinternetaccess=nil)
          @InstanceId = instanceid
          @EngineType = enginetype
          @EnableClientInternetAccess = enableclientinternetaccess
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @EngineType = params['EngineType']
          @EnableClientInternetAccess = params['EnableClientInternetAccess']
        end
      end

      # UpdateEngineInternetAccess返回参数结构体
      class UpdateEngineInternetAccessResponse < TencentCloud::Common::AbstractModel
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

      # UpdateUpstreamHealthCheckConfig请求参数结构体
      class UpdateUpstreamHealthCheckConfigRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关ID
        # @type GatewayId: String
        # @param Name: 网关服务名称
        # @type Name: String
        # @param HealthCheckConfig: 健康检查配置
        # @type HealthCheckConfig: :class:`Tencentcloud::Tse.v20201207.models.UpstreamHealthCheckConfig`

        attr_accessor :GatewayId, :Name, :HealthCheckConfig

        def initialize(gatewayid=nil, name=nil, healthcheckconfig=nil)
          @GatewayId = gatewayid
          @Name = name
          @HealthCheckConfig = healthcheckconfig
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
          unless params['HealthCheckConfig'].nil?
            @HealthCheckConfig = UpstreamHealthCheckConfig.new
            @HealthCheckConfig.deserialize(params['HealthCheckConfig'])
          end
        end
      end

      # UpdateUpstreamHealthCheckConfig返回参数结构体
      class UpdateUpstreamHealthCheckConfigResponse < TencentCloud::Common::AbstractModel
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

      # UpdateUpstreamTargets请求参数结构体
      class UpdateUpstreamTargetsRequest < TencentCloud::Common::AbstractModel
        # @param GatewayId: 网关实例ID
        # @type GatewayId: String
        # @param Name: 服务名称或ID
        # @type Name: String
        # @param Targets: 实例列表
        # @type Targets: Array

        attr_accessor :GatewayId, :Name, :Targets

        def initialize(gatewayid=nil, name=nil, targets=nil)
          @GatewayId = gatewayid
          @Name = name
          @Targets = targets
        end

        def deserialize(params)
          @GatewayId = params['GatewayId']
          @Name = params['Name']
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

      # UpdateUpstreamTargets返回参数结构体
      class UpdateUpstreamTargetsResponse < TencentCloud::Common::AbstractModel
        # @param Result: 是否更新成功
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

      # 云原生网关健康检查配置
      class UpstreamHealthCheckConfig < TencentCloud::Common::AbstractModel
        # @param EnableActiveHealthCheck: 开启主动健康检查
        # @type EnableActiveHealthCheck: Boolean
        # @param ActiveHealthCheck: 主动健康检查配置
        # @type ActiveHealthCheck: :class:`Tencentcloud::Tse.v20201207.models.KongActiveHealthCheck`
        # @param EnablePassiveHealthCheck: 开启被动健康检查
        # @type EnablePassiveHealthCheck: Boolean
        # @param PassiveHealthCheck: 被动健康检查配置
        # @type PassiveHealthCheck: :class:`Tencentcloud::Tse.v20201207.models.KongPassiveHealthCheck`
        # @param Successes: 连续健康阈值，单位：次
        # @type Successes: Integer
        # @param Failures: 连续异常阈值，单位：次
        # @type Failures: Integer
        # @param Timeouts: 超时阈值，单位：次
        # @type Timeouts: Integer
        # @param HealthyHttpStatuses: 健康HTTP状态码
        # @type HealthyHttpStatuses: Array
        # @param UnhealthyHttpStatuses: 异常HTTP状态码
        # @type UnhealthyHttpStatuses: Array
        # @param IgnoreZeroWeightNodes: 健康检查监控上报的数据屏蔽权重为0的节点
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IgnoreZeroWeightNodes: Boolean
        # @param ZeroWeightHeathCheck: 健康检查支持权重为0节点
        # @type ZeroWeightHeathCheck: Boolean

        attr_accessor :EnableActiveHealthCheck, :ActiveHealthCheck, :EnablePassiveHealthCheck, :PassiveHealthCheck, :Successes, :Failures, :Timeouts, :HealthyHttpStatuses, :UnhealthyHttpStatuses, :IgnoreZeroWeightNodes, :ZeroWeightHeathCheck
        extend Gem::Deprecate
        deprecate :IgnoreZeroWeightNodes, :none, 2026, 12
        deprecate :IgnoreZeroWeightNodes=, :none, 2026, 12

        def initialize(enableactivehealthcheck=nil, activehealthcheck=nil, enablepassivehealthcheck=nil, passivehealthcheck=nil, successes=nil, failures=nil, timeouts=nil, healthyhttpstatuses=nil, unhealthyhttpstatuses=nil, ignorezeroweightnodes=nil, zeroweightheathcheck=nil)
          @EnableActiveHealthCheck = enableactivehealthcheck
          @ActiveHealthCheck = activehealthcheck
          @EnablePassiveHealthCheck = enablepassivehealthcheck
          @PassiveHealthCheck = passivehealthcheck
          @Successes = successes
          @Failures = failures
          @Timeouts = timeouts
          @HealthyHttpStatuses = healthyhttpstatuses
          @UnhealthyHttpStatuses = unhealthyhttpstatuses
          @IgnoreZeroWeightNodes = ignorezeroweightnodes
          @ZeroWeightHeathCheck = zeroweightheathcheck
        end

        def deserialize(params)
          @EnableActiveHealthCheck = params['EnableActiveHealthCheck']
          unless params['ActiveHealthCheck'].nil?
            @ActiveHealthCheck = KongActiveHealthCheck.new
            @ActiveHealthCheck.deserialize(params['ActiveHealthCheck'])
          end
          @EnablePassiveHealthCheck = params['EnablePassiveHealthCheck']
          unless params['PassiveHealthCheck'].nil?
            @PassiveHealthCheck = KongPassiveHealthCheck.new
            @PassiveHealthCheck.deserialize(params['PassiveHealthCheck'])
          end
          @Successes = params['Successes']
          @Failures = params['Failures']
          @Timeouts = params['Timeouts']
          @HealthyHttpStatuses = params['HealthyHttpStatuses']
          @UnhealthyHttpStatuses = params['UnhealthyHttpStatuses']
          @IgnoreZeroWeightNodes = params['IgnoreZeroWeightNodes']
          @ZeroWeightHeathCheck = params['ZeroWeightHeathCheck']
        end
      end

      # 私有网络信息
      class VpcInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: Vpc Id
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param IntranetAddress: 内网访问地址
        # @type IntranetAddress: String
        # @param LbSubnetId: 负载均衡均衡接入点子网ID
        # @type LbSubnetId: String

        attr_accessor :VpcId, :SubnetId, :IntranetAddress, :LbSubnetId

        def initialize(vpcid=nil, subnetid=nil, intranetaddress=nil, lbsubnetid=nil)
          @VpcId = vpcid
          @SubnetId = subnetid
          @IntranetAddress = intranetaddress
          @LbSubnetId = lbsubnetid
        end

        def deserialize(params)
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @IntranetAddress = params['IntranetAddress']
          @LbSubnetId = params['LbSubnetId']
        end
      end

      # zk的系统参数描述
      class ZooKeeperConfigInfo < TencentCloud::Common::AbstractModel
        # @param ConfigName: 参数名称
        # @type ConfigName: String
        # @param CurrentValue: 当前运行参数值
        # @type CurrentValue: String
        # @param ConfigType: 配置的类型说明
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigType: String
        # @param ConfigTypeLimit: 配置类型的限制描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigTypeLimit: String
        # @param DefaultValue: 默认运行参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultValue: String
        # @param Desc: 参数描述说明
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Desc: String
        # @param ReadOnly: true表示只读，不支持修改
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReadOnly: Boolean
        # @param GroupName: 对应的分组:zoo、sasl、env
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param DependencyConfigs: 依赖的配置项，需要同时满足
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependencyConfigs: String
        # @param GroupNameDesc: 分组中文显示名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupNameDesc: String

        attr_accessor :ConfigName, :CurrentValue, :ConfigType, :ConfigTypeLimit, :DefaultValue, :Desc, :ReadOnly, :GroupName, :DependencyConfigs, :GroupNameDesc

        def initialize(configname=nil, currentvalue=nil, configtype=nil, configtypelimit=nil, defaultvalue=nil, desc=nil, readonly=nil, groupname=nil, dependencyconfigs=nil, groupnamedesc=nil)
          @ConfigName = configname
          @CurrentValue = currentvalue
          @ConfigType = configtype
          @ConfigTypeLimit = configtypelimit
          @DefaultValue = defaultvalue
          @Desc = desc
          @ReadOnly = readonly
          @GroupName = groupname
          @DependencyConfigs = dependencyconfigs
          @GroupNameDesc = groupnamedesc
        end

        def deserialize(params)
          @ConfigName = params['ConfigName']
          @CurrentValue = params['CurrentValue']
          @ConfigType = params['ConfigType']
          @ConfigTypeLimit = params['ConfigTypeLimit']
          @DefaultValue = params['DefaultValue']
          @Desc = params['Desc']
          @ReadOnly = params['ReadOnly']
          @GroupName = params['GroupName']
          @DependencyConfigs = params['DependencyConfigs']
          @GroupNameDesc = params['GroupNameDesc']
        end
      end

      # Zookeeper的地域额外信息记录
      class ZookeeperRegionInfo < TencentCloud::Common::AbstractModel
        # @param DeployMode: 部署架构信息

        # - SingleRegion: 普通单地域
        # - MultiRegion: 普通多地域场景
        # - MasterSlave: 两地域，主备地域场景
        # @type DeployMode: String
        # @param MainRegion: 主地域的额外信息
        # @type MainRegion: :class:`Tencentcloud::Tse.v20201207.models.ZookeeperRegionMyIdInfo`
        # @param OtherRegions: 其他地域的额外信息
        # @type OtherRegions: Array

        attr_accessor :DeployMode, :MainRegion, :OtherRegions

        def initialize(deploymode=nil, mainregion=nil, otherregions=nil)
          @DeployMode = deploymode
          @MainRegion = mainregion
          @OtherRegions = otherregions
        end

        def deserialize(params)
          @DeployMode = params['DeployMode']
          unless params['MainRegion'].nil?
            @MainRegion = ZookeeperRegionMyIdInfo.new
            @MainRegion.deserialize(params['MainRegion'])
          end
          unless params['OtherRegions'].nil?
            @OtherRegions = []
            params['OtherRegions'].each do |i|
              zookeeperregionmyidinfo_tmp = ZookeeperRegionMyIdInfo.new
              zookeeperregionmyidinfo_tmp.deserialize(i)
              @OtherRegions << zookeeperregionmyidinfo_tmp
            end
          end
        end
      end

      # Zookeeper的地域信息的 myid 信息记录
      class ZookeeperRegionMyIdInfo < TencentCloud::Common::AbstractModel
        # @param Region: 地域信息
        # @type Region: String
        # @param MyIdStart: myid 的起始号段
        # @type MyIdStart: Integer
        # @param MyIdEnd: myid 的结束号段
        # @type MyIdEnd: Integer

        attr_accessor :Region, :MyIdStart, :MyIdEnd

        def initialize(region=nil, myidstart=nil, myidend=nil)
          @Region = region
          @MyIdStart = myidstart
          @MyIdEnd = myidend
        end

        def deserialize(params)
          @Region = params['Region']
          @MyIdStart = params['MyIdStart']
          @MyIdEnd = params['MyIdEnd']
        end
      end

      # Zookeeper副本信息
      class ZookeeperReplica < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param Role: 角色
        # @type Role: String
        # @param Status: 状态
        # @type Status: String
        # @param SubnetId: 子网ID
        # @type SubnetId: String
        # @param Zone: 可用区ID
        # @type Zone: String
        # @param ZoneId: 可用区ID
        # @type ZoneId: String
        # @param AliasName: 别名
        # @type AliasName: String
        # @param VpcId: VPC ID
        # @type VpcId: String

        attr_accessor :Name, :Role, :Status, :SubnetId, :Zone, :ZoneId, :AliasName, :VpcId

        def initialize(name=nil, role=nil, status=nil, subnetid=nil, zone=nil, zoneid=nil, aliasname=nil, vpcid=nil)
          @Name = name
          @Role = role
          @Status = status
          @SubnetId = subnetid
          @Zone = zone
          @ZoneId = zoneid
          @AliasName = aliasname
          @VpcId = vpcid
        end

        def deserialize(params)
          @Name = params['Name']
          @Role = params['Role']
          @Status = params['Status']
          @SubnetId = params['SubnetId']
          @Zone = params['Zone']
          @ZoneId = params['ZoneId']
          @AliasName = params['AliasName']
          @VpcId = params['VpcId']
        end
      end

      # Zookeeper服务端接口列表，用于云监控
      class ZookeeperServerInterface < TencentCloud::Common::AbstractModel
        # @param Interface: 接口名
        # @type Interface: String

        attr_accessor :Interface

        def initialize(interface=nil)
          @Interface = interface
        end

        def deserialize(params)
          @Interface = params['Interface']
        end
      end

    end
  end
end

