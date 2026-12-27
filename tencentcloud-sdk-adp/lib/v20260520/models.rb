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
  module Adp
    module V20260520
      # A2AConfig
      class A2AConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>企业共享开关</p>
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 智能通话配置
      class AICallConfig < TencentCloud::Common::AbstractModel
        # @param DigitalHuman: 数智人配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DigitalHuman: :class:`Tencentcloud::Adp.v20260520.models.DigitalHumanConfig`
        # @param EnableDigitalHuman: 启用数智人
        # @type EnableDigitalHuman: Boolean
        # @param EnableVoiceCall: 启用语音通话
        # @type EnableVoiceCall: Boolean
        # @param EnableVoiceInteract: 启用语音互动功能
        # @type EnableVoiceInteract: Boolean
        # @param Voice: 音色配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Voice: :class:`Tencentcloud::Adp.v20260520.models.VoiceConfig`

        attr_accessor :DigitalHuman, :EnableDigitalHuman, :EnableVoiceCall, :EnableVoiceInteract, :Voice

        def initialize(digitalhuman=nil, enabledigitalhuman=nil, enablevoicecall=nil, enablevoiceinteract=nil, voice=nil)
          @DigitalHuman = digitalhuman
          @EnableDigitalHuman = enabledigitalhuman
          @EnableVoiceCall = enablevoicecall
          @EnableVoiceInteract = enablevoiceinteract
          @Voice = voice
        end

        def deserialize(params)
          unless params['DigitalHuman'].nil?
            @DigitalHuman = DigitalHumanConfig.new
            @DigitalHuman.deserialize(params['DigitalHuman'])
          end
          @EnableDigitalHuman = params['EnableDigitalHuman']
          @EnableVoiceCall = params['EnableVoiceCall']
          @EnableVoiceInteract = params['EnableVoiceInteract']
          unless params['Voice'].nil?
            @Voice = VoiceConfig.new
            @Voice.deserialize(params['Voice'])
          end
        end
      end

      # AI一键优化模型配置
      class AIOptimizeModel < TencentCloud::Common::AbstractModel
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # AccessKey鉴权配置
      class AccessKeyAuthConfig < TencentCloud::Common::AbstractModel
        # @param ParamList: <p>Access Key字段配置</p>
        # @type ParamList: Array
        # @param PassThroughConfig: <p>Access Key透传配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PassThroughConfig: :class:`Tencentcloud::Adp.v20260520.models.AccessKeyPassThroughConfig`
        # @param UsageMode: <p>Access Key 使用模式</p><p>枚举值：</p><ul><li>1： Access Key透传</li></ul>
        # @type UsageMode: Integer

        attr_accessor :ParamList, :PassThroughConfig, :UsageMode

        def initialize(paramlist=nil, passthroughconfig=nil, usagemode=nil)
          @ParamList = paramlist
          @PassThroughConfig = passthroughconfig
          @UsageMode = usagemode
        end

        def deserialize(params)
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              accesskeyparamconfig_tmp = AccessKeyParamConfig.new
              accesskeyparamconfig_tmp.deserialize(i)
              @ParamList << accesskeyparamconfig_tmp
            end
          end
          unless params['PassThroughConfig'].nil?
            @PassThroughConfig = AccessKeyPassThroughConfig.new
            @PassThroughConfig.deserialize(params['PassThroughConfig'])
          end
          @UsageMode = params['UsageMode']
        end
      end

      # Access Key 字段配置
      class AccessKeyParamConfig < TencentCloud::Common::AbstractModel
        # @param FieldType: <p>Access Key 字段类型，1:AccessKeyId，2:AccessKeySecret，3:SessionToken</p>
        # @type FieldType: Integer
        # @param IsRequired: <p>是否必填</p>
        # @type IsRequired: Boolean
        # @param ParamName: <p>header/query 字段名</p>
        # @type ParamName: String
        # @param ParamValue: <p>AccessKey密钥默认值，允许为空</p>
        # @type ParamValue: String

        attr_accessor :FieldType, :IsRequired, :ParamName, :ParamValue

        def initialize(fieldtype=nil, isrequired=nil, paramname=nil, paramvalue=nil)
          @FieldType = fieldtype
          @IsRequired = isrequired
          @ParamName = paramname
          @ParamValue = paramvalue
        end

        def deserialize(params)
          @FieldType = params['FieldType']
          @IsRequired = params['IsRequired']
          @ParamName = params['ParamName']
          @ParamValue = params['ParamValue']
        end
      end

      # Access Key 透传配置
      class AccessKeyPassThroughConfig < TencentCloud::Common::AbstractModel
        # @param KeyLocation: <p>Access Key 字段统一注入位置，0:Header，1:Query</p>
        # @type KeyLocation: Integer

        attr_accessor :KeyLocation

        def initialize(keylocation=nil)
          @KeyLocation = keylocation
        end

        def deserialize(params)
          @KeyLocation = params['KeyLocation']
        end
      end

      # 员工信息
      class AccountInfo < TencentCloud::Common::AbstractModel
        # @param AccountUin: <p>员工子账号id</p>
        # @type AccountUin: String
        # @param NickName: <p>员工昵称</p>
        # @type NickName: String
        # @param Avatar: <p>员工头像</p>
        # @type Avatar: String

        attr_accessor :AccountUin, :NickName, :Avatar

        def initialize(accountuin=nil, nickname=nil, avatar=nil)
          @AccountUin = accountuin
          @NickName = nickname
          @Avatar = avatar
        end

        def deserialize(params)
          @AccountUin = params['AccountUin']
          @NickName = params['NickName']
          @Avatar = params['Avatar']
        end
      end

      # 计费增值包用量信息
      class AddOnPackageInfo < TencentCloud::Common::AbstractModel
        # @param AddOnTotal: <p>增值包总量</p>
        # @type AddOnTotal: Float
        # @param AddOnUsage: <p>增值包用量</p>
        # @type AddOnUsage: Float
        # @param ExclusiveConcurrency: <p>专属并发总数</p>
        # @type ExclusiveConcurrency: Integer
        # @param ResourceStatus: <p>资源包状态</p><p>枚举值：</p><ul><li>1： 可使</li><li>2： 已用完</li><li>3： 已过期</li></ul>
        # @type ResourceStatus: Integer
        # @param ConcurrencyStatus: <p>专属并发状态</p><p>枚举值：</p><ul><li>1： 可使</li><li>3： 已过期</li></ul>
        # @type ConcurrencyStatus: Integer
        # @param ExclusiveTpm: <p>专属tpm</p>
        # @type ExclusiveTpm: Integer
        # @param ExclusiveTpmStatus: <p>专属tpm状态</p><p>枚举值：</p><ul><li>1： 可使</li><li>3： 已过期</li></ul>
        # @type ExclusiveTpmStatus: Integer
        # @param ExclusiveComputeUnit: <p>专属计算单元</p>
        # @type ExclusiveComputeUnit: Integer
        # @param ExclusiveComputeUnitStatus: <p>专属计算单元状态</p><p>枚举值：</p><ul><li>1： 可使</li><li>3： 已过期</li><li>4： 已销毁</li><li>5： 已隔离</li><li>6： 未生效</li><li>7： 暂不可用（套餐包过期时）</li></ul>
        # @type ExclusiveComputeUnitStatus: Integer

        attr_accessor :AddOnTotal, :AddOnUsage, :ExclusiveConcurrency, :ResourceStatus, :ConcurrencyStatus, :ExclusiveTpm, :ExclusiveTpmStatus, :ExclusiveComputeUnit, :ExclusiveComputeUnitStatus

        def initialize(addontotal=nil, addonusage=nil, exclusiveconcurrency=nil, resourcestatus=nil, concurrencystatus=nil, exclusivetpm=nil, exclusivetpmstatus=nil, exclusivecomputeunit=nil, exclusivecomputeunitstatus=nil)
          @AddOnTotal = addontotal
          @AddOnUsage = addonusage
          @ExclusiveConcurrency = exclusiveconcurrency
          @ResourceStatus = resourcestatus
          @ConcurrencyStatus = concurrencystatus
          @ExclusiveTpm = exclusivetpm
          @ExclusiveTpmStatus = exclusivetpmstatus
          @ExclusiveComputeUnit = exclusivecomputeunit
          @ExclusiveComputeUnitStatus = exclusivecomputeunitstatus
        end

        def deserialize(params)
          @AddOnTotal = params['AddOnTotal']
          @AddOnUsage = params['AddOnUsage']
          @ExclusiveConcurrency = params['ExclusiveConcurrency']
          @ResourceStatus = params['ResourceStatus']
          @ConcurrencyStatus = params['ConcurrencyStatus']
          @ExclusiveTpm = params['ExclusiveTpm']
          @ExclusiveTpmStatus = params['ExclusiveTpmStatus']
          @ExclusiveComputeUnit = params['ExclusiveComputeUnit']
          @ExclusiveComputeUnitStatus = params['ExclusiveComputeUnitStatus']
        end
      end

      # Agent高级设置
      class AgentAdvancedConfig < TencentCloud::Common::AbstractModel
        # @param MaxReasoningRound: <p>最大推理轮数</p>
        # @type MaxReasoningRound: Integer

        attr_accessor :MaxReasoningRound

        def initialize(maxreasoninground=nil)
          @MaxReasoningRound = maxreasoninground
        end

        def deserialize(params)
          @MaxReasoningRound = params['MaxReasoningRound']
        end
      end

      # Agent 内置工具详情
      class AgentBuiltinTool < TencentCloud::Common::AbstractModel
        # @param Config: <p>内置工具基础配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AgentBuiltinToolConfig`
        # @param DisplayName: <p>工具展示名称</p>
        # @type DisplayName: String
        # @param Description: <p>工具描述</p>
        # @type Description: String
        # @param BillingType: <p>计费标识</p><p>枚举值：</p><ul><li>0： 免费</li><li>1： 限时免费</li><li>2： 官方收费</li></ul>
        # @type BillingType: Integer

        attr_accessor :Config, :DisplayName, :Description, :BillingType

        def initialize(config=nil, displayname=nil, description=nil, billingtype=nil)
          @Config = config
          @DisplayName = displayname
          @Description = description
          @BillingType = billingtype
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = AgentBuiltinToolConfig.new
            @Config.deserialize(params['Config'])
          end
          @DisplayName = params['DisplayName']
          @Description = params['Description']
          @BillingType = params['BillingType']
        end
      end

      # Agent 内置工具配置
      class AgentBuiltinToolConfig < TencentCloud::Common::AbstractModel
        # @param Name: <p>工具名称</p>
        # @type Name: String
        # @param Disabled: <p>是否禁用该内置工具</p>
        # @type Disabled: Boolean

        attr_accessor :Name, :Disabled

        def initialize(name=nil, disabled=nil)
          @Name = name
          @Disabled = disabled
        end

        def deserialize(params)
          @Name = params['Name']
          @Disabled = params['Disabled']
        end
      end

      # [数据结构定义] Agent协同配置
      class AgentCollaborationConfig < TencentCloud::Common::AbstractModel
        # @param AgentCollaborationMode: 协同方式。枚举值: 1:自由转交：Agent之间可自由传递任务, 2:工作流编排：基于预定义流程的协同, 3:Plan-and-Execute：规划与执行分离的协同模式
        # @type AgentCollaborationMode: Integer
        # @param WorkflowId: 工作流Id
        # @type WorkflowId: String
        # @param WorkflowName: 工作流名称
        # @type WorkflowName: String

        attr_accessor :AgentCollaborationMode, :WorkflowId, :WorkflowName

        def initialize(agentcollaborationmode=nil, workflowid=nil, workflowname=nil)
          @AgentCollaborationMode = agentcollaborationmode
          @WorkflowId = workflowid
          @WorkflowName = workflowname
        end

        def deserialize(params)
          @AgentCollaborationMode = params['AgentCollaborationMode']
          @WorkflowId = params['WorkflowId']
          @WorkflowName = params['WorkflowName']
        end
      end

      # Agent 详情
      class AgentDetail < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent ID</p>
        # @type AgentId: String
        # @param Profile: <p>Agent基本配置</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.AgentProfile`
        # @param Instructions: <p>系统提示词</p>
        # @type Instructions: String
        # @param Model: <p>模型信息</p>
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.AgentModelConfig`
        # @param ToolList: <p>工具详情</p>
        # @type ToolList: Array
        # @param PluginList: <p>插件配置</p>
        # @type PluginList: Array
        # @param SkillList: <p>技能详情</p>
        # @type SkillList: Array
        # @param AdvancedConfig: <p>高级配置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Adp.v20260520.models.AgentAdvancedConfig`
        # @param ExternalToolList: <p>调用方执行的 Function Tool 列表</p><p>入参限制：仅在 C 端用户态 Agent 场景可用，B 端配置态 Agent 忽略该字段与</p>
        # @type ExternalToolList: Array
        # @param ProviderType: <p>子 Agent 执行来源</p><p>枚举值：</p><ul><li>0： 应用内子 Agent</li><li>1： 引用已发布的应用</li></ul>
        # @type ProviderType: Integer
        # @param ReferenceAppId: <p>引用应用的ID</p>
        # @type ReferenceAppId: String
        # @param ReferenceAppStatus: <p>引用应用状态，ProviderType=1 时有效</p><p>枚举值：</p><ul><li>0： 来源应用可用</li><li>1： 来源应用不可用</li><li>2： 无权限</li><li>3： 嵌套引用: 来源应用线上生效配置中已含应用类子 Agent</li></ul>
        # @type ReferenceAppStatus: Integer
        # @param ReferenceApp: <p>引用应用详情，ProviderType=1 时返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReferenceApp: :class:`Tencentcloud::Adp.v20260520.models.ReferenceAppDetail`
        # @param BuiltinToolList: <p>内置工具列表</p>
        # @type BuiltinToolList: Array

        attr_accessor :AgentId, :Profile, :Instructions, :Model, :ToolList, :PluginList, :SkillList, :AdvancedConfig, :ExternalToolList, :ProviderType, :ReferenceAppId, :ReferenceAppStatus, :ReferenceApp, :BuiltinToolList

        def initialize(agentid=nil, profile=nil, instructions=nil, model=nil, toollist=nil, pluginlist=nil, skilllist=nil, advancedconfig=nil, externaltoollist=nil, providertype=nil, referenceappid=nil, referenceappstatus=nil, referenceapp=nil, builtintoollist=nil)
          @AgentId = agentid
          @Profile = profile
          @Instructions = instructions
          @Model = model
          @ToolList = toollist
          @PluginList = pluginlist
          @SkillList = skilllist
          @AdvancedConfig = advancedconfig
          @ExternalToolList = externaltoollist
          @ProviderType = providertype
          @ReferenceAppId = referenceappid
          @ReferenceAppStatus = referenceappstatus
          @ReferenceApp = referenceapp
          @BuiltinToolList = builtintoollist
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          unless params['Profile'].nil?
            @Profile = AgentProfile.new
            @Profile.deserialize(params['Profile'])
          end
          @Instructions = params['Instructions']
          unless params['Model'].nil?
            @Model = AgentModelConfig.new
            @Model.deserialize(params['Model'])
          end
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              agenttool_tmp = AgentTool.new
              agenttool_tmp.deserialize(i)
              @ToolList << agenttool_tmp
            end
          end
          unless params['PluginList'].nil?
            @PluginList = []
            params['PluginList'].each do |i|
              agentplugin_tmp = AgentPlugin.new
              agentplugin_tmp.deserialize(i)
              @PluginList << agentplugin_tmp
            end
          end
          unless params['SkillList'].nil?
            @SkillList = []
            params['SkillList'].each do |i|
              agentskill_tmp = AgentSkill.new
              agentskill_tmp.deserialize(i)
              @SkillList << agentskill_tmp
            end
          end
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AgentAdvancedConfig.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          unless params['ExternalToolList'].nil?
            @ExternalToolList = []
            params['ExternalToolList'].each do |i|
              agentexternaltoolconfig_tmp = AgentExternalToolConfig.new
              agentexternaltoolconfig_tmp.deserialize(i)
              @ExternalToolList << agentexternaltoolconfig_tmp
            end
          end
          @ProviderType = params['ProviderType']
          @ReferenceAppId = params['ReferenceAppId']
          @ReferenceAppStatus = params['ReferenceAppStatus']
          unless params['ReferenceApp'].nil?
            @ReferenceApp = ReferenceAppDetail.new
            @ReferenceApp.deserialize(params['ReferenceApp'])
          end
          unless params['BuiltinToolList'].nil?
            @BuiltinToolList = []
            params['BuiltinToolList'].each do |i|
              agentbuiltintool_tmp = AgentBuiltinTool.new
              agentbuiltintool_tmp.deserialize(i)
              @BuiltinToolList << agentbuiltintool_tmp
            end
          end
        end
      end

      # 调用方执行的 Function Tool 配置
      class AgentExternalToolConfig < TencentCloud::Common::AbstractModel
        # @param Type: <p>工具类型</p><p>入参限制：目前仅支持 &quot;function&quot;</p>
        # @type Type: String
        # @param Name: <p>工具名称</p>
        # @type Name: String
        # @param Description: <p>工具描述</p>
        # @type Description: String
        # @param Parameters: <p>工具入参定义</p>
        # @type Parameters: Array

        attr_accessor :Type, :Name, :Description, :Parameters

        def initialize(type=nil, name=nil, description=nil, parameters=nil)
          @Type = type
          @Name = name
          @Description = description
          @Parameters = parameters
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @Description = params['Description']
          unless params['Parameters'].nil?
            @Parameters = []
            params['Parameters'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Parameters << requestparam_tmp
            end
          end
        end
      end

      # Agent输入值，支持直接赋值和引用
      class AgentInput < TencentCloud::Common::AbstractModel
        # @param InputType: <p>输入来源类型</p><p>枚举值：</p><ul><li>1： 用户输入</li><li>2： 系统变量</li><li>3： 自定义变量（API参数）</li><li>4： 环境变量</li><li>5： 应用变量</li><li>6： 工具参数</li></ul>
        # @type InputType: Integer
        # @param UserInputValue: <p>用户手写输入</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserInputValue: :class:`Tencentcloud::Adp.v20260520.models.AgentUserInputValue`
        # @param SystemVariable: <p>系统参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SystemVariable: :class:`Tencentcloud::Adp.v20260520.models.AgentSystemVariable`
        # @param CustomVariableId: <p>自定义变量（API参数）</p>
        # @type CustomVariableId: String
        # @param EnvVariableId: <p>环境变量参数</p>
        # @type EnvVariableId: String
        # @param AppVariableId: <p>应用变量参数</p>
        # @type AppVariableId: String

        attr_accessor :InputType, :UserInputValue, :SystemVariable, :CustomVariableId, :EnvVariableId, :AppVariableId

        def initialize(inputtype=nil, userinputvalue=nil, systemvariable=nil, customvariableid=nil, envvariableid=nil, appvariableid=nil)
          @InputType = inputtype
          @UserInputValue = userinputvalue
          @SystemVariable = systemvariable
          @CustomVariableId = customvariableid
          @EnvVariableId = envvariableid
          @AppVariableId = appvariableid
        end

        def deserialize(params)
          @InputType = params['InputType']
          unless params['UserInputValue'].nil?
            @UserInputValue = AgentUserInputValue.new
            @UserInputValue.deserialize(params['UserInputValue'])
          end
          unless params['SystemVariable'].nil?
            @SystemVariable = AgentSystemVariable.new
            @SystemVariable.deserialize(params['SystemVariable'])
          end
          @CustomVariableId = params['CustomVariableId']
          @EnvVariableId = params['EnvVariableId']
          @AppVariableId = params['AppVariableId']
        end
      end

      # Agent 配置里面的模型定义
      class AgentModelConfig < TencentCloud::Common::AbstractModel
        # @param ModelId: <p>模型唯一id</p>
        # @type ModelId: String
        # @param Alias: <p>模型别名</p>
        # @type Alias: String
        # @param ContextWordsLimit: <p>模型上下文长度字符限制</p>
        # @type ContextWordsLimit: Integer
        # @param InstructionsWordsLimit: <p>指令长度字符限制</p>
        # @type InstructionsWordsLimit: Integer
        # @param ModelParameters: <p>模型参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelParameters: :class:`Tencentcloud::Adp.v20260520.models.ModelParams`

        attr_accessor :ModelId, :Alias, :ContextWordsLimit, :InstructionsWordsLimit, :ModelParameters

        def initialize(modelid=nil, _alias=nil, contextwordslimit=nil, instructionswordslimit=nil, modelparameters=nil)
          @ModelId = modelid
          @Alias = _alias
          @ContextWordsLimit = contextwordslimit
          @InstructionsWordsLimit = instructionswordslimit
          @ModelParameters = modelparameters
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @Alias = params['Alias']
          @ContextWordsLimit = params['ContextWordsLimit']
          @InstructionsWordsLimit = params['InstructionsWordsLimit']
          unless params['ModelParameters'].nil?
            @ModelParameters = ModelParams.new
            @ModelParameters.deserialize(params['ModelParameters'])
          end
        end
      end

      # Agent 的插件信息
      class AgentPlugin < TencentCloud::Common::AbstractModel
        # @param Config: <p>插件基本配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AgentPluginConfig`
        # @param Name: <p>插件名称</p>
        # @type Name: String
        # @param IconUrl: <p>插件图标url</p>
        # @type IconUrl: String
        # @param Description: <p>插件描述</p>
        # @type Description: String
        # @param PluginClass: <p>插件产品分类</p><p>枚举值：</p><ul><li>0： 普通插件</li><li>1： 连接器类插件</li></ul>
        # @type PluginClass: Integer
        # @param Status: <p>插件状态</p><p>枚举值：</p><ul><li>0： 未知</li><li>1： 可用</li><li>2： 不可用</li></ul>
        # @type Status: Integer
        # @param AuthConfigStatus: <p>插件鉴权配置状态</p><p>枚举值：</p><ul><li>0： 不需要授权</li><li>1： 未配置</li><li>2： 已配置</li></ul>
        # @type AuthConfigStatus: Integer

        attr_accessor :Config, :Name, :IconUrl, :Description, :PluginClass, :Status, :AuthConfigStatus

        def initialize(config=nil, name=nil, iconurl=nil, description=nil, pluginclass=nil, status=nil, authconfigstatus=nil)
          @Config = config
          @Name = name
          @IconUrl = iconurl
          @Description = description
          @PluginClass = pluginclass
          @Status = status
          @AuthConfigStatus = authconfigstatus
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = AgentPluginConfig.new
            @Config.deserialize(params['Config'])
          end
          @Name = params['Name']
          @IconUrl = params['IconUrl']
          @Description = params['Description']
          @PluginClass = params['PluginClass']
          @Status = params['Status']
          @AuthConfigStatus = params['AuthConfigStatus']
        end
      end

      # Agent 的插件基本配置
      class AgentPluginConfig < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param HeaderParameterList: <p>插件 Header 参数</p>
        # @type HeaderParameterList: Array
        # @param QueryParameterList: <p>插件 Query 参数</p>
        # @type QueryParameterList: Array
        # @param EnableCamRoleAuth: <p>是否使用CAM一键授权，仅 auth_type=2时生效</p>
        # @type EnableCamRoleAuth: Boolean
        # @param AuthType: <p>授权类型</p><p>枚举值：</p><ul><li>0： 无鉴权</li><li>1： API Key</li><li>2： CAM授权</li><li>3： OAuth2.0授权</li></ul>
        # @type AuthType: Integer
        # @param OAuthConsent: <p>OAuth 授权同意模式；0-开发者授权；1-使用者授权（仅在auth_type=3时生效）</p>
        # @type OAuthConsent: Integer
        # @param CredentialConfig: <p>凭证配置</p>
        # @type CredentialConfig: :class:`Tencentcloud::Adp.v20260520.models.AgentPluginCredentialConfig`
        # @param KnowledgeScope: <p>连接器知识范围，目前仅支持腾讯乐享配置</p>
        # @type KnowledgeScope: :class:`Tencentcloud::Adp.v20260520.models.ConnectorKnowledgeScope`

        attr_accessor :PluginId, :HeaderParameterList, :QueryParameterList, :EnableCamRoleAuth, :AuthType, :OAuthConsent, :CredentialConfig, :KnowledgeScope

        def initialize(pluginid=nil, headerparameterlist=nil, queryparameterlist=nil, enablecamroleauth=nil, authtype=nil, oauthconsent=nil, credentialconfig=nil, knowledgescope=nil)
          @PluginId = pluginid
          @HeaderParameterList = headerparameterlist
          @QueryParameterList = queryparameterlist
          @EnableCamRoleAuth = enablecamroleauth
          @AuthType = authtype
          @OAuthConsent = oauthconsent
          @CredentialConfig = credentialconfig
          @KnowledgeScope = knowledgescope
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          unless params['HeaderParameterList'].nil?
            @HeaderParameterList = []
            params['HeaderParameterList'].each do |i|
              agentpluginparameter_tmp = AgentPluginParameter.new
              agentpluginparameter_tmp.deserialize(i)
              @HeaderParameterList << agentpluginparameter_tmp
            end
          end
          unless params['QueryParameterList'].nil?
            @QueryParameterList = []
            params['QueryParameterList'].each do |i|
              agentpluginparameter_tmp = AgentPluginParameter.new
              agentpluginparameter_tmp.deserialize(i)
              @QueryParameterList << agentpluginparameter_tmp
            end
          end
          @EnableCamRoleAuth = params['EnableCamRoleAuth']
          @AuthType = params['AuthType']
          @OAuthConsent = params['OAuthConsent']
          unless params['CredentialConfig'].nil?
            @CredentialConfig = AgentPluginCredentialConfig.new
            @CredentialConfig.deserialize(params['CredentialConfig'])
          end
          unless params['KnowledgeScope'].nil?
            @KnowledgeScope = ConnectorKnowledgeScope.new
            @KnowledgeScope.deserialize(params['KnowledgeScope'])
          end
        end
      end

      # Agent 插件凭据配置
      class AgentPluginCredentialConfig < TencentCloud::Common::AbstractModel
        # @param AuthValueSource: <p>插件鉴权值来源</p><p>枚举值：</p><ul><li>0： 未指定</li><li>1： 使用插件默认鉴权值，仅 APIKey/AccessKey 支持</li><li>2： 引用凭证</li><li>3： 引用变量</li></ul>
        # @type AuthValueSource: Integer
        # @param CredentialId: <p>凭证ID</p><p>入参限制：AuthValueSource=2时必填</p>
        # @type CredentialId: String
        # @param ParamList: <p>参数配置</p>
        # @type ParamList: Array

        attr_accessor :AuthValueSource, :CredentialId, :ParamList

        def initialize(authvaluesource=nil, credentialid=nil, paramlist=nil)
          @AuthValueSource = authvaluesource
          @CredentialId = credentialid
          @ParamList = paramlist
        end

        def deserialize(params)
          @AuthValueSource = params['AuthValueSource']
          @CredentialId = params['CredentialId']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              agentplugincredentialparam_tmp = AgentPluginCredentialParam.new
              agentplugincredentialparam_tmp.deserialize(i)
              @ParamList << agentplugincredentialparam_tmp
            end
          end
        end
      end

      # Agent 插件凭据参数配置（变量模式）
      class AgentPluginCredentialParam < TencentCloud::Common::AbstractModel
        # @param KeyLocation: <p>参数位置</p><p>枚举值：</p><ul><li>0： Header 鉴权</li><li>1： Query 鉴权</li></ul>
        # @type KeyLocation: Integer
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param Input: <p>参数取值来源</p>
        # @type Input: :class:`Tencentcloud::Adp.v20260520.models.AgentInput`

        attr_accessor :KeyLocation, :Name, :Input

        def initialize(keylocation=nil, name=nil, input=nil)
          @KeyLocation = keylocation
          @Name = name
          @Input = input
        end

        def deserialize(params)
          @KeyLocation = params['KeyLocation']
          @Name = params['Name']
          unless params['Input'].nil?
            @Input = AgentInput.new
            @Input.deserialize(params['Input'])
          end
        end
      end

      # Agent 插件参数配置
      class AgentPluginParameter < TencentCloud::Common::AbstractModel
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param IsRequired: <p>是否必填</p>
        # @type IsRequired: Boolean
        # @param Input: <p>输入的值</p>
        # @type Input: :class:`Tencentcloud::Adp.v20260520.models.AgentInput`

        attr_accessor :Name, :IsRequired, :Input

        def initialize(name=nil, isrequired=nil, input=nil)
          @Name = name
          @IsRequired = isrequired
          @Input = input
        end

        def deserialize(params)
          @Name = params['Name']
          @IsRequired = params['IsRequired']
          unless params['Input'].nil?
            @Input = AgentInput.new
            @Input.deserialize(params['Input'])
          end
        end
      end

      # Agent 基本配置
      class AgentProfile < TencentCloud::Common::AbstractModel
        # @param Name: <p>Agent名称</p>
        # @type Name: String
        # @param IconUrl: <p>图标URL</p>
        # @type IconUrl: String
        # @param Role: <p>Agent 角色：0=主 / 1=子</p>
        # @type Role: Integer
        # @param Description: <p>Agent 描述</p>
        # @type Description: String
        # @param AppName: <p>应用名称</p>
        # @type AppName: String
        # @param Developer: <p>开发者</p>
        # @type Developer: String
        # @param ParentAgentId: <p>主AgentId，只读，不可通过修改接口进行变更</p>
        # @type ParentAgentId: String

        attr_accessor :Name, :IconUrl, :Role, :Description, :AppName, :Developer, :ParentAgentId

        def initialize(name=nil, iconurl=nil, role=nil, description=nil, appname=nil, developer=nil, parentagentid=nil)
          @Name = name
          @IconUrl = iconurl
          @Role = role
          @Description = description
          @AppName = appname
          @Developer = developer
          @ParentAgentId = parentagentid
        end

        def deserialize(params)
          @Name = params['Name']
          @IconUrl = params['IconUrl']
          @Role = params['Role']
          @Description = params['Description']
          @AppName = params['AppName']
          @Developer = params['Developer']
          @ParentAgentId = params['ParentAgentId']
        end
      end

      # Agent发布项目详情
      class AgentRelease < TencentCloud::Common::AbstractModel
        # @param ItemName: <p>名称</p>
        # @type ItemName: String
        # @param UpdateTime: <p>更新时间, unix 秒时间戳 (s)</p>
        # @type UpdateTime: String
        # @param ActionDescription: <p>动作描述</p>
        # @type ActionDescription: String
        # @param ReleaseMessage: <p>变更为 测试</p>
        # @type ReleaseMessage: String

        attr_accessor :ItemName, :UpdateTime, :ActionDescription, :ReleaseMessage

        def initialize(itemname=nil, updatetime=nil, actiondescription=nil, releasemessage=nil)
          @ItemName = itemname
          @UpdateTime = updatetime
          @ActionDescription = actiondescription
          @ReleaseMessage = releasemessage
        end

        def deserialize(params)
          @ItemName = params['ItemName']
          @UpdateTime = params['UpdateTime']
          @ActionDescription = params['ActionDescription']
          @ReleaseMessage = params['ReleaseMessage']
        end
      end

      # Agent 发布预览信息
      class AgentReleasePreview < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>AgentID</p>
        # @type AgentId: String
        # @param Name: <p>Agent名称</p>
        # @type Name: String
        # @param UpdateTime: <p>更新时间, unix 秒时间戳 (s)</p>
        # @type UpdateTime: String
        # @param Action: <p>状态, 状态值：1:新增, 2:修改, 3:删除</p>
        # @type Action: Integer
        # @param ActionDescription: <p>动作描述</p>
        # @type ActionDescription: String
        # @param Message: <p>发布消息</p>
        # @type Message: String
        # @param ReleaseList: <p>发布详情</p>
        # @type ReleaseList: Array

        attr_accessor :AgentId, :Name, :UpdateTime, :Action, :ActionDescription, :Message, :ReleaseList

        def initialize(agentid=nil, name=nil, updatetime=nil, action=nil, actiondescription=nil, message=nil, releaselist=nil)
          @AgentId = agentid
          @Name = name
          @UpdateTime = updatetime
          @Action = action
          @ActionDescription = actiondescription
          @Message = message
          @ReleaseList = releaselist
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @Name = params['Name']
          @UpdateTime = params['UpdateTime']
          @Action = params['Action']
          @ActionDescription = params['ActionDescription']
          @Message = params['Message']
          unless params['ReleaseList'].nil?
            @ReleaseList = []
            params['ReleaseList'].each do |i|
              agentrelease_tmp = AgentRelease.new
              agentrelease_tmp.deserialize(i)
              @ReleaseList << agentrelease_tmp
            end
          end
        end
      end

      # Agent 技能详情
      class AgentSkill < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>skillId</p>
        # @type SkillId: String
        # @param Name: <p>skill名称</p>
        # @type Name: String
        # @param Description: <p>技能描述</p>
        # @type Description: String
        # @param DisplayName: <p>skill展示名称</p>
        # @type DisplayName: String
        # @param DisplayDescription: <p>技能展示描述</p>
        # @type DisplayDescription: String
        # @param IconUrl: <p>skill图标url</p>
        # @type IconUrl: String
        # @param SourceType: <p>Skill来源</p>
        # @type SourceType: Integer
        # @param CurrentVersion: <p>Skill版本</p>
        # @type CurrentVersion: String

        attr_accessor :SkillId, :Name, :Description, :DisplayName, :DisplayDescription, :IconUrl, :SourceType, :CurrentVersion

        def initialize(skillid=nil, name=nil, description=nil, displayname=nil, displaydescription=nil, iconurl=nil, sourcetype=nil, currentversion=nil)
          @SkillId = skillid
          @Name = name
          @Description = description
          @DisplayName = displayname
          @DisplayDescription = displaydescription
          @IconUrl = iconurl
          @SourceType = sourcetype
          @CurrentVersion = currentversion
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @Name = params['Name']
          @Description = params['Description']
          @DisplayName = params['DisplayName']
          @DisplayDescription = params['DisplayDescription']
          @IconUrl = params['IconUrl']
          @SourceType = params['SourceType']
          @CurrentVersion = params['CurrentVersion']
        end
      end

      # Agent 技能入参
      class AgentSkillConfig < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>技能ID</p>
        # @type SkillId: String

        attr_accessor :SkillId

        def initialize(skillid=nil)
          @SkillId = skillid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
        end
      end

      # Agent 可编辑配置
      class AgentSpec < TencentCloud::Common::AbstractModel
        # @param Profile: <p>Agent基本配置</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.AgentProfile`
        # @param Instructions: <p>系统提示词</p>
        # @type Instructions: String
        # @param Model: <p>主模型配置</p>
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.AgentModelConfig`
        # @param ToolList: <p>工具信息</p>
        # @type ToolList: Array
        # @param PluginList: <p>插件信息</p>
        # @type PluginList: Array
        # @param SkillList: <p>技能信息</p>
        # @type SkillList: Array
        # @param AdvancedConfig: <p>高级设置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Adp.v20260520.models.AgentAdvancedConfig`
        # @param ExternalToolList: <p>调用方执行的 Function Tool 列表</p><p>入参限制：仅在 C 端用户态 Agent 场景可用，B 端配置态 Agent  忽略该字段与</p>
        # @type ExternalToolList: Array
        # @param ProviderType: <p>子 Agent执行来源</p><p>枚举值：</p><ul><li>0： 应用内子 Agent</li><li>1： 引用已发布的应用</li></ul>
        # @type ProviderType: Integer
        # @param ReferenceAppId: <p>引用应用的Id</p>
        # @type ReferenceAppId: String
        # @param BuiltinToolList: <p>内置工具信息</p>
        # @type BuiltinToolList: Array

        attr_accessor :Profile, :Instructions, :Model, :ToolList, :PluginList, :SkillList, :AdvancedConfig, :ExternalToolList, :ProviderType, :ReferenceAppId, :BuiltinToolList

        def initialize(profile=nil, instructions=nil, model=nil, toollist=nil, pluginlist=nil, skilllist=nil, advancedconfig=nil, externaltoollist=nil, providertype=nil, referenceappid=nil, builtintoollist=nil)
          @Profile = profile
          @Instructions = instructions
          @Model = model
          @ToolList = toollist
          @PluginList = pluginlist
          @SkillList = skilllist
          @AdvancedConfig = advancedconfig
          @ExternalToolList = externaltoollist
          @ProviderType = providertype
          @ReferenceAppId = referenceappid
          @BuiltinToolList = builtintoollist
        end

        def deserialize(params)
          unless params['Profile'].nil?
            @Profile = AgentProfile.new
            @Profile.deserialize(params['Profile'])
          end
          @Instructions = params['Instructions']
          unless params['Model'].nil?
            @Model = AgentModelConfig.new
            @Model.deserialize(params['Model'])
          end
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              agenttoolconfig_tmp = AgentToolConfig.new
              agenttoolconfig_tmp.deserialize(i)
              @ToolList << agenttoolconfig_tmp
            end
          end
          unless params['PluginList'].nil?
            @PluginList = []
            params['PluginList'].each do |i|
              agentpluginconfig_tmp = AgentPluginConfig.new
              agentpluginconfig_tmp.deserialize(i)
              @PluginList << agentpluginconfig_tmp
            end
          end
          unless params['SkillList'].nil?
            @SkillList = []
            params['SkillList'].each do |i|
              agentskillconfig_tmp = AgentSkillConfig.new
              agentskillconfig_tmp.deserialize(i)
              @SkillList << agentskillconfig_tmp
            end
          end
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AgentAdvancedConfig.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          unless params['ExternalToolList'].nil?
            @ExternalToolList = []
            params['ExternalToolList'].each do |i|
              agentexternaltoolconfig_tmp = AgentExternalToolConfig.new
              agentexternaltoolconfig_tmp.deserialize(i)
              @ExternalToolList << agentexternaltoolconfig_tmp
            end
          end
          @ProviderType = params['ProviderType']
          @ReferenceAppId = params['ReferenceAppId']
          unless params['BuiltinToolList'].nil?
            @BuiltinToolList = []
            params['BuiltinToolList'].each do |i|
              agentbuiltintoolconfig_tmp = AgentBuiltinToolConfig.new
              agentbuiltintoolconfig_tmp.deserialize(i)
              @BuiltinToolList << agentbuiltintoolconfig_tmp
            end
          end
        end
      end

      # Agent摘要信息
      class AgentSummary < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>AgentId</p>
        # @type AgentId: String
        # @param Profile: <p>Agent 身份画像</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.AgentProfile`
        # @param AdvancedConfig: <p>高级设置;scope=0 时返回</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Adp.v20260520.models.AgentAdvancedConfig`
        # @param ProviderType: <p>子 Agent 执行来源</p><p>枚举值：</p><ul><li>0： 应用内子 Agent</li><li>1： 引用已发布的应用</li></ul>
        # @type ProviderType: Integer
        # @param ReferenceAppStatus: <p>引用应用状态，ProviderType=1 时有效</p><p>枚举值：</p><ul><li>0： 来源应用可用</li><li>1： 来源应用不可用</li><li>2： 无权限</li><li>3： 嵌套引用: 来源应用线上生效配置中已含应用类子 Agent</li></ul>
        # @type ReferenceAppStatus: Integer

        attr_accessor :AgentId, :Profile, :AdvancedConfig, :ProviderType, :ReferenceAppStatus

        def initialize(agentid=nil, profile=nil, advancedconfig=nil, providertype=nil, referenceappstatus=nil)
          @AgentId = agentid
          @Profile = profile
          @AdvancedConfig = advancedconfig
          @ProviderType = providertype
          @ReferenceAppStatus = referenceappstatus
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          unless params['Profile'].nil?
            @Profile = AgentProfile.new
            @Profile.deserialize(params['Profile'])
          end
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AgentAdvancedConfig.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          @ProviderType = params['ProviderType']
          @ReferenceAppStatus = params['ReferenceAppStatus']
        end
      end

      # 系统参数
      class AgentSystemVariable < TencentCloud::Common::AbstractModel
        # @param Name: <p>系统参数名</p>
        # @type Name: String
        # @param DialogHistoryLimit: <p>对话历史轮数的配置；如果Input是系统变量中的“对话历史”时才使用；</p>
        # @type DialogHistoryLimit: Integer

        attr_accessor :Name, :DialogHistoryLimit

        def initialize(name=nil, dialoghistorylimit=nil)
          @Name = name
          @DialogHistoryLimit = dialoghistorylimit
        end

        def deserialize(params)
          @Name = params['Name']
          @DialogHistoryLimit = params['DialogHistoryLimit']
        end
      end

      # Agent 工具详情
      class AgentTool < TencentCloud::Common::AbstractModel
        # @param Config: <p>工具配置字段</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AgentToolBasicConfig`
        # @param Name: <p>工具名称</p>
        # @type Name: String
        # @param Status: <p>工具状态</p><p>枚举值：</p><ul><li>1： 可用</li><li>2： 不可用</li><li>3： 已失效</li></ul>
        # @type Status: Integer
        # @param StreamMode: <p>调用方式</p><p>枚举值：</p><ul><li>0： 非流式</li><li>1： 流式</li></ul>
        # @type StreamMode: Integer
        # @param ToolAccessMode: <p>工具访问模式</p><p>枚举值：</p><ul><li>0： 未指定</li><li>1： 只读</li><li>2： 写/删除</li></ul>
        # @type ToolAccessMode: Integer

        attr_accessor :Config, :Name, :Status, :StreamMode, :ToolAccessMode

        def initialize(config=nil, name=nil, status=nil, streammode=nil, toolaccessmode=nil)
          @Config = config
          @Name = name
          @Status = status
          @StreamMode = streammode
          @ToolAccessMode = toolaccessmode
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = AgentToolBasicConfig.new
            @Config.deserialize(params['Config'])
          end
          @Name = params['Name']
          @Status = params['Status']
          @StreamMode = params['StreamMode']
          @ToolAccessMode = params['ToolAccessMode']
        end
      end

      # Agent的工具基础配置
      class AgentToolBasicConfig < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param ToolId: <p>工具id</p>
        # @type ToolId: String
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param InputList: <p>工具输入参数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputList: Array
        # @param OutputList: <p>工具输出参数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputList: Array
        # @param HeaderParameterList: <p>工具Header参数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeaderParameterList: Array
        # @param QueryParameterList: <p>工具Query参数列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryParameterList: Array
        # @param ToolSource: <p>工具来源: 0-来自插件，1-来自工作流</p>
        # @type ToolSource: Integer
        # @param IsDisabled: <p>是否禁用</p>
        # @type IsDisabled: Boolean

        attr_accessor :PluginId, :ToolId, :Description, :InputList, :OutputList, :HeaderParameterList, :QueryParameterList, :ToolSource, :IsDisabled

        def initialize(pluginid=nil, toolid=nil, description=nil, inputlist=nil, outputlist=nil, headerparameterlist=nil, queryparameterlist=nil, toolsource=nil, isdisabled=nil)
          @PluginId = pluginid
          @ToolId = toolid
          @Description = description
          @InputList = inputlist
          @OutputList = outputlist
          @HeaderParameterList = headerparameterlist
          @QueryParameterList = queryparameterlist
          @ToolSource = toolsource
          @IsDisabled = isdisabled
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @ToolId = params['ToolId']
          @Description = params['Description']
          unless params['InputList'].nil?
            @InputList = []
            params['InputList'].each do |i|
              agenttoolinputparameter_tmp = AgentToolInputParameter.new
              agenttoolinputparameter_tmp.deserialize(i)
              @InputList << agenttoolinputparameter_tmp
            end
          end
          unless params['OutputList'].nil?
            @OutputList = []
            params['OutputList'].each do |i|
              agenttooloutputparameter_tmp = AgentToolOutputParameter.new
              agenttooloutputparameter_tmp.deserialize(i)
              @OutputList << agenttooloutputparameter_tmp
            end
          end
          unless params['HeaderParameterList'].nil?
            @HeaderParameterList = []
            params['HeaderParameterList'].each do |i|
              agentpluginparameter_tmp = AgentPluginParameter.new
              agentpluginparameter_tmp.deserialize(i)
              @HeaderParameterList << agentpluginparameter_tmp
            end
          end
          unless params['QueryParameterList'].nil?
            @QueryParameterList = []
            params['QueryParameterList'].each do |i|
              agentpluginparameter_tmp = AgentPluginParameter.new
              agentpluginparameter_tmp.deserialize(i)
              @QueryParameterList << agentpluginparameter_tmp
            end
          end
          @ToolSource = params['ToolSource']
          @IsDisabled = params['IsDisabled']
        end
      end

      # Agent 工具入参
      class AgentToolConfig < TencentCloud::Common::AbstractModel
        # @param Config: <p>工具配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AgentToolBasicConfig`

        attr_accessor :Config

        def initialize(config=nil)
          @Config = config
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = AgentToolBasicConfig.new
            @Config.deserialize(params['Config'])
          end
        end
      end

      # Agent 工具输入参数定义
      class AgentToolInputParameter < TencentCloud::Common::AbstractModel
        # @param Name: <p>工具名称</p>
        # @type Name: String
        # @param Description: <p>工具描述</p>
        # @type Description: String
        # @param Type: <p>工具参数类型</p><p>枚举值：</p><ul><li>0： STRING</li><li>1： INT</li><li>2： FLOAT</li><li>3： BOOL</li><li>4： OBJECT</li><li>5： ARRAY_STRING</li><li>6： ARRAY_INT</li><li>7： ARRAY_FLOAT</li><li>8： ARRAY_BOOL</li><li>9： ARRAY_OBJECT</li><li>20： ARRAY_ARRAY</li><li>99： NULL</li></ul>
        # @type Type: Integer
        # @param IsRequired: <p>是否必填</p>
        # @type IsRequired: Boolean
        # @param SubParameterList: <p>子参数，仅 OBJECT 或 ARRAY&lt;&gt; 类型时使用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubParameterList: Array
        # @param IsHidden: <p>模式下是否对模型隐藏</p>
        # @type IsHidden: Boolean
        # @param OneOfList: <p>OneOf类型的参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OneOfList: Array
        # @param AnyOfList: <p>AnyOf类型的参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnyOfList: Array
        # @param Input: <p>参数取值来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Input: :class:`Tencentcloud::Adp.v20260520.models.AgentInput`

        attr_accessor :Name, :Description, :Type, :IsRequired, :SubParameterList, :IsHidden, :OneOfList, :AnyOfList, :Input

        def initialize(name=nil, description=nil, type=nil, isrequired=nil, subparameterlist=nil, ishidden=nil, oneoflist=nil, anyoflist=nil, input=nil)
          @Name = name
          @Description = description
          @Type = type
          @IsRequired = isrequired
          @SubParameterList = subparameterlist
          @IsHidden = ishidden
          @OneOfList = oneoflist
          @AnyOfList = anyoflist
          @Input = input
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Type = params['Type']
          @IsRequired = params['IsRequired']
          unless params['SubParameterList'].nil?
            @SubParameterList = []
            params['SubParameterList'].each do |i|
              agenttoolinputparameter_tmp = AgentToolInputParameter.new
              agenttoolinputparameter_tmp.deserialize(i)
              @SubParameterList << agenttoolinputparameter_tmp
            end
          end
          @IsHidden = params['IsHidden']
          unless params['OneOfList'].nil?
            @OneOfList = []
            params['OneOfList'].each do |i|
              agenttoolinputparameter_tmp = AgentToolInputParameter.new
              agenttoolinputparameter_tmp.deserialize(i)
              @OneOfList << agenttoolinputparameter_tmp
            end
          end
          unless params['AnyOfList'].nil?
            @AnyOfList = []
            params['AnyOfList'].each do |i|
              agenttoolinputparameter_tmp = AgentToolInputParameter.new
              agenttoolinputparameter_tmp.deserialize(i)
              @AnyOfList << agenttoolinputparameter_tmp
            end
          end
          unless params['Input'].nil?
            @Input = AgentInput.new
            @Input.deserialize(params['Input'])
          end
        end
      end

      # Agent 工具输出参数
      class AgentToolOutputParameter < TencentCloud::Common::AbstractModel
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param Description: <p>变量描述</p>
        # @type Description: String
        # @param Type: <p>参数类型</p><p>枚举值：</p><ul><li>0： STRING</li><li>1： INT</li><li>2： FLOAT</li><li>3： BOOL</li><li>4： OBJECT</li><li>5： ARRAY_STRING</li><li>6： ARRAY_INT</li><li>7： ARRAY_FLOAT</li><li>8： ARRAY_BOOL</li><li>9： ARRAY_OBJECT</li><li>20： ARRAY_ARRAY</li><li>99： NULL</li></ul>
        # @type Type: Integer
        # @param SubParameterList: <p>子参数，仅 OBJECT 或 ARRAY_OBJECT 类型时使用</p>
        # @type SubParameterList: Array
        # @param RenderMode: <p>解析方式</p>
        # @type RenderMode: Integer

        attr_accessor :Name, :Description, :Type, :SubParameterList, :RenderMode

        def initialize(name=nil, description=nil, type=nil, subparameterlist=nil, rendermode=nil)
          @Name = name
          @Description = description
          @Type = type
          @SubParameterList = subparameterlist
          @RenderMode = rendermode
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Type = params['Type']
          unless params['SubParameterList'].nil?
            @SubParameterList = []
            params['SubParameterList'].each do |i|
              agenttooloutputparameter_tmp = AgentToolOutputParameter.new
              agenttooloutputparameter_tmp.deserialize(i)
              @SubParameterList << agenttooloutputparameter_tmp
            end
          end
          @RenderMode = params['RenderMode']
        end
      end

      # 用户输入值
      class AgentUserInputValue < TencentCloud::Common::AbstractModel
        # @param ValueList: <p>用户输入参数值</p>
        # @type ValueList: Array

        attr_accessor :ValueList

        def initialize(valuelist=nil)
          @ValueList = valuelist
        end

        def deserialize(params)
          @ValueList = params['ValueList']
        end
      end

      # ApiKey鉴权配置
      class ApiKeyAuthConfig < TencentCloud::Common::AbstractModel
        # @param KeyLocation: <p>密钥位置 HEADER/QUERY</p><p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 | Header鉴权 |<br>| 1 | Query鉴权 |</p>
        # @type KeyLocation: Integer
        # @param KeyParamName: <p>密钥参数名</p>
        # @type KeyParamName: String
        # @param KeyParamValue: <p>密钥参数值</p>
        # @type KeyParamValue: String
        # @param KeyValueUsage: <p>密钥值用途，未指定按允许工具调用处理</p><p>枚举值：</p><ul><li>1： 允许用于工具调用</li><li>2： 仅用于连接测试和获取工具列表</li></ul>
        # @type KeyValueUsage: Integer

        attr_accessor :KeyLocation, :KeyParamName, :KeyParamValue, :KeyValueUsage

        def initialize(keylocation=nil, keyparamname=nil, keyparamvalue=nil, keyvalueusage=nil)
          @KeyLocation = keylocation
          @KeyParamName = keyparamname
          @KeyParamValue = keyparamvalue
          @KeyValueUsage = keyvalueusage
        end

        def deserialize(params)
          @KeyLocation = params['KeyLocation']
          @KeyParamName = params['KeyParamName']
          @KeyParamValue = params['KeyParamValue']
          @KeyValueUsage = params['KeyValueUsage']
        end
      end

      # API插件配置
      class ApiPluginConfig < TencentCloud::Common::AbstractModel
        # @param AuthConfig: 授权配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthConfig: :class:`Tencentcloud::Adp.v20260520.models.AuthConfig`

        attr_accessor :AuthConfig

        def initialize(authconfig=nil)
          @AuthConfig = authconfig
        end

        def deserialize(params)
          unless params['AuthConfig'].nil?
            @AuthConfig = AuthConfig.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
        end
      end

      # ApiToolConfig
      class ApiToolConfig < TencentCloud::Common::AbstractModel
        # @param Body: <p>请求体参数</p>
        # @type Body: Array
        # @param Example: <p>示例</p>
        # @type Example: :class:`Tencentcloud::Adp.v20260520.models.ToolExample`
        # @param ExternalApiUrl: <p>API插件外部调用地址</p>
        # @type ExternalApiUrl: String
        # @param Header: <p>Header</p>
        # @type Header: Array
        # @param Method: <p>请求方式</p>
        # @type Method: String
        # @param Outputs: <p>输出</p>
        # @type Outputs: Array
        # @param Query: <p>查询参数</p>
        # @type Query: Array
        # @param StreamMode: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>STREAM_MODE_UNARY</td><td>0</td><td>非流式</td></tr><tr><td>STREAM_MODE_STREAMING</td><td>1</td><td>流式</td></tr></tbody></table>
        # @type StreamMode: Integer
        # @param Url: <p>地址</p>
        # @type Url: String

        attr_accessor :Body, :Example, :ExternalApiUrl, :Header, :Method, :Outputs, :Query, :StreamMode, :Url

        def initialize(body=nil, example=nil, externalapiurl=nil, header=nil, method=nil, outputs=nil, query=nil, streammode=nil, url=nil)
          @Body = body
          @Example = example
          @ExternalApiUrl = externalapiurl
          @Header = header
          @Method = method
          @Outputs = outputs
          @Query = query
          @StreamMode = streammode
          @Url = url
        end

        def deserialize(params)
          unless params['Body'].nil?
            @Body = []
            params['Body'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Body << requestparam_tmp
            end
          end
          unless params['Example'].nil?
            @Example = ToolExample.new
            @Example.deserialize(params['Example'])
          end
          @ExternalApiUrl = params['ExternalApiUrl']
          unless params['Header'].nil?
            @Header = []
            params['Header'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Header << requestparam_tmp
            end
          end
          @Method = params['Method']
          unless params['Outputs'].nil?
            @Outputs = []
            params['Outputs'].each do |i|
              responseparam_tmp = ResponseParam.new
              responseparam_tmp.deserialize(i)
              @Outputs << responseparam_tmp
            end
          end
          unless params['Query'].nil?
            @Query = []
            params['Query'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Query << requestparam_tmp
            end
          end
          @StreamMode = params['StreamMode']
          @Url = params['Url']
        end
      end

      # App 应用完整信息
      class App < TencentCloud::Common::AbstractModel
        # @param AuxiliaryInfo: <p>辅助信息(子状态/审批/申诉/搜索资源/特殊状态等)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuxiliaryInfo: :class:`Tencentcloud::Adp.v20260520.models.AppAuxiliaryInfo`
        # @param Config: <p>配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AppConfig`
        # @param Metadata: <p>元数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metadata: :class:`Tencentcloud::Adp.v20260520.models.AppMetadata`
        # @param SecretInfo: <p>应用密钥信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretInfo: :class:`Tencentcloud::Adp.v20260520.models.AppSecretInfo`
        # @param ShareUrlInfo: <p>分享链接信息(含访问控制)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShareUrlInfo: :class:`Tencentcloud::Adp.v20260520.models.AppShareURLInfo`
        # @param Status: <p>状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: :class:`Tencentcloud::Adp.v20260520.models.AppStatusInfo`
        # @param CorpShareConfig: <p>企业共享配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CorpShareConfig: :class:`Tencentcloud::Adp.v20260520.models.CorpShareConfig`
        # @param SharedKbList: <p>应用引用的共享知识库列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SharedKbList: Array
        # @param PortalShareConfig: <p>portal共享配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PortalShareConfig: :class:`Tencentcloud::Adp.v20260520.models.PortalShareConfig`
        # @param FileVolumeMountList: <p>应用挂载云盘</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileVolumeMountList: Array
        # @param A2AConfig: <p>A2A配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AConfig: :class:`Tencentcloud::Adp.v20260520.models.A2AConfig`

        attr_accessor :AuxiliaryInfo, :Config, :Metadata, :SecretInfo, :ShareUrlInfo, :Status, :CorpShareConfig, :SharedKbList, :PortalShareConfig, :FileVolumeMountList, :A2AConfig

        def initialize(auxiliaryinfo=nil, config=nil, metadata=nil, secretinfo=nil, shareurlinfo=nil, status=nil, corpshareconfig=nil, sharedkblist=nil, portalshareconfig=nil, filevolumemountlist=nil, a2aconfig=nil)
          @AuxiliaryInfo = auxiliaryinfo
          @Config = config
          @Metadata = metadata
          @SecretInfo = secretinfo
          @ShareUrlInfo = shareurlinfo
          @Status = status
          @CorpShareConfig = corpshareconfig
          @SharedKbList = sharedkblist
          @PortalShareConfig = portalshareconfig
          @FileVolumeMountList = filevolumemountlist
          @A2AConfig = a2aconfig
        end

        def deserialize(params)
          unless params['AuxiliaryInfo'].nil?
            @AuxiliaryInfo = AppAuxiliaryInfo.new
            @AuxiliaryInfo.deserialize(params['AuxiliaryInfo'])
          end
          unless params['Config'].nil?
            @Config = AppConfig.new
            @Config.deserialize(params['Config'])
          end
          unless params['Metadata'].nil?
            @Metadata = AppMetadata.new
            @Metadata.deserialize(params['Metadata'])
          end
          unless params['SecretInfo'].nil?
            @SecretInfo = AppSecretInfo.new
            @SecretInfo.deserialize(params['SecretInfo'])
          end
          unless params['ShareUrlInfo'].nil?
            @ShareUrlInfo = AppShareURLInfo.new
            @ShareUrlInfo.deserialize(params['ShareUrlInfo'])
          end
          unless params['Status'].nil?
            @Status = AppStatusInfo.new
            @Status.deserialize(params['Status'])
          end
          unless params['CorpShareConfig'].nil?
            @CorpShareConfig = CorpShareConfig.new
            @CorpShareConfig.deserialize(params['CorpShareConfig'])
          end
          unless params['SharedKbList'].nil?
            @SharedKbList = []
            params['SharedKbList'].each do |i|
              appsharedkbinfo_tmp = AppSharedKbInfo.new
              appsharedkbinfo_tmp.deserialize(i)
              @SharedKbList << appsharedkbinfo_tmp
            end
          end
          unless params['PortalShareConfig'].nil?
            @PortalShareConfig = PortalShareConfig.new
            @PortalShareConfig.deserialize(params['PortalShareConfig'])
          end
          unless params['FileVolumeMountList'].nil?
            @FileVolumeMountList = []
            params['FileVolumeMountList'].each do |i|
              filevolumemount_tmp = FileVolumeMount.new
              filevolumemount_tmp.deserialize(i)
              @FileVolumeMountList << filevolumemount_tmp
            end
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
        end
      end

      # 应用高级配置
      class AppAdvancedConf < TencentCloud::Common::AbstractModel
        # @param EnableContextRewrite: <p>是否开启上下文改写</p>
        # @type EnableContextRewrite: Boolean
        # @param EnableImageTextRetrieval: <p>是否开启图文检索</p>
        # @type EnableImageTextRetrieval: Boolean
        # @param ReplyFlexibility: <p>回复灵活度</p>
        # @type ReplyFlexibility: Integer
        # @param DialogCustomConfig: <p>对话端自定义配置(所有模式共用,允许对话中动态修改配置)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DialogCustomConfig: :class:`Tencentcloud::Adp.v20260520.models.DialogCustomConfig`
        # @param IntentAchievement: <p>意图达成优先级</p>
        # @type IntentAchievement: Array

        attr_accessor :EnableContextRewrite, :EnableImageTextRetrieval, :ReplyFlexibility, :DialogCustomConfig, :IntentAchievement

        def initialize(enablecontextrewrite=nil, enableimagetextretrieval=nil, replyflexibility=nil, dialogcustomconfig=nil, intentachievement=nil)
          @EnableContextRewrite = enablecontextrewrite
          @EnableImageTextRetrieval = enableimagetextretrieval
          @ReplyFlexibility = replyflexibility
          @DialogCustomConfig = dialogcustomconfig
          @IntentAchievement = intentachievement
        end

        def deserialize(params)
          @EnableContextRewrite = params['EnableContextRewrite']
          @EnableImageTextRetrieval = params['EnableImageTextRetrieval']
          @ReplyFlexibility = params['ReplyFlexibility']
          unless params['DialogCustomConfig'].nil?
            @DialogCustomConfig = DialogCustomConfig.new
            @DialogCustomConfig.deserialize(params['DialogCustomConfig'])
          end
          unless params['IntentAchievement'].nil?
            @IntentAchievement = []
            params['IntentAchievement'].each do |i|
              intentachievementinfo_tmp = IntentAchievementInfo.new
              intentachievementinfo_tmp.deserialize(i)
              @IntentAchievement << intentachievementinfo_tmp
            end
          end
        end
      end

      # 应用申诉信息(用户不可修改)
      class AppAppeal < TencentCloud::Common::AbstractModel
        # @param AppealingStatus: 申诉中的配置项
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppealingStatus: :class:`Tencentcloud::Adp.v20260520.models.AppealingStatus`

        attr_accessor :AppealingStatus

        def initialize(appealingstatus=nil)
          @AppealingStatus = appealingstatus
        end

        def deserialize(params)
          unless params['AppealingStatus'].nil?
            @AppealingStatus = AppealingStatus.new
            @AppealingStatus.deserialize(params['AppealingStatus'])
          end
        end
      end

      # 应用辅助信息 - 包含各类辅助状态和扩展信息(用户不可修改)
      class AppAuxiliaryInfo < TencentCloud::Common::AbstractModel
        # @param Appeal: 申诉信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Appeal: :class:`Tencentcloud::Adp.v20260520.models.AppAppeal`
        # @param SearchResourceStatus: 搜索资源状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SearchResourceStatus: :class:`Tencentcloud::Adp.v20260520.models.SearchResourceStatusInfo`
        # @param SpecialStatusInfo: 特殊状态信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecialStatusInfo: :class:`Tencentcloud::Adp.v20260520.models.SpecialStatusInfo`
        # @param SubStatus: 子状态信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubStatus: :class:`Tencentcloud::Adp.v20260520.models.AppSubStatusInfo`

        attr_accessor :Appeal, :SearchResourceStatus, :SpecialStatusInfo, :SubStatus

        def initialize(appeal=nil, searchresourcestatus=nil, specialstatusinfo=nil, substatus=nil)
          @Appeal = appeal
          @SearchResourceStatus = searchresourcestatus
          @SpecialStatusInfo = specialstatusinfo
          @SubStatus = substatus
        end

        def deserialize(params)
          unless params['Appeal'].nil?
            @Appeal = AppAppeal.new
            @Appeal.deserialize(params['Appeal'])
          end
          unless params['SearchResourceStatus'].nil?
            @SearchResourceStatus = SearchResourceStatusInfo.new
            @SearchResourceStatus.deserialize(params['SearchResourceStatus'])
          end
          unless params['SpecialStatusInfo'].nil?
            @SpecialStatusInfo = SpecialStatusInfo.new
            @SpecialStatusInfo.deserialize(params['SpecialStatusInfo'])
          end
          unless params['SubStatus'].nil?
            @SubStatus = AppSubStatusInfo.new
            @SubStatus.deserialize(params['SubStatus'])
          end
        end
      end

      # 应用配置 - 用户可修改的所有配置
      class AppConfig < TencentCloud::Common::AbstractModel
        # @param Experience: 体验配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Experience: :class:`Tencentcloud::Adp.v20260520.models.AppExperienceConfig`
        # @param Greeting: 欢迎语配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Greeting: :class:`Tencentcloud::Adp.v20260520.models.AppGreetingConfig`
        # @param Memory: 记忆配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Memory: :class:`Tencentcloud::Adp.v20260520.models.AppMemoryConfig`
        # @param Mode: 模式相关配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Mode: :class:`Tencentcloud::Adp.v20260520.models.AppModeConfig`
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.AppModelConfig`
        # @param WebSearch: 联网搜索配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebSearch: :class:`Tencentcloud::Adp.v20260520.models.AppWebSearchConfig`
        # @param Workflow: 工作流配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Workflow: :class:`Tencentcloud::Adp.v20260520.models.AppWorkflowConfig`

        attr_accessor :Experience, :Greeting, :Memory, :Mode, :Model, :WebSearch, :Workflow

        def initialize(experience=nil, greeting=nil, memory=nil, mode=nil, model=nil, websearch=nil, workflow=nil)
          @Experience = experience
          @Greeting = greeting
          @Memory = memory
          @Mode = mode
          @Model = model
          @WebSearch = websearch
          @Workflow = workflow
        end

        def deserialize(params)
          unless params['Experience'].nil?
            @Experience = AppExperienceConfig.new
            @Experience.deserialize(params['Experience'])
          end
          unless params['Greeting'].nil?
            @Greeting = AppGreetingConfig.new
            @Greeting.deserialize(params['Greeting'])
          end
          unless params['Memory'].nil?
            @Memory = AppMemoryConfig.new
            @Memory.deserialize(params['Memory'])
          end
          unless params['Mode'].nil?
            @Mode = AppModeConfig.new
            @Mode.deserialize(params['Mode'])
          end
          unless params['Model'].nil?
            @Model = AppModelConfig.new
            @Model.deserialize(params['Model'])
          end
          unless params['WebSearch'].nil?
            @WebSearch = AppWebSearchConfig.new
            @WebSearch.deserialize(params['WebSearch'])
          end
          unless params['Workflow'].nil?
            @Workflow = AppWorkflowConfig.new
            @Workflow.deserialize(params['Workflow'])
          end
        end
      end

      # 体验配置
      class AppExperienceConfig < TencentCloud::Common::AbstractModel
        # @param Advanced: 高级配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Advanced: :class:`Tencentcloud::Adp.v20260520.models.AppAdvancedConf`
        # @param Conversation: 对话体验配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Conversation: :class:`Tencentcloud::Adp.v20260520.models.ConversationExperience`
        # @param Role: 角色配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Role: :class:`Tencentcloud::Adp.v20260520.models.RoleConfig`

        attr_accessor :Advanced, :Conversation, :Role

        def initialize(advanced=nil, conversation=nil, role=nil)
          @Advanced = advanced
          @Conversation = conversation
          @Role = role
        end

        def deserialize(params)
          unless params['Advanced'].nil?
            @Advanced = AppAdvancedConf.new
            @Advanced.deserialize(params['Advanced'])
          end
          unless params['Conversation'].nil?
            @Conversation = ConversationExperience.new
            @Conversation.deserialize(params['Conversation'])
          end
          unless params['Role'].nil?
            @Role = RoleConfig.new
            @Role.deserialize(params['Role'])
          end
        end
      end

      # 应用级云盘挂载配置
      class AppFileVolumeMount < TencentCloud::Common::AbstractModel
        # @param FileVolumeMount: <p>应用云盘配置</p>
        # @type FileVolumeMount: :class:`Tencentcloud::Adp.v20260520.models.FileVolumeMount`
        # @param Action: <p>1：新增 2：修改 3：删除</p>
        # @type Action: Integer

        attr_accessor :FileVolumeMount, :Action

        def initialize(filevolumemount=nil, action=nil)
          @FileVolumeMount = filevolumemount
          @Action = action
        end

        def deserialize(params)
          unless params['FileVolumeMount'].nil?
            @FileVolumeMount = FileVolumeMount.new
            @FileVolumeMount.deserialize(params['FileVolumeMount'])
          end
          @Action = params['Action']
        end
      end

      # 欢迎语配置
      class AppGreetingConfig < TencentCloud::Common::AbstractModel
        # @param Greeting: <p>欢迎语内容</p>
        # @type Greeting: String
        # @param OpeningQuestionList: <p>开场问题列表</p>
        # @type OpeningQuestionList: Array

        attr_accessor :Greeting, :OpeningQuestionList

        def initialize(greeting=nil, openingquestionlist=nil)
          @Greeting = greeting
          @OpeningQuestionList = openingquestionlist
        end

        def deserialize(params)
          @Greeting = params['Greeting']
          @OpeningQuestionList = params['OpeningQuestionList']
        end
      end

      # 应用标识
      class AppIdentity < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param AppName: <p>应用名称</p>
        # @type AppName: String
        # @param AppMode: <p>应用模式</p><p>枚举值：</p><ul><li>1： 标准模式</li><li>2： agent模式</li><li>3： 单工作流模式</li><li>4： ClawAgent模式</li></ul>
        # @type AppMode: Integer

        attr_accessor :AppId, :AppName, :AppMode

        def initialize(appid=nil, appname=nil, appmode=nil)
          @AppId = appid
          @AppName = appname
          @AppMode = appmode
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AppName = params['AppName']
          @AppMode = params['AppMode']
        end
      end

      # 记忆配置
      class AppMemoryConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否开启长记忆
        # @type Enabled: Boolean
        # @param LongMemoryDay: 长记忆时长
        # @type LongMemoryDay: Integer
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`
        # @param PromptContent: prompt内容
        # @type PromptContent: String
        # @param PromptMode: 提示词模式。枚举值: 1:自定义
        # @type PromptMode: Integer

        attr_accessor :Enabled, :LongMemoryDay, :Model, :PromptContent, :PromptMode

        def initialize(enabled=nil, longmemoryday=nil, model=nil, promptcontent=nil, promptmode=nil)
          @Enabled = enabled
          @LongMemoryDay = longmemoryday
          @Model = model
          @PromptContent = promptcontent
          @PromptMode = promptmode
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @LongMemoryDay = params['LongMemoryDay']
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
          @PromptContent = params['PromptContent']
          @PromptMode = params['PromptMode']
        end
      end

      # 应用元数据 - 基础标识和描述信息
      class AppMetadata < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String
        # @param AppMode: 应用模式。枚举值: 1:标准模式, 2:Agent模式, 3:单工作流模式, 4:ClawAgent模式
        # @type AppMode: Integer
        # @param Avatar: 应用头像
        # @type Avatar: String
        # @param CreateTime: 创建时间 (Unix时间戳,秒级)
        # @type CreateTime: String
        # @param Description: 应用描述
        # @type Description: String
        # @param Name: 应用名称
        # @type Name: String
        # @param SpaceId: 空间ID
        # @type SpaceId: String
        # @param UpdateTime: 更新时间 (Unix时间戳,秒级)
        # @type UpdateTime: String

        attr_accessor :AppId, :AppMode, :Avatar, :CreateTime, :Description, :Name, :SpaceId, :UpdateTime

        def initialize(appid=nil, appmode=nil, avatar=nil, createtime=nil, description=nil, name=nil, spaceid=nil, updatetime=nil)
          @AppId = appid
          @AppMode = appmode
          @Avatar = avatar
          @CreateTime = createtime
          @Description = description
          @Name = name
          @SpaceId = spaceid
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AppMode = params['AppMode']
          @Avatar = params['Avatar']
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @Name = params['Name']
          @SpaceId = params['SpaceId']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 模式配置 - 包含不同模式的独有配置
      class AppModeConfig < TencentCloud::Common::AbstractModel
        # @param MultiAgentConfig: 多智能体配置(Agent模式)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiAgentConfig: :class:`Tencentcloud::Adp.v20260520.models.MultiAgentConfig`
        # @param SingleWorkflowConfig: 单工作流配置(单工作流模式)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SingleWorkflowConfig: :class:`Tencentcloud::Adp.v20260520.models.SingleWorkflowConfig`
        # @param ClawAgentConfig: ClawAgent配置(ClawAgent模式)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClawAgentConfig: :class:`Tencentcloud::Adp.v20260520.models.ClawAgentConfig`

        attr_accessor :MultiAgentConfig, :SingleWorkflowConfig, :ClawAgentConfig

        def initialize(multiagentconfig=nil, singleworkflowconfig=nil, clawagentconfig=nil)
          @MultiAgentConfig = multiagentconfig
          @SingleWorkflowConfig = singleworkflowconfig
          @ClawAgentConfig = clawagentconfig
        end

        def deserialize(params)
          unless params['MultiAgentConfig'].nil?
            @MultiAgentConfig = MultiAgentConfig.new
            @MultiAgentConfig.deserialize(params['MultiAgentConfig'])
          end
          unless params['SingleWorkflowConfig'].nil?
            @SingleWorkflowConfig = SingleWorkflowConfig.new
            @SingleWorkflowConfig.deserialize(params['SingleWorkflowConfig'])
          end
          unless params['ClawAgentConfig'].nil?
            @ClawAgentConfig = ClawAgentConfig.new
            @ClawAgentConfig.deserialize(params['ClawAgentConfig'])
          end
        end
      end

      # 模型配置
      class AppModelConfig < TencentCloud::Common::AbstractModel
        # @param AiOptimizeModel: <p>AI一键优化模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AiOptimizeModel: :class:`Tencentcloud::Adp.v20260520.models.AIOptimizeModel`
        # @param FileParseModel: <p>实时文件解析模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileParseModel: :class:`Tencentcloud::Adp.v20260520.models.FileParseModel`
        # @param GenerateModel: <p>生成模型配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GenerateModel: :class:`Tencentcloud::Adp.v20260520.models.GenerateModel`
        # @param MultiModalQaModel: <p>多模态问答模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiModalQaModel: :class:`Tencentcloud::Adp.v20260520.models.MultiModalQAModel`
        # @param MultiModalUnderstandingModel: <p>多模态理解模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MultiModalUnderstandingModel: :class:`Tencentcloud::Adp.v20260520.models.MultiModalUnderstandingModel`
        # @param PromptRewriteModel: <p>Prompt改写模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PromptRewriteModel: :class:`Tencentcloud::Adp.v20260520.models.PromptRewriteModel`
        # @param ThinkModel: <p>思考模型配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ThinkModel: :class:`Tencentcloud::Adp.v20260520.models.ThinkModel`
        # @param FileSplitModel: <p>实时文档切分模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileSplitModel: :class:`Tencentcloud::Adp.v20260520.models.FileSplitModel`
        # @param HeaderExtractModel: <p>表头拆分模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HeaderExtractModel: :class:`Tencentcloud::Adp.v20260520.models.HeaderExtractModel`

        attr_accessor :AiOptimizeModel, :FileParseModel, :GenerateModel, :MultiModalQaModel, :MultiModalUnderstandingModel, :PromptRewriteModel, :ThinkModel, :FileSplitModel, :HeaderExtractModel

        def initialize(aioptimizemodel=nil, fileparsemodel=nil, generatemodel=nil, multimodalqamodel=nil, multimodalunderstandingmodel=nil, promptrewritemodel=nil, thinkmodel=nil, filesplitmodel=nil, headerextractmodel=nil)
          @AiOptimizeModel = aioptimizemodel
          @FileParseModel = fileparsemodel
          @GenerateModel = generatemodel
          @MultiModalQaModel = multimodalqamodel
          @MultiModalUnderstandingModel = multimodalunderstandingmodel
          @PromptRewriteModel = promptrewritemodel
          @ThinkModel = thinkmodel
          @FileSplitModel = filesplitmodel
          @HeaderExtractModel = headerextractmodel
        end

        def deserialize(params)
          unless params['AiOptimizeModel'].nil?
            @AiOptimizeModel = AIOptimizeModel.new
            @AiOptimizeModel.deserialize(params['AiOptimizeModel'])
          end
          unless params['FileParseModel'].nil?
            @FileParseModel = FileParseModel.new
            @FileParseModel.deserialize(params['FileParseModel'])
          end
          unless params['GenerateModel'].nil?
            @GenerateModel = GenerateModel.new
            @GenerateModel.deserialize(params['GenerateModel'])
          end
          unless params['MultiModalQaModel'].nil?
            @MultiModalQaModel = MultiModalQAModel.new
            @MultiModalQaModel.deserialize(params['MultiModalQaModel'])
          end
          unless params['MultiModalUnderstandingModel'].nil?
            @MultiModalUnderstandingModel = MultiModalUnderstandingModel.new
            @MultiModalUnderstandingModel.deserialize(params['MultiModalUnderstandingModel'])
          end
          unless params['PromptRewriteModel'].nil?
            @PromptRewriteModel = PromptRewriteModel.new
            @PromptRewriteModel.deserialize(params['PromptRewriteModel'])
          end
          unless params['ThinkModel'].nil?
            @ThinkModel = ThinkModel.new
            @ThinkModel.deserialize(params['ThinkModel'])
          end
          unless params['FileSplitModel'].nil?
            @FileSplitModel = FileSplitModel.new
            @FileSplitModel.deserialize(params['FileSplitModel'])
          end
          unless params['HeaderExtractModel'].nil?
            @HeaderExtractModel = HeaderExtractModel.new
            @HeaderExtractModel.deserialize(params['HeaderExtractModel'])
          end
        end
      end

      # 应用操作信息
      class AppOperation < TencentCloud::Common::AbstractModel
        # @param Creator: 创建人
        # @type Creator: String
        # @param CreatorUin: 创建人UIN
        # @type CreatorUin: String
        # @param CreatorUserAccount: 创建人账号(私有化场景使用)
        # @type CreatorUserAccount: String
        # @param UpdateTime: 修改时间 (Unix时间戳,秒级)
        # @type UpdateTime: String
        # @param Updater: 最后修改人
        # @type Updater: String
        # @param UpdaterUin: 修改人UIN
        # @type UpdaterUin: String

        attr_accessor :Creator, :CreatorUin, :CreatorUserAccount, :UpdateTime, :Updater, :UpdaterUin

        def initialize(creator=nil, creatoruin=nil, creatoruseraccount=nil, updatetime=nil, updater=nil, updateruin=nil)
          @Creator = creator
          @CreatorUin = creatoruin
          @CreatorUserAccount = creatoruseraccount
          @UpdateTime = updatetime
          @Updater = updater
          @UpdaterUin = updateruin
        end

        def deserialize(params)
          @Creator = params['Creator']
          @CreatorUin = params['CreatorUin']
          @CreatorUserAccount = params['CreatorUserAccount']
          @UpdateTime = params['UpdateTime']
          @Updater = params['Updater']
          @UpdaterUin = params['UpdaterUin']
        end
      end

      # 应用插件配置信息
      class AppPluginConfig < TencentCloud::Common::AbstractModel
        # @param AppId: 基于发布应用创建插件的应用ID
        # @type AppId: String

        attr_accessor :AppId

        def initialize(appid=nil)
          @AppId = appid
        end

        def deserialize(params)
          @AppId = params['AppId']
        end
      end

      # 应用密钥信息
      class AppSecretInfo < TencentCloud::Common::AbstractModel
        # @param AppKey: 应用密钥
        # @type AppKey: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String

        attr_accessor :AppKey, :CreateTime

        def initialize(appkey=nil, createtime=nil)
          @AppKey = appkey
          @CreateTime = createtime
        end

        def deserialize(params)
          @AppKey = params['AppKey']
          @CreateTime = params['CreateTime']
        end
      end

      # AppShareAccessControl
      class AppShareAccessControl < TencentCloud::Common::AbstractModel
        # @param AccessType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_SHARE_ACCESS_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>APP_SHARE_ACCESS_TYPE_PUBLIC</td><td>1</td><td>公开访问(所有用户都可访问)</td></tr><tr><td>APP_SHARE_ACCESS_TYPE_INTERNAL</td><td>2</td><td>内部访问(仅企业用户可访问)</td></tr><tr><td>APP_SHARE_ACCESS_TYPE_ACCOUNT_WHITELIST</td><td>3</td><td>账号白名单(指定UIN/手机/邮箱/IP可访问)</td></tr></tbody></table>
        # @type AccessType: Integer
        # @param Enabled: <p>是否开启访问控制</p><p>枚举值：</p><ul><li>true： 启用</li><li>false： 禁用</li></ul>
        # @type Enabled: Boolean
        # @param Whitelist: <p>白名单信息</p>
        # @type Whitelist: Array

        attr_accessor :AccessType, :Enabled, :Whitelist

        def initialize(accesstype=nil, enabled=nil, whitelist=nil)
          @AccessType = accesstype
          @Enabled = enabled
          @Whitelist = whitelist
        end

        def deserialize(params)
          @AccessType = params['AccessType']
          @Enabled = params['Enabled']
          unless params['Whitelist'].nil?
            @Whitelist = []
            params['Whitelist'].each do |i|
              appsharewhitelistitem_tmp = AppShareWhitelistItem.new
              appsharewhitelistitem_tmp.deserialize(i)
              @Whitelist << appsharewhitelistitem_tmp
            end
          end
        end
      end

      # 分享链接信息(详情查询返回，用户不可修改部分；access_control 用户可修改部分由 ModifyApp 承载)
      class AppShareURLInfo < TencentCloud::Common::AbstractModel
        # @param AccessControl: 当前生效的访问控制配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessControl: :class:`Tencentcloud::Adp.v20260520.models.AppShareAccessControl`
        # @param ShareUrl: 分享URL
        # @type ShareUrl: String

        attr_accessor :AccessControl, :ShareUrl

        def initialize(accesscontrol=nil, shareurl=nil)
          @AccessControl = accesscontrol
          @ShareUrl = shareurl
        end

        def deserialize(params)
          unless params['AccessControl'].nil?
            @AccessControl = AppShareAccessControl.new
            @AccessControl.deserialize(params['AccessControl'])
          end
          @ShareUrl = params['ShareUrl']
        end
      end

      # AppShareWhitelistItem
      class AppShareWhitelistItem < TencentCloud::Common::AbstractModel
        # @param Type: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_UIN</td><td>1</td><td>UIN账号</td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_PHONE</td><td>2</td><td>手机号码</td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_EMAIL</td><td>3</td><td>邮箱地址</td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_IP</td><td>4</td><td>IP地址</td></tr><tr><td>APP_SHARE_WHITELIST_TYPE_RTX</td><td>5</td><td>RTX账号</td></tr></tbody></table>
        # @type Type: Integer
        # @param Values: <p>白名单数组信息</p><p>参数格式：白名单值</p>
        # @type Values: Array

        attr_accessor :Type, :Values

        def initialize(type=nil, values=nil)
          @Type = type
          @Values = values
        end

        def deserialize(params)
          @Type = params['Type']
          @Values = params['Values']
        end
      end

      # 应用引用的共享知识库简要信息(查询时仅返回ID和名称)
      class AppSharedKbInfo < TencentCloud::Common::AbstractModel
        # @param KbId: 共享知识库ID
        # @type KbId: String
        # @param KbName: 共享知识库名称
        # @type KbName: String

        attr_accessor :KbId, :KbName

        def initialize(kbid=nil, kbname=nil)
          @KbId = kbid
          @KbName = kbname
        end

        def deserialize(params)
          @KbId = params['KbId']
          @KbName = params['KbName']
        end
      end

      # 应用状态信息 - 运行时状态信息(用户不可修改)
      class AppStatusInfo < TencentCloud::Common::AbstractModel
        # @param Status: <p>应用状态</p><p>枚举值：</p><ul><li>1： 未上线</li><li>2： 运行中</li><li>3： 停用</li><li>4： 导入中</li></ul>
        # @type Status: Integer
        # @param StatusDescription: <p>状态描述</p>
        # @type StatusDescription: String

        attr_accessor :Status, :StatusDescription

        def initialize(status=nil, statusdescription=nil)
          @Status = status
          @StatusDescription = statusdescription
        end

        def deserialize(params)
          @Status = params['Status']
          @StatusDescription = params['StatusDescription']
        end
      end

      # 应用子状态信息
      class AppSubStatusInfo < TencentCloud::Common::AbstractModel
        # @param ApprovalId: 审批记录ID (当sub_status_list包含PUBLISH_APPROVING时有效)
        # @type ApprovalId: String
        # @param SubStatusList: 应用子状态列表 (可能同时处于多个子状态)
        # @type SubStatusList: Array

        attr_accessor :ApprovalId, :SubStatusList

        def initialize(approvalid=nil, substatuslist=nil)
          @ApprovalId = approvalid
          @SubStatusList = substatuslist
        end

        def deserialize(params)
          @ApprovalId = params['ApprovalId']
          @SubStatusList = params['SubStatusList']
        end
      end

      # 应用摘要 - 列表查询返回的应用信息
      class AppSummary < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param AppMode: <p>应用模式。枚举值: 1:标准模式, 2:Agent模式, 3:单工作流模式, 4:ClawAgent模式</p>
        # @type AppMode: Integer
        # @param Avatar: <p>应用头像</p>
        # @type Avatar: String
        # @param Name: <p>应用名称</p>
        # @type Name: String
        # @param OperationInfo: <p>操作信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperationInfo: :class:`Tencentcloud::Adp.v20260520.models.AppOperation`
        # @param Status: <p>状态信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: :class:`Tencentcloud::Adp.v20260520.models.AppStatusInfo`
        # @param SubStatus: <p>子状态信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubStatus: :class:`Tencentcloud::Adp.v20260520.models.AppSubStatusInfo`
        # @param PermissionIdList: <p>资源操作权限</p>
        # @type PermissionIdList: Array
        # @param Description: <p>应用描述信息</p>
        # @type Description: String

        attr_accessor :AppId, :AppMode, :Avatar, :Name, :OperationInfo, :Status, :SubStatus, :PermissionIdList, :Description

        def initialize(appid=nil, appmode=nil, avatar=nil, name=nil, operationinfo=nil, status=nil, substatus=nil, permissionidlist=nil, description=nil)
          @AppId = appid
          @AppMode = appmode
          @Avatar = avatar
          @Name = name
          @OperationInfo = operationinfo
          @Status = status
          @SubStatus = substatus
          @PermissionIdList = permissionidlist
          @Description = description
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AppMode = params['AppMode']
          @Avatar = params['Avatar']
          @Name = params['Name']
          unless params['OperationInfo'].nil?
            @OperationInfo = AppOperation.new
            @OperationInfo.deserialize(params['OperationInfo'])
          end
          unless params['Status'].nil?
            @Status = AppStatusInfo.new
            @Status.deserialize(params['Status'])
          end
          unless params['SubStatus'].nil?
            @SubStatus = AppSubStatusInfo.new
            @SubStatus.deserialize(params['SubStatus'])
          end
          @PermissionIdList = params['PermissionIdList']
          @Description = params['Description']
        end
      end

      # AppToolConfig
      class AppToolConfig < TencentCloud::Common::AbstractModel
        # @param Inputs: <p>输入参数</p>
        # @type Inputs: Array
        # @param Outputs: <p>输出参数</p>
        # @type Outputs: Array

        attr_accessor :Inputs, :Outputs

        def initialize(inputs=nil, outputs=nil)
          @Inputs = inputs
          @Outputs = outputs
        end

        def deserialize(params)
          unless params['Inputs'].nil?
            @Inputs = []
            params['Inputs'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Inputs << requestparam_tmp
            end
          end
          unless params['Outputs'].nil?
            @Outputs = []
            params['Outputs'].each do |i|
              responseparam_tmp = ResponseParam.new
              responseparam_tmp.deserialize(i)
              @Outputs << responseparam_tmp
            end
          end
        end
      end

      # AppTrigger
      class AppTrigger < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent ID，scope=USER 时可选。</p>
        # @type AgentId: String
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param ExecuteConfig: <p>执行配置</p>
        # @type ExecuteConfig: :class:`Tencentcloud::Adp.v20260520.models.ExecuteConfig`
        # @param ExecuteType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_PROMPT</td><td>1</td><td>指令执行</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_WORKFLOW</td><td>2</td><td>工作流执行</td></tr></tbody></table>
        # @type ExecuteType: Integer
        # @param FailedCount: <p>失败次数</p>
        # @type FailedCount: String
        # @param PushConfig: <p>推送渠道配置</p>
        # @type PushConfig: :class:`Tencentcloud::Adp.v20260520.models.TimerPushConfig`
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param Status: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_STATUS_ENABLED</td><td>1</td><td>启用</td></tr><tr><td>APP_TRIGGER_STATUS_PAUSED</td><td>2</td><td>暂停</td></tr><tr><td>APP_TRIGGER_STATUS_DELETED</td><td>3</td><td>已删除</td></tr></tbody></table>
        # @type Status: Integer
        # @param SuccessCount: <p>成功次数</p>
        # @type SuccessCount: String
        # @param TriggerConfig: <p>触发器配置</p>
        # @type TriggerConfig: :class:`Tencentcloud::Adp.v20260520.models.TriggerConfig`
        # @param TriggerId: <p>触发器ID</p>
        # @type TriggerId: String
        # @param TriggerName: <p>触发器名称</p>
        # @type TriggerName: String
        # @param TriggerStatus: <p>触发器状态</p>
        # @type TriggerStatus: :class:`Tencentcloud::Adp.v20260520.models.TriggerStatus`
        # @param TriggerType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_TYPE_SCHEDULED</td><td>1</td><td>定时触发</td></tr><tr><td>APP_TRIGGER_TYPE_WEBHOOK</td><td>2</td><td>Webhook 触发</td></tr></tbody></table>
        # @type TriggerType: Integer
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AgentId, :AppId, :ExecuteConfig, :ExecuteType, :FailedCount, :PushConfig, :Scope, :Status, :SuccessCount, :TriggerConfig, :TriggerId, :TriggerName, :TriggerStatus, :TriggerType, :UserId

        def initialize(agentid=nil, appid=nil, executeconfig=nil, executetype=nil, failedcount=nil, pushconfig=nil, scope=nil, status=nil, successcount=nil, triggerconfig=nil, triggerid=nil, triggername=nil, triggerstatus=nil, triggertype=nil, userid=nil)
          @AgentId = agentid
          @AppId = appid
          @ExecuteConfig = executeconfig
          @ExecuteType = executetype
          @FailedCount = failedcount
          @PushConfig = pushconfig
          @Scope = scope
          @Status = status
          @SuccessCount = successcount
          @TriggerConfig = triggerconfig
          @TriggerId = triggerid
          @TriggerName = triggername
          @TriggerStatus = triggerstatus
          @TriggerType = triggertype
          @UserId = userid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AppId = params['AppId']
          unless params['ExecuteConfig'].nil?
            @ExecuteConfig = ExecuteConfig.new
            @ExecuteConfig.deserialize(params['ExecuteConfig'])
          end
          @ExecuteType = params['ExecuteType']
          @FailedCount = params['FailedCount']
          unless params['PushConfig'].nil?
            @PushConfig = TimerPushConfig.new
            @PushConfig.deserialize(params['PushConfig'])
          end
          @Scope = params['Scope']
          @Status = params['Status']
          @SuccessCount = params['SuccessCount']
          unless params['TriggerConfig'].nil?
            @TriggerConfig = TriggerConfig.new
            @TriggerConfig.deserialize(params['TriggerConfig'])
          end
          @TriggerId = params['TriggerId']
          @TriggerName = params['TriggerName']
          unless params['TriggerStatus'].nil?
            @TriggerStatus = TriggerStatus.new
            @TriggerStatus.deserialize(params['TriggerStatus'])
          end
          @TriggerType = params['TriggerType']
          @UserId = params['UserId']
        end
      end

      # 工蜂 Webhook 来源配置。
      class AppTriggerGongfengWebhookConfig < TencentCloud::Common::AbstractModel
        # @param EventList: <p>监听的工蜂事件标识，原值传递，1 至 20 个，如 push、merge_request。</p>
        # @type EventList: Array
        # @param ProjectId: <p>工蜂项目 ID 或项目路径，不能为空。</p>
        # @type ProjectId: String
        # @param BranchRuleList: <p>分支规则列表，最多 20 个；空表示全部分支。</p>
        # @type BranchRuleList: Array
        # @param MRActionList: <p>合并请求动作标识，最多 20 个；监听 merge_request 时必填，如 open、merge。</p>
        # @type MRActionList: Array
        # @param ProjectName: <p>项目名称</p>
        # @type ProjectName: String

        attr_accessor :EventList, :ProjectId, :BranchRuleList, :MRActionList, :ProjectName

        def initialize(eventlist=nil, projectid=nil, branchrulelist=nil, mractionlist=nil, projectname=nil)
          @EventList = eventlist
          @ProjectId = projectid
          @BranchRuleList = branchrulelist
          @MRActionList = mractionlist
          @ProjectName = projectname
        end

        def deserialize(params)
          @EventList = params['EventList']
          @ProjectId = params['ProjectId']
          @BranchRuleList = params['BranchRuleList']
          @MRActionList = params['MRActionList']
          @ProjectName = params['ProjectName']
        end
      end

      # AppTriggerInstance
      class AppTriggerInstance < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用id</p>
        # @type AppId: String
        # @param ConversationId: <p>会话id</p>
        # @type ConversationId: String
        # @param CreatedAt: <p>触发器创建时间</p>
        # @type CreatedAt: String
        # @param FinishedAt: <p>结束时间</p>
        # @type FinishedAt: String
        # @param InstanceId: <p>触发器运行实例id</p>
        # @type InstanceId: String
        # @param RequestId: <p>请求ID</p>
        # @type RequestId: String
        # @param ResultCode: <p>结果码</p>
        # @type ResultCode: String
        # @param ResultSummary: <p>结果摘要</p>
        # @type ResultSummary: String
        # @param RunId: <p>单次对话id</p>
        # @type RunId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param Source: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_INSTANCE_SOURCE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_INSTANCE_SOURCE_APP_TRIGGER</td><td>1</td><td>来源于应用触发器</td></tr></tbody></table>
        # @type Source: Integer
        # @param StartedAt: <p>触发器开始执行时间</p>
        # @type StartedAt: String
        # @param Status: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>TIMER_RUN_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>TIMER_RUN_STATUS_PENDING</td><td>1</td><td>等待执行</td></tr><tr><td>TIMER_RUN_STATUS_RUNNING</td><td>2</td><td>执行中</td></tr><tr><td>TIMER_RUN_STATUS_RETRY_WAIT</td><td>3</td><td>等待重试</td></tr><tr><td>TIMER_RUN_STATUS_SUCCESS</td><td>4</td><td>成功</td></tr><tr><td>TIMER_RUN_STATUS_DEAD</td><td>5</td><td>失败终态 (重试耗尽 / 不可重试)</td></tr><tr><td>TIMER_RUN_STATUS_CANCELLED</td><td>6</td><td>被任务暂停/删除/修改取消</td></tr></tbody></table>
        # @type Status: Integer
        # @param TraceId: <p>TraceId，用于日志记录</p>
        # @type TraceId: String
        # @param TriggerId: <p>触发器id</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String
        # @param WorkflowRunId: <p>工作流运行ID</p>
        # @type WorkflowRunId: String

        attr_accessor :AppId, :ConversationId, :CreatedAt, :FinishedAt, :InstanceId, :RequestId, :ResultCode, :ResultSummary, :RunId, :Scope, :Source, :StartedAt, :Status, :TraceId, :TriggerId, :UserId, :WorkflowRunId

        def initialize(appid=nil, conversationid=nil, createdat=nil, finishedat=nil, instanceid=nil, requestid=nil, resultcode=nil, resultsummary=nil, runid=nil, scope=nil, source=nil, startedat=nil, status=nil, traceid=nil, triggerid=nil, userid=nil, workflowrunid=nil)
          @AppId = appid
          @ConversationId = conversationid
          @CreatedAt = createdat
          @FinishedAt = finishedat
          @InstanceId = instanceid
          @RequestId = requestid
          @ResultCode = resultcode
          @ResultSummary = resultsummary
          @RunId = runid
          @Scope = scope
          @Source = source
          @StartedAt = startedat
          @Status = status
          @TraceId = traceid
          @TriggerId = triggerid
          @UserId = userid
          @WorkflowRunId = workflowrunid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ConversationId = params['ConversationId']
          @CreatedAt = params['CreatedAt']
          @FinishedAt = params['FinishedAt']
          @InstanceId = params['InstanceId']
          @RequestId = params['RequestId']
          @ResultCode = params['ResultCode']
          @ResultSummary = params['ResultSummary']
          @RunId = params['RunId']
          @Scope = params['Scope']
          @Source = params['Source']
          @StartedAt = params['StartedAt']
          @Status = params['Status']
          @TraceId = params['TraceId']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
          @WorkflowRunId = params['WorkflowRunId']
        end
      end

      # AppTriggerParamBinding
      class AppTriggerParamBinding < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名字</p>
        # @type ParamName: String
        # @param ParamType: <p>参数类型</p><p>枚举值：</p><ul><li>0： 字符串</li><li>1： 整数</li><li>2： 浮点数</li><li>4： 对象</li><li>5： 字符串数组</li><li>6： 整数数组</li><li>7： 浮点数数组</li><li>8： 布尔值数组</li><li>3： 布尔值</li><li>9： 对象数组</li><li>10： 文件</li><li>11： 文档</li><li>12： 图片</li><li>13： 音频</li><li>14： 视频</li><li>15： 文件数组</li><li>16： 文档数组</li><li>17： 图片数组</li><li>18： 音频数组</li><li>19： 视频数组</li><li>20： 数组嵌套</li><li>22： 密钥</li><li>99： 空值</li><li>100： 未指定类型，用于OneOf和AnyOf场景</li></ul>
        # @type ParamType: Integer
        # @param Value: <p>参数值</p>
        # @type Value: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerParamBindingValue`

        attr_accessor :ParamName, :ParamType, :Value

        def initialize(paramname=nil, paramtype=nil, value=nil)
          @ParamName = paramname
          @ParamType = paramtype
          @Value = value
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ParamType = params['ParamType']
          unless params['Value'].nil?
            @Value = AppTriggerParamBindingValue.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # AppTriggerParamBindingConfig
      class AppTriggerParamBindingConfig < TencentCloud::Common::AbstractModel
        # @param ParamList: <p>绑定参数列表</p>
        # @type ParamList: Array

        attr_accessor :ParamList

        def initialize(paramlist=nil)
          @ParamList = paramlist
        end

        def deserialize(params)
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              apptriggerparambinding_tmp = AppTriggerParamBinding.new
              apptriggerparambinding_tmp.deserialize(i)
              @ParamList << apptriggerparambinding_tmp
            end
          end
        end
      end

      # AppTriggerParamBindingValue
      class AppTriggerParamBindingValue < TencentCloud::Common::AbstractModel
        # @param ParamValue: <p>参数值</p>
        # @type ParamValue: String
        # @param VariableName: <p>应用变量名</p>
        # @type VariableName: String

        attr_accessor :ParamValue, :VariableName

        def initialize(paramvalue=nil, variablename=nil)
          @ParamValue = paramvalue
          @VariableName = variablename
        end

        def deserialize(params)
          @ParamValue = params['ParamValue']
          @VariableName = params['VariableName']
        end
      end

      # AppTriggerParamSchema
      class AppTriggerParamSchema < TencentCloud::Common::AbstractModel
        # @param ParamName: <p>参数名</p>
        # @type ParamName: String
        # @param ParamType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>PARAM_TYPE_STRING</td><td>0</td><td>字符串</td></tr><tr><td>PARAM_TYPE_INT</td><td>1</td><td>整数</td></tr><tr><td>PARAM_TYPE_FLOAT</td><td>2</td><td>浮点数</td></tr><tr><td>PARAM_TYPE_BOOL</td><td>3</td><td>布尔值</td></tr><tr><td>PARAM_TYPE_OBJECT</td><td>4</td><td>对象</td></tr><tr><td>PARAM_TYPE_ARRAY_STRING</td><td>5</td><td>字符串数组</td></tr><tr><td>PARAM_TYPE_ARRAY_INT</td><td>6</td><td>整数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_FLOAT</td><td>7</td><td>浮点数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_BOOL</td><td>8</td><td>布尔值数组</td></tr><tr><td>PARAM_TYPE_ARRAY_OBJECT</td><td>9</td><td>对象数组</td></tr><tr><td>PARAM_TYPE_ARRAY_ARRAY</td><td>20</td><td>数组嵌套</td></tr><tr><td>PARAM_TYPE_NULL</td><td>99</td><td>空值</td></tr><tr><td>PARAM_TYPE_UNSPECIFIED</td><td>100</td><td>未指定类型，用于OneOf和AnyOf场景</td></tr></tbody></table>
        # @type ParamType: Integer
        # @param Required: <p>是否必选</p>
        # @type Required: Boolean
        # @param SubParamList: <p>子参数列表</p>
        # @type SubParamList: Array

        attr_accessor :ParamName, :ParamType, :Required, :SubParamList

        def initialize(paramname=nil, paramtype=nil, required=nil, subparamlist=nil)
          @ParamName = paramname
          @ParamType = paramtype
          @Required = required
          @SubParamList = subparamlist
        end

        def deserialize(params)
          @ParamName = params['ParamName']
          @ParamType = params['ParamType']
          @Required = params['Required']
          unless params['SubParamList'].nil?
            @SubParamList = []
            params['SubParamList'].each do |i|
              apptriggerparamschema_tmp = AppTriggerParamSchema.new
              apptriggerparamschema_tmp.deserialize(i)
              @SubParamList << apptriggerparamschema_tmp
            end
          end
        end
      end

      # AppTriggerPromptExecuteConfig
      class AppTriggerPromptExecuteConfig < TencentCloud::Common::AbstractModel
        # @param ExecutePrompt: <p>触发器执行提示词</p>
        # @type ExecutePrompt: String
        # @param ParamBindingsApi: <p>api参数绑定</p>
        # @type ParamBindingsApi: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerParamBindingConfig`

        attr_accessor :ExecutePrompt, :ParamBindingsApi

        def initialize(executeprompt=nil, parambindingsapi=nil)
          @ExecutePrompt = executeprompt
          @ParamBindingsApi = parambindingsapi
        end

        def deserialize(params)
          @ExecutePrompt = params['ExecutePrompt']
          unless params['ParamBindingsApi'].nil?
            @ParamBindingsApi = AppTriggerParamBindingConfig.new
            @ParamBindingsApi.deserialize(params['ParamBindingsApi'])
          end
        end
      end

      # AppTriggerRunLog
      class AppTriggerRunLog < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话id</p>
        # @type ConversationId: String
        # @param DurationMs: <p>执行时间</p>
        # @type DurationMs: String
        # @param EndTime: <p>结束时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type EndTime: String
        # @param FireType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_FIRE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_FIRE_TYPE_SCHEDULED</td><td>1</td><td>定时触发</td></tr><tr><td>APP_TRIGGER_FIRE_TYPE_WEBHOOK</td><td>2</td><td>Webhook 触发</td></tr><tr><td>APP_TRIGGER_FIRE_TYPE_MANUAL_RUN</td><td>3</td><td>手动立即执行</td></tr><tr><td>APP_TRIGGER_FIRE_TYPE_TEST_RUN</td><td>4</td><td>测试执行</td></tr></tbody></table>
        # @type FireType: Integer
        # @param InstanceId: <p>触发实例id</p>
        # @type InstanceId: String
        # @param PushStatus: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>TIMER_RUN_PUSH_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>TIMER_RUN_PUSH_STATUS_NONE</td><td>1</td><td>未配置推送</td></tr><tr><td>TIMER_RUN_PUSH_STATUS_WAITING</td><td>2</td><td>等待推送</td></tr><tr><td>TIMER_RUN_PUSH_STATUS_SUCCESS</td><td>3</td><td>推送成功</td></tr><tr><td>TIMER_RUN_PUSH_STATUS_FAILED</td><td>4</td><td>推送失败</td></tr></tbody></table>
        # @type PushStatus: Integer
        # @param ResultCode: <p>结果码</p>
        # @type ResultCode: String
        # @param ResultSummary: <p>结果概要</p>
        # @type ResultSummary: String
        # @param RunId: <p>单次对话id</p>
        # @type RunId: String
        # @param ScheduledFireTime: <p>触发时间</p><p>参数格式：YYYY:MM:DD hh:mm:ss</p>
        # @type ScheduledFireTime: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param StartTime: <p>开始执行时间</p><p>参数格式：YYYY:MM:DD hh:mm:ss</p>
        # @type StartTime: String
        # @param Status: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>TIMER_RUN_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>TIMER_RUN_STATUS_PENDING</td><td>1</td><td>等待执行</td></tr><tr><td>TIMER_RUN_STATUS_RUNNING</td><td>2</td><td>执行中</td></tr><tr><td>TIMER_RUN_STATUS_RETRY_WAIT</td><td>3</td><td>等待重试</td></tr><tr><td>TIMER_RUN_STATUS_SUCCESS</td><td>4</td><td>成功</td></tr><tr><td>TIMER_RUN_STATUS_DEAD</td><td>5</td><td>失败终态 (重试耗尽 / 不可重试)</td></tr><tr><td>TIMER_RUN_STATUS_CANCELLED</td><td>6</td><td>被任务暂停/删除/修改取消</td></tr></tbody></table>
        # @type Status: Integer
        # @param TriggerId: <p>触发器id</p>
        # @type TriggerId: String
        # @param Unread: <p>是否已读</p>
        # @type Unread: Boolean
        # @param UserId: <p>访客Id</p>
        # @type UserId: String
        # @param WorkflowRunId: <p>工作流运行id</p>
        # @type WorkflowRunId: String

        attr_accessor :ConversationId, :DurationMs, :EndTime, :FireType, :InstanceId, :PushStatus, :ResultCode, :ResultSummary, :RunId, :ScheduledFireTime, :Scope, :StartTime, :Status, :TriggerId, :Unread, :UserId, :WorkflowRunId

        def initialize(conversationid=nil, durationms=nil, endtime=nil, firetype=nil, instanceid=nil, pushstatus=nil, resultcode=nil, resultsummary=nil, runid=nil, scheduledfiretime=nil, scope=nil, starttime=nil, status=nil, triggerid=nil, unread=nil, userid=nil, workflowrunid=nil)
          @ConversationId = conversationid
          @DurationMs = durationms
          @EndTime = endtime
          @FireType = firetype
          @InstanceId = instanceid
          @PushStatus = pushstatus
          @ResultCode = resultcode
          @ResultSummary = resultsummary
          @RunId = runid
          @ScheduledFireTime = scheduledfiretime
          @Scope = scope
          @StartTime = starttime
          @Status = status
          @TriggerId = triggerid
          @Unread = unread
          @UserId = userid
          @WorkflowRunId = workflowrunid
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @DurationMs = params['DurationMs']
          @EndTime = params['EndTime']
          @FireType = params['FireType']
          @InstanceId = params['InstanceId']
          @PushStatus = params['PushStatus']
          @ResultCode = params['ResultCode']
          @ResultSummary = params['ResultSummary']
          @RunId = params['RunId']
          @ScheduledFireTime = params['ScheduledFireTime']
          @Scope = params['Scope']
          @StartTime = params['StartTime']
          @Status = params['Status']
          @TriggerId = params['TriggerId']
          @Unread = params['Unread']
          @UserId = params['UserId']
          @WorkflowRunId = params['WorkflowRunId']
        end
      end

      # AppTriggerScheduleConfig
      class AppTriggerScheduleConfig < TencentCloud::Common::AbstractModel
        # @param Schedule: <p>触发器定时配置</p>
        # @type Schedule: :class:`Tencentcloud::Adp.v20260520.models.TimerScheduleConfig`

        attr_accessor :Schedule

        def initialize(schedule=nil)
          @Schedule = schedule
        end

        def deserialize(params)
          unless params['Schedule'].nil?
            @Schedule = TimerScheduleConfig.new
            @Schedule.deserialize(params['Schedule'])
          end
        end
      end

      # AppTriggerScheduleStatus
      class AppTriggerScheduleStatus < TencentCloud::Common::AbstractModel
        # @param LastFireTime: <p>最近一次触发时间</p><p>参数格式：格式为YYYY-MM-DD hh:mm:ss</p>
        # @type LastFireTime: String
        # @param NextFireTime: <p>下一次触发时间</p><p>参数格式：格式为YYYY-MM-DD hh:mm:ss</p>
        # @type NextFireTime: String
        # @param PolicySummary: <p>触发方式</p>
        # @type PolicySummary: String

        attr_accessor :LastFireTime, :NextFireTime, :PolicySummary

        def initialize(lastfiretime=nil, nextfiretime=nil, policysummary=nil)
          @LastFireTime = lastfiretime
          @NextFireTime = nextfiretime
          @PolicySummary = policysummary
        end

        def deserialize(params)
          @LastFireTime = params['LastFireTime']
          @NextFireTime = params['NextFireTime']
          @PolicySummary = params['PolicySummary']
        end
      end

      # AppTriggerSummary
      class AppTriggerSummary < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param ExecuteType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_PROMPT</td><td>1</td><td>指令执行</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_WORKFLOW</td><td>2</td><td>工作流执行</td></tr></tbody></table>
        # @type ExecuteType: Integer
        # @param FailedCount: <p>失败次数</p>
        # @type FailedCount: String
        # @param LastSessionId: <p>最近一次会话id</p>
        # @type LastSessionId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table><p>取值范围：[0, 2]</p>
        # @type Scope: Integer
        # @param Status: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_STATUS_ENABLED</td><td>1</td><td>启用</td></tr><tr><td>APP_TRIGGER_STATUS_PAUSED</td><td>2</td><td>暂停</td></tr><tr><td>APP_TRIGGER_STATUS_DELETED</td><td>3</td><td>已删除</td></tr></tbody></table>
        # @type Status: Integer
        # @param SuccessCount: <p>成功次数</p>
        # @type SuccessCount: String
        # @param TriggerId: <p>触发器id</p>
        # @type TriggerId: String
        # @param TriggerName: <p>触发器名称</p>
        # @type TriggerName: String
        # @param TriggerStatus: <p>触发器执行状态</p>
        # @type TriggerStatus: :class:`Tencentcloud::Adp.v20260520.models.TriggerStatus`
        # @param TriggerType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_TYPE_SCHEDULED</td><td>1</td><td>定时触发</td></tr><tr><td>APP_TRIGGER_TYPE_WEBHOOK</td><td>2</td><td>Webhook 触发</td></tr></tbody></table>
        # @type TriggerType: Integer
        # @param UnreadRunLogCount: <p>未读日志的数量</p>
        # @type UnreadRunLogCount: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String
        # @param WebhookProvider: Webhook 来源。0：未指定，兼容通用 Webhook；1：工蜂；2：TAPD。
        # @type WebhookProvider: Integer

        attr_accessor :AppId, :ExecuteType, :FailedCount, :LastSessionId, :Scope, :Status, :SuccessCount, :TriggerId, :TriggerName, :TriggerStatus, :TriggerType, :UnreadRunLogCount, :UserId, :WebhookProvider

        def initialize(appid=nil, executetype=nil, failedcount=nil, lastsessionid=nil, scope=nil, status=nil, successcount=nil, triggerid=nil, triggername=nil, triggerstatus=nil, triggertype=nil, unreadrunlogcount=nil, userid=nil, webhookprovider=nil)
          @AppId = appid
          @ExecuteType = executetype
          @FailedCount = failedcount
          @LastSessionId = lastsessionid
          @Scope = scope
          @Status = status
          @SuccessCount = successcount
          @TriggerId = triggerid
          @TriggerName = triggername
          @TriggerStatus = triggerstatus
          @TriggerType = triggertype
          @UnreadRunLogCount = unreadrunlogcount
          @UserId = userid
          @WebhookProvider = webhookprovider
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ExecuteType = params['ExecuteType']
          @FailedCount = params['FailedCount']
          @LastSessionId = params['LastSessionId']
          @Scope = params['Scope']
          @Status = params['Status']
          @SuccessCount = params['SuccessCount']
          @TriggerId = params['TriggerId']
          @TriggerName = params['TriggerName']
          unless params['TriggerStatus'].nil?
            @TriggerStatus = TriggerStatus.new
            @TriggerStatus.deserialize(params['TriggerStatus'])
          end
          @TriggerType = params['TriggerType']
          @UnreadRunLogCount = params['UnreadRunLogCount']
          @UserId = params['UserId']
          @WebhookProvider = params['WebhookProvider']
        end
      end

      # TAPD Webhook 来源配置。
      class AppTriggerTAPDWebhookConfig < TencentCloud::Common::AbstractModel
        # @param EventList: <p>监听的 TAPD 事件标识，原值传递，1 至 20 个，如 story::create、bug::update。</p>
        # @type EventList: Array
        # @param ProjectId: <p>TAPD 项目 ID，不能为空。</p>
        # @type ProjectId: String
        # @param ProjectName: <p>项目名称</p>
        # @type ProjectName: String

        attr_accessor :EventList, :ProjectId, :ProjectName

        def initialize(eventlist=nil, projectid=nil, projectname=nil)
          @EventList = eventlist
          @ProjectId = projectid
          @ProjectName = projectname
        end

        def deserialize(params)
          @EventList = params['EventList']
          @ProjectId = params['ProjectId']
          @ProjectName = params['ProjectName']
        end
      end

      # AppTriggerWebhookConfig
      class AppTriggerWebhookConfig < TencentCloud::Common::AbstractModel
        # @param ParamSchemaConfig: <p>触发器webhook参数配置</p>
        # @type ParamSchemaConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookParamSchemaConfig`
        # @param WebhookConfigExt: Webhook 来源扩展配置。通用 Webhook 不传；工蜂/TAPD 传对应配置及 OAuth 凭证，GongfengConfig 与 TAPDConfig 互斥且须与 WebhookProvider 一致。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WebhookConfigExt: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookConfigExt`
        # @param WebhookKey: <p>webhook的key</p>
        # @type WebhookKey: String
        # @param WebhookProvider: Webhook 来源。0：未指定，兼容通用 Webhook；1：工蜂；2：TAPD。
        # @type WebhookProvider: Integer
        # @param WebhookToken: <p>webhook的密钥</p>
        # @type WebhookToken: String
        # @param WebhookUrl: <p>webhook的地址</p>
        # @type WebhookUrl: String

        attr_accessor :ParamSchemaConfig, :WebhookConfigExt, :WebhookKey, :WebhookProvider, :WebhookToken, :WebhookUrl

        def initialize(paramschemaconfig=nil, webhookconfigext=nil, webhookkey=nil, webhookprovider=nil, webhooktoken=nil, webhookurl=nil)
          @ParamSchemaConfig = paramschemaconfig
          @WebhookConfigExt = webhookconfigext
          @WebhookKey = webhookkey
          @WebhookProvider = webhookprovider
          @WebhookToken = webhooktoken
          @WebhookUrl = webhookurl
        end

        def deserialize(params)
          unless params['ParamSchemaConfig'].nil?
            @ParamSchemaConfig = AppTriggerWebhookParamSchemaConfig.new
            @ParamSchemaConfig.deserialize(params['ParamSchemaConfig'])
          end
          unless params['WebhookConfigExt'].nil?
            @WebhookConfigExt = AppTriggerWebhookConfigExt.new
            @WebhookConfigExt.deserialize(params['WebhookConfigExt'])
          end
          @WebhookKey = params['WebhookKey']
          @WebhookProvider = params['WebhookProvider']
          @WebhookToken = params['WebhookToken']
          @WebhookUrl = params['WebhookUrl']
        end
      end

      # Webhook 来源扩展配置。
      class AppTriggerWebhookConfigExt < TencentCloud::Common::AbstractModel
        # @param CredentialId: 访问外部平台的 OAuth 凭证 ID，不能为空。
        # @type CredentialId: String
        # @param Credential: <p>绑定凭证的只读摘要；创建和修改时忽略</p>
        # @type Credential: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookCredential`
        # @param GongfengConfig: 工蜂配置，仅 WebhookProvider=1 时使用，与 TAPDConfig 互斥。
        # @type GongfengConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerGongfengWebhookConfig`
        # @param TAPDConfig: TAPD 配置，仅 WebhookProvider=2 时使用，与 GongfengConfig 互斥。
        # @type TAPDConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerTAPDWebhookConfig`

        attr_accessor :CredentialId, :Credential, :GongfengConfig, :TAPDConfig

        def initialize(credentialid=nil, credential=nil, gongfengconfig=nil, tapdconfig=nil)
          @CredentialId = credentialid
          @Credential = credential
          @GongfengConfig = gongfengconfig
          @TAPDConfig = tapdconfig
        end

        def deserialize(params)
          @CredentialId = params['CredentialId']
          unless params['Credential'].nil?
            @Credential = AppTriggerWebhookCredential.new
            @Credential.deserialize(params['Credential'])
          end
          unless params['GongfengConfig'].nil?
            @GongfengConfig = AppTriggerGongfengWebhookConfig.new
            @GongfengConfig.deserialize(params['GongfengConfig'])
          end
          unless params['TAPDConfig'].nil?
            @TAPDConfig = AppTriggerTAPDWebhookConfig.new
            @TAPDConfig.deserialize(params['TAPDConfig'])
          end
        end
      end

      # <p>触发器绑定凭证的摘要，不包含授权密钥</p>
      class AppTriggerWebhookCredential < TencentCloud::Common::AbstractModel
        # @param CredentialId: <p>凭证ID</p>
        # @type CredentialId: String
        # @param Name: <p>凭证名称；凭证不存在时为空</p>
        # @type Name: String
        # @param Status: <p>授权状态；0：未指定，凭证不存在或状态未知；1：未授权；2：已授权；3：已失效</p>
        # @type Status: Integer

        attr_accessor :CredentialId, :Name, :Status

        def initialize(credentialid=nil, name=nil, status=nil)
          @CredentialId = credentialid
          @Name = name
          @Status = status
        end

        def deserialize(params)
          @CredentialId = params['CredentialId']
          @Name = params['Name']
          @Status = params['Status']
        end
      end

      # AppTriggerWebhookParamSchemaConfig
      class AppTriggerWebhookParamSchemaConfig < TencentCloud::Common::AbstractModel
        # @param SchemaList: <p>触发器API参数列表</p>
        # @type SchemaList: Array

        attr_accessor :SchemaList

        def initialize(schemalist=nil)
          @SchemaList = schemalist
        end

        def deserialize(params)
          unless params['SchemaList'].nil?
            @SchemaList = []
            params['SchemaList'].each do |i|
              apptriggerparamschema_tmp = AppTriggerParamSchema.new
              apptriggerparamschema_tmp.deserialize(i)
              @SchemaList << apptriggerparamschema_tmp
            end
          end
        end
      end

      # AppTriggerWebhookStatus
      class AppTriggerWebhookStatus < TencentCloud::Common::AbstractModel
        # @param WebhookUrl: <p>推送Webbook地址</p>
        # @type WebhookUrl: String

        attr_accessor :WebhookUrl

        def initialize(webhookurl=nil)
          @WebhookUrl = webhookurl
        end

        def deserialize(params)
          @WebhookUrl = params['WebhookUrl']
        end
      end

      # AppTriggerWorkflowExecuteConfig
      class AppTriggerWorkflowExecuteConfig < TencentCloud::Common::AbstractModel
        # @param ParamBindingsApi: <p>工作流API参数绑定</p>
        # @type ParamBindingsApi: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerParamBindingConfig`
        # @param ParamBindingsWorkflow: <p>工作流参数绑定</p>
        # @type ParamBindingsWorkflow: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerParamBindingConfig`
        # @param WorkflowId: <p>工作流ID</p>
        # @type WorkflowId: String
        # @param WorkflowName: <p>工作流名字</p>
        # @type WorkflowName: String

        attr_accessor :ParamBindingsApi, :ParamBindingsWorkflow, :WorkflowId, :WorkflowName

        def initialize(parambindingsapi=nil, parambindingsworkflow=nil, workflowid=nil, workflowname=nil)
          @ParamBindingsApi = parambindingsapi
          @ParamBindingsWorkflow = parambindingsworkflow
          @WorkflowId = workflowid
          @WorkflowName = workflowname
        end

        def deserialize(params)
          unless params['ParamBindingsApi'].nil?
            @ParamBindingsApi = AppTriggerParamBindingConfig.new
            @ParamBindingsApi.deserialize(params['ParamBindingsApi'])
          end
          unless params['ParamBindingsWorkflow'].nil?
            @ParamBindingsWorkflow = AppTriggerParamBindingConfig.new
            @ParamBindingsWorkflow.deserialize(params['ParamBindingsWorkflow'])
          end
          @WorkflowId = params['WorkflowId']
          @WorkflowName = params['WorkflowName']
        end
      end

      # AppVariableValue
      class AppVariableValue < TencentCloud::Common::AbstractModel
        # @param VariableId: <p>变量ID</p>
        # @type VariableId: String
        # @param VariableValue: <p>变量值</p>
        # @type VariableValue: String

        attr_accessor :VariableId, :VariableValue

        def initialize(variableid=nil, variablevalue=nil)
          @VariableId = variableid
          @VariableValue = variablevalue
        end

        def deserialize(params)
          @VariableId = params['VariableId']
          @VariableValue = params['VariableValue']
        end
      end

      # 联网搜索配置(国际版使用)
      class AppWebSearchConfig < TencentCloud::Common::AbstractModel
        # @param ApiKey: API密钥
        # @type ApiKey: String
        # @param Enabled: 是否开启
        # @type Enabled: Boolean
        # @param Provider: 服务提供商
        # @type Provider: String
        # @param TopN: 返回结果数量
        # @type TopN: Integer

        attr_accessor :ApiKey, :Enabled, :Provider, :TopN

        def initialize(apikey=nil, enabled=nil, provider=nil, topn=nil)
          @ApiKey = apikey
          @Enabled = enabled
          @Provider = provider
          @TopN = topn
        end

        def deserialize(params)
          @ApiKey = params['ApiKey']
          @Enabled = params['Enabled']
          @Provider = params['Provider']
          @TopN = params['TopN']
        end
      end

      # 工作流配置
      class AppWorkflowConfig < TencentCloud::Common::AbstractModel
        # @param EnablePDL: 是否使用PDL
        # @type EnablePDL: Boolean

        attr_accessor :EnablePDL

        def initialize(enablepdl=nil)
          @EnablePDL = enablepdl
        end

        def deserialize(params)
          @EnablePDL = params['EnablePDL']
        end
      end

      # 申诉中的配置 - 记录各配置项是否在申诉中
      class AppealingStatus < TencentCloud::Common::AbstractModel
        # @param AvatarInAppeal: 头像是否在申诉中
        # @type AvatarInAppeal: Boolean
        # @param FallbackReplyInAppeal: 兜底回复语是否在申诉中
        # @type FallbackReplyInAppeal: Boolean
        # @param GreetingInAppeal: 欢迎语是否在申诉中
        # @type GreetingInAppeal: Boolean
        # @param NameInAppeal: 应用名称是否在申诉中
        # @type NameInAppeal: Boolean
        # @param RoleInAppeal: 角色描述是否在申诉中
        # @type RoleInAppeal: Boolean

        attr_accessor :AvatarInAppeal, :FallbackReplyInAppeal, :GreetingInAppeal, :NameInAppeal, :RoleInAppeal

        def initialize(avatarinappeal=nil, fallbackreplyinappeal=nil, greetinginappeal=nil, nameinappeal=nil, roleinappeal=nil)
          @AvatarInAppeal = avatarinappeal
          @FallbackReplyInAppeal = fallbackreplyinappeal
          @GreetingInAppeal = greetinginappeal
          @NameInAppeal = nameinappeal
          @RoleInAppeal = roleinappeal
        end

        def deserialize(params)
          @AvatarInAppeal = params['AvatarInAppeal']
          @FallbackReplyInAppeal = params['FallbackReplyInAppeal']
          @GreetingInAppeal = params['GreetingInAppeal']
          @NameInAppeal = params['NameInAppeal']
          @RoleInAppeal = params['RoleInAppeal']
        end
      end

      # 通用审计信息（创建/修改人 + 时间）
      class Audit < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Creator: <p>创建人</p>
        # @type Creator: String
        # @param CreatorName: <p>创建人姓名</p>
        # @type CreatorName: String
        # @param Operator: <p>最近修改人</p>
        # @type Operator: String
        # @param OperatorName: <p>最近修改人姓名</p>
        # @type OperatorName: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :CreateTime, :Creator, :CreatorName, :Operator, :OperatorName, :UpdateTime

        def initialize(createtime=nil, creator=nil, creatorname=nil, operator=nil, operatorname=nil, updatetime=nil)
          @CreateTime = createtime
          @Creator = creator
          @CreatorName = creatorname
          @Operator = operator
          @OperatorName = operatorname
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @Creator = params['Creator']
          @CreatorName = params['CreatorName']
          @Operator = params['Operator']
          @OperatorName = params['OperatorName']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 操作日志
      class AuditLog < TencentCloud::Common::AbstractModel
        # @param AccountInfo: <p>员工信息</p>
        # @type AccountInfo: :class:`Tencentcloud::Adp.v20260520.models.AccountInfo`
        # @param AppId: <p>应用业务id</p>
        # @type AppId: String
        # @param AppName: <p>应用名称</p><p>操作日志触发时的名称</p>
        # @type AppName: String
        # @param OperateTime: <p>操作时间</p><p>参数格式：秒时间戳</p>
        # @type OperateTime: String
        # @param Action: <p>操作类型</p>
        # @type Action: String
        # @param Biz: <p>操作对象</p>
        # @type Biz: String
        # @param Content: <p>操作内容</p>
        # @type Content: String
        # @param UniqueId: <p>操作唯一ID</p>
        # @type UniqueId: String

        attr_accessor :AccountInfo, :AppId, :AppName, :OperateTime, :Action, :Biz, :Content, :UniqueId

        def initialize(accountinfo=nil, appid=nil, appname=nil, operatetime=nil, action=nil, biz=nil, content=nil, uniqueid=nil)
          @AccountInfo = accountinfo
          @AppId = appid
          @AppName = appname
          @OperateTime = operatetime
          @Action = action
          @Biz = biz
          @Content = content
          @UniqueId = uniqueid
        end

        def deserialize(params)
          unless params['AccountInfo'].nil?
            @AccountInfo = AccountInfo.new
            @AccountInfo.deserialize(params['AccountInfo'])
          end
          @AppId = params['AppId']
          @AppName = params['AppName']
          @OperateTime = params['OperateTime']
          @Action = params['Action']
          @Biz = params['Biz']
          @Content = params['Content']
          @UniqueId = params['UniqueId']
        end
      end

      # 操作日志元数据
      class AuditLogMetaField < TencentCloud::Common::AbstractModel
        # @param Key: <p>操作日志元数据key</p>
        # @type Key: String
        # @param Name: <p>操作日志元数据Name</p>
        # @type Name: String

        attr_accessor :Key, :Name

        def initialize(key=nil, name=nil)
          @Key = key
          @Name = name
        end

        def deserialize(params)
          @Key = params['Key']
          @Name = params['Name']
        end
      end

      # 插件授权配置
      class AuthConfig < TencentCloud::Common::AbstractModel
        # @param AuthType: <p>授权方式。</p><p>枚举值：</p><ul><li>0：无鉴权</li><li>1：API Key 鉴权</li><li>2：CAM 授权</li><li>3：OAuth 2.0 授权</li></ul>
        # @type AuthType: Integer
        # @param ApiKeyAuthConfig: <p>API Key授权配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiKeyAuthConfig: :class:`Tencentcloud::Adp.v20260520.models.ApiKeyAuthConfig`
        # @param CamAuthConfig: <p>CAM授权配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CamAuthConfig: :class:`Tencentcloud::Adp.v20260520.models.CamAuthConfig`
        # @param OAuthConfig: <p>OAuth2.0授权配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OAuthConfig: :class:`Tencentcloud::Adp.v20260520.models.OAuthConfig`
        # @param AccessKeyAuthConfig: <p>AccessKey授权配置</p>
        # @type AccessKeyAuthConfig: :class:`Tencentcloud::Adp.v20260520.models.AccessKeyAuthConfig`

        attr_accessor :AuthType, :ApiKeyAuthConfig, :CamAuthConfig, :OAuthConfig, :AccessKeyAuthConfig

        def initialize(authtype=nil, apikeyauthconfig=nil, camauthconfig=nil, oauthconfig=nil, accesskeyauthconfig=nil)
          @AuthType = authtype
          @ApiKeyAuthConfig = apikeyauthconfig
          @CamAuthConfig = camauthconfig
          @OAuthConfig = oauthconfig
          @AccessKeyAuthConfig = accesskeyauthconfig
        end

        def deserialize(params)
          @AuthType = params['AuthType']
          unless params['ApiKeyAuthConfig'].nil?
            @ApiKeyAuthConfig = ApiKeyAuthConfig.new
            @ApiKeyAuthConfig.deserialize(params['ApiKeyAuthConfig'])
          end
          unless params['CamAuthConfig'].nil?
            @CamAuthConfig = CamAuthConfig.new
            @CamAuthConfig.deserialize(params['CamAuthConfig'])
          end
          unless params['OAuthConfig'].nil?
            @OAuthConfig = OAuthConfig.new
            @OAuthConfig.deserialize(params['OAuthConfig'])
          end
          unless params['AccessKeyAuthConfig'].nil?
            @AccessKeyAuthConfig = AccessKeyAuthConfig.new
            @AccessKeyAuthConfig.deserialize(params['AccessKeyAuthConfig'])
          end
        end
      end

      # BackgroundImage 背景图片配置
      class BackgroundImage < TencentCloud::Common::AbstractModel
        # @param Brightness: 亮度值
        # @type Brightness: Integer
        # @param LandscapeImageUrl: 横图(pc)
        # @type LandscapeImageUrl: String
        # @param OriginalImageUrl: 原始图
        # @type OriginalImageUrl: String
        # @param PortraitImageUrl: 长图(手机)
        # @type PortraitImageUrl: String
        # @param ThemeColor: 主题色
        # @type ThemeColor: String

        attr_accessor :Brightness, :LandscapeImageUrl, :OriginalImageUrl, :PortraitImageUrl, :ThemeColor

        def initialize(brightness=nil, landscapeimageurl=nil, originalimageurl=nil, portraitimageurl=nil, themecolor=nil)
          @Brightness = brightness
          @LandscapeImageUrl = landscapeimageurl
          @OriginalImageUrl = originalimageurl
          @PortraitImageUrl = portraitimageurl
          @ThemeColor = themecolor
        end

        def deserialize(params)
          @Brightness = params['Brightness']
          @LandscapeImageUrl = params['LandscapeImageUrl']
          @OriginalImageUrl = params['OriginalImageUrl']
          @PortraitImageUrl = params['PortraitImageUrl']
          @ThemeColor = params['ThemeColor']
        end
      end

      # BasicBilling
      class BasicBilling < TencentCloud::Common::AbstractModel
        # @param BillingUnit: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>UNKNOW</td><td>0</td><td></td></tr><tr><td>TOKEN</td><td>1</td><td>按token</td></tr><tr><td>PAGE_COUNT</td><td>2</td><td>按页数</td></tr><tr><td>TIMES</td><td>3</td><td>按次数</td></tr><tr><td>TIMES_THOUSAND</td><td>4</td><td>按千次数</td></tr><tr><td>SECOND</td><td>5</td><td>按时长</td></tr><tr><td>CHARACTER</td><td>6</td><td>按字符数</td></tr><tr><td>CHARACTER_THOUSAND</td><td>7</td><td>按千字符数</td></tr><tr><td>SHEET</td><td>8</td><td>按张</td></tr><tr><td>NUMBER</td><td>9</td><td>按个数</td></tr></tbody></table>
        # @type BillingUnit: Integer
        # @param CashPrice: <p>现金价格</p><p>单位：元</p>
        # @type CashPrice: Float
        # @param PuPrice: <p>PU价格</p><p>单位：pu</p>
        # @type PuPrice: Float

        attr_accessor :BillingUnit, :CashPrice, :PuPrice

        def initialize(billingunit=nil, cashprice=nil, puprice=nil)
          @BillingUnit = billingunit
          @CashPrice = cashprice
          @PuPrice = puprice
        end

        def deserialize(params)
          @BillingUnit = params['BillingUnit']
          @CashPrice = params['CashPrice']
          @PuPrice = params['PuPrice']
        end
      end

      # BatchRunSummary
      class BatchRunSummary < TencentCloud::Common::AbstractModel
        # @param FailedCount: 	失败数量
        # @type FailedCount: Integer
        # @param SuccessCount: 	成功数量
        # @type SuccessCount: Integer
        # @param TotalCount: 总批次
        # @type TotalCount: Integer
        # @param FailedIndexList: 失败的下标
        # @type FailedIndexList: Array
        # @param JustCompletedIndexList: 	上一轮完成的批次
        # @type JustCompletedIndexList: Array
        # @param RunningIndexList: 运行中的下标
        # @type RunningIndexList: Array
        # @param SuccessIndexList: 成功的下标
        # @type SuccessIndexList: Array

        attr_accessor :FailedCount, :SuccessCount, :TotalCount, :FailedIndexList, :JustCompletedIndexList, :RunningIndexList, :SuccessIndexList

        def initialize(failedcount=nil, successcount=nil, totalcount=nil, failedindexlist=nil, justcompletedindexlist=nil, runningindexlist=nil, successindexlist=nil)
          @FailedCount = failedcount
          @SuccessCount = successcount
          @TotalCount = totalcount
          @FailedIndexList = failedindexlist
          @JustCompletedIndexList = justcompletedindexlist
          @RunningIndexList = runningindexlist
          @SuccessIndexList = successindexlist
        end

        def deserialize(params)
          @FailedCount = params['FailedCount']
          @SuccessCount = params['SuccessCount']
          @TotalCount = params['TotalCount']
          @FailedIndexList = params['FailedIndexList']
          @JustCompletedIndexList = params['JustCompletedIndexList']
          @RunningIndexList = params['RunningIndexList']
          @SuccessIndexList = params['SuccessIndexList']
        end
      end

      # BillingAttribute
      class BillingAttribute < TencentCloud::Common::AbstractModel
        # @param Name: <p>属性名称</p>
        # @type Name: String
        # @param Value: <p>属性值</p>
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

      # 知识库容量信息
      class ByteCapacity < TencentCloud::Common::AbstractModel
        # @param MaxCapacity: <p>最大容量</p>
        # @type MaxCapacity: String
        # @param ExceededInvalidCapacity: <p>超量失效容量</p>
        # @type ExceededInvalidCapacity: String
        # @param UsedCapacity: <p>已使用容量</p>
        # @type UsedCapacity: String

        attr_accessor :MaxCapacity, :ExceededInvalidCapacity, :UsedCapacity

        def initialize(maxcapacity=nil, exceededinvalidcapacity=nil, usedcapacity=nil)
          @MaxCapacity = maxcapacity
          @ExceededInvalidCapacity = exceededinvalidcapacity
          @UsedCapacity = usedcapacity
        end

        def deserialize(params)
          @MaxCapacity = params['MaxCapacity']
          @ExceededInvalidCapacity = params['ExceededInvalidCapacity']
          @UsedCapacity = params['UsedCapacity']
        end
      end

      # CallMCPTool请求参数结构体
      class CallMCPToolRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>能力边界：一次请求只能调该 plugin 上的工具</p>
        # @type PluginId: String
        # @param ThreadId: <p>agent-exec 侧 thread</p>
        # @type ThreadId: String
        # @param ToolName: <p>工具名，用于在 plugin 配置的 tool_list 中定位 tool_id</p>
        # @type ToolName: String
        # @param Arguments: <p>JSON：工具入参原文，原样透传给 MCP Server</p>
        # @type Arguments: String

        attr_accessor :PluginId, :ThreadId, :ToolName, :Arguments

        def initialize(pluginid=nil, threadid=nil, toolname=nil, arguments=nil)
          @PluginId = pluginid
          @ThreadId = threadid
          @ToolName = toolname
          @Arguments = arguments
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @ThreadId = params['ThreadId']
          @ToolName = params['ToolName']
          @Arguments = params['Arguments']
        end
      end

      # CallMCPTool返回参数结构体
      class CallMCPToolResponse < TencentCloud::Common::AbstractModel
        # @param Result: <p>JSON：完整 CallToolResult 原文，含 structuredContent / isError / _meta</p>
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

      # 调用来源
      class CallSource < TencentCloud::Common::AbstractModel
        # @param DeploymentUuid: <p>环境 UUID（来源于上报字段 channel_uuid）；公有云可为空，不能用 deployment_type 替代</p>
        # @type DeploymentUuid: String
        # @param SpaceId: <p>空间 ID</p>
        # @type SpaceId: String
        # @param SpaceName: <p>空间名称；空间不存在或查询失败时为空</p>
        # @type SpaceName: String
        # @param SubjectId: <p>调用主体 ID，含义由 subject_type 决定（如 app_id、kb_id 等）</p>
        # @type SubjectId: String
        # @param SubjectName: <p>调用主体名称</p>
        # @type SubjectName: String
        # @param SubjectType: <p>调用主体类型：APP/KB/WIDGET/OPEN_CLAW/KB_RECALL_TEST/WORKBENCH/MODEL_API</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>METRIC_SOURCE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>METRIC_SOURCE_TYPE_APP</td><td>1</td><td>应用开发</td></tr><tr><td>METRIC_SOURCE_TYPE_KB</td><td>2</td><td>知识库</td></tr><tr><td>METRIC_SOURCE_TYPE_WIDGET</td><td>3</td><td>Widget</td></tr><tr><td>METRIC_SOURCE_TYPE_OPEN_CLAW</td><td>4</td><td>ClawPro</td></tr><tr><td>METRIC_SOURCE_TYPE_KB_RECALL_TEST</td><td>5</td><td>知识库召回测试</td></tr><tr><td>METRIC_SOURCE_TYPE_WORKBENCH</td><td>6</td><td>智能工作台</td></tr><tr><td>METRIC_SOURCE_TYPE_MODEL_API</td><td>7</td><td>模型 API 调用</td></tr></tbody></table>
        # @type SubjectType: Integer

        attr_accessor :DeploymentUuid, :SpaceId, :SpaceName, :SubjectId, :SubjectName, :SubjectType

        def initialize(deploymentuuid=nil, spaceid=nil, spacename=nil, subjectid=nil, subjectname=nil, subjecttype=nil)
          @DeploymentUuid = deploymentuuid
          @SpaceId = spaceid
          @SpaceName = spacename
          @SubjectId = subjectid
          @SubjectName = subjectname
          @SubjectType = subjecttype
        end

        def deserialize(params)
          @DeploymentUuid = params['DeploymentUuid']
          @SpaceId = params['SpaceId']
          @SpaceName = params['SpaceName']
          @SubjectId = params['SubjectId']
          @SubjectName = params['SubjectName']
          @SubjectType = params['SubjectType']
        end
      end

      # 回调配置
      class CallbackConfig < TencentCloud::Common::AbstractModel
        # @param CallbackAesKey: <p>回调AESKey</p>
        # @type CallbackAesKey: String
        # @param CallbackToken: <p>回调Token</p>
        # @type CallbackToken: String
        # @param CallbackUrl: <p>回调URL</p>
        # @type CallbackUrl: String

        attr_accessor :CallbackAesKey, :CallbackToken, :CallbackUrl

        def initialize(callbackaeskey=nil, callbacktoken=nil, callbackurl=nil)
          @CallbackAesKey = callbackaeskey
          @CallbackToken = callbacktoken
          @CallbackUrl = callbackurl
        end

        def deserialize(params)
          @CallbackAesKey = params['CallbackAesKey']
          @CallbackToken = params['CallbackToken']
          @CallbackUrl = params['CallbackUrl']
        end
      end

      # CAM授权信息
      class CamAuthConfig < TencentCloud::Common::AbstractModel
        # @param RoleName: <p>角色名称</p>
        # @type RoleName: String
        # @param KeyLocation: <p>密钥位置 HEADER/QUERY</p><p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 | 头鉴权 |<br>| 1 | 请求信息鉴权 |</p>
        # @type KeyLocation: Integer
        # @param SecretIdName: <p>SecretId字段名称</p>
        # @type SecretIdName: String
        # @param SecretKeyName: <p>SecretKey字段名称</p>
        # @type SecretKeyName: String
        # @param ParamList: <p>CAM Access Key 字段配置</p>
        # @type ParamList: Array
        # @param SupportRoleAuth: <p>是否支持CAM角色授权</p>
        # @type SupportRoleAuth: Boolean

        attr_accessor :RoleName, :KeyLocation, :SecretIdName, :SecretKeyName, :ParamList, :SupportRoleAuth

        def initialize(rolename=nil, keylocation=nil, secretidname=nil, secretkeyname=nil, paramlist=nil, supportroleauth=nil)
          @RoleName = rolename
          @KeyLocation = keylocation
          @SecretIdName = secretidname
          @SecretKeyName = secretkeyname
          @ParamList = paramlist
          @SupportRoleAuth = supportroleauth
        end

        def deserialize(params)
          @RoleName = params['RoleName']
          @KeyLocation = params['KeyLocation']
          @SecretIdName = params['SecretIdName']
          @SecretKeyName = params['SecretKeyName']
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              accesskeyparamconfig_tmp = AccessKeyParamConfig.new
              accesskeyparamconfig_tmp.deserialize(i)
              @ParamList << accesskeyparamconfig_tmp
            end
          end
          @SupportRoleAuth = params['SupportRoleAuth']
        end
      end

      # 分类可修改字段集合（配合 update_mask 使用）
      class CategoryModifyFields < TencentCloud::Common::AbstractModel
        # @param Name: <p>分类名</p>
        # @type Name: String

        attr_accessor :Name

        def initialize(name=nil)
          @Name = name
        end

        def deserialize(params)
          @Name = params['Name']
        end
      end

      # 分类路径信息
      class CategoryPath < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>分类 ID</p>
        # @type CategoryId: String
        # @param CategoryIdPath: <p>从根节点开始的路径分类 ID 列表</p>
        # @type CategoryIdPath: Array
        # @param CategoryNamePath: <p>从根节点开始的路径分类名称列表</p>
        # @type CategoryNamePath: Array

        attr_accessor :CategoryId, :CategoryIdPath, :CategoryNamePath

        def initialize(categoryid=nil, categoryidpath=nil, categorynamepath=nil)
          @CategoryId = categoryid
          @CategoryIdPath = categoryidpath
          @CategoryNamePath = categorynamepath
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @CategoryIdPath = params['CategoryIdPath']
          @CategoryNamePath = params['CategoryNamePath']
        end
      end

      # CategoryPermission
      class CategoryPermission < TencentCloud::Common::AbstractModel
        # @param CanAdd: <p>当前用户是否可新增子分类</p>
        # @type CanAdd: Boolean
        # @param CanDelete: <p>当前用户是否可删除该分类</p>
        # @type CanDelete: Boolean
        # @param CanEdit: <p>当前用户是否可编辑该分类</p>
        # @type CanEdit: Boolean

        attr_accessor :CanAdd, :CanDelete, :CanEdit

        def initialize(canadd=nil, candelete=nil, canedit=nil)
          @CanAdd = canadd
          @CanDelete = candelete
          @CanEdit = canedit
        end

        def deserialize(params)
          @CanAdd = params['CanAdd']
          @CanDelete = params['CanDelete']
          @CanEdit = params['CanEdit']
        end
      end

      # 渠道信息
      class Channel < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>渠道ID</p>
        # @type ChannelId: String
        # @param ChannelStatus: <p>渠道状态（仅B端）：1-未发布，2-运行中，3-已下线（与ConnectStatus互斥）</p>
        # @type ChannelStatus: Integer
        # @param ConnectStatus: <p>连接状态（仅C端）：1-初始，2-连接成功，3-连接失败（与ChannelStatus互斥）</p>
        # @type ConnectStatus: Integer
        # @param CreateTime: <p>创建时间（Unix秒）</p>
        # @type CreateTime: String
        # @param Spec: <p>渠道规格</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.ChannelSpec`
        # @param UpdateTime: <p>更新时间（Unix秒）</p>
        # @type UpdateTime: String
        # @param Updater: <p>最后更新人</p>
        # @type Updater: String

        attr_accessor :ChannelId, :ChannelStatus, :ConnectStatus, :CreateTime, :Spec, :UpdateTime, :Updater

        def initialize(channelid=nil, channelstatus=nil, connectstatus=nil, createtime=nil, spec=nil, updatetime=nil, updater=nil)
          @ChannelId = channelid
          @ChannelStatus = channelstatus
          @ConnectStatus = connectstatus
          @CreateTime = createtime
          @Spec = spec
          @UpdateTime = updatetime
          @Updater = updater
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ChannelStatus = params['ChannelStatus']
          @ConnectStatus = params['ConnectStatus']
          @CreateTime = params['CreateTime']
          unless params['Spec'].nil?
            @Spec = ChannelSpec.new
            @Spec.deserialize(params['Spec'])
          end
          @UpdateTime = params['UpdateTime']
          @Updater = params['Updater']
        end
      end

      # 渠道规格（聚合场景/类型/名称/备注/配置）
      class ChannelSpec < TencentCloud::Common::AbstractModel
        # @param ChannelName: <p>渠道名称</p>
        # @type ChannelName: String
        # @param ChannelType: <p>渠道类型，详见ChannelType枚举</p><p>枚举值：</p><ul><li>10000： 微信服务号(Wechat)</li><li>10002： 企微应用(WeComApp)</li><li>10004： 微信客服(WechatCustomerService)</li><li>10009： 企微智能机器人(WeComRobot)</li><li>10013： 钉钉机器人(DingTalk)</li><li>10014： 企微智能机器人WebSocket(WeComRobot)</li><li>10015： 微信ClawBot(WechatClawBot)</li><li>10011： LINE(Line)</li><li>10012： Telegram(Telegram)</li><li>10016： 飞书机器人(Lark) </li></ul><p>C端场景（Scene=1时）只支持10014和10015</p>
        # @type ChannelType: Integer
        # @param Description: <p>备注</p>
        # @type Description: String
        # @param DingTalk: <p>钉钉机器人配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DingTalk: :class:`Tencentcloud::Adp.v20260520.models.DingTalkChannelConfig`
        # @param Lark: <p>飞书机器人配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Lark: :class:`Tencentcloud::Adp.v20260520.models.LarkChannelConfig`
        # @param Line: <p>LINE配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Line: :class:`Tencentcloud::Adp.v20260520.models.LineChannelConfig`
        # @param Scene: <p>渠道场景：0-B端场景，1-C端场景</p>
        # @type Scene: Integer
        # @param Telegram: <p>Telegram配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Telegram: :class:`Tencentcloud::Adp.v20260520.models.TelegramChannelConfig`
        # @param UserAgent: <p>归属用户+Agent运行态标识（C端）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserAgent: :class:`Tencentcloud::Adp.v20260520.models.UserAgentReference`
        # @param Wechat: <p>微信公众号/小程序配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Wechat: :class:`Tencentcloud::Adp.v20260520.models.WechatChannelConfig`
        # @param WechatClawBot: <p>微信ClawBot配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WechatClawBot: :class:`Tencentcloud::Adp.v20260520.models.WechatClawBotChannelConfig`
        # @param WechatCustomerService: <p>微信客服配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WechatCustomerService: :class:`Tencentcloud::Adp.v20260520.models.WechatCustomerServiceChannelConfig`
        # @param WecomApp: <p>企微应用配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WecomApp: :class:`Tencentcloud::Adp.v20260520.models.WecomAppChannelConfig`
        # @param WecomRobot: <p>企微机器人配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WecomRobot: :class:`Tencentcloud::Adp.v20260520.models.WecomRobotChannelConfig`
        # @param ShareGroupConversation: <p>共享群聊会话</p><p>false不共享群聊会话; true共享群聊会话</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShareGroupConversation: Boolean
        # @param IsDebug: <p>是否调试态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsDebug: Boolean

        attr_accessor :ChannelName, :ChannelType, :Description, :DingTalk, :Lark, :Line, :Scene, :Telegram, :UserAgent, :Wechat, :WechatClawBot, :WechatCustomerService, :WecomApp, :WecomRobot, :ShareGroupConversation, :IsDebug

        def initialize(channelname=nil, channeltype=nil, description=nil, dingtalk=nil, lark=nil, line=nil, scene=nil, telegram=nil, useragent=nil, wechat=nil, wechatclawbot=nil, wechatcustomerservice=nil, wecomapp=nil, wecomrobot=nil, sharegroupconversation=nil, isdebug=nil)
          @ChannelName = channelname
          @ChannelType = channeltype
          @Description = description
          @DingTalk = dingtalk
          @Lark = lark
          @Line = line
          @Scene = scene
          @Telegram = telegram
          @UserAgent = useragent
          @Wechat = wechat
          @WechatClawBot = wechatclawbot
          @WechatCustomerService = wechatcustomerservice
          @WecomApp = wecomapp
          @WecomRobot = wecomrobot
          @ShareGroupConversation = sharegroupconversation
          @IsDebug = isdebug
        end

        def deserialize(params)
          @ChannelName = params['ChannelName']
          @ChannelType = params['ChannelType']
          @Description = params['Description']
          unless params['DingTalk'].nil?
            @DingTalk = DingTalkChannelConfig.new
            @DingTalk.deserialize(params['DingTalk'])
          end
          unless params['Lark'].nil?
            @Lark = LarkChannelConfig.new
            @Lark.deserialize(params['Lark'])
          end
          unless params['Line'].nil?
            @Line = LineChannelConfig.new
            @Line.deserialize(params['Line'])
          end
          @Scene = params['Scene']
          unless params['Telegram'].nil?
            @Telegram = TelegramChannelConfig.new
            @Telegram.deserialize(params['Telegram'])
          end
          unless params['UserAgent'].nil?
            @UserAgent = UserAgentReference.new
            @UserAgent.deserialize(params['UserAgent'])
          end
          unless params['Wechat'].nil?
            @Wechat = WechatChannelConfig.new
            @Wechat.deserialize(params['Wechat'])
          end
          unless params['WechatClawBot'].nil?
            @WechatClawBot = WechatClawBotChannelConfig.new
            @WechatClawBot.deserialize(params['WechatClawBot'])
          end
          unless params['WechatCustomerService'].nil?
            @WechatCustomerService = WechatCustomerServiceChannelConfig.new
            @WechatCustomerService.deserialize(params['WechatCustomerService'])
          end
          unless params['WecomApp'].nil?
            @WecomApp = WecomAppChannelConfig.new
            @WecomApp.deserialize(params['WecomApp'])
          end
          unless params['WecomRobot'].nil?
            @WecomRobot = WecomRobotChannelConfig.new
            @WecomRobot.deserialize(params['WecomRobot'])
          end
          @ShareGroupConversation = params['ShareGroupConversation']
          @IsDebug = params['IsDebug']
        end
      end

      # 知识库容量信息
      class CharacterSize < TencentCloud::Common::AbstractModel
        # @param MaxCharSize: <p>最大字符数</p>
        # @type MaxCharSize: String
        # @param OverCharSize: <p>超量字符数</p>
        # @type OverCharSize: String
        # @param UsedCharSize: <p>已用字符数</p>
        # @type UsedCharSize: String

        attr_accessor :MaxCharSize, :OverCharSize, :UsedCharSize

        def initialize(maxcharsize=nil, overcharsize=nil, usedcharsize=nil)
          @MaxCharSize = maxcharsize
          @OverCharSize = overcharsize
          @UsedCharSize = usedcharsize
        end

        def deserialize(params)
          @MaxCharSize = params['MaxCharSize']
          @OverCharSize = params['OverCharSize']
          @UsedCharSize = params['UsedCharSize']
        end
      end

      # CheckLabel请求参数结构体
      class CheckLabelRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param TermList: <p>待校验的标准词列表（数量：1~100）</p>
        # @type TermList: Array
        # @param LabelId: <p>标签 ID（在指定标签下校验标准词唯一性）</p>
        # @type LabelId: String

        attr_accessor :KbId, :TermList, :LabelId

        def initialize(kbid=nil, termlist=nil, labelid=nil)
          @KbId = kbid
          @TermList = termlist
          @LabelId = labelid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @TermList = params['TermList']
          @LabelId = params['LabelId']
        end
      end

      # CheckLabel返回参数结构体
      class CheckLabelResponse < TencentCloud::Common::AbstractModel
        # @param CheckList: <p>校验结果列表</p>
        # @type CheckList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CheckList, :RequestId

        def initialize(checklist=nil, requestid=nil)
          @CheckList = checklist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CheckList'].nil?
            @CheckList = []
            params['CheckList'].each do |i|
              labeltermcheckresult_tmp = LabelTermCheckResult.new
              labeltermcheckresult_tmp.deserialize(i)
              @CheckList << labeltermcheckresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 通用校验结果
      class CheckResult < TencentCloud::Common::AbstractModel
        # @param Passed: 是否通过校验
        # @type Passed: Boolean
        # @param Reason: 失败原因（passed=false 时填充）
        # @type Reason: String

        attr_accessor :Passed, :Reason

        def initialize(passed=nil, reason=nil)
          @Passed = passed
          @Reason = reason
        end

        def deserialize(params)
          @Passed = params['Passed']
          @Reason = params['Reason']
        end
      end

      # ClawAgent Agent团队协作配置
      class ClawAgentAgentTeamConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启Agent团队协作</p>
        # @type Enabled: Boolean
        # @param PromptContent: <p>prompt内容</p>
        # @type PromptContent: String

        attr_accessor :Enabled, :PromptContent

        def initialize(enabled=nil, promptcontent=nil)
          @Enabled = enabled
          @PromptContent = promptcontent
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @PromptContent = params['PromptContent']
        end
      end

      # 渠道上下文超时清空配置
      class ClawAgentChannelContextTimeoutConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启渠道上下文超时清空</p>
        # @type Enabled: Boolean
        # @param TimeoutHour: <p>渠道上下文超时时长</p><p>取值范围：[1, 99]</p>
        # @type TimeoutHour: Integer

        attr_accessor :Enabled, :TimeoutHour

        def initialize(enabled=nil, timeouthour=nil)
          @Enabled = enabled
          @TimeoutHour = timeouthour
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @TimeoutHour = params['TimeoutHour']
        end
      end

      # ClawAgent配置
      class ClawAgentConfig < TencentCloud::Common::AbstractModel
        # @param AgentTeamConfig: <p>Agent团队协作配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentTeamConfig: :class:`Tencentcloud::Adp.v20260520.models.ClawAgentAgentTeamConfig`
        # @param LongMemoryConfig: <p>长期记忆配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LongMemoryConfig: :class:`Tencentcloud::Adp.v20260520.models.ClawAgentLongMemoryConfig`
        # @param ChannelContextTimeoutConfig: <p>渠道上下文超时清空配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelContextTimeoutConfig: :class:`Tencentcloud::Adp.v20260520.models.ClawAgentChannelContextTimeoutConfig`

        attr_accessor :AgentTeamConfig, :LongMemoryConfig, :ChannelContextTimeoutConfig

        def initialize(agentteamconfig=nil, longmemoryconfig=nil, channelcontexttimeoutconfig=nil)
          @AgentTeamConfig = agentteamconfig
          @LongMemoryConfig = longmemoryconfig
          @ChannelContextTimeoutConfig = channelcontexttimeoutconfig
        end

        def deserialize(params)
          unless params['AgentTeamConfig'].nil?
            @AgentTeamConfig = ClawAgentAgentTeamConfig.new
            @AgentTeamConfig.deserialize(params['AgentTeamConfig'])
          end
          unless params['LongMemoryConfig'].nil?
            @LongMemoryConfig = ClawAgentLongMemoryConfig.new
            @LongMemoryConfig.deserialize(params['LongMemoryConfig'])
          end
          unless params['ChannelContextTimeoutConfig'].nil?
            @ChannelContextTimeoutConfig = ClawAgentChannelContextTimeoutConfig.new
            @ChannelContextTimeoutConfig.deserialize(params['ChannelContextTimeoutConfig'])
          end
        end
      end

      # ClawAgent长期记忆配置
      class ClawAgentLongMemoryConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启长期记忆</p>
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # CodeToolConfig
      class CodeToolConfig < TencentCloud::Common::AbstractModel
        # @param Code: <p>代码</p>
        # @type Code: String
        # @param Example: <p>示例</p>
        # @type Example: :class:`Tencentcloud::Adp.v20260520.models.ToolExample`
        # @param Inputs: <p>输入参数</p>
        # @type Inputs: Array
        # @param Outputs: <p>输出参数</p>
        # @type Outputs: Array

        attr_accessor :Code, :Example, :Inputs, :Outputs

        def initialize(code=nil, example=nil, inputs=nil, outputs=nil)
          @Code = code
          @Example = example
          @Inputs = inputs
          @Outputs = outputs
        end

        def deserialize(params)
          @Code = params['Code']
          unless params['Example'].nil?
            @Example = ToolExample.new
            @Example.deserialize(params['Example'])
          end
          unless params['Inputs'].nil?
            @Inputs = []
            params['Inputs'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Inputs << requestparam_tmp
            end
          end
          unless params['Outputs'].nil?
            @Outputs = []
            params['Outputs'].each do |i|
              responseparam_tmp = ResponseParam.new
              responseparam_tmp.deserialize(i)
              @Outputs << responseparam_tmp
            end
          end
        end
      end

      # 消息斜杠命令
      class CommandExecutionInfo < TencentCloud::Common::AbstractModel
        # @param Args: <p>命令参数；一期为空</p>
        # @type Args: String
        # @param Name: <p>命令名，一期仅支持 goal</p>
        # @type Name: String
        # @param Status: <p>命令执行状态</p><p>枚举值：</p><ul><li>0： 未指定</li><li>1： 执行中：创建目标后进入执行状态</li><li>2： 已暂停：用户停止生成</li><li>3： 已完成：模型标记目标已达成</li><li>4： 已阻塞：模型标记遇到阻塞或系统熔断</li><li>5： 预算耗尽：执行步数预算耗尽</li><li>6： 失败：Run 执行出错或被审核中断</li></ul>
        # @type Status: Integer
        # @param Reason: <p>命令结束原因</p>
        # @type Reason: String
        # @param Round: <p>命令运行步数</p>
        # @type Round: Integer
        # @param StartTime: <p>命令开始时间（毫秒级时间戳）</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type StartTime: String
        # @param EndTime: <p>命令结束时间（毫秒级时间戳）</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type EndTime: String
        # @param ElapsedMs: <p>命令耗时（毫秒）</p>
        # @type ElapsedMs: String

        attr_accessor :Args, :Name, :Status, :Reason, :Round, :StartTime, :EndTime, :ElapsedMs

        def initialize(args=nil, name=nil, status=nil, reason=nil, round=nil, starttime=nil, endtime=nil, elapsedms=nil)
          @Args = args
          @Name = name
          @Status = status
          @Reason = reason
          @Round = round
          @StartTime = starttime
          @EndTime = endtime
          @ElapsedMs = elapsedms
        end

        def deserialize(params)
          @Args = params['Args']
          @Name = params['Name']
          @Status = params['Status']
          @Reason = params['Reason']
          @Round = params['Round']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ElapsedMs = params['ElapsedMs']
        end
      end

      # ComplexBilling
      class ComplexBilling < TencentCloud::Common::AbstractModel
        # @param ComplexList: <p>复合计费列表</p>
        # @type ComplexList: Array

        attr_accessor :ComplexList

        def initialize(complexlist=nil)
          @ComplexList = complexlist
        end

        def deserialize(params)
          unless params['ComplexList'].nil?
            @ComplexList = []
            params['ComplexList'].each do |i|
              complexbillingitem_tmp = ComplexBillingItem.new
              complexbillingitem_tmp.deserialize(i)
              @ComplexList << complexbillingitem_tmp
            end
          end
        end
      end

      # ComplexBillingItem
      class ComplexBillingItem < TencentCloud::Common::AbstractModel
        # @param BillingAttributeList: <p>复合计费维度信息</p>
        # @type BillingAttributeList: Array
        # @param BillingUnit: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>UNKNOW</td><td>0</td><td></td></tr><tr><td>TOKEN</td><td>1</td><td>按token</td></tr><tr><td>PAGE_COUNT</td><td>2</td><td>按页数</td></tr><tr><td>TIMES</td><td>3</td><td>按次数</td></tr><tr><td>TIMES_THOUSAND</td><td>4</td><td>按千次数</td></tr><tr><td>SECOND</td><td>5</td><td>按时长</td></tr><tr><td>CHARACTER</td><td>6</td><td>按字符数</td></tr><tr><td>CHARACTER_THOUSAND</td><td>7</td><td>按千字符数</td></tr><tr><td>SHEET</td><td>8</td><td>按张</td></tr><tr><td>NUMBER</td><td>9</td><td>按个数</td></tr></tbody></table>
        # @type BillingUnit: Integer
        # @param CashPrice: <p>现金价格</p><p>单位：元</p>
        # @type CashPrice: Float
        # @param PuPrice: <p>pu价格</p><p>单位：pu</p>
        # @type PuPrice: Float

        attr_accessor :BillingAttributeList, :BillingUnit, :CashPrice, :PuPrice

        def initialize(billingattributelist=nil, billingunit=nil, cashprice=nil, puprice=nil)
          @BillingAttributeList = billingattributelist
          @BillingUnit = billingunit
          @CashPrice = cashprice
          @PuPrice = puprice
        end

        def deserialize(params)
          unless params['BillingAttributeList'].nil?
            @BillingAttributeList = []
            params['BillingAttributeList'].each do |i|
              billingattribute_tmp = BillingAttribute.new
              billingattribute_tmp.deserialize(i)
              @BillingAttributeList << billingattribute_tmp
            end
          end
          @BillingUnit = params['BillingUnit']
          @CashPrice = params['CashPrice']
          @PuPrice = params['PuPrice']
        end
      end

      # 并发超限明细
      class ConcurrencyLimitDetail < TencentCloud::Common::AbstractModel
        # @param CallSource: <p>调用来源（subject_type 决定 subject_id/subject_name 的含义，如 APP 时 subject_id=app_id、subject_name=app_name）</p>
        # @type CallSource: :class:`Tencentcloud::Adp.v20260520.models.CallSource`
        # @param EventTime: <p>超限发生时间（Unix秒）</p>
        # @type EventTime: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param RequestQuery: <p>请求内容（用户请求的原始查询文本）</p>
        # @type RequestQuery: String
        # @param SpaceId: <p>空间 ID</p>
        # @type SpaceId: String

        attr_accessor :CallSource, :EventTime, :ModelName, :RequestQuery, :SpaceId

        def initialize(callsource=nil, eventtime=nil, modelname=nil, requestquery=nil, spaceid=nil)
          @CallSource = callsource
          @EventTime = eventtime
          @ModelName = modelname
          @RequestQuery = requestquery
          @SpaceId = spaceid
        end

        def deserialize(params)
          unless params['CallSource'].nil?
            @CallSource = CallSource.new
            @CallSource.deserialize(params['CallSource'])
          end
          @EventTime = params['EventTime']
          @ModelName = params['ModelName']
          @RequestQuery = params['RequestQuery']
          @SpaceId = params['SpaceId']
        end
      end

      # 冲突 QA（冲突组中的单条 QA 快照）
      class ConflictQA < TencentCloud::Common::AbstractModel
        # @param Answer: <p>答案</p>
        # @type Answer: String
        # @param EffectiveDomain: <p>知识生效作用域：1=停用，2=仅开发域，3=仅发布域，4=全域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param FileName: <p>关联文档名称</p>
        # @type FileName: String
        # @param FileType: <p>关联文档类型</p>
        # @type FileType: String
        # @param QaId: <p>QA ID</p>
        # @type QaId: String
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param SourceType: <p>来源类型：1=文档生成，2=批量导入，3=手动录入<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>QA_SOURCE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>QA_SOURCE_TYPE_DOC</td><td>1</td><td>文档生成</td></tr><tr><td>QA_SOURCE_TYPE_BATCH_IMPORT</td><td>2</td><td>批量导入</td></tr><tr><td>QA_SOURCE_TYPE_MANUAL</td><td>3</td><td>手动录入</td></tr></tbody></table></p>
        # @type SourceType: Integer
        # @param UpdateTime: <p>更新时间（Unix 秒，用于排序判断新旧）</p>
        # @type UpdateTime: String

        attr_accessor :Answer, :EffectiveDomain, :FileName, :FileType, :QaId, :Question, :SourceType, :UpdateTime

        def initialize(answer=nil, effectivedomain=nil, filename=nil, filetype=nil, qaid=nil, question=nil, sourcetype=nil, updatetime=nil)
          @Answer = answer
          @EffectiveDomain = effectivedomain
          @FileName = filename
          @FileType = filetype
          @QaId = qaid
          @Question = question
          @SourceType = sourcetype
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Answer = params['Answer']
          @EffectiveDomain = params['EffectiveDomain']
          @FileName = params['FileName']
          @FileType = params['FileType']
          @QaId = params['QaId']
          @Question = params['Question']
          @SourceType = params['SourceType']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 冲突问摘要信息
      class ConflictQASummary < TencentCloud::Common::AbstractModel
        # @param ConflictGroupId: <p>冲突组 ID</p>
        # @type ConflictGroupId: String

        attr_accessor :ConflictGroupId

        def initialize(conflictgroupid=nil)
          @ConflictGroupId = conflictgroupid
        end

        def deserialize(params)
          @ConflictGroupId = params['ConflictGroupId']
        end
      end

      # 连接器知识范围
      class ConnectorKnowledgeScope < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否启用知识范围</p>
        # @type Enabled: Boolean
        # @param ResourceList: <p>已选资源列表，Enabled 为 true 时至少 1 项</p>
        # @type ResourceList: Array

        attr_accessor :Enabled, :ResourceList

        def initialize(enabled=nil, resourcelist=nil)
          @Enabled = enabled
          @ResourceList = resourcelist
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          unless params['ResourceList'].nil?
            @ResourceList = []
            params['ResourceList'].each do |i|
              connectorresource_tmp = ConnectorResource.new
              connectorresource_tmp.deserialize(i)
              @ResourceList << connectorresource_tmp
            end
          end
        end
      end

      # 连接器资源及上级链
      class ConnectorResource < TencentCloud::Common::AbstractModel
        # @param Type: <p>资源类型</p><p>枚举值：</p><ul><li>1： 空间（乐享知识库）</li><li>2： 文件夹</li><li>3： 文档或文件</li><li>4： 团队</li></ul>
        # @type Type: Integer
        # @param ResourceId: <p>连接器侧资源 ID</p>
        # @type ResourceId: String
        # @param Name: <p>资源名称快照</p>
        # @type Name: String
        # @param AncestorList: <p>祖先链快照，自顶向下且不含自身，最多 100 项；顶层资源为空。</p>
        # @type AncestorList: Array

        attr_accessor :Type, :ResourceId, :Name, :AncestorList

        def initialize(type=nil, resourceid=nil, name=nil, ancestorlist=nil)
          @Type = type
          @ResourceId = resourceid
          @Name = name
          @AncestorList = ancestorlist
        end

        def deserialize(params)
          @Type = params['Type']
          @ResourceId = params['ResourceId']
          @Name = params['Name']
          unless params['AncestorList'].nil?
            @AncestorList = []
            params['AncestorList'].each do |i|
              connectorresourceref_tmp = ConnectorResourceRef.new
              connectorresourceref_tmp.deserialize(i)
              @AncestorList << connectorresourceref_tmp
            end
          end
        end
      end

      # <p>连接器资源引用</p>
      class ConnectorResourceRef < TencentCloud::Common::AbstractModel
        # @param ResourceId: <p>连接器侧资源 ID</p>
        # @type ResourceId: String
        # @param Type: <p>资源类型：1-空间（乐享知识库），2-文件夹，3-文档或文件，4-团队；0 无效。</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CONNECTOR_RESOURCE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定，不允许用于资源引用</td></tr><tr><td>CONNECTOR_RESOURCE_TYPE_WORKSPACE</td><td>1</td><td>空间；乐享个人知识库和团队知识库均为此类型</td></tr><tr><td>CONNECTOR_RESOURCE_TYPE_FOLDER</td><td>2</td><td>文件夹</td></tr><tr><td>CONNECTOR_RESOURCE_TYPE_DOC</td><td>3</td><td>文档或文件</td></tr><tr><td>CONNECTOR_RESOURCE_TYPE_GROUP</td><td>4</td><td>团队或群组</td></tr></tbody></table>
        # @type Type: Integer
        # @param Name: <p>资源名称；请求中选填，不参与资源定位。</p>
        # @type Name: String

        attr_accessor :ResourceId, :Type, :Name

        def initialize(resourceid=nil, type=nil, name=nil)
          @ResourceId = resourceid
          @Type = type
          @Name = name
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @Type = params['Type']
          @Name = params['Name']
        end
      end

      # 消耗分类
      class ConsumptionClassification < TencentCloud::Common::AbstractModel
        # @param ConsumptionScene: <p>消耗场景（如推理/训练/评测等）</p>
        # @type ConsumptionScene: String
        # @param ConsumptionTarget: <p>消耗目标（如具体模型名/插件名/平台功能名）</p>
        # @type ConsumptionTarget: String
        # @param ConsumptionType: <p>消耗类型，取值集合由业务方定义（如 model/plugin/platform 等）</p>
        # @type ConsumptionType: String
        # @param PackageName: <p>套餐包名称</p>
        # @type PackageName: String

        attr_accessor :ConsumptionScene, :ConsumptionTarget, :ConsumptionType, :PackageName

        def initialize(consumptionscene=nil, consumptiontarget=nil, consumptiontype=nil, packagename=nil)
          @ConsumptionScene = consumptionscene
          @ConsumptionTarget = consumptiontarget
          @ConsumptionType = consumptiontype
          @PackageName = packagename
        end

        def deserialize(params)
          @ConsumptionScene = params['ConsumptionScene']
          @ConsumptionTarget = params['ConsumptionTarget']
          @ConsumptionType = params['ConsumptionType']
          @PackageName = params['PackageName']
        end
      end

      # 资源消耗明细
      class ConsumptionDetail < TencentCloud::Common::AbstractModel
        # @param Classification: <p>消耗分类（类型/目标/场景/套餐包）</p>
        # @type Classification: :class:`Tencentcloud::Adp.v20260520.models.ConsumptionClassification`
        # @param EventTime: <p>消耗发生时间，Unix 秒</p>
        # @type EventTime: String
        # @param MetricSourceType: <p>用量来源类型</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>METRIC_SOURCE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>METRIC_SOURCE_TYPE_APP</td><td>1</td><td>应用开发</td></tr><tr><td>METRIC_SOURCE_TYPE_KB</td><td>2</td><td>知识库</td></tr><tr><td>METRIC_SOURCE_TYPE_WIDGET</td><td>3</td><td>Widget</td></tr><tr><td>METRIC_SOURCE_TYPE_OPEN_CLAW</td><td>4</td><td>ClawPro</td></tr><tr><td>METRIC_SOURCE_TYPE_KB_RECALL_TEST</td><td>5</td><td>知识库召回测试</td></tr><tr><td>METRIC_SOURCE_TYPE_WORKBENCH</td><td>6</td><td>智能工作台</td></tr><tr><td>METRIC_SOURCE_TYPE_MODEL_API</td><td>7</td><td>模型 API 调用</td></tr></tbody></table>
        # @type MetricSourceType: Integer
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param SpaceName: <p>空间名称</p>
        # @type SpaceName: String
        # @param Usage: <p>消耗用量（数值/单位/PU 消耗）</p>
        # @type Usage: :class:`Tencentcloud::Adp.v20260520.models.ConsumptionUsage`
        # @param UserName: <p>用户名称</p>
        # @type UserName: String
        # @param SpaceId: <p>明细所属空间 ID，无空间归属时为空</p>
        # @type SpaceId: String
        # @param ResourceId: <p>明细对应的原始资源 ID，无资源归属时为空</p>
        # @type ResourceId: String

        attr_accessor :Classification, :EventTime, :MetricSourceType, :Name, :SpaceName, :Usage, :UserName, :SpaceId, :ResourceId

        def initialize(classification=nil, eventtime=nil, metricsourcetype=nil, name=nil, spacename=nil, usage=nil, username=nil, spaceid=nil, resourceid=nil)
          @Classification = classification
          @EventTime = eventtime
          @MetricSourceType = metricsourcetype
          @Name = name
          @SpaceName = spacename
          @Usage = usage
          @UserName = username
          @SpaceId = spaceid
          @ResourceId = resourceid
        end

        def deserialize(params)
          unless params['Classification'].nil?
            @Classification = ConsumptionClassification.new
            @Classification.deserialize(params['Classification'])
          end
          @EventTime = params['EventTime']
          @MetricSourceType = params['MetricSourceType']
          @Name = params['Name']
          @SpaceName = params['SpaceName']
          unless params['Usage'].nil?
            @Usage = ConsumptionUsage.new
            @Usage.deserialize(params['Usage'])
          end
          @UserName = params['UserName']
          @SpaceId = params['SpaceId']
          @ResourceId = params['ResourceId']
        end
      end

      # 消耗用量
      class ConsumptionUsage < TencentCloud::Common::AbstractModel
        # @param ConsumptionPU: <p>消耗PU</p>
        # @type ConsumptionPU: Float
        # @param Usage: <p>用量数值</p>
        # @type Usage: Float
        # @param UsageUnit: <p>用量单位，枚举值 DosageUnit</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOSAGE_UNIT_TOKEN</td><td>0</td><td>token（默认）</td></tr><tr><td>DOSAGE_UNIT_PAGE_COUNT</td><td>1</td><td>page_count（页数）</td></tr><tr><td>DOSAGE_UNIT_TIMES</td><td>2</td><td>times（次数）</td></tr><tr><td>DOSAGE_UNIT_SECOND</td><td>3</td><td>second（秒）</td></tr><tr><td>DOSAGE_UNIT_ITEM</td><td>4</td><td>item（条）</td></tr><tr><td>DOSAGE_UNIT_SHEET</td><td>5</td><td>sheet（张）</td></tr><tr><td>DOSAGE_UNIT_CHARACTER</td><td>6</td><td>character（字符）</td></tr><tr><td>DOSAGE_UNIT_GB</td><td>7</td><td>GB</td></tr><tr><td>DOSAGE_UNIT_NUMBER</td><td>8</td><td>number（个数）</td></tr><tr><td>DOSAGE_UNIT_MILL_SECOND</td><td>9</td><td>mill_second（毫秒）</td></tr></tbody></table>
        # @type UsageUnit: Integer

        attr_accessor :ConsumptionPU, :Usage, :UsageUnit

        def initialize(consumptionpu=nil, usage=nil, usageunit=nil)
          @ConsumptionPU = consumptionpu
          @Usage = usage
          @UsageUnit = usageunit
        end

        def deserialize(params)
          @ConsumptionPU = params['ConsumptionPU']
          @Usage = params['Usage']
          @UsageUnit = params['UsageUnit']
        end
      end

      # 内容过滤配置（图片名称正则/最小宽高），缺省时不启用过滤
      class ContentFilter < TencentCloud::Common::AbstractModel
        # @param ImageMinHeight: 图片最小高度（像素），小于则过滤；<=0 表示不启用
        # @type ImageMinHeight: Integer
        # @param ImageMinWidth: 图片最小宽度（像素），小于则过滤；<=0 表示不启用
        # @type ImageMinWidth: Integer
        # @param ImageNamePatterns: 图片名称过滤规则（用分号 ';' 分隔的多条正则，如 'icon;notice;warning;info.*'）
        # @type ImageNamePatterns: String

        attr_accessor :ImageMinHeight, :ImageMinWidth, :ImageNamePatterns

        def initialize(imageminheight=nil, imageminwidth=nil, imagenamepatterns=nil)
          @ImageMinHeight = imageminheight
          @ImageMinWidth = imageminwidth
          @ImageNamePatterns = imagenamepatterns
        end

        def deserialize(params)
          @ImageMinHeight = params['ImageMinHeight']
          @ImageMinWidth = params['ImageMinWidth']
          @ImageNamePatterns = params['ImageNamePatterns']
        end
      end

      # Conversation 会话信息
      class Conversation < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Title: <p>会话标题</p>
        # @type Title: String
        # @param AgentId: <p>会话使用的用户端 AgentId</p>
        # @type AgentId: String
        # @param LastMessageTime: <p>最后一次消息时间</p><p>参数格式：YYYY-MM-DD hh:mm:ss</p>
        # @type LastMessageTime: String

        attr_accessor :AppId, :ConversationId, :CreateTime, :Type, :UpdateTime, :Title, :AgentId, :LastMessageTime

        def initialize(appid=nil, conversationid=nil, createtime=nil, type=nil, updatetime=nil, title=nil, agentid=nil, lastmessagetime=nil)
          @AppId = appid
          @ConversationId = conversationid
          @CreateTime = createtime
          @Type = type
          @UpdateTime = updatetime
          @Title = title
          @AgentId = agentid
          @LastMessageTime = lastmessagetime
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ConversationId = params['ConversationId']
          @CreateTime = params['CreateTime']
          @Type = params['Type']
          @UpdateTime = params['UpdateTime']
          @Title = params['Title']
          @AgentId = params['AgentId']
          @LastMessageTime = params['LastMessageTime']
        end
      end

      # AgentTask 智能体任务信息
      class ConversationAgentTask < TencentCloud::Common::AbstractModel
        # @param Content: <p>任务内容</p>
        # @type Content: String
        # @param Index: <p>任务序号</p>
        # @type Index: String
        # @param Status: <p>任务状态，pending:待执行，processing:处理中，success:已完成，failed:处理失败，stop:已取消</p>
        # @type Status: String

        attr_accessor :Content, :Index, :Status

        def initialize(content=nil, index=nil, status=nil)
          @Content = content
          @Index = index
          @Status = status
        end

        def deserialize(params)
          @Content = params['Content']
          @Index = params['Index']
          @Status = params['Status']
        end
      end

      # Content 消息内容信息
      class ConversationContent < TencentCloud::Common::AbstractModel
        # @param Text: <p>文本内容</p>
        # @type Text: String
        # @param Type: <p>内容类型, text：文本,image：图片,file：文件,custom_variables：自定义输入参数信息,widget_action：widget动作信息</p>
        # @type Type: String
        # @param CustomParamList: <p>自定义参数数据</p>
        # @type CustomParamList: Array
        # @param CustomParams: <p>自定义参数数据</p>
        # @type CustomParams: Array
        # @param CustomVariablesData: <p>自定义变量数据</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomVariablesData: String
        # @param EnterpriseCharts: <p>企业表单</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnterpriseCharts: String
        # @param File: <p>文件信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type File: :class:`Tencentcloud::Adp.v20260520.models.ConversationFileInfo`
        # @param McpApp: <p>MCP-APP调用信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type McpApp: :class:`Tencentcloud::Adp.v20260520.models.ConversationMcpApp`
        # @param OptionCardList: <p>选项卡列表</p>
        # @type OptionCardList: Array
        # @param OptionCards: <p>选项卡列表</p>
        # @type OptionCards: Array
        # @param OptionMode: <p>选项卡模式 枚举值: 0-OPTION_MODE_SINGLE(单选), 1-OPTION_MODE_MULTI(多选)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptionMode: Integer
        # @param Questionnaire: <p>问卷信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Questionnaire: :class:`Tencentcloud::Adp.v20260520.models.ConversationQuestionnaire`
        # @param QuoteInfoList: <p>引用角标信息列表</p>
        # @type QuoteInfoList: Array
        # @param QuoteInfos: <p>引用角标信息列表</p>
        # @type QuoteInfos: Array
        # @param ReferenceList: <p>参考来源列表</p>
        # @type ReferenceList: Array
        # @param References: <p>参考来源列表</p>
        # @type References: Array
        # @param RelatedRecordId: <p>关联记录 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedRecordId: String
        # @param TaskList: <p>智能体任务列表</p>
        # @type TaskList: Array
        # @param Tasks: <p>智能体任务列表</p>
        # @type Tasks: Array
        # @param Widget: <p>Widget 信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Widget: :class:`Tencentcloud::Adp.v20260520.models.ConversationWidget`
        # @param WidgetAction: <p>Widget 动作信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WidgetAction: :class:`Tencentcloud::Adp.v20260520.models.ConversationWidgetAction`
        # @param WorkflowInput: <p>工作流输入参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowInput: String
        # @param SecureInput: <p>安全输入组件</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecureInput: :class:`Tencentcloud::Adp.v20260520.models.ConversationSecureInput`

        attr_accessor :Text, :Type, :CustomParamList, :CustomParams, :CustomVariablesData, :EnterpriseCharts, :File, :McpApp, :OptionCardList, :OptionCards, :OptionMode, :Questionnaire, :QuoteInfoList, :QuoteInfos, :ReferenceList, :References, :RelatedRecordId, :TaskList, :Tasks, :Widget, :WidgetAction, :WorkflowInput, :SecureInput

        def initialize(text=nil, type=nil, customparamlist=nil, customparams=nil, customvariablesdata=nil, enterprisecharts=nil, file=nil, mcpapp=nil, optioncardlist=nil, optioncards=nil, optionmode=nil, questionnaire=nil, quoteinfolist=nil, quoteinfos=nil, referencelist=nil, references=nil, relatedrecordid=nil, tasklist=nil, tasks=nil, widget=nil, widgetaction=nil, workflowinput=nil, secureinput=nil)
          @Text = text
          @Type = type
          @CustomParamList = customparamlist
          @CustomParams = customparams
          @CustomVariablesData = customvariablesdata
          @EnterpriseCharts = enterprisecharts
          @File = file
          @McpApp = mcpapp
          @OptionCardList = optioncardlist
          @OptionCards = optioncards
          @OptionMode = optionmode
          @Questionnaire = questionnaire
          @QuoteInfoList = quoteinfolist
          @QuoteInfos = quoteinfos
          @ReferenceList = referencelist
          @References = references
          @RelatedRecordId = relatedrecordid
          @TaskList = tasklist
          @Tasks = tasks
          @Widget = widget
          @WidgetAction = widgetaction
          @WorkflowInput = workflowinput
          @SecureInput = secureinput
        end

        def deserialize(params)
          @Text = params['Text']
          @Type = params['Type']
          @CustomParamList = params['CustomParamList']
          @CustomParams = params['CustomParams']
          @CustomVariablesData = params['CustomVariablesData']
          @EnterpriseCharts = params['EnterpriseCharts']
          unless params['File'].nil?
            @File = ConversationFileInfo.new
            @File.deserialize(params['File'])
          end
          unless params['McpApp'].nil?
            @McpApp = ConversationMcpApp.new
            @McpApp.deserialize(params['McpApp'])
          end
          @OptionCardList = params['OptionCardList']
          @OptionCards = params['OptionCards']
          @OptionMode = params['OptionMode']
          unless params['Questionnaire'].nil?
            @Questionnaire = ConversationQuestionnaire.new
            @Questionnaire.deserialize(params['Questionnaire'])
          end
          unless params['QuoteInfoList'].nil?
            @QuoteInfoList = []
            params['QuoteInfoList'].each do |i|
              conversationquoteinfo_tmp = ConversationQuoteInfo.new
              conversationquoteinfo_tmp.deserialize(i)
              @QuoteInfoList << conversationquoteinfo_tmp
            end
          end
          unless params['QuoteInfos'].nil?
            @QuoteInfos = []
            params['QuoteInfos'].each do |i|
              conversationquoteinfo_tmp = ConversationQuoteInfo.new
              conversationquoteinfo_tmp.deserialize(i)
              @QuoteInfos << conversationquoteinfo_tmp
            end
          end
          unless params['ReferenceList'].nil?
            @ReferenceList = []
            params['ReferenceList'].each do |i|
              conversationreference_tmp = ConversationReference.new
              conversationreference_tmp.deserialize(i)
              @ReferenceList << conversationreference_tmp
            end
          end
          unless params['References'].nil?
            @References = []
            params['References'].each do |i|
              conversationreference_tmp = ConversationReference.new
              conversationreference_tmp.deserialize(i)
              @References << conversationreference_tmp
            end
          end
          @RelatedRecordId = params['RelatedRecordId']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              conversationagenttask_tmp = ConversationAgentTask.new
              conversationagenttask_tmp.deserialize(i)
              @TaskList << conversationagenttask_tmp
            end
          end
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              conversationagenttask_tmp = ConversationAgentTask.new
              conversationagenttask_tmp.deserialize(i)
              @Tasks << conversationagenttask_tmp
            end
          end
          unless params['Widget'].nil?
            @Widget = ConversationWidget.new
            @Widget.deserialize(params['Widget'])
          end
          unless params['WidgetAction'].nil?
            @WidgetAction = ConversationWidgetAction.new
            @WidgetAction.deserialize(params['WidgetAction'])
          end
          @WorkflowInput = params['WorkflowInput']
          unless params['SecureInput'].nil?
            @SecureInput = ConversationSecureInput.new
            @SecureInput.deserialize(params['SecureInput'])
          end
        end
      end

      # 对话体验配置
      class ConversationExperience < TencentCloud::Common::AbstractModel
        # @param AiCall: <p>AI通话配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AiCall: :class:`Tencentcloud::Adp.v20260520.models.AICallConfig`
        # @param BackgroundImage: <p>背景图片配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BackgroundImage: :class:`Tencentcloud::Adp.v20260520.models.BackgroundImage`
        # @param EnableFallbackReply: <p>兜底回复开关</p>
        # @type EnableFallbackReply: Boolean
        # @param EnableRecommended: <p>是否使用推荐问</p>
        # @type EnableRecommended: Boolean
        # @param EnableWebSearch: <p>是否使用联网搜索</p>
        # @type EnableWebSearch: Boolean
        # @param FallbackReply: <p>兜底回复语</p>
        # @type FallbackReply: String
        # @param InputBoxConfig: <p>输入框配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InputBoxConfig: :class:`Tencentcloud::Adp.v20260520.models.InputBoxConfig`
        # @param Method: <p>输出方式。枚举值: 1:流式, 2:非流式</p>
        # @type Method: Integer
        # @param RecommendPromptMode: <p>推荐问生成prompt模式。枚举值: 1:仅结合知识库输出推荐问的prompt</p>
        # @type RecommendPromptMode: Integer
        # @param EnableNewMessageInterrupt: <p>新消息中断正在进行的消息</p>
        # @type EnableNewMessageInterrupt: Boolean

        attr_accessor :AiCall, :BackgroundImage, :EnableFallbackReply, :EnableRecommended, :EnableWebSearch, :FallbackReply, :InputBoxConfig, :Method, :RecommendPromptMode, :EnableNewMessageInterrupt

        def initialize(aicall=nil, backgroundimage=nil, enablefallbackreply=nil, enablerecommended=nil, enablewebsearch=nil, fallbackreply=nil, inputboxconfig=nil, method=nil, recommendpromptmode=nil, enablenewmessageinterrupt=nil)
          @AiCall = aicall
          @BackgroundImage = backgroundimage
          @EnableFallbackReply = enablefallbackreply
          @EnableRecommended = enablerecommended
          @EnableWebSearch = enablewebsearch
          @FallbackReply = fallbackreply
          @InputBoxConfig = inputboxconfig
          @Method = method
          @RecommendPromptMode = recommendpromptmode
          @EnableNewMessageInterrupt = enablenewmessageinterrupt
        end

        def deserialize(params)
          unless params['AiCall'].nil?
            @AiCall = AICallConfig.new
            @AiCall.deserialize(params['AiCall'])
          end
          unless params['BackgroundImage'].nil?
            @BackgroundImage = BackgroundImage.new
            @BackgroundImage.deserialize(params['BackgroundImage'])
          end
          @EnableFallbackReply = params['EnableFallbackReply']
          @EnableRecommended = params['EnableRecommended']
          @EnableWebSearch = params['EnableWebSearch']
          @FallbackReply = params['FallbackReply']
          unless params['InputBoxConfig'].nil?
            @InputBoxConfig = InputBoxConfig.new
            @InputBoxConfig.deserialize(params['InputBoxConfig'])
          end
          @Method = params['Method']
          @RecommendPromptMode = params['RecommendPromptMode']
          @EnableNewMessageInterrupt = params['EnableNewMessageInterrupt']
        end
      end

      # FileCollection 文件收集信息
      class ConversationFileCollection < TencentCloud::Common::AbstractModel
        # @param MaxFileCount: <p>最大文件数量</p>
        # @type MaxFileCount: Integer
        # @param SupportedFileTypeList: <p>支持的文件类型列表</p>
        # @type SupportedFileTypeList: Array
        # @param SupportedFileTypes: <p>支持的文件类型列表</p>
        # @type SupportedFileTypes: Array

        attr_accessor :MaxFileCount, :SupportedFileTypeList, :SupportedFileTypes

        def initialize(maxfilecount=nil, supportedfiletypelist=nil, supportedfiletypes=nil)
          @MaxFileCount = maxfilecount
          @SupportedFileTypeList = supportedfiletypelist
          @SupportedFileTypes = supportedfiletypes
        end

        def deserialize(params)
          @MaxFileCount = params['MaxFileCount']
          @SupportedFileTypeList = params['SupportedFileTypeList']
          @SupportedFileTypes = params['SupportedFileTypes']
        end
      end

      # FileInfo 文件信息
      class ConversationFileInfo < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>文件创建时间</p>
        # @type CreateTime: String
        # @param DocId: <p>文档业务 ID</p>
        # @type DocId: String
        # @param FileName: <p>文件名</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小</p>
        # @type FileSize: String
        # @param FileType: <p>文件类型</p>
        # @type FileType: String
        # @param FileUrl: <p>文件下载链接</p>
        # @type FileUrl: String
        # @param AuditStatus: <p>文件审核状态</p><p>枚举值：</p><ul><li>1： 审核中</li><li>2： 审核通过</li><li>3： 审核不通过</li></ul>
        # @type AuditStatus: Integer
        # @param LocalPath: <p>文件在沙箱中的原始路径</p>
        # @type LocalPath: String

        attr_accessor :CreateTime, :DocId, :FileName, :FileSize, :FileType, :FileUrl, :AuditStatus, :LocalPath

        def initialize(createtime=nil, docid=nil, filename=nil, filesize=nil, filetype=nil, fileurl=nil, auditstatus=nil, localpath=nil)
          @CreateTime = createtime
          @DocId = docid
          @FileName = filename
          @FileSize = filesize
          @FileType = filetype
          @FileUrl = fileurl
          @AuditStatus = auditstatus
          @LocalPath = localpath
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @DocId = params['DocId']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @FileType = params['FileType']
          @FileUrl = params['FileUrl']
          @AuditStatus = params['AuditStatus']
          @LocalPath = params['LocalPath']
        end
      end

      # MCP App 内容，供历史会话重建可交互 App
      class ConversationMcpApp < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>能力边界：一次请求只能读该 plugin 的资源</p>
        # @type PluginId: String
        # @param ResourceUri: <p>ui:// 资源，前端据此调 ReadMCPResource 拉 HTML</p>
        # @type ResourceUri: String
        # @param ThreadId: <p>agent-exec 侧 thread</p>
        # @type ThreadId: String
        # @param ToolResult: <p>JSON：完整 CallToolResult 原文，供历史会话重建时重放</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolResult: String

        attr_accessor :PluginId, :ResourceUri, :ThreadId, :ToolResult

        def initialize(pluginid=nil, resourceuri=nil, threadid=nil, toolresult=nil)
          @PluginId = pluginid
          @ResourceUri = resourceuri
          @ThreadId = threadid
          @ToolResult = toolresult
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @ResourceUri = params['ResourceUri']
          @ThreadId = params['ThreadId']
          @ToolResult = params['ToolResult']
        end
      end

      # Message 消息信息
      class ConversationMessage < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param ExtraInfo: <p>额外信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraInfo: :class:`Tencentcloud::Adp.v20260520.models.ConversationMessageExtraInfo`
        # @param Icon: <p>消息图标</p>
        # @type Icon: String
        # @param MessageId: <p>消息 ID</p>
        # @type MessageId: String
        # @param Name: <p>消息名称</p>
        # @type Name: String
        # @param RecordId: <p>记录 ID</p>
        # @type RecordId: String
        # @param Role: <p>消息角色</p>
        # @type Role: String
        # @param Status: <p>消息状态，pending:待执行，processing:处理中，success:已完成，failed:处理失败，stop:已取消</p>
        # @type Status: String
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param Title: <p>消息标题</p>
        # @type Title: String
        # @param ContentList: <p>消息内容列表</p>
        # @type ContentList: Array
        # @param Contents: <p>消息内容列表</p>
        # @type Contents: Array
        # @param Type: <p>类型</p>
        # @type Type: String

        attr_accessor :ConversationId, :ExtraInfo, :Icon, :MessageId, :Name, :RecordId, :Role, :Status, :StatusDesc, :Title, :ContentList, :Contents, :Type

        def initialize(conversationid=nil, extrainfo=nil, icon=nil, messageid=nil, name=nil, recordid=nil, role=nil, status=nil, statusdesc=nil, title=nil, contentlist=nil, contents=nil, type=nil)
          @ConversationId = conversationid
          @ExtraInfo = extrainfo
          @Icon = icon
          @MessageId = messageid
          @Name = name
          @RecordId = recordid
          @Role = role
          @Status = status
          @StatusDesc = statusdesc
          @Title = title
          @ContentList = contentlist
          @Contents = contents
          @Type = type
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          unless params['ExtraInfo'].nil?
            @ExtraInfo = ConversationMessageExtraInfo.new
            @ExtraInfo.deserialize(params['ExtraInfo'])
          end
          @Icon = params['Icon']
          @MessageId = params['MessageId']
          @Name = params['Name']
          @RecordId = params['RecordId']
          @Role = params['Role']
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @Title = params['Title']
          unless params['ContentList'].nil?
            @ContentList = []
            params['ContentList'].each do |i|
              conversationcontent_tmp = ConversationContent.new
              conversationcontent_tmp.deserialize(i)
              @ContentList << conversationcontent_tmp
            end
          end
          unless params['Contents'].nil?
            @Contents = []
            params['Contents'].each do |i|
              conversationcontent_tmp = ConversationContent.new
              conversationcontent_tmp.deserialize(i)
              @Contents << conversationcontent_tmp
            end
          end
          @Type = params['Type']
        end
      end

      # MessageExtraInfo 消息扩展信息
      class ConversationMessageExtraInfo < TencentCloud::Common::AbstractModel
        # @param AgentIcon: <p>智能体图标</p>
        # @type AgentIcon: String
        # @param AgentName: <p>智能体名称</p>
        # @type AgentName: String
        # @param Elapsed: <p>消息处理耗时</p>
        # @type Elapsed: String
        # @param ParentMessageId: <p>父消息 ID</p>
        # @type ParentMessageId: String
        # @param RelatedRecordId: <p>关联记录 ID</p>
        # @type RelatedRecordId: String
        # @param StartTime: <p>消息处理开始时间戳（毫秒）</p>
        # @type StartTime: String
        # @param ToolIcon: <p>工具图标</p>
        # @type ToolIcon: String
        # @param ToolName: <p>工具名称</p>
        # @type ToolName: String
        # @param TraceId: <p>Trace ID</p>
        # @type TraceId: String
        # @param CanFeedback: <p>是否可以反馈</p>
        # @type CanFeedback: Boolean
        # @param CanRate: <p>是否可以点赞点踩</p>
        # @type CanRate: Boolean
        # @param CommandExecutionInfo: <p>命令执行信息</p>
        # @type CommandExecutionInfo: Array
        # @param EndTime: <p>消息处理开始时间戳（毫秒）</p>
        # @type EndTime: String
        # @param HasRead: <p>是否已读</p>
        # @type HasRead: Boolean
        # @param IsModelGenerated: <p>是否大模型生成</p>
        # @type IsModelGenerated: Boolean
        # @param IsSubAgent: <p>是否是子 Agent 的消息</p>
        # @type IsSubAgent: Boolean
        # @param IsTeammate: <p>是否是 Agent Team 模式下的 teammate 成员</p>
        # @type IsTeammate: Boolean
        # @param ReasonList: <p>用户反馈标签列表</p>
        # @type ReasonList: Array
        # @param ReplyMethod: <p>回复方式</p>
        # @type ReplyMethod: Integer
        # @param Score: <p>用户打分</p>
        # @type Score: Integer
        # @param SubAgentRunId: <p>子 Agent 运行 Id</p>
        # @type SubAgentRunId: String
        # @param SubAgentThreadId: <p>子 Agent 线程 ID</p>
        # @type SubAgentThreadId: String
        # @param TeammateName: <p>Agent Team 模式下的 teammate 名称</p>
        # @type TeammateName: String
        # @param WorkflowNodeName: <p>工作流节点名称</p>
        # @type WorkflowNodeName: String
        # @param ToolDescription: <p>工具描述</p>
        # @type ToolDescription: String

        attr_accessor :AgentIcon, :AgentName, :Elapsed, :ParentMessageId, :RelatedRecordId, :StartTime, :ToolIcon, :ToolName, :TraceId, :CanFeedback, :CanRate, :CommandExecutionInfo, :EndTime, :HasRead, :IsModelGenerated, :IsSubAgent, :IsTeammate, :ReasonList, :ReplyMethod, :Score, :SubAgentRunId, :SubAgentThreadId, :TeammateName, :WorkflowNodeName, :ToolDescription

        def initialize(agenticon=nil, agentname=nil, elapsed=nil, parentmessageid=nil, relatedrecordid=nil, starttime=nil, toolicon=nil, toolname=nil, traceid=nil, canfeedback=nil, canrate=nil, commandexecutioninfo=nil, endtime=nil, hasread=nil, ismodelgenerated=nil, issubagent=nil, isteammate=nil, reasonlist=nil, replymethod=nil, score=nil, subagentrunid=nil, subagentthreadid=nil, teammatename=nil, workflownodename=nil, tooldescription=nil)
          @AgentIcon = agenticon
          @AgentName = agentname
          @Elapsed = elapsed
          @ParentMessageId = parentmessageid
          @RelatedRecordId = relatedrecordid
          @StartTime = starttime
          @ToolIcon = toolicon
          @ToolName = toolname
          @TraceId = traceid
          @CanFeedback = canfeedback
          @CanRate = canrate
          @CommandExecutionInfo = commandexecutioninfo
          @EndTime = endtime
          @HasRead = hasread
          @IsModelGenerated = ismodelgenerated
          @IsSubAgent = issubagent
          @IsTeammate = isteammate
          @ReasonList = reasonlist
          @ReplyMethod = replymethod
          @Score = score
          @SubAgentRunId = subagentrunid
          @SubAgentThreadId = subagentthreadid
          @TeammateName = teammatename
          @WorkflowNodeName = workflownodename
          @ToolDescription = tooldescription
        end

        def deserialize(params)
          @AgentIcon = params['AgentIcon']
          @AgentName = params['AgentName']
          @Elapsed = params['Elapsed']
          @ParentMessageId = params['ParentMessageId']
          @RelatedRecordId = params['RelatedRecordId']
          @StartTime = params['StartTime']
          @ToolIcon = params['ToolIcon']
          @ToolName = params['ToolName']
          @TraceId = params['TraceId']
          @CanFeedback = params['CanFeedback']
          @CanRate = params['CanRate']
          unless params['CommandExecutionInfo'].nil?
            @CommandExecutionInfo = []
            params['CommandExecutionInfo'].each do |i|
              commandexecutioninfo_tmp = CommandExecutionInfo.new
              commandexecutioninfo_tmp.deserialize(i)
              @CommandExecutionInfo << commandexecutioninfo_tmp
            end
          end
          @EndTime = params['EndTime']
          @HasRead = params['HasRead']
          @IsModelGenerated = params['IsModelGenerated']
          @IsSubAgent = params['IsSubAgent']
          @IsTeammate = params['IsTeammate']
          @ReasonList = params['ReasonList']
          @ReplyMethod = params['ReplyMethod']
          @Score = params['Score']
          @SubAgentRunId = params['SubAgentRunId']
          @SubAgentThreadId = params['SubAgentThreadId']
          @TeammateName = params['TeammateName']
          @WorkflowNodeName = params['WorkflowNodeName']
          @ToolDescription = params['ToolDescription']
        end
      end

      # Question 问卷问题信息
      class ConversationQuestion < TencentCloud::Common::AbstractModel
        # @param Index: <p>问题序号</p>
        # @type Index: Integer
        # @param Question: <p>问题内容</p>
        # @type Question: String
        # @param Required: <p>是否必答</p>
        # @type Required: Boolean
        # @param Type: <p>问题类型 枚举值: 0-QUESTION_TYPE_UNSPECIFIED(未指定), 1-QUESTION_TYPE_SINGLE(单选), 2-QUESTION_TYPE_MULTIPLE(多选)</p>
        # @type Type: Integer
        # @param OptionList: <p>选项列表</p>
        # @type OptionList: Array
        # @param Options: <p>选项列表</p>
        # @type Options: Array

        attr_accessor :Index, :Question, :Required, :Type, :OptionList, :Options

        def initialize(index=nil, question=nil, required=nil, type=nil, optionlist=nil, options=nil)
          @Index = index
          @Question = question
          @Required = required
          @Type = type
          @OptionList = optionlist
          @Options = options
        end

        def deserialize(params)
          @Index = params['Index']
          @Question = params['Question']
          @Required = params['Required']
          @Type = params['Type']
          unless params['OptionList'].nil?
            @OptionList = []
            params['OptionList'].each do |i|
              conversationquestionoption_tmp = ConversationQuestionOption.new
              conversationquestionoption_tmp.deserialize(i)
              @OptionList << conversationquestionoption_tmp
            end
          end
          unless params['Options'].nil?
            @Options = []
            params['Options'].each do |i|
              conversationquestionoption_tmp = ConversationQuestionOption.new
              conversationquestionoption_tmp.deserialize(i)
              @Options << conversationquestionoption_tmp
            end
          end
        end
      end

      # QuestionAnswer 问题答案信息
      class ConversationQuestionAnswer < TencentCloud::Common::AbstractModel
        # @param Question: <p>问题内容</p>
        # @type Question: String
        # @param SelectedLabelList: <p>已选择的选项标签列表</p>
        # @type SelectedLabelList: Array
        # @param SelectedLabels: <p>已选择的选项标签列表</p>
        # @type SelectedLabels: Array

        attr_accessor :Question, :SelectedLabelList, :SelectedLabels

        def initialize(question=nil, selectedlabellist=nil, selectedlabels=nil)
          @Question = question
          @SelectedLabelList = selectedlabellist
          @SelectedLabels = selectedlabels
        end

        def deserialize(params)
          @Question = params['Question']
          @SelectedLabelList = params['SelectedLabelList']
          @SelectedLabels = params['SelectedLabels']
        end
      end

      # QuestionOption 问题选项信息
      class ConversationQuestionOption < TencentCloud::Common::AbstractModel
        # @param Description: <p>选项描述</p>
        # @type Description: String
        # @param Label: <p>选项标签</p>
        # @type Label: String

        attr_accessor :Description, :Label

        def initialize(description=nil, label=nil)
          @Description = description
          @Label = label
        end

        def deserialize(params)
          @Description = params['Description']
          @Label = params['Label']
        end
      end

      # Questionnaire 问卷信息
      class ConversationQuestionnaire < TencentCloud::Common::AbstractModel
        # @param Title: <p>问卷标题</p>
        # @type Title: String
        # @param AnswerList: <p>答案列表</p>
        # @type AnswerList: Array
        # @param Answers: <p>答案列表</p>
        # @type Answers: Array
        # @param QuestionList: <p>问题列表</p>
        # @type QuestionList: Array
        # @param Questions: <p>问题列表</p>
        # @type Questions: Array

        attr_accessor :Title, :AnswerList, :Answers, :QuestionList, :Questions

        def initialize(title=nil, answerlist=nil, answers=nil, questionlist=nil, questions=nil)
          @Title = title
          @AnswerList = answerlist
          @Answers = answers
          @QuestionList = questionlist
          @Questions = questions
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['AnswerList'].nil?
            @AnswerList = []
            params['AnswerList'].each do |i|
              conversationquestionanswer_tmp = ConversationQuestionAnswer.new
              conversationquestionanswer_tmp.deserialize(i)
              @AnswerList << conversationquestionanswer_tmp
            end
          end
          unless params['Answers'].nil?
            @Answers = []
            params['Answers'].each do |i|
              conversationquestionanswer_tmp = ConversationQuestionAnswer.new
              conversationquestionanswer_tmp.deserialize(i)
              @Answers << conversationquestionanswer_tmp
            end
          end
          unless params['QuestionList'].nil?
            @QuestionList = []
            params['QuestionList'].each do |i|
              conversationquestion_tmp = ConversationQuestion.new
              conversationquestion_tmp.deserialize(i)
              @QuestionList << conversationquestion_tmp
            end
          end
          unless params['Questions'].nil?
            @Questions = []
            params['Questions'].each do |i|
              conversationquestion_tmp = ConversationQuestion.new
              conversationquestion_tmp.deserialize(i)
              @Questions << conversationquestion_tmp
            end
          end
        end
      end

      # QuoteInfo 参考来源索引信息
      class ConversationQuoteInfo < TencentCloud::Common::AbstractModel
        # @param Index: <p>参考来源的索引值</p>
        # @type Index: Integer
        # @param Position: <p>参考来源位置</p>
        # @type Position: Integer

        attr_accessor :Index, :Position

        def initialize(index=nil, position=nil)
          @Index = index
          @Position = position
        end

        def deserialize(params)
          @Index = params['Index']
          @Position = params['Position']
        end
      end

      # 单次对话失败信息
      class ConversationRecordErrorInfo < TencentCloud::Common::AbstractModel
        # @param Code: <p>对话失败错误码</p>
        # @type Code: String
        # @param Message: <p>对话失败错误信息</p>
        # @type Message: String

        attr_accessor :Code, :Message

        def initialize(code=nil, message=nil)
          @Code = code
          @Message = message
        end

        def deserialize(params)
          @Code = params['Code']
          @Message = params['Message']
        end
      end

      # 单次对话记录统计信息
      class ConversationRecordSummary < TencentCloud::Common::AbstractModel
        # @param RecordId: <p>回复记录 ID，对应 messages 中回复消息的 record_id</p>
        # @type RecordId: String
        # @param RelatedRecordId: <p>用户提问记录 ID，对应 messages 中用户消息的 record_id</p>
        # @type RelatedRecordId: String
        # @param TimeUsage: <p>单次对话耗时信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeUsage: :class:`Tencentcloud::Adp.v20260520.models.ConversationRecordTimeUsage`
        # @param TokenUsage: <p>单次对话 token 消耗信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TokenUsage: :class:`Tencentcloud::Adp.v20260520.models.ConversationRecordTokenUsage`
        # @param ErrorInfo: <p>单次对话失败信息；成功时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorInfo: :class:`Tencentcloud::Adp.v20260520.models.ConversationRecordErrorInfo`
        # @param Status: <p>单次员工助理对话当前状态</p><p>枚举值：</p><ul><li>pending： 待处理</li><li>processing： 处理中</li><li>success： 成功</li><li>failed： 失败</li><li>stop： 停止</li></ul>
        # @type Status: String

        attr_accessor :RecordId, :RelatedRecordId, :TimeUsage, :TokenUsage, :ErrorInfo, :Status

        def initialize(recordid=nil, relatedrecordid=nil, timeusage=nil, tokenusage=nil, errorinfo=nil, status=nil)
          @RecordId = recordid
          @RelatedRecordId = relatedrecordid
          @TimeUsage = timeusage
          @TokenUsage = tokenusage
          @ErrorInfo = errorinfo
          @Status = status
        end

        def deserialize(params)
          @RecordId = params['RecordId']
          @RelatedRecordId = params['RelatedRecordId']
          unless params['TimeUsage'].nil?
            @TimeUsage = ConversationRecordTimeUsage.new
            @TimeUsage.deserialize(params['TimeUsage'])
          end
          unless params['TokenUsage'].nil?
            @TokenUsage = ConversationRecordTokenUsage.new
            @TokenUsage.deserialize(params['TokenUsage'])
          end
          unless params['ErrorInfo'].nil?
            @ErrorInfo = ConversationRecordErrorInfo.new
            @ErrorInfo.deserialize(params['ErrorInfo'])
          end
          @Status = params['Status']
        end
      end

      # 单次对话耗时信息
      class ConversationRecordTimeUsage < TencentCloud::Common::AbstractModel
        # @param Elapsed: <p>单次对话总耗时，单位毫秒</p>
        # @type Elapsed: String
        # @param FirstTokenCost: <p>首 token 耗时，单位毫秒</p>
        # @type FirstTokenCost: String
        # @param TotalCost: <p>模型推理总耗时，单位毫秒</p>
        # @type TotalCost: String

        attr_accessor :Elapsed, :FirstTokenCost, :TotalCost

        def initialize(elapsed=nil, firsttokencost=nil, totalcost=nil)
          @Elapsed = elapsed
          @FirstTokenCost = firsttokencost
          @TotalCost = totalcost
        end

        def deserialize(params)
          @Elapsed = params['Elapsed']
          @FirstTokenCost = params['FirstTokenCost']
          @TotalCost = params['TotalCost']
        end
      end

      # 单次对话 token 消耗信息
      class ConversationRecordTokenUsage < TencentCloud::Common::AbstractModel
        # @param InputTokens: <p>输入 token 总数</p>
        # @type InputTokens: String
        # @param OutputTokens: <p>输出 token 总数</p>
        # @type OutputTokens: String
        # @param TotalTokens: <p>消耗 token 总数</p>
        # @type TotalTokens: String
        # @param CachedTokens: <p>缓存命中 token 总数</p>
        # @type CachedTokens: String
        # @param ReasoningTokens: <p>推理 token 总数</p>
        # @type ReasoningTokens: String

        attr_accessor :InputTokens, :OutputTokens, :TotalTokens, :CachedTokens, :ReasoningTokens

        def initialize(inputtokens=nil, outputtokens=nil, totaltokens=nil, cachedtokens=nil, reasoningtokens=nil)
          @InputTokens = inputtokens
          @OutputTokens = outputtokens
          @TotalTokens = totaltokens
          @CachedTokens = cachedtokens
          @ReasoningTokens = reasoningtokens
        end

        def deserialize(params)
          @InputTokens = params['InputTokens']
          @OutputTokens = params['OutputTokens']
          @TotalTokens = params['TotalTokens']
          @CachedTokens = params['CachedTokens']
          @ReasoningTokens = params['ReasoningTokens']
        end
      end

      # Reference 参考来源信息
      class ConversationReference < TencentCloud::Common::AbstractModel
        # @param Index: <p>参考来源索引</p>
        # @type Index: Integer
        # @param Name: <p>参考来源名称</p>
        # @type Name: String
        # @param Type: <p>参考来源类型 枚举值: 0-APP_REFERENCE_TYPE_UNSPECIFIED(未指定), 1-APP_REFERENCE_TYPE_QA(问答), 2-APP_REFERENCE_TYPE_SEGMENT(分片), 3-APP_REFERENCE_TYPE_DOC(文档), 4-APP_REFERENCE_TYPE_WEB_SEARCH(Web 搜索), 5-APP_REFERENCE_TYPE_GRAPH_RAG(GraphRAG)</p>
        # @type Type: Integer

        attr_accessor :Index, :Name, :Type

        def initialize(index=nil, name=nil, type=nil)
          @Index = index
          @Name = name
          @Type = type
        end

        def deserialize(params)
          @Index = params['Index']
          @Name = params['Name']
          @Type = params['Type']
        end
      end

      # 会话重置信息
      class ConversationResetInfo < TencentCloud::Common::AbstractModel
        # @param ResetTime: <p>最近一次重置的毫秒级时间戳</p>
        # @type ResetTime: String
        # @param ResetThroughRecordId: <p>最近一次重置边界；该记录及更早的记录不再作为对话上下文</p>
        # @type ResetThroughRecordId: String

        attr_accessor :ResetTime, :ResetThroughRecordId

        def initialize(resettime=nil, resetthroughrecordid=nil)
          @ResetTime = resettime
          @ResetThroughRecordId = resetthroughrecordid
        end

        def deserialize(params)
          @ResetTime = params['ResetTime']
          @ResetThroughRecordId = params['ResetThroughRecordId']
        end
      end

      # 安全输入组件
      class ConversationSecureInput < TencentCloud::Common::AbstractModel
        # @param Title: <p>安全输入组件标题</p>
        # @type Title: String
        # @param ItemList: <p>安全输入项</p>
        # @type ItemList: Array

        attr_accessor :Title, :ItemList

        def initialize(title=nil, itemlist=nil)
          @Title = title
          @ItemList = itemlist
        end

        def deserialize(params)
          @Title = params['Title']
          unless params['ItemList'].nil?
            @ItemList = []
            params['ItemList'].each do |i|
              conversationsecureinputitem_tmp = ConversationSecureInputItem.new
              conversationsecureinputitem_tmp.deserialize(i)
              @ItemList << conversationsecureinputitem_tmp
            end
          end
        end
      end

      # 安全输入项目
      class ConversationSecureInputItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>安全输入项Key</p>
        # @type Key: String
        # @param Label: <p>安全输入项显示名称</p>
        # @type Label: String
        # @param Description: <p>安全输入项描述</p>
        # @type Description: String
        # @param Value: <p>安全输入项值</p>
        # @type Value: String
        # @param IsRequired: <p>是否必填</p>
        # @type IsRequired: Boolean

        attr_accessor :Key, :Label, :Description, :Value, :IsRequired

        def initialize(key=nil, label=nil, description=nil, value=nil, isrequired=nil)
          @Key = key
          @Label = label
          @Description = description
          @Value = value
          @IsRequired = isrequired
        end

        def deserialize(params)
          @Key = params['Key']
          @Label = params['Label']
          @Description = params['Description']
          @Value = params['Value']
          @IsRequired = params['IsRequired']
        end
      end

      # Widget 组件内容信息
      class ConversationWidget < TencentCloud::Common::AbstractModel
        # @param EncodedWidget: <p>Base64 编码的原始 widget 数据</p>
        # @type EncodedWidget: String
        # @param Payload: <p>用户上次提交的 payload</p>
        # @type Payload: String
        # @param Position: <p>widget 在正文中的位置</p>
        # @type Position: Integer
        # @param State: <p>widget 状态 JSON 数据</p>
        # @type State: String
        # @param View: <p>widget 视图数据</p>
        # @type View: String
        # @param WidgetId: <p>组件 ID</p>
        # @type WidgetId: String
        # @param WidgetRunId: <p>组件运行 ID</p>
        # @type WidgetRunId: String

        attr_accessor :EncodedWidget, :Payload, :Position, :State, :View, :WidgetId, :WidgetRunId

        def initialize(encodedwidget=nil, payload=nil, position=nil, state=nil, view=nil, widgetid=nil, widgetrunid=nil)
          @EncodedWidget = encodedwidget
          @Payload = payload
          @Position = position
          @State = state
          @View = view
          @WidgetId = widgetid
          @WidgetRunId = widgetrunid
        end

        def deserialize(params)
          @EncodedWidget = params['EncodedWidget']
          @Payload = params['Payload']
          @Position = params['Position']
          @State = params['State']
          @View = params['View']
          @WidgetId = params['WidgetId']
          @WidgetRunId = params['WidgetRunId']
        end
      end

      # WidgetAction 组件交互动作信息
      class ConversationWidgetAction < TencentCloud::Common::AbstractModel
        # @param ActionType: <p>动作类型，非枚举类型，用户自定义</p>
        # @type ActionType: String
        # @param Payload: <p>动作载荷</p>
        # @type Payload: String
        # @param WidgetId: <p>组件 ID</p>
        # @type WidgetId: String
        # @param WidgetRunId: <p>组件运行 ID</p>
        # @type WidgetRunId: String

        attr_accessor :ActionType, :Payload, :WidgetId, :WidgetRunId

        def initialize(actiontype=nil, payload=nil, widgetid=nil, widgetrunid=nil)
          @ActionType = actiontype
          @Payload = payload
          @WidgetId = widgetid
          @WidgetRunId = widgetrunid
        end

        def deserialize(params)
          @ActionType = params['ActionType']
          @Payload = params['Payload']
          @WidgetId = params['WidgetId']
          @WidgetRunId = params['WidgetRunId']
        end
      end

      # Workspace 工作空间信息
      class ConversationWorkspace < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param StorageType: <p>存储类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String

        attr_accessor :WorkspaceId, :StorageType

        def initialize(workspaceid=nil, storagetype=nil)
          @WorkspaceId = workspaceid
          @StorageType = storagetype
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @StorageType = params['StorageType']
        end
      end

      # CopyAgentFromApp请求参数结构体
      class CopyAgentFromAppRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param TargetAppId: <p>目标应用ID，kind=0时需传入</p>
        # @type TargetAppId: String
        # @param Kind: <p>Agent 类型，区分 B 端配置态 Agent 与 C 端用户态 Agent</p><p>枚举值：</p><ul><li>0：  配置端Agent </li><li>1：  用户态 Agent</li></ul>
        # @type Kind: Integer

        attr_accessor :AppId, :TargetAppId, :Kind

        def initialize(appid=nil, targetappid=nil, kind=nil)
          @AppId = appid
          @TargetAppId = targetappid
          @Kind = kind
        end

        def deserialize(params)
          @AppId = params['AppId']
          @TargetAppId = params['TargetAppId']
          @Kind = params['Kind']
        end
      end

      # CopyAgentFromApp返回参数结构体
      class CopyAgentFromAppResponse < TencentCloud::Common::AbstractModel
        # @param ParentAgentId: <p>主 Agent Id</p>
        # @type ParentAgentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ParentAgentId, :RequestId

        def initialize(parentagentid=nil, requestid=nil)
          @ParentAgentId = parentagentid
          @RequestId = requestid
        end

        def deserialize(params)
          @ParentAgentId = params['ParentAgentId']
          @RequestId = params['RequestId']
        end
      end

      # CopyApp请求参数结构体
      class CopyAppRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param TargetSpaceId: target_space_id
        # @type TargetSpaceId: String

        attr_accessor :AppId, :TargetSpaceId

        def initialize(appid=nil, targetspaceid=nil)
          @AppId = appid
          @TargetSpaceId = targetspaceid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @TargetSpaceId = params['TargetSpaceId']
        end
      end

      # CopyApp返回参数结构体
      class CopyAppResponse < TencentCloud::Common::AbstractModel
        # @param NewAppId: new_app_id
        # @type NewAppId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NewAppId, :RequestId

        def initialize(newappid=nil, requestid=nil)
          @NewAppId = newappid
          @RequestId = requestid
        end

        def deserialize(params)
          @NewAppId = params['NewAppId']
          @RequestId = params['RequestId']
        end
      end

      # CorpShareConfig
      class CorpShareConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>企业共享开关</p>
        # @type Enabled: Boolean
        # @param ShareScope: <p>共享范围类型，1：企业全员，2：指定账户，3：指定空间</p>
        # @type ShareScope: Integer
        # @param TagIdList: <p>企业共享应用标签</p>
        # @type TagIdList: Array
        # @param ShareScopeList: <p>共享范围信息(用户时StrId为uin,Name为用户名称;空间时StrId为空间ID,Name为空间名称)</p>
        # @type ShareScopeList: Array

        attr_accessor :Enabled, :ShareScope, :TagIdList, :ShareScopeList

        def initialize(enabled=nil, sharescope=nil, tagidlist=nil, sharescopelist=nil)
          @Enabled = enabled
          @ShareScope = sharescope
          @TagIdList = tagidlist
          @ShareScopeList = sharescopelist
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @ShareScope = params['ShareScope']
          @TagIdList = params['TagIdList']
          unless params['ShareScopeList'].nil?
            @ShareScopeList = []
            params['ShareScopeList'].each do |i|
              identity_tmp = Identity.new
              identity_tmp.deserialize(i)
              @ShareScopeList << identity_tmp
            end
          end
        end
      end

      # CreateAgent请求参数结构体
      class CreateAgentRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param Agent: <p>Agent 配置</p>
        # @type Agent: :class:`Tencentcloud::Adp.v20260520.models.AgentSpec`
        # @param Kind: <p>Agent 类型，区分 B 端配置态 Agent 与 C 端用户态 Agent</p><p>枚举值：</p><ul><li>0： 配置端Agent</li><li>1： 用户态 Agent</li></ul>
        # @type Kind: Integer

        attr_accessor :AppId, :Agent, :Kind

        def initialize(appid=nil, agent=nil, kind=nil)
          @AppId = appid
          @Agent = agent
          @Kind = kind
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['Agent'].nil?
            @Agent = AgentSpec.new
            @Agent.deserialize(params['Agent'])
          end
          @Kind = params['Kind']
        end
      end

      # CreateAgent返回参数结构体
      class CreateAgentResponse < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent Id</p>
        # @type AgentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AgentId, :RequestId

        def initialize(agentid=nil, requestid=nil)
          @AgentId = agentid
          @RequestId = requestid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @RequestId = params['RequestId']
        end
      end

      # CreateApp请求参数结构体
      class CreateAppRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param AppMode: <p>应用模式。枚举值: 1:标准模式, 2:Agent模式, 3:单工作流模式, 4:ClawAgent模式</p>
        # @type AppMode: Integer
        # @param Avatar: <p>应用头像</p>
        # @type Avatar: String
        # @param Description: <p>应用描述</p>
        # @type Description: String
        # @param Name: <p>应用名称</p>
        # @type Name: String

        attr_accessor :SpaceId, :AppMode, :Avatar, :Description, :Name

        def initialize(spaceid=nil, appmode=nil, avatar=nil, description=nil, name=nil)
          @SpaceId = spaceid
          @AppMode = appmode
          @Avatar = avatar
          @Description = description
          @Name = name
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @AppMode = params['AppMode']
          @Avatar = params['Avatar']
          @Description = params['Description']
          @Name = params['Name']
        end
      end

      # CreateApp返回参数结构体
      class CreateAppResponse < TencentCloud::Common::AbstractModel
        # @param AppId: <p>app_id</p>
        # @type AppId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppId, :RequestId

        def initialize(appid=nil, requestid=nil)
          @AppId = appid
          @RequestId = requestid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAppTrigger请求参数结构体
      class CreateAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>Agent ID，scope=USER 时可选。</p>
        # @type AgentId: String
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param ExecuteConfig: <p>应用触发器执行配置</p>
        # @type ExecuteConfig: :class:`Tencentcloud::Adp.v20260520.models.ExecuteConfig`
        # @param ExecuteType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_PROMPT</td><td>1</td><td>指令执行</td></tr><tr><td>APP_TRIGGER_EXECUTE_TYPE_WORKFLOW</td><td>2</td><td>工作流执行</td></tr></tbody></table>
        # @type ExecuteType: Integer
        # @param PushConfig: <p>第三方推送配置</p>
        # @type PushConfig: :class:`Tencentcloud::Adp.v20260520.models.TimerPushConfig`
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerConfig: <p>触发器配置</p>
        # @type TriggerConfig: :class:`Tencentcloud::Adp.v20260520.models.TriggerConfig`
        # @param TriggerName: <p>触发器名字</p>
        # @type TriggerName: String
        # @param TriggerType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_TYPE_SCHEDULED</td><td>1</td><td>定时触发</td></tr><tr><td>APP_TRIGGER_TYPE_WEBHOOK</td><td>2</td><td>Webhook 触发</td></tr></tbody></table>
        # @type TriggerType: Integer
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AgentId, :AppId, :ExecuteConfig, :ExecuteType, :PushConfig, :Scope, :TriggerConfig, :TriggerName, :TriggerType, :UserId

        def initialize(agentid=nil, appid=nil, executeconfig=nil, executetype=nil, pushconfig=nil, scope=nil, triggerconfig=nil, triggername=nil, triggertype=nil, userid=nil)
          @AgentId = agentid
          @AppId = appid
          @ExecuteConfig = executeconfig
          @ExecuteType = executetype
          @PushConfig = pushconfig
          @Scope = scope
          @TriggerConfig = triggerconfig
          @TriggerName = triggername
          @TriggerType = triggertype
          @UserId = userid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @AppId = params['AppId']
          unless params['ExecuteConfig'].nil?
            @ExecuteConfig = ExecuteConfig.new
            @ExecuteConfig.deserialize(params['ExecuteConfig'])
          end
          @ExecuteType = params['ExecuteType']
          unless params['PushConfig'].nil?
            @PushConfig = TimerPushConfig.new
            @PushConfig.deserialize(params['PushConfig'])
          end
          @Scope = params['Scope']
          unless params['TriggerConfig'].nil?
            @TriggerConfig = TriggerConfig.new
            @TriggerConfig.deserialize(params['TriggerConfig'])
          end
          @TriggerName = params['TriggerName']
          @TriggerType = params['TriggerType']
          @UserId = params['UserId']
        end
      end

      # CreateAppTrigger返回参数结构体
      class CreateAppTriggerResponse < TencentCloud::Common::AbstractModel
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TriggerId, :RequestId

        def initialize(triggerid=nil, requestid=nil)
          @TriggerId = triggerid
          @RequestId = requestid
        end

        def deserialize(params)
          @TriggerId = params['TriggerId']
          @RequestId = params['RequestId']
        end
      end

      # CreateCategory请求参数结构体
      class CreateCategoryRequest < TencentCloud::Common::AbstractModel
        # @param CategoryType: <p>分类类型（不可为 0，取值：1=文档分类，2=问答分类）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CATEGORY_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>CATEGORY_TYPE_DOC</td><td>1</td><td>文档分类</td></tr><tr><td>CATEGORY_TYPE_QA</td><td>2</td><td>问答分类</td></tr></tbody></table></p>
        # @type CategoryType: Integer
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param Name: <p>分类名（长度：1~64 个字符）</p>
        # @type Name: String
        # @param ParentCategoryId: <p>父分类 ID</p>
        # @type ParentCategoryId: String

        attr_accessor :CategoryType, :KbId, :Name, :ParentCategoryId

        def initialize(categorytype=nil, kbid=nil, name=nil, parentcategoryid=nil)
          @CategoryType = categorytype
          @KbId = kbid
          @Name = name
          @ParentCategoryId = parentcategoryid
        end

        def deserialize(params)
          @CategoryType = params['CategoryType']
          @KbId = params['KbId']
          @Name = params['Name']
          @ParentCategoryId = params['ParentCategoryId']
        end
      end

      # CreateCategory返回参数结构体
      class CreateCategoryResponse < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>创建成功的分类 ID</p>
        # @type CategoryId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryId, :RequestId

        def initialize(categoryid=nil, requestid=nil)
          @CategoryId = categoryid
          @RequestId = requestid
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @RequestId = params['RequestId']
        end
      end

      # CreateChannel请求参数结构体
      class CreateChannelRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用业务ID</p>
        # @type AppId: String
        # @param Spec: <p>渠道规格（场景/类型/名称/备注/配置，必填）</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.ChannelSpec`

        attr_accessor :AppId, :Spec

        def initialize(appid=nil, spec=nil)
          @AppId = appid
          @Spec = spec
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['Spec'].nil?
            @Spec = ChannelSpec.new
            @Spec.deserialize(params['Spec'])
          end
        end
      end

      # CreateChannel返回参数结构体
      class CreateChannelResponse < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>渠道ID</p>
        # @type ChannelId: String
        # @param QrcodeUrl: <p>二维码URL（扫码类渠道创建后回填，其他场景为空）</p>
        # @type QrcodeUrl: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelId, :QrcodeUrl, :RequestId

        def initialize(channelid=nil, qrcodeurl=nil, requestid=nil)
          @ChannelId = channelid
          @QrcodeUrl = qrcodeurl
          @RequestId = requestid
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @QrcodeUrl = params['QrcodeUrl']
          @RequestId = params['RequestId']
        end
      end

      # CreateConversation请求参数结构体
      class CreateConversationRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>登录用户子账号(集成商模式必填)</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>登录用户主账号(集成商模式必填)</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String
        # @param AgentId: <p>用户端 AgnetId，当Claw模式开启了“允许在对话中动态修改配置”时可用</p>
        # @type AgentId: String

        attr_accessor :Type, :AppId, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId, :AgentId

        def initialize(type=nil, appid=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil, agentid=nil)
          @Type = type
          @AppId = appid
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
          @AgentId = agentid
        end

        def deserialize(params)
          @Type = params['Type']
          @AppId = params['AppId']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
          @AgentId = params['AgentId']
        end
      end

      # CreateConversation返回参数结构体
      class CreateConversationResponse < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConversationId, :RequestId

        def initialize(conversationid=nil, requestid=nil)
          @ConversationId = conversationid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @RequestId = params['RequestId']
        end
      end

      # CreateKB请求参数结构体
      class CreateKBRequest < TencentCloud::Common::AbstractModel
        # @param KbType: <p>知识库类型（不可为 0，取值：1=默认知识库，2=共享知识库）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KB_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KB_TYPE_DEFAULT</td><td>1</td><td>默认知识库</td></tr><tr><td>KB_TYPE_SHARED</td><td>2</td><td>共享知识库</td></tr></tbody></table></p>
        # @type KbType: Integer
        # @param SpaceId: <p>工作空间 ID</p>
        # @type SpaceId: String
        # @param Spec: <p>可写属性</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.KBSpec`
        # @param SharedSubType: <p>共享子类型：1=普通，2=公众号<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SHARED_KB_SUB_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SHARED_KB_SUB_TYPE_NORMAL</td><td>1</td><td>普通</td></tr><tr><td>SHARED_KB_SUB_TYPE_PUBLIC_ACCOUNT</td><td>2</td><td>公众号</td></tr></tbody></table></p>
        # @type SharedSubType: Integer

        attr_accessor :KbType, :SpaceId, :Spec, :SharedSubType

        def initialize(kbtype=nil, spaceid=nil, spec=nil, sharedsubtype=nil)
          @KbType = kbtype
          @SpaceId = spaceid
          @Spec = spec
          @SharedSubType = sharedsubtype
        end

        def deserialize(params)
          @KbType = params['KbType']
          @SpaceId = params['SpaceId']
          unless params['Spec'].nil?
            @Spec = KBSpec.new
            @Spec.deserialize(params['Spec'])
          end
          @SharedSubType = params['SharedSubType']
        end
      end

      # CreateKB返回参数结构体
      class CreateKBResponse < TencentCloud::Common::AbstractModel
        # @param KbId: <p>创建后的知识库 ID</p>
        # @type KbId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KbId, :RequestId

        def initialize(kbid=nil, requestid=nil)
          @KbId = kbid
          @RequestId = requestid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @RequestId = params['RequestId']
        end
      end

      # CreateLabel请求参数结构体
      class CreateLabelRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param Name: <p>标签名称（长度不小于 1 个字符）</p>
        # @type Name: String
        # @param TermList: <p>标签值（标准词 + 同义词列表），其中 term_id 由后台生成、创建时留空</p>
        # @type TermList: Array

        attr_accessor :KbId, :Name, :TermList

        def initialize(kbid=nil, name=nil, termlist=nil)
          @KbId = kbid
          @Name = name
          @TermList = termlist
        end

        def deserialize(params)
          @KbId = params['KbId']
          @Name = params['Name']
          unless params['TermList'].nil?
            @TermList = []
            params['TermList'].each do |i|
              labelterm_tmp = LabelTerm.new
              labelterm_tmp.deserialize(i)
              @TermList << labelterm_tmp
            end
          end
        end
      end

      # CreateLabel返回参数结构体
      class CreateLabelResponse < TencentCloud::Common::AbstractModel
        # @param LabelId: <p>标签 ID</p>
        # @type LabelId: String
        # @param TermList: <p>标签值（标准词 + 同义词列表，含后台生成的 term_id）</p>
        # @type TermList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LabelId, :TermList, :RequestId

        def initialize(labelid=nil, termlist=nil, requestid=nil)
          @LabelId = labelid
          @TermList = termlist
          @RequestId = requestid
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          unless params['TermList'].nil?
            @TermList = []
            params['TermList'].each do |i|
              labelterm_tmp = LabelTerm.new
              labelterm_tmp.deserialize(i)
              @TermList << labelterm_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateMsgRecordCategory请求参数结构体
      class CreateMsgRecordCategoryRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>分类名称</p>
        # @type Name: String
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param ParentId: <p>父分类业务 ID，0 表示一级分类（未分类）</p>
        # @type ParentId: String

        attr_accessor :Name, :AppId, :ParentId

        def initialize(name=nil, appid=nil, parentid=nil)
          @Name = name
          @AppId = appid
          @ParentId = parentid
        end

        def deserialize(params)
          @Name = params['Name']
          @AppId = params['AppId']
          @ParentId = params['ParentId']
        end
      end

      # CreateMsgRecordCategory返回参数结构体
      class CreateMsgRecordCategoryResponse < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>新建分类的业务 ID</p>
        # @type CategoryId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryId, :RequestId

        def initialize(categoryid=nil, requestid=nil)
          @CategoryId = categoryid
          @RequestId = requestid
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePlugin请求参数结构体
      class CreatePluginRequest < TencentCloud::Common::AbstractModel
        # @param Profile: <p>插件基础资料</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PluginProfile`
        # @param Config: <p>插件类型配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.PluginConfig`
        # @param SpaceId: <p>当前空间id</p>
        # @type SpaceId: String
        # @param ToolList: <p>插件的工具列表</p>
        # @type ToolList: Array
        # @param LoginUin: <p>登录用户主账号(集成商模式必填)</p>
        # @type LoginUin: String
        # @param LoginSubAccountUin: <p>登录用户子账号(集成商模式必填)</p>
        # @type LoginSubAccountUin: String

        attr_accessor :Profile, :Config, :SpaceId, :ToolList, :LoginUin, :LoginSubAccountUin

        def initialize(profile=nil, config=nil, spaceid=nil, toollist=nil, loginuin=nil, loginsubaccountuin=nil)
          @Profile = profile
          @Config = config
          @SpaceId = spaceid
          @ToolList = toollist
          @LoginUin = loginuin
          @LoginSubAccountUin = loginsubaccountuin
        end

        def deserialize(params)
          unless params['Profile'].nil?
            @Profile = PluginProfile.new
            @Profile.deserialize(params['Profile'])
          end
          unless params['Config'].nil?
            @Config = PluginConfig.new
            @Config.deserialize(params['Config'])
          end
          @SpaceId = params['SpaceId']
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              tool_tmp = Tool.new
              tool_tmp.deserialize(i)
              @ToolList << tool_tmp
            end
          end
          @LoginUin = params['LoginUin']
          @LoginSubAccountUin = params['LoginSubAccountUin']
        end
      end

      # CreatePlugin返回参数结构体
      class CreatePluginResponse < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PluginId, :RequestId

        def initialize(pluginid=nil, requestid=nil)
          @PluginId = pluginid
          @RequestId = requestid
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePromptTemplateLabel请求参数结构体
      class CreatePromptTemplateLabelRequest < TencentCloud::Common::AbstractModel
        # @param Content: <p>标签内容</p>
        # @type Content: String

        attr_accessor :Content

        def initialize(content=nil)
          @Content = content
        end

        def deserialize(params)
          @Content = params['Content']
        end
      end

      # CreatePromptTemplateLabel返回参数结构体
      class CreatePromptTemplateLabelResponse < TencentCloud::Common::AbstractModel
        # @param PromptTemplateLabelId: <p>提示词模板标签ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PromptTemplateLabelId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PromptTemplateLabelId, :RequestId

        def initialize(prompttemplatelabelid=nil, requestid=nil)
          @PromptTemplateLabelId = prompttemplatelabelid
          @RequestId = requestid
        end

        def deserialize(params)
          @PromptTemplateLabelId = params['PromptTemplateLabelId']
          @RequestId = params['RequestId']
        end
      end

      # CreatePromptTemplate请求参数结构体
      class CreatePromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param Spec: <p>提示词内容</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplateSpec`

        attr_accessor :SpaceId, :Spec

        def initialize(spaceid=nil, spec=nil)
          @SpaceId = spaceid
          @Spec = spec
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          unless params['Spec'].nil?
            @Spec = PromptTemplateSpec.new
            @Spec.deserialize(params['Spec'])
          end
        end
      end

      # CreatePromptTemplate返回参数结构体
      class CreatePromptTemplateResponse < TencentCloud::Common::AbstractModel
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PromptTemplateId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PromptTemplateId, :RequestId

        def initialize(prompttemplateid=nil, requestid=nil)
          @PromptTemplateId = prompttemplateid
          @RequestId = requestid
        end

        def deserialize(params)
          @PromptTemplateId = params['PromptTemplateId']
          @RequestId = params['RequestId']
        end
      end

      # CreateQAGenerationTask请求参数结构体
      class CreateQAGenerationTaskRequest < TencentCloud::Common::AbstractModel
        # @param DocIdList: <p>待生成 QA 的文档 ID 列表（数量：1~20）</p>
        # @type DocIdList: Array
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String

        attr_accessor :DocIdList, :KbId

        def initialize(docidlist=nil, kbid=nil)
          @DocIdList = docidlist
          @KbId = kbid
        end

        def deserialize(params)
          @DocIdList = params['DocIdList']
          @KbId = params['KbId']
        end
      end

      # CreateQAGenerationTask返回参数结构体
      class CreateQAGenerationTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskIdList: <p>任务 ID 列表</p>
        # @type TaskIdList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskIdList, :RequestId

        def initialize(taskidlist=nil, requestid=nil)
          @TaskIdList = taskidlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskIdList = params['TaskIdList']
          @RequestId = params['RequestId']
        end
      end

      # CreateQAList请求参数结构体
      class CreateQAListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param QaList: <p>批量创建（数量：1~20）</p>
        # @type QaList: Array

        attr_accessor :KbId, :QaList

        def initialize(kbid=nil, qalist=nil)
          @KbId = kbid
          @QaList = qalist
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['QaList'].nil?
            @QaList = []
            params['QaList'].each do |i|
              qacreatespec_tmp = QACreateSpec.new
              qacreatespec_tmp.deserialize(i)
              @QaList << qacreatespec_tmp
            end
          end
        end
      end

      # CreateQAList返回参数结构体
      class CreateQAListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量创建结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateRelease请求参数结构体
      class CreateReleaseRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param AppShareAccessControl: <p>应用分享访问控制配置</p>
        # @type AppShareAccessControl: :class:`Tencentcloud::Adp.v20260520.models.AppShareAccessControl`
        # @param ChannelIdList: <p>渠道ID列表</p>
        # @type ChannelIdList: Array
        # @param CorpShareConfig: <p>企业共享配置</p>
        # @type CorpShareConfig: :class:`Tencentcloud::Adp.v20260520.models.CorpShareConfig`
        # @param Description: <p>发布描述</p>
        # @type Description: String
        # @param IsDevToRelease: <p>将默认知识库中，仅调试生效的知识批量变更为&quot;调试/发布都生效&quot;</p>
        # @type IsDevToRelease: Boolean
        # @param IsPublishAsTemplate: <p>是否同步发布为应用模板</p>
        # @type IsPublishAsTemplate: Boolean
        # @param PortalShareConfig: <p>portal配置</p>
        # @type PortalShareConfig: :class:`Tencentcloud::Adp.v20260520.models.PortalShareConfig`
        # @param A2AConfig: <p>A2A配置</p>
        # @type A2AConfig: :class:`Tencentcloud::Adp.v20260520.models.A2AConfig`

        attr_accessor :AppId, :AppShareAccessControl, :ChannelIdList, :CorpShareConfig, :Description, :IsDevToRelease, :IsPublishAsTemplate, :PortalShareConfig, :A2AConfig

        def initialize(appid=nil, appshareaccesscontrol=nil, channelidlist=nil, corpshareconfig=nil, description=nil, isdevtorelease=nil, ispublishastemplate=nil, portalshareconfig=nil, a2aconfig=nil)
          @AppId = appid
          @AppShareAccessControl = appshareaccesscontrol
          @ChannelIdList = channelidlist
          @CorpShareConfig = corpshareconfig
          @Description = description
          @IsDevToRelease = isdevtorelease
          @IsPublishAsTemplate = ispublishastemplate
          @PortalShareConfig = portalshareconfig
          @A2AConfig = a2aconfig
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['AppShareAccessControl'].nil?
            @AppShareAccessControl = AppShareAccessControl.new
            @AppShareAccessControl.deserialize(params['AppShareAccessControl'])
          end
          @ChannelIdList = params['ChannelIdList']
          unless params['CorpShareConfig'].nil?
            @CorpShareConfig = CorpShareConfig.new
            @CorpShareConfig.deserialize(params['CorpShareConfig'])
          end
          @Description = params['Description']
          @IsDevToRelease = params['IsDevToRelease']
          @IsPublishAsTemplate = params['IsPublishAsTemplate']
          unless params['PortalShareConfig'].nil?
            @PortalShareConfig = PortalShareConfig.new
            @PortalShareConfig.deserialize(params['PortalShareConfig'])
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
        end
      end

      # CreateRelease返回参数结构体
      class CreateReleaseResponse < TencentCloud::Common::AbstractModel
        # @param NeedApproval: <p>need_approval</p>
        # @type NeedApproval: Boolean
        # @param ReleaseId: <p>release_id</p>
        # @type ReleaseId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NeedApproval, :ReleaseId, :RequestId

        def initialize(needapproval=nil, releaseid=nil, requestid=nil)
          @NeedApproval = needapproval
          @ReleaseId = releaseid
          @RequestId = requestid
        end

        def deserialize(params)
          @NeedApproval = params['NeedApproval']
          @ReleaseId = params['ReleaseId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSSEToken请求参数结构体
      class CreateSSETokenRequest < TencentCloud::Common::AbstractModel
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param AppId: <p>应用ID</p>
        # @type AppId: String

        attr_accessor :LoginUin, :LoginSubAccountUin, :AppId

        def initialize(loginuin=nil, loginsubaccountuin=nil, appid=nil)
          @LoginUin = loginuin
          @LoginSubAccountUin = loginsubaccountuin
          @AppId = appid
        end

        def deserialize(params)
          @LoginUin = params['LoginUin']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @AppId = params['AppId']
        end
      end

      # CreateSSEToken返回参数结构体
      class CreateSSETokenResponse < TencentCloud::Common::AbstractModel
        # @param Token: <p>SSE 鉴权 Token</p>
        # @type Token: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Token, :RequestId

        def initialize(token=nil, requestid=nil)
          @Token = token
          @RequestId = requestid
        end

        def deserialize(params)
          @Token = params['Token']
          @RequestId = params['RequestId']
        end
      end

      # CreateSimilarQuestion请求参数结构体
      class CreateSimilarQuestionRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param Answer: <p>答案</p>
        # @type Answer: String

        attr_accessor :KbId, :Question, :Answer

        def initialize(kbid=nil, question=nil, answer=nil)
          @KbId = kbid
          @Question = question
          @Answer = answer
        end

        def deserialize(params)
          @KbId = params['KbId']
          @Question = params['Question']
          @Answer = params['Answer']
        end
      end

      # CreateSimilarQuestion返回参数结构体
      class CreateSimilarQuestionResponse < TencentCloud::Common::AbstractModel
        # @param QuestionList: <p>生成的相似问列表</p>
        # @type QuestionList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :QuestionList, :RequestId

        def initialize(questionlist=nil, requestid=nil)
          @QuestionList = questionlist
          @RequestId = requestid
        end

        def deserialize(params)
          @QuestionList = params['QuestionList']
          @RequestId = params['RequestId']
        end
      end

      # CreateSkill请求参数结构体
      class CreateSkillRequest < TencentCloud::Common::AbstractModel
        # @param CreateType: <p>Skill 创建方式，必填；仅允许</p><p>枚举值：</p><ul><li>1： FILE_UPLOAD（文件上传）</li><li>3： AIGC（AIGC生成）</li></ul>
        # @type CreateType: Integer
        # @param FileUrl: <p>skill包文件地址（zip）；FILE_UPLOAD / AIGC 均必填</p>
        # @type FileUrl: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param DisplayDescription: <p>skill展示描述</p>
        # @type DisplayDescription: String
        # @param DisplayName: <p>skill展示名称</p>
        # @type DisplayName: String
        # @param IconUrl: <p>图标地址</p>
        # @type IconUrl: String
        # @param Name: <p>skill业务唯一标识名（同企业下唯一）；未传时从skill包解析</p>
        # @type Name: String
        # @param SkillVersion: <p>版本号</p>
        # @type SkillVersion: String
        # @param UpdateDescription: <p>版本变更说明</p>
        # @type UpdateDescription: String

        attr_accessor :CreateType, :FileUrl, :SpaceId, :DisplayDescription, :DisplayName, :IconUrl, :Name, :SkillVersion, :UpdateDescription

        def initialize(createtype=nil, fileurl=nil, spaceid=nil, displaydescription=nil, displayname=nil, iconurl=nil, name=nil, skillversion=nil, updatedescription=nil)
          @CreateType = createtype
          @FileUrl = fileurl
          @SpaceId = spaceid
          @DisplayDescription = displaydescription
          @DisplayName = displayname
          @IconUrl = iconurl
          @Name = name
          @SkillVersion = skillversion
          @UpdateDescription = updatedescription
        end

        def deserialize(params)
          @CreateType = params['CreateType']
          @FileUrl = params['FileUrl']
          @SpaceId = params['SpaceId']
          @DisplayDescription = params['DisplayDescription']
          @DisplayName = params['DisplayName']
          @IconUrl = params['IconUrl']
          @Name = params['Name']
          @SkillVersion = params['SkillVersion']
          @UpdateDescription = params['UpdateDescription']
        end
      end

      # CreateSkill返回参数结构体
      class CreateSkillResponse < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>创建成功后的skillID</p>
        # @type SkillId: String
        # @param VersionId: <p>创建成功后的版本ID</p>
        # @type VersionId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SkillId, :VersionId, :RequestId

        def initialize(skillid=nil, versionid=nil, requestid=nil)
          @SkillId = skillid
          @VersionId = versionid
          @RequestId = requestid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @VersionId = params['VersionId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSkillShare请求参数结构体
      class CreateSkillShareRequest < TencentCloud::Common::AbstractModel
        # @param ApplyRemark: <p>必填，申请备注（弹窗&quot;申请备注&quot;）</p>
        # @type ApplyRemark: String
        # @param SkillId: <p>必填，原skill_id</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID，必填</p>
        # @type SpaceId: String
        # @param VersionId: <p>必填，被共享的版本id（必须高于已共享版本）</p>
        # @type VersionId: String
        # @param CorpShareConfig: <p>共享配置</p>
        # @type CorpShareConfig: :class:`Tencentcloud::Adp.v20260520.models.SkillCorpShareConfig`

        attr_accessor :ApplyRemark, :SkillId, :SpaceId, :VersionId, :CorpShareConfig

        def initialize(applyremark=nil, skillid=nil, spaceid=nil, versionid=nil, corpshareconfig=nil)
          @ApplyRemark = applyremark
          @SkillId = skillid
          @SpaceId = spaceid
          @VersionId = versionid
          @CorpShareConfig = corpshareconfig
        end

        def deserialize(params)
          @ApplyRemark = params['ApplyRemark']
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
          @VersionId = params['VersionId']
          unless params['CorpShareConfig'].nil?
            @CorpShareConfig = SkillCorpShareConfig.new
            @CorpShareConfig.deserialize(params['CorpShareConfig'])
          end
        end
      end

      # CreateSkillShare返回参数结构体
      class CreateSkillShareResponse < TencentCloud::Common::AbstractModel
        # @param NeedApproval: <p>是否走了审批流（false表示无需审批已直接创建共享任务）</p>
        # @type NeedApproval: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NeedApproval, :RequestId

        def initialize(needapproval=nil, requestid=nil)
          @NeedApproval = needapproval
          @RequestId = requestid
        end

        def deserialize(params)
          @NeedApproval = params['NeedApproval']
          @RequestId = params['RequestId']
        end
      end

      # CreateSpace请求参数结构体
      class CreateSpaceRequest < TencentCloud::Common::AbstractModel
        # @param Name: 工作空间名称,长度最大30个字符
        # @type Name: String
        # @param Description: 空间描述，长度最大150个字符
        # @type Description: String

        attr_accessor :Name, :Description

        def initialize(name=nil, description=nil)
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # CreateSpace返回参数结构体
      class CreateSpaceResponse < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间id
        # @type SpaceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SpaceId, :RequestId

        def initialize(spaceid=nil, requestid=nil)
          @SpaceId = spaceid
          @RequestId = requestid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @RequestId = params['RequestId']
        end
      end

      # CreateVariable请求参数结构体
      class CreateVariableRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param Variable: 变量信息
        # @type Variable: :class:`Tencentcloud::Adp.v20260520.models.Variable`

        attr_accessor :AppId, :Variable

        def initialize(appid=nil, variable=nil)
          @AppId = appid
          @Variable = variable
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['Variable'].nil?
            @Variable = Variable.new
            @Variable.deserialize(params['Variable'])
          end
        end
      end

      # CreateVariable返回参数结构体
      class CreateVariableResponse < TencentCloud::Common::AbstractModel
        # @param VariableId: variable_id
        # @type VariableId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :VariableId, :RequestId

        def initialize(variableid=nil, requestid=nil)
          @VariableId = variableid
          @RequestId = requestid
        end

        def deserialize(params)
          @VariableId = params['VariableId']
          @RequestId = params['RequestId']
        end
      end

      # CreateWebSocketToken请求参数结构体
      class CreateWebSocketTokenRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String

        attr_accessor :Type, :AppId, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId

        def initialize(type=nil, appid=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil)
          @Type = type
          @AppId = appid
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
        end

        def deserialize(params)
          @Type = params['Type']
          @AppId = params['AppId']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
        end
      end

      # CreateWebSocketToken返回参数结构体
      class CreateWebSocketTokenResponse < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Token: <p>WebSocket Token</p>
        # @type Token: String
        # @param UserId: <p>用户ID，在后续DescribeUserDialogConfig接口中会使用</p>
        # @type UserId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppId, :Token, :UserId, :RequestId

        def initialize(appid=nil, token=nil, userid=nil, requestid=nil)
          @AppId = appid
          @Token = token
          @UserId = userid
          @RequestId = requestid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Token = params['Token']
          @UserId = params['UserId']
          @RequestId = params['RequestId']
        end
      end

      # CreateWorkflowRun请求参数结构体
      class CreateWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID, 获取方法参看如何获取 <a href="https://cloud.tencent.com/document/product/1759/109469#4eecb8c1-6ce4-45f5-8fa2-b269449d8efa">AppId</a></p>
        # @type AppId: String
        # @param Domain: <p>运行环境。1:开发域，2:生产域</p>
        # @type Domain: Integer
        # @param Query: <p>用户输入的内容</p>
        # @type Query: String
        # @param CustomVariableList: <p>API参数配置</p>
        # @type CustomVariableList: Array
        # @param UserId: <p>用户ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Domain, :Query, :CustomVariableList, :UserId

        def initialize(appid=nil, domain=nil, query=nil, customvariablelist=nil, userid=nil)
          @AppId = appid
          @Domain = domain
          @Query = query
          @CustomVariableList = customvariablelist
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Domain = params['Domain']
          @Query = params['Query']
          unless params['CustomVariableList'].nil?
            @CustomVariableList = []
            params['CustomVariableList'].each do |i|
              customvariable_tmp = CustomVariable.new
              customvariable_tmp.deserialize(i)
              @CustomVariableList << customvariable_tmp
            end
          end
          @UserId = params['UserId']
        end
      end

      # CreateWorkflowRun返回参数结构体
      class CreateWorkflowRunResponse < TencentCloud::Common::AbstractModel
        # @param WorkflowRunId: <p>工作流运行实例的ID</p>
        # @type WorkflowRunId: String
        # @param CreateTime: <p>创建时间（毫秒时间戳）</p>
        # @type CreateTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkflowRunId, :CreateTime, :RequestId

        def initialize(workflowrunid=nil, createtime=nil, requestid=nil)
          @WorkflowRunId = workflowrunid
          @CreateTime = createtime
          @RequestId = requestid
        end

        def deserialize(params)
          @WorkflowRunId = params['WorkflowRunId']
          @CreateTime = params['CreateTime']
          @RequestId = params['RequestId']
        end
      end

      # CreateWorkspaceCredential请求参数结构体
      class CreateWorkspaceCredentialRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String

        attr_accessor :Type, :WorkspaceId, :AppId, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId

        def initialize(type=nil, workspaceid=nil, appid=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil)
          @Type = type
          @WorkspaceId = workspaceid
          @AppId = appid
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
        end

        def deserialize(params)
          @Type = params['Type']
          @WorkspaceId = params['WorkspaceId']
          @AppId = params['AppId']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
        end
      end

      # CreateWorkspaceCredential返回参数结构体
      class CreateWorkspaceCredentialResponse < TencentCloud::Common::AbstractModel
        # @param StorageType: <p>存储类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StorageType: String
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :StorageType, :WorkspaceId, :RequestId

        def initialize(storagetype=nil, workspaceid=nil, requestid=nil)
          @StorageType = storagetype
          @WorkspaceId = workspaceid
          @RequestId = requestid
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @WorkspaceId = params['WorkspaceId']
          @RequestId = params['RequestId']
        end
      end

      # CronSchedule
      class CronSchedule < TencentCloud::Common::AbstractModel
        # @param Expression: cron表达式
        # @type Expression: String

        attr_accessor :Expression

        def initialize(expression=nil)
          @Expression = expression
        end

        def deserialize(params)
          @Expression = params['Expression']
        end
      end

      # 工作流的API参数
      class CustomVariable < TencentCloud::Common::AbstractModel
        # @param Name: 参数名称
        # @type Name: String
        # @param Value: 参数的值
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

      # 数据库检索配置
      class DBRetrievalConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # DailySchedule
      class DailySchedule < TencentCloud::Common::AbstractModel
        # @param TimeOfDay: 时间
        # @type TimeOfDay: String

        attr_accessor :TimeOfDay

        def initialize(timeofday=nil)
          @TimeOfDay = timeofday
        end

        def deserialize(params)
          @TimeOfDay = params['TimeOfDay']
        end
      end

      # 重复文件处理规则
      class DeDuplicateStrategy < TencentCloud::Common::AbstractModel
        # @param CheckType: <p>校验方式：1=按文档内容判断是否相同<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DUPLICATE_FILE_CHECK_TYPE_UNKNOWN</td><td>0</td><td>未知</td></tr><tr><td>DUPLICATE_FILE_CHECK_TYPE_COS_HASH</td><td>1</td><td>按文档内容（cos_hash）判断是否相同</td></tr></tbody></table></p>
        # @type CheckType: Integer
        # @param HandleType: <p>处理方式：1=返回报错，2=跳过并返回重复的文档 ID<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DUPLICATE_FILE_HANDLE_TYPE_UNKNOWN</td><td>0</td><td>未知</td></tr><tr><td>DUPLICATE_FILE_HANDLE_TYPE_RETURN_ERR</td><td>1</td><td>返回报错</td></tr><tr><td>DUPLICATE_FILE_HANDLE_TYPE_SKIP</td><td>2</td><td>跳过，返回重复的文档 ID</td></tr></tbody></table></p>
        # @type HandleType: Integer

        attr_accessor :CheckType, :HandleType

        def initialize(checktype=nil, handletype=nil)
          @CheckType = checktype
          @HandleType = handletype
        end

        def deserialize(params)
          @CheckType = params['CheckType']
          @HandleType = params['HandleType']
        end
      end

      # DeleteAgent请求参数结构体
      class DeleteAgentRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param AgentId: <p>待删除AgentId</p>
        # @type AgentId: String
        # @param CollaborationMode: 协作模式；0-Claw模式；1-Multi-Agent模式
        # @type CollaborationMode: Integer

        attr_accessor :AppId, :AgentId, :CollaborationMode

        def initialize(appid=nil, agentid=nil, collaborationmode=nil)
          @AppId = appid
          @AgentId = agentid
          @CollaborationMode = collaborationmode
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AgentId = params['AgentId']
          @CollaborationMode = params['CollaborationMode']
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

      # DeleteApp请求参数结构体
      class DeleteAppRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>app_id</p>
        # @type AppId: String
        # @param Reason: <p>删除原因(非必填,审批时展示)</p>
        # @type Reason: String

        attr_accessor :AppId, :Reason

        def initialize(appid=nil, reason=nil)
          @AppId = appid
          @Reason = reason
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Reason = params['Reason']
        end
      end

      # DeleteApp返回参数结构体
      class DeleteAppResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAppTrigger请求参数结构体
      class DeleteAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # DeleteAppTrigger返回参数结构体
      class DeleteAppTriggerResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCategory请求参数结构体
      class DeleteCategoryRequest < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>待删除的分类 ID</p>
        # @type CategoryId: String
        # @param CategoryType: <p>分类类型（不可为 0，取值：1=文档分类，2=问答分类）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CATEGORY_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>CATEGORY_TYPE_DOC</td><td>1</td><td>文档分类</td></tr><tr><td>CATEGORY_TYPE_QA</td><td>2</td><td>问答分类</td></tr></tbody></table></p>
        # @type CategoryType: Integer
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String

        attr_accessor :CategoryId, :CategoryType, :KbId

        def initialize(categoryid=nil, categorytype=nil, kbid=nil)
          @CategoryId = categoryid
          @CategoryType = categorytype
          @KbId = kbid
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @CategoryType = params['CategoryType']
          @KbId = params['KbId']
        end
      end

      # DeleteCategory返回参数结构体
      class DeleteCategoryResponse < TencentCloud::Common::AbstractModel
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

      # DeleteChannel请求参数结构体
      class DeleteChannelRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用业务ID</p>
        # @type AppId: String
        # @param ChannelId: <p>渠道业务ID</p>
        # @type ChannelId: String
        # @param Scene: <p>渠道场景：0-B端场景，1-C端场景</p>
        # @type Scene: Integer

        attr_accessor :AppId, :ChannelId, :Scene

        def initialize(appid=nil, channelid=nil, scene=nil)
          @AppId = appid
          @ChannelId = channelid
          @Scene = scene
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ChannelId = params['ChannelId']
          @Scene = params['Scene']
        end
      end

      # DeleteChannel返回参数结构体
      class DeleteChannelResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConversation请求参数结构体
      class DeleteConversationRequest < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String

        attr_accessor :ConversationId, :Type, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode

        def initialize(conversationid=nil, type=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil)
          @ConversationId = conversationid
          @Type = type
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @Type = params['Type']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
        end
      end

      # DeleteConversation返回参数结构体
      class DeleteConversationResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDocList请求参数结构体
      class DeleteDocListRequest < TencentCloud::Common::AbstractModel
        # @param DocIdList: <p>待删除的文档 ID 列表（数量：1~20）</p>
        # @type DocIdList: Array
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String

        attr_accessor :DocIdList, :KbId

        def initialize(docidlist=nil, kbid=nil)
          @DocIdList = docidlist
          @KbId = kbid
        end

        def deserialize(params)
          @DocIdList = params['DocIdList']
          @KbId = params['KbId']
        end
      end

      # DeleteDocList返回参数结构体
      class DeleteDocListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量删除结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteKB请求参数结构体
      class DeleteKBRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param SpaceId: <p>工作空间 ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :SpaceId

        def initialize(kbid=nil, spaceid=nil)
          @KbId = kbid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @SpaceId = params['SpaceId']
        end
      end

      # DeleteKB返回参数结构体
      class DeleteKBResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLabelList请求参数结构体
      class DeleteLabelListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param LabelIdList: <p>待删除标签 ID 列表（数量：1~20）</p>
        # @type LabelIdList: Array

        attr_accessor :KbId, :LabelIdList

        def initialize(kbid=nil, labelidlist=nil)
          @KbId = kbid
          @LabelIdList = labelidlist
        end

        def deserialize(params)
          @KbId = params['KbId']
          @LabelIdList = params['LabelIdList']
        end
      end

      # DeleteLabelList返回参数结构体
      class DeleteLabelListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量删除结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteMsgRecordCategory请求参数结构体
      class DeleteMsgRecordCategoryRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param CategoryId: <p>待删除的分类业务 ID</p>
        # @type CategoryId: String

        attr_accessor :AppId, :CategoryId

        def initialize(appid=nil, categoryid=nil)
          @AppId = appid
          @CategoryId = categoryid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @CategoryId = params['CategoryId']
        end
      end

      # DeleteMsgRecordCategory返回参数结构体
      class DeleteMsgRecordCategoryResponse < TencentCloud::Common::AbstractModel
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

      # DeletePlugin请求参数结构体
      class DeletePluginRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param LoginUin: <p>登录用户主账号(集成商模式必填)</p>
        # @type LoginUin: String
        # @param LoginSubAccountUin: <p>登录用户子账号(集成商模式必填)</p>
        # @type LoginSubAccountUin: String

        attr_accessor :PluginId, :LoginUin, :LoginSubAccountUin

        def initialize(pluginid=nil, loginuin=nil, loginsubaccountuin=nil)
          @PluginId = pluginid
          @LoginUin = loginuin
          @LoginSubAccountUin = loginsubaccountuin
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @LoginUin = params['LoginUin']
          @LoginSubAccountUin = params['LoginSubAccountUin']
        end
      end

      # DeletePlugin返回参数结构体
      class DeletePluginResponse < TencentCloud::Common::AbstractModel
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

      # DeletePromptTemplateLabel请求参数结构体
      class DeletePromptTemplateLabelRequest < TencentCloud::Common::AbstractModel
        # @param PromptTemplateLabelId: 标签ID
        # @type PromptTemplateLabelId: String

        attr_accessor :PromptTemplateLabelId

        def initialize(prompttemplatelabelid=nil)
          @PromptTemplateLabelId = prompttemplatelabelid
        end

        def deserialize(params)
          @PromptTemplateLabelId = params['PromptTemplateLabelId']
        end
      end

      # DeletePromptTemplateLabel返回参数结构体
      class DeletePromptTemplateLabelResponse < TencentCloud::Common::AbstractModel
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

      # DeletePromptTemplate请求参数结构体
      class DeletePromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String

        attr_accessor :SpaceId, :PromptTemplateId

        def initialize(spaceid=nil, prompttemplateid=nil)
          @SpaceId = spaceid
          @PromptTemplateId = prompttemplateid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @PromptTemplateId = params['PromptTemplateId']
        end
      end

      # DeletePromptTemplate返回参数结构体
      class DeletePromptTemplateResponse < TencentCloud::Common::AbstractModel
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

      # DeleteQAList请求参数结构体
      class DeleteQAListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param QaIdList: <p>待删除的 QA ID 列表（数量：1~20）</p>
        # @type QaIdList: Array

        attr_accessor :KbId, :QaIdList

        def initialize(kbid=nil, qaidlist=nil)
          @KbId = kbid
          @QaIdList = qaidlist
        end

        def deserialize(params)
          @KbId = params['KbId']
          @QaIdList = params['QaIdList']
        end
      end

      # DeleteQAList返回参数结构体
      class DeleteQAListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量删除结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteSkill请求参数结构体
      class DeleteSkillRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>Skill ID，必填</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID，必填</p>
        # @type SpaceId: String

        attr_accessor :SkillId, :SpaceId

        def initialize(skillid=nil, spaceid=nil)
          @SkillId = skillid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
        end
      end

      # DeleteSkill返回参数结构体
      class DeleteSkillResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSkillShare请求参数结构体
      class DeleteSkillShareRequest < TencentCloud::Common::AbstractModel
        # @param ApplyRemark: <p>申请备注，必填（弹窗&quot;申请备注&quot;）</p>
        # @type ApplyRemark: String
        # @param SkillId: <p>原 Skill ID，必填（前端无须感知 _shared 后缀）</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID，必填</p>
        # @type SpaceId: String
        # @param VersionId: <p>原版本 ID，必填（与 CreateSkillShare 上架时传的同一 version_id）</p>
        # @type VersionId: String

        attr_accessor :ApplyRemark, :SkillId, :SpaceId, :VersionId

        def initialize(applyremark=nil, skillid=nil, spaceid=nil, versionid=nil)
          @ApplyRemark = applyremark
          @SkillId = skillid
          @SpaceId = spaceid
          @VersionId = versionid
        end

        def deserialize(params)
          @ApplyRemark = params['ApplyRemark']
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
          @VersionId = params['VersionId']
        end
      end

      # DeleteSkillShare返回参数结构体
      class DeleteSkillShareResponse < TencentCloud::Common::AbstractModel
        # @param NeedApproval: <p>是否走审批流（false 表示无需审批已直接执行下架）</p>
        # @type NeedApproval: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NeedApproval, :RequestId

        def initialize(needapproval=nil, requestid=nil)
          @NeedApproval = needapproval
          @RequestId = requestid
        end

        def deserialize(params)
          @NeedApproval = params['NeedApproval']
          @RequestId = params['RequestId']
        end
      end

      # DeleteSpace请求参数结构体
      class DeleteSpaceRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间id
        # @type SpaceId: String

        attr_accessor :SpaceId

        def initialize(spaceid=nil)
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
        end
      end

      # DeleteSpace返回参数结构体
      class DeleteSpaceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteVariable请求参数结构体
      class DeleteVariableRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param VariableId: variable_id
        # @type VariableId: String
        # @param ModuleType: module_type。枚举值: 1:环境参数, 2:应用参数, 3:系统参数, -1:所有参数
        # @type ModuleType: Integer

        attr_accessor :AppId, :VariableId, :ModuleType

        def initialize(appid=nil, variableid=nil, moduletype=nil)
          @AppId = appid
          @VariableId = variableid
          @ModuleType = moduletype
        end

        def deserialize(params)
          @AppId = params['AppId']
          @VariableId = params['VariableId']
          @ModuleType = params['ModuleType']
        end
      end

      # DeleteVariable返回参数结构体
      class DeleteVariableResponse < TencentCloud::Common::AbstractModel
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

      # DescribeAccountList请求参数结构体
      class DescribeAccountListRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码</p><p>从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>分页数量</p><p>取值范围：[1, 100]</p><p>单位：个</p><p>最大100</p>
        # @type PageSize: Integer
        # @param FilterList: <p>参数过滤</p><p>支持SpaceId,NIckName 过滤查询</p>
        # @type FilterList: Array

        attr_accessor :PageNumber, :PageSize, :FilterList

        def initialize(pagenumber=nil, pagesize=nil, filterlist=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @FilterList = filterlist
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
        end
      end

      # DescribeAccountList返回参数结构体
      class DescribeAccountListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: String
        # @param AccountList: <p>员工列表</p>
        # @type AccountList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AccountList, :RequestId

        def initialize(totalcount=nil, accountlist=nil, requestid=nil)
          @TotalCount = totalcount
          @AccountList = accountlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AccountList'].nil?
            @AccountList = []
            params['AccountList'].each do |i|
              accountinfo_tmp = AccountInfo.new
              accountinfo_tmp.deserialize(i)
              @AccountList << accountinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentDetail请求参数结构体
      class DescribeAgentDetailRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param AgentId: <p>AgentId</p>
        # @type AgentId: String

        attr_accessor :AppId, :AgentId

        def initialize(appid=nil, agentid=nil)
          @AppId = appid
          @AgentId = agentid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AgentId = params['AgentId']
        end
      end

      # DescribeAgentDetail返回参数结构体
      class DescribeAgentDetailResponse < TencentCloud::Common::AbstractModel
        # @param Agent: <p>Agent信息</p>
        # @type Agent: :class:`Tencentcloud::Adp.v20260520.models.AgentDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Agent, :RequestId

        def initialize(agent=nil, requestid=nil)
          @Agent = agent
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Agent'].nil?
            @Agent = AgentDetail.new
            @Agent.deserialize(params['Agent'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentReleasePreviewList请求参数结构体
      class DescribeAgentReleasePreviewListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param PageNumber: <p>页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量在1到200之间</p>
        # @type PageSize: Integer
        # @param Query: <p>查询关键字, 用于模糊匹配标题</p>
        # @type Query: String
        # @param FilterList: <p>过滤条件</p><p>入参限制：支持 StartTime、EndTime、ActionList、ReleaseStatusList</p>
        # @type FilterList: Array

        attr_accessor :AppId, :PageNumber, :PageSize, :Query, :FilterList

        def initialize(appid=nil, pagenumber=nil, pagesize=nil, query=nil, filterlist=nil)
          @AppId = appid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @FilterList = filterlist
        end

        def deserialize(params)
          @AppId = params['AppId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
        end
      end

      # DescribeAgentReleasePreviewList返回参数结构体
      class DescribeAgentReleasePreviewListResponse < TencentCloud::Common::AbstractModel
        # @param ReleaseList: <p>发布预览列表</p>
        # @type ReleaseList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReleaseList, :TotalCount, :RequestId

        def initialize(releaselist=nil, totalcount=nil, requestid=nil)
          @ReleaseList = releaselist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReleaseList'].nil?
            @ReleaseList = []
            params['ReleaseList'].each do |i|
              agentreleasepreview_tmp = AgentReleasePreview.new
              agentreleasepreview_tmp.deserialize(i)
              @ReleaseList << agentreleasepreview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentSummaryList请求参数结构体
      class DescribeAgentSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param Scope: <p>查询范围；0-单应用查询；1-跨应用查询</p>
        # @type Scope: Integer
        # @param AppId: <p>应用Id，Scope=0 时为目标应用ID（必填）；scope=1 时无需填写</p>
        # @type AppId: String
        # @param FilterList: <p>过滤条件（name: "SearchWord", "SpaceId", "AgentSource", "AppId"）</p>
        # @type FilterList: Array
        # @param PageSize: <p>每页数目</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>页码</p>
        # @type PageNumber: Integer

        attr_accessor :Scope, :AppId, :FilterList, :PageSize, :PageNumber

        def initialize(scope=nil, appid=nil, filterlist=nil, pagesize=nil, pagenumber=nil)
          @Scope = scope
          @AppId = appid
          @FilterList = filterlist
          @PageSize = pagesize
          @PageNumber = pagenumber
        end

        def deserialize(params)
          @Scope = params['Scope']
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
        end
      end

      # DescribeAgentSummaryList返回参数结构体
      class DescribeAgentSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param AgentList: <p>Agent摘要信息</p>
        # @type AgentList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AgentList, :RequestId

        def initialize(totalcount=nil, agentlist=nil, requestid=nil)
          @TotalCount = totalcount
          @AgentList = agentlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AgentList'].nil?
            @AgentList = []
            params['AgentList'].each do |i|
              agentsummary_tmp = AgentSummary.new
              agentsummary_tmp.deserialize(i)
              @AgentList << agentsummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApp请求参数结构体
      class DescribeAppRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Domain: <p>应用域: ADP_DOMAIN_DEV(1)=开发域, ADP_DOMAIN_PROD(2)=发布域。枚举值: 1:开发域, 2:生产域</p>
        # @type Domain: Integer
        # @param FieldMask: <p>字段掩码，指定需要返回的字段(Paths为空则返回所有字段)。Paths枚举值：AppConfig(应用配置), SecretInfo(应用密钥信息), ShareUrlInfo(分享链接信息), SpecialStatusInfo(特殊状态信息), SearchResourceStatus(搜索资源状态), SharedKbList(应用引用的共享知识库列表),CorpShareConfig(企业共享配置), FileVolumeMountList(云盘挂载列表), A2AConfig(A2A启用配置)</p>
        # @type FieldMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param StatusType: <p>特殊状态类型(当FieldMask包含SpecialStatusInfo时必填)。枚举值: 1:回滚状态, 2:首次导入状态</p>
        # @type StatusType: Integer

        attr_accessor :AppId, :Domain, :FieldMask, :StatusType

        def initialize(appid=nil, domain=nil, fieldmask=nil, statustype=nil)
          @AppId = appid
          @Domain = domain
          @FieldMask = fieldmask
          @StatusType = statustype
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Domain = params['Domain']
          unless params['FieldMask'].nil?
            @FieldMask = FieldMask.new
            @FieldMask.deserialize(params['FieldMask'])
          end
          @StatusType = params['StatusType']
        end
      end

      # DescribeApp返回参数结构体
      class DescribeAppResponse < TencentCloud::Common::AbstractModel
        # @param App: <p>应用详情</p>
        # @type App: :class:`Tencentcloud::Adp.v20260520.models.App`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :App, :RequestId

        def initialize(app=nil, requestid=nil)
          @App = app
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['App'].nil?
            @App = App.new
            @App.deserialize(params['App'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppStatisticsOverview请求参数结构体
      class DescribeAppStatisticsOverviewRequest < TencentCloud::Common::AbstractModel
        # @param AppType: <p>应用类型。可选值：APP_TYPE_RAG（RAG）、APP_TYPE_WORKFLOW（Workflow）、APP_TYPE_CLAW（Claw）、APP_TYPE_MULTIAGENT（MultiAgent）；本期仅 APP_TYPE_RAG 生效，其余为预留值，传入将返回 InvalidParameter</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TYPE_UNSPECIFIED</td><td>0</td><td>未指定（无效值，请求勿传）</td></tr><tr><td>APP_TYPE_RAG</td><td>1</td><td>RAG（本期唯一支持）</td></tr><tr><td>APP_TYPE_WORKFLOW</td><td>2</td><td>Workflow（预留，暂不支持）</td></tr><tr><td>APP_TYPE_CLAW</td><td>3</td><td>Claw（预留，暂不支持）</td></tr><tr><td>APP_TYPE_MULTIAGENT</td><td>4</td><td>MultiAgent（预留，暂不支持）</td></tr></tbody></table>
        # @type AppType: Integer
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：应用视图（VIEW_TYPE_APP），scope_id 填应用 ID（uint64 雪花 ID 的十进制字符串）</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param SpaceId: <p>空间 ID</p><p>参数格式：<p>空间 ID</p></p><p>默认值：default_space</p>
        # @type SpaceId: String
        # @param AppId: <p>应用 ID</p><p>参数格式：</p><p>应用 ID</p><p></p><p>参考值：2099767969573745984</p>
        # @type AppId: String
        # @param FilterList: <p>扩展过滤。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：space_id（空间 ID）、channel_type（调用方式/渠道类型，取值参考 trpc.adp.common.v2.ChannelType 枚举名）；channel_type 不传时按全部渠道聚合</p>
        # @type FilterList: Array

        attr_accessor :AppType, :TimeRange, :ViewScope, :SpaceId, :AppId, :FilterList

        def initialize(apptype=nil, timerange=nil, viewscope=nil, spaceid=nil, appid=nil, filterlist=nil)
          @AppType = apptype
          @TimeRange = timerange
          @ViewScope = viewscope
          @SpaceId = spaceid
          @AppId = appid
          @FilterList = filterlist
        end

        def deserialize(params)
          @AppType = params['AppType']
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          @SpaceId = params['SpaceId']
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
        end
      end

      # DescribeAppStatisticsOverview返回参数结构体
      class DescribeAppStatisticsOverviewResponse < TencentCloud::Common::AbstractModel
        # @param AvgFirstTokenTime: <p>首 tokens 平均耗时（毫秒）</p>
        # @type AvgFirstTokenTime: String
        # @param AvgTotalTokenTime: <p>总 tokens 平均耗时（毫秒）</p>
        # @type AvgTotalTokenTime: String
        # @param CallSuccessRate: <p>应用调用成功率（百分比，0~100）</p>
        # @type CallSuccessRate: Float
        # @param ReplyTypeDistributionList: <p>回复类型分布列表；按 app_type 统计，已补全所有回复方式并按固定顺序返回，无数据的回复方式 call_count 为 0</p>
        # @type ReplyTypeDistributionList: Array
        # @param TotalCallCount: <p>总调用次数</p>
        # @type TotalCallCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AvgFirstTokenTime, :AvgTotalTokenTime, :CallSuccessRate, :ReplyTypeDistributionList, :TotalCallCount, :RequestId

        def initialize(avgfirsttokentime=nil, avgtotaltokentime=nil, callsuccessrate=nil, replytypedistributionlist=nil, totalcallcount=nil, requestid=nil)
          @AvgFirstTokenTime = avgfirsttokentime
          @AvgTotalTokenTime = avgtotaltokentime
          @CallSuccessRate = callsuccessrate
          @ReplyTypeDistributionList = replytypedistributionlist
          @TotalCallCount = totalcallcount
          @RequestId = requestid
        end

        def deserialize(params)
          @AvgFirstTokenTime = params['AvgFirstTokenTime']
          @AvgTotalTokenTime = params['AvgTotalTokenTime']
          @CallSuccessRate = params['CallSuccessRate']
          unless params['ReplyTypeDistributionList'].nil?
            @ReplyTypeDistributionList = []
            params['ReplyTypeDistributionList'].each do |i|
              distribution_tmp = Distribution.new
              distribution_tmp.deserialize(i)
              @ReplyTypeDistributionList << distribution_tmp
            end
          end
          @TotalCallCount = params['TotalCallCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppSummaryList请求参数结构体
      class DescribeAppSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间ID(必填)
        # @type SpaceId: String
        # @param FilterList: 过滤条件(多个Filter之间为AND关系,同一Filter的多个Values为OR关系): - AppStatus: 应用状态,枚举值,精确匹配(APP_STATUS_OFFLINE=1/APP_STATUS_RUNNING=2/APP_STATUS_DISABLED=3) - AppMode: 应用模式,枚举值,精确匹配(APP_MODE_STANDARD=1/APP_MODE_AGENT=2/APP_MODE_SINGLE_WORKFLOW=3/APP_MODE_CLAW_AGENT=4)
        # @type FilterList: Array
        # @param PageNumber: 页码(从0开始)
        # @type PageNumber: Integer
        # @param PageSize: 每页数量(最大值:100)
        # @type PageSize: Integer
        # @param Query: 模糊查询
        # @type Query: String

        attr_accessor :SpaceId, :FilterList, :PageNumber, :PageSize, :Query

        def initialize(spaceid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil)
          @SpaceId = spaceid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
        end
      end

      # DescribeAppSummaryList返回参数结构体
      class DescribeAppSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param AppSummaryList: 应用摘要列表
        # @type AppSummaryList: Array
        # @param TotalCount: total_count
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppSummaryList, :TotalCount, :RequestId

        def initialize(appsummarylist=nil, totalcount=nil, requestid=nil)
          @AppSummaryList = appsummarylist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AppSummaryList'].nil?
            @AppSummaryList = []
            params['AppSummaryList'].each do |i|
              appsummary_tmp = AppSummary.new
              appsummary_tmp.deserialize(i)
              @AppSummaryList << appsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppTriggerInstance请求参数结构体
      class DescribeAppTriggerInstanceRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param InstanceId: <p>触发器运行实例ID</p>
        # @type InstanceId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :InstanceId, :Scope, :UserId

        def initialize(appid=nil, instanceid=nil, scope=nil, userid=nil)
          @AppId = appid
          @InstanceId = instanceid
          @Scope = scope
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @InstanceId = params['InstanceId']
          @Scope = params['Scope']
          @UserId = params['UserId']
        end
      end

      # DescribeAppTriggerInstance返回参数结构体
      class DescribeAppTriggerInstanceResponse < TencentCloud::Common::AbstractModel
        # @param Instance: <p>应用触发器实例</p>
        # @type Instance: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerInstance`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Instance, :RequestId

        def initialize(instance=nil, requestid=nil)
          @Instance = instance
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Instance'].nil?
            @Instance = AppTriggerInstance.new
            @Instance.deserialize(params['Instance'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppTrigger请求参数结构体
      class DescribeAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # DescribeAppTrigger返回参数结构体
      class DescribeAppTriggerResponse < TencentCloud::Common::AbstractModel
        # @param Trigger: <p>应用触发器信息</p>
        # @type Trigger: :class:`Tencentcloud::Adp.v20260520.models.AppTrigger`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Trigger, :RequestId

        def initialize(trigger=nil, requestid=nil)
          @Trigger = trigger
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Trigger'].nil?
            @Trigger = AppTrigger.new
            @Trigger.deserialize(params['Trigger'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppTriggerRunLogList请求参数结构体
      class DescribeAppTriggerRunLogListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param FilterList: <p>过滤参数</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码</p><p>取值范围：[1, 1000000]</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数据量</p><p>取值范围：[1, 100]</p>
        # @type PageSize: Integer
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :FilterList, :PageNumber, :PageSize, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # DescribeAppTriggerRunLogList返回参数结构体
      class DescribeAppTriggerRunLogListResponse < TencentCloud::Common::AbstractModel
        # @param RunLogList: <p>日志列表</p>
        # @type RunLogList: Array
        # @param TotalCount: <p>日志列表数量</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RunLogList, :TotalCount, :RequestId

        def initialize(runloglist=nil, totalcount=nil, requestid=nil)
          @RunLogList = runloglist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RunLogList'].nil?
            @RunLogList = []
            params['RunLogList'].each do |i|
              apptriggerrunlog_tmp = AppTriggerRunLog.new
              apptriggerrunlog_tmp.deserialize(i)
              @RunLogList << apptriggerrunlog_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAppTriggerSummaryList请求参数结构体
      class DescribeAppTriggerSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param FilterList: <p>参数过滤列表</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码</p><p>取值范围：[1, 1000000]</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p><p>取值范围：[1, 100]</p>
        # @type PageSize: Integer
        # @param Query: <p>模糊查询字符串</p>
        # @type Query: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :FilterList, :PageNumber, :PageSize, :Query, :Scope, :UserId

        def initialize(appid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, scope=nil, userid=nil)
          @AppId = appid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @Scope = scope
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          @Scope = params['Scope']
          @UserId = params['UserId']
        end
      end

      # DescribeAppTriggerSummaryList返回参数结构体
      class DescribeAppTriggerSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>应用触发器数量</p>
        # @type TotalCount: String
        # @param TriggerList: <p>应用触发器列表</p>
        # @type TriggerList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :TriggerList, :RequestId

        def initialize(totalcount=nil, triggerlist=nil, requestid=nil)
          @TotalCount = totalcount
          @TriggerList = triggerlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['TriggerList'].nil?
            @TriggerList = []
            params['TriggerList'].each do |i|
              apptriggersummary_tmp = AppTriggerSummary.new
              apptriggersummary_tmp.deserialize(i)
              @TriggerList << apptriggersummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditLogList请求参数结构体
      class DescribeAuditLogListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间id</p>
        # @type SpaceId: String
        # @param Limit: <p>每页数量</p><p>取值范围：[1, 100]</p>
        # @type Limit: Integer
        # @param SearchAfter: <p>es查询起始位置</p><p>对应接口返回SearchAfter</p>
        # @type SearchAfter: Array
        # @param FilterList: <p>参数过滤</p><p>支持 Action,BizObject,Content<br>支持SpaceId,AccountUin,AppId(最多100个)<br>支持startTime,endTime(秒时间戳)</p>
        # @type FilterList: Array

        attr_accessor :SpaceId, :Limit, :SearchAfter, :FilterList

        def initialize(spaceid=nil, limit=nil, searchafter=nil, filterlist=nil)
          @SpaceId = spaceid
          @Limit = limit
          @SearchAfter = searchafter
          @FilterList = filterlist
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Limit = params['Limit']
          @SearchAfter = params['SearchAfter']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
        end
      end

      # DescribeAuditLogList返回参数结构体
      class DescribeAuditLogListResponse < TencentCloud::Common::AbstractModel
        # @param AuditLogList: <p>操作日志列表</p>
        # @type AuditLogList: Array
        # @param SearchAfter: <p>es查询起始位置</p><p>用于入参查询下一页</p>
        # @type SearchAfter: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AuditLogList, :SearchAfter, :RequestId

        def initialize(auditloglist=nil, searchafter=nil, requestid=nil)
          @AuditLogList = auditloglist
          @SearchAfter = searchafter
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AuditLogList'].nil?
            @AuditLogList = []
            params['AuditLogList'].each do |i|
              auditlog_tmp = AuditLog.new
              auditlog_tmp.deserialize(i)
              @AuditLogList << auditlog_tmp
            end
          end
          @SearchAfter = params['SearchAfter']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAuditLogMeta请求参数结构体
      class DescribeAuditLogMetaRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeAuditLogMeta返回参数结构体
      class DescribeAuditLogMetaResponse < TencentCloud::Common::AbstractModel
        # @param Actions: <p>操作类型列表</p>
        # @type Actions: Array
        # @param BizObjects: <p>操作对象列表</p>
        # @type BizObjects: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Actions, :BizObjects, :RequestId

        def initialize(actions=nil, bizobjects=nil, requestid=nil)
          @Actions = actions
          @BizObjects = bizobjects
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Actions'].nil?
            @Actions = []
            params['Actions'].each do |i|
              auditlogmetafield_tmp = AuditLogMetaField.new
              auditlogmetafield_tmp.deserialize(i)
              @Actions << auditlogmetafield_tmp
            end
          end
          unless params['BizObjects'].nil?
            @BizObjects = []
            params['BizObjects'].each do |i|
              auditlogmetafield_tmp = AuditLogMetaField.new
              auditlogmetafield_tmp.deserialize(i)
              @BizObjects << auditlogmetafield_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeCategoryList请求参数结构体
      class DescribeCategoryListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>过滤条件（多个 Filter 之间为 AND 关系，同一 Filter 的多个 Values 为 OR 关系）：CategoryType-分类类型,枚举值,精确匹配(CATEGORY_TYPE_DOC=1/CATEGORY_TYPE_QA=2); ParentCategoryId-父分类ID,精确匹配</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param Query: <p>关键词搜索</p>
        # @type Query: String
        # @param SummaryListSwitch: <p>开关配置</p>
        # @type SummaryListSwitch: :class:`Tencentcloud::Adp.v20260520.models.SummaryListSwitch`
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :FilterList, :PageNumber, :PageSize, :Query, :SummaryListSwitch, :SpaceId

        def initialize(kbid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, summarylistswitch=nil, spaceid=nil)
          @KbId = kbid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SummaryListSwitch = summarylistswitch
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          unless params['SummaryListSwitch'].nil?
            @SummaryListSwitch = SummaryListSwitch.new
            @SummaryListSwitch.deserialize(params['SummaryListSwitch'])
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeCategoryList返回参数结构体
      class DescribeCategoryListResponse < TencentCloud::Common::AbstractModel
        # @param CategoryList: <p>分类列表</p>
        # @type CategoryList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryList, :TotalCount, :RequestId

        def initialize(categorylist=nil, totalcount=nil, requestid=nil)
          @CategoryList = categorylist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CategoryList'].nil?
            @CategoryList = []
            params['CategoryList'].each do |i|
              kbcategory_tmp = KBCategory.new
              kbcategory_tmp.deserialize(i)
              @CategoryList << kbcategory_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeChannelList请求参数结构体
      class DescribeChannelListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用业务ID</p>
        # @type AppId: String
        # @param Scene: <p>渠道场景：0-B端场景，1-C端场景</p>
        # @type Scene: Integer
        # @param FilterList: <p>过滤条件（可选，支持ChannelType/ChannelStatus等维度）</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码（从1开始）</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量（最大100）</p>
        # @type PageSize: Integer

        attr_accessor :AppId, :Scene, :FilterList, :PageNumber, :PageSize

        def initialize(appid=nil, scene=nil, filterlist=nil, pagenumber=nil, pagesize=nil)
          @AppId = appid
          @Scene = scene
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scene = params['Scene']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # DescribeChannelList返回参数结构体
      class DescribeChannelListResponse < TencentCloud::Common::AbstractModel
        # @param ChannelList: <p>渠道列表</p>
        # @type ChannelList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ChannelList, :TotalCount, :RequestId

        def initialize(channellist=nil, totalcount=nil, requestid=nil)
          @ChannelList = channellist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ChannelList'].nil?
            @ChannelList = []
            params['ChannelList'].each do |i|
              channel_tmp = Channel.new
              channel_tmp.deserialize(i)
              @ChannelList << channel_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeChannel请求参数结构体
      class DescribeChannelRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用业务ID</p>
        # @type AppId: String
        # @param ChannelId: <p>渠道业务ID</p>
        # @type ChannelId: String
        # @param Scene: <p>渠道场景：0-B端场景，1-C端场景</p>
        # @type Scene: Integer

        attr_accessor :AppId, :ChannelId, :Scene

        def initialize(appid=nil, channelid=nil, scene=nil)
          @AppId = appid
          @ChannelId = channelid
          @Scene = scene
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ChannelId = params['ChannelId']
          @Scene = params['Scene']
        end
      end

      # DescribeChannel返回参数结构体
      class DescribeChannelResponse < TencentCloud::Common::AbstractModel
        # @param Channel: <p>渠道信息（含spec）</p>
        # @type Channel: :class:`Tencentcloud::Adp.v20260520.models.Channel`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Channel, :RequestId

        def initialize(channel=nil, requestid=nil)
          @Channel = channel
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Channel'].nil?
            @Channel = Channel.new
            @Channel.deserialize(params['Channel'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConcurrencyLimitDetailList请求参数结构体
      class DescribeConcurrencyLimitDetailListRequest < TencentCloud::Common::AbstractModel
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：企业视图 / 空间视图/ 应用视图</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param FilterList: <p>扩展过滤。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：concurrency_type（qpm_tpm/dedicated，默认 qpm_tpm）、model_name（必填）、space_id、app_id/resource_id/source_id（应用ID，多选）、metric_source_type（METRIC_SOURCE_TYPE_* 枚举名或整数）</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，最大 100</p>
        # @type PageSize: Integer

        attr_accessor :TimeRange, :ViewScope, :FilterList, :PageNumber, :PageSize

        def initialize(timerange=nil, viewscope=nil, filterlist=nil, pagenumber=nil, pagesize=nil)
          @TimeRange = timerange
          @ViewScope = viewscope
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # DescribeConcurrencyLimitDetailList返回参数结构体
      class DescribeConcurrencyLimitDetailListResponse < TencentCloud::Common::AbstractModel
        # @param ConcurrencyLimitDetailList: <p>并发超限明细列表</p>
        # @type ConcurrencyLimitDetailList: Array
        # @param TotalCount: <p>总记录数，用于前端分页</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConcurrencyLimitDetailList, :TotalCount, :RequestId

        def initialize(concurrencylimitdetaillist=nil, totalcount=nil, requestid=nil)
          @ConcurrencyLimitDetailList = concurrencylimitdetaillist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConcurrencyLimitDetailList'].nil?
            @ConcurrencyLimitDetailList = []
            params['ConcurrencyLimitDetailList'].each do |i|
              concurrencylimitdetail_tmp = ConcurrencyLimitDetail.new
              concurrencylimitdetail_tmp.deserialize(i)
              @ConcurrencyLimitDetailList << concurrencylimitdetail_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConflictQA请求参数结构体
      class DescribeConflictQARequest < TencentCloud::Common::AbstractModel
        # @param ConflictGroupId: <p>冲突组 ID</p>
        # @type ConflictGroupId: String
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :ConflictGroupId, :KbId, :SpaceId

        def initialize(conflictgroupid=nil, kbid=nil, spaceid=nil)
          @ConflictGroupId = conflictgroupid
          @KbId = kbid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @ConflictGroupId = params['ConflictGroupId']
          @KbId = params['KbId']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeConflictQA返回参数结构体
      class DescribeConflictQAResponse < TencentCloud::Common::AbstractModel
        # @param ConflictQaList: <p>一个冲突组的详情列表</p>
        # @type ConflictQaList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConflictQaList, :RequestId

        def initialize(conflictqalist=nil, requestid=nil)
          @ConflictQaList = conflictqalist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConflictQaList'].nil?
            @ConflictQaList = []
            params['ConflictQaList'].each do |i|
              conflictqa_tmp = ConflictQA.new
              conflictqa_tmp.deserialize(i)
              @ConflictQaList << conflictqa_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConflictQASummaryList请求参数结构体
      class DescribeConflictQASummaryListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>通用过滤（支持按 status 筛选 PENDING/RESOLVED）</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :FilterList, :PageNumber, :PageSize, :SpaceId

        def initialize(kbid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, spaceid=nil)
          @KbId = kbid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeConflictQASummaryList返回参数结构体
      class DescribeConflictQASummaryListResponse < TencentCloud::Common::AbstractModel
        # @param ConflictQaList: <p>冲突问列表</p>
        # @type ConflictQaList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConflictQaList, :TotalCount, :RequestId

        def initialize(conflictqalist=nil, totalcount=nil, requestid=nil)
          @ConflictQaList = conflictqalist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConflictQaList'].nil?
            @ConflictQaList = []
            params['ConflictQaList'].each do |i|
              conflictqasummary_tmp = ConflictQASummary.new
              conflictqasummary_tmp.deserialize(i)
              @ConflictQaList << conflictqasummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumptionDetailList请求参数结构体
      class DescribeConsumptionDetailListRequest < TencentCloud::Common::AbstractModel
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：企业视图 / 空间视图</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param FilterList: <p>扩展过滤。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：metric_source_type（METRIC_SOURCE_TYPE_* 或整数）、source_ids（多选来源ID）、resource_id/source_id（单选来源ID，source_ids 未传时生效）、space_id、user_id</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，最大 100</p>
        # @type PageSize: Integer

        attr_accessor :TimeRange, :ViewScope, :FilterList, :PageNumber, :PageSize

        def initialize(timerange=nil, viewscope=nil, filterlist=nil, pagenumber=nil, pagesize=nil)
          @TimeRange = timerange
          @ViewScope = viewscope
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # DescribeConsumptionDetailList返回参数结构体
      class DescribeConsumptionDetailListResponse < TencentCloud::Common::AbstractModel
        # @param ConsumptionDetailList: <p>资源消耗明细列表</p>
        # @type ConsumptionDetailList: Array
        # @param TotalCount: <p>总记录数，用于前端分页</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumptionDetailList, :TotalCount, :RequestId

        def initialize(consumptiondetaillist=nil, totalcount=nil, requestid=nil)
          @ConsumptionDetailList = consumptiondetaillist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConsumptionDetailList'].nil?
            @ConsumptionDetailList = []
            params['ConsumptionDetailList'].each do |i|
              consumptiondetail_tmp = ConsumptionDetail.new
              consumptiondetail_tmp.deserialize(i)
              @ConsumptionDetailList << consumptiondetail_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConversationList请求参数结构体
      class DescribeConversationListRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>会话类型，传 CONVERSATION_TYPE_UNSPECIFIED 表示全部 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param Keyword: <p>关键词</p>
        # @type Keyword: String
        # @param Limit: <p>限制数目（整型），配合Offset使用</p>
        # @type Limit: Integer
        # @param LoginSubAccountUin: <p>子账户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主账户Uin</p>
        # @type LoginUin: String
        # @param Offset: <p>偏移量（整型），配合Limit使用，从0开始</p>
        # @type Offset: Integer
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String
        # @param AgentId: <p>用户端 AgentId，当需要查询基于用户端 AgentId 创建的会话时使用。传空表示查默认配置下的会话</p>
        # @type AgentId: String
        # @param IgnoreAgentId: <p>是否使用AgentId筛选会话</p>
        # @type IgnoreAgentId: Boolean

        attr_accessor :Type, :AppId, :AppKey, :Keyword, :Limit, :LoginSubAccountUin, :LoginUin, :Offset, :ShareCode, :UserId, :AgentId, :IgnoreAgentId

        def initialize(type=nil, appid=nil, appkey=nil, keyword=nil, limit=nil, loginsubaccountuin=nil, loginuin=nil, offset=nil, sharecode=nil, userid=nil, agentid=nil, ignoreagentid=nil)
          @Type = type
          @AppId = appid
          @AppKey = appkey
          @Keyword = keyword
          @Limit = limit
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @Offset = offset
          @ShareCode = sharecode
          @UserId = userid
          @AgentId = agentid
          @IgnoreAgentId = ignoreagentid
        end

        def deserialize(params)
          @Type = params['Type']
          @AppId = params['AppId']
          @AppKey = params['AppKey']
          @Keyword = params['Keyword']
          @Limit = params['Limit']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @Offset = params['Offset']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
          @AgentId = params['AgentId']
          @IgnoreAgentId = params['IgnoreAgentId']
        end
      end

      # DescribeConversationList返回参数结构体
      class DescribeConversationListResponse < TencentCloud::Common::AbstractModel
        # @param ConversationList: <p>会话列表</p>
        # @type ConversationList: Array
        # @param Conversations: <p>会话列表</p>
        # @type Conversations: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConversationList, :Conversations, :TotalCount, :RequestId

        def initialize(conversationlist=nil, conversations=nil, totalcount=nil, requestid=nil)
          @ConversationList = conversationlist
          @Conversations = conversations
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConversationList'].nil?
            @ConversationList = []
            params['ConversationList'].each do |i|
              conversation_tmp = Conversation.new
              conversation_tmp.deserialize(i)
              @ConversationList << conversation_tmp
            end
          end
          unless params['Conversations'].nil?
            @Conversations = []
            params['Conversations'].each do |i|
              conversation_tmp = Conversation.new
              conversation_tmp.deserialize(i)
              @Conversations << conversation_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConversationMessageList请求参数结构体
      class DescribeConversationMessageListRequest < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param Limit: <p>返回记录总数量，默认 10，最大 50。向前或向后查询时，不包含record_id指定记录的消息，查询方向中心向前后查询时，包含record_id指定的记录消息，返回记录数量为前后各limit / 2条，向上取整</p>
        # @type Limit: Integer
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param RecordId: <p>查询锚点记录 ID</p>
        # @type RecordId: String
        # @param RecordQueryDirection: <p>相对于 record_id 的查询方向 枚举值: 0-RECORD_QUERY_DIRECTION_UNSPECIFIED(未指定，兼容旧逻辑，默认向前查询), 1-RECORD_QUERY_DIRECTION_BACKWARD(从 record_id 向前查询更早的消息), 2-RECORD_QUERY_DIRECTION_FORWARD(从 record_id 向后查询更新的消息), 3-RECORD_QUERY_DIRECTION_BIDIRECTIONAL(以 record_id 为中心，同时向前后查询)</p>
        # @type RecordQueryDirection: Integer
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String

        attr_accessor :ConversationId, :Type, :AppKey, :Limit, :LoginSubAccountUin, :LoginUin, :RecordId, :RecordQueryDirection, :ShareCode, :UserId

        def initialize(conversationid=nil, type=nil, appkey=nil, limit=nil, loginsubaccountuin=nil, loginuin=nil, recordid=nil, recordquerydirection=nil, sharecode=nil, userid=nil)
          @ConversationId = conversationid
          @Type = type
          @AppKey = appkey
          @Limit = limit
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @RecordId = recordid
          @RecordQueryDirection = recordquerydirection
          @ShareCode = sharecode
          @UserId = userid
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @Type = params['Type']
          @AppKey = params['AppKey']
          @Limit = params['Limit']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @RecordId = params['RecordId']
          @RecordQueryDirection = params['RecordQueryDirection']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
        end
      end

      # DescribeConversationMessageList返回参数结构体
      class DescribeConversationMessageListResponse < TencentCloud::Common::AbstractModel
        # @param FirstRecordId: <p>第一个记录 ID</p>
        # @type FirstRecordId: String
        # @param HasMoreAfter: <p>更新消息方向是否还有更多</p>
        # @type HasMoreAfter: Boolean
        # @param HasMoreBefore: <p>更早消息方向是否还有更多</p>
        # @type HasMoreBefore: Boolean
        # @param LastRecordId: <p>最后一个记录 ID</p>
        # @type LastRecordId: String
        # @param MessageList: <p>消息列表</p>
        # @type MessageList: Array
        # @param Messages: <p>消息列表</p>
        # @type Messages: Array
        # @param RecordSummaryList: <p>单次对话记录统计列表，与 message_list 通过 record_id / related_record_id 关联</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RecordSummaryList: Array
        # @param ResetInfo: <p>最近一次重置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResetInfo: :class:`Tencentcloud::Adp.v20260520.models.ConversationResetInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FirstRecordId, :HasMoreAfter, :HasMoreBefore, :LastRecordId, :MessageList, :Messages, :RecordSummaryList, :ResetInfo, :RequestId
        extend Gem::Deprecate
        deprecate :Messages, :none, 2026, 12
        deprecate :Messages=, :none, 2026, 12

        def initialize(firstrecordid=nil, hasmoreafter=nil, hasmorebefore=nil, lastrecordid=nil, messagelist=nil, messages=nil, recordsummarylist=nil, resetinfo=nil, requestid=nil)
          @FirstRecordId = firstrecordid
          @HasMoreAfter = hasmoreafter
          @HasMoreBefore = hasmorebefore
          @LastRecordId = lastrecordid
          @MessageList = messagelist
          @Messages = messages
          @RecordSummaryList = recordsummarylist
          @ResetInfo = resetinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @FirstRecordId = params['FirstRecordId']
          @HasMoreAfter = params['HasMoreAfter']
          @HasMoreBefore = params['HasMoreBefore']
          @LastRecordId = params['LastRecordId']
          unless params['MessageList'].nil?
            @MessageList = []
            params['MessageList'].each do |i|
              conversationmessage_tmp = ConversationMessage.new
              conversationmessage_tmp.deserialize(i)
              @MessageList << conversationmessage_tmp
            end
          end
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              conversationmessage_tmp = ConversationMessage.new
              conversationmessage_tmp.deserialize(i)
              @Messages << conversationmessage_tmp
            end
          end
          unless params['RecordSummaryList'].nil?
            @RecordSummaryList = []
            params['RecordSummaryList'].each do |i|
              conversationrecordsummary_tmp = ConversationRecordSummary.new
              conversationrecordsummary_tmp.deserialize(i)
              @RecordSummaryList << conversationrecordsummary_tmp
            end
          end
          unless params['ResetInfo'].nil?
            @ResetInfo = ConversationResetInfo.new
            @ResetInfo.deserialize(params['ResetInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConversation请求参数结构体
      class DescribeConversationRequest < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>主用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>子用户Uin</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String

        attr_accessor :ConversationId, :Type, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId

        def initialize(conversationid=nil, type=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil)
          @ConversationId = conversationid
          @Type = type
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @Type = params['Type']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
        end
      end

      # DescribeConversation返回参数结构体
      class DescribeConversationResponse < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String
        # @param Workspace: <p>工作空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Workspace: :class:`Tencentcloud::Adp.v20260520.models.ConversationWorkspace`
        # @param Title: <p>会话标题</p>
        # @type Title: String
        # @param AgentId: <p>会话使用的用户端 AgentId</p>
        # @type AgentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppId, :ConversationId, :CreateTime, :Type, :UpdateTime, :Workspace, :Title, :AgentId, :RequestId

        def initialize(appid=nil, conversationid=nil, createtime=nil, type=nil, updatetime=nil, workspace=nil, title=nil, agentid=nil, requestid=nil)
          @AppId = appid
          @ConversationId = conversationid
          @CreateTime = createtime
          @Type = type
          @UpdateTime = updatetime
          @Workspace = workspace
          @Title = title
          @AgentId = agentid
          @RequestId = requestid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ConversationId = params['ConversationId']
          @CreateTime = params['CreateTime']
          @Type = params['Type']
          @UpdateTime = params['UpdateTime']
          unless params['Workspace'].nil?
            @Workspace = ConversationWorkspace.new
            @Workspace.deserialize(params['Workspace'])
          end
          @Title = params['Title']
          @AgentId = params['AgentId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDoc请求参数结构体
      class DescribeDocRequest < TencentCloud::Common::AbstractModel
        # @param DocId: <p>文档 ID</p>
        # @type DocId: String
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param ReadMask: <p>字段掩码：当前支持的 Path：DocLink.CosUrl，其他未列举的字段默认都返回</p>
        # @type ReadMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :DocId, :KbId, :ReadMask, :SpaceId

        def initialize(docid=nil, kbid=nil, readmask=nil, spaceid=nil)
          @DocId = docid
          @KbId = kbid
          @ReadMask = readmask
          @SpaceId = spaceid
        end

        def deserialize(params)
          @DocId = params['DocId']
          @KbId = params['KbId']
          unless params['ReadMask'].nil?
            @ReadMask = FieldMask.new
            @ReadMask.deserialize(params['ReadMask'])
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeDoc返回参数结构体
      class DescribeDocResponse < TencentCloud::Common::AbstractModel
        # @param DocLink: <p>文档链接（外部链接 + COS 链接）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DocLink: :class:`Tencentcloud::Adp.v20260520.models.DocLink`
        # @param ParseConfig: <p>解析配置（分割规则、内容过滤等）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParseConfig: :class:`Tencentcloud::Adp.v20260520.models.DocParseConfig`
        # @param Summary: <p>文档基础信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Summary: :class:`Tencentcloud::Adp.v20260520.models.DocSummary`
        # @param Switch: <p>开关配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: :class:`Tencentcloud::Adp.v20260520.models.DocSwitch`
        # @param UpdatePeriod: <p>更新周期配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatePeriod: :class:`Tencentcloud::Adp.v20260520.models.DocUpdatePeriod`
        # @param UserAccessConfig: <p>用户访问配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserAccessConfig: :class:`Tencentcloud::Adp.v20260520.models.UserAccessConfig`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DocLink, :ParseConfig, :Summary, :Switch, :UpdatePeriod, :UserAccessConfig, :RequestId

        def initialize(doclink=nil, parseconfig=nil, summary=nil, switch=nil, updateperiod=nil, useraccessconfig=nil, requestid=nil)
          @DocLink = doclink
          @ParseConfig = parseconfig
          @Summary = summary
          @Switch = switch
          @UpdatePeriod = updateperiod
          @UserAccessConfig = useraccessconfig
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DocLink'].nil?
            @DocLink = DocLink.new
            @DocLink.deserialize(params['DocLink'])
          end
          unless params['ParseConfig'].nil?
            @ParseConfig = DocParseConfig.new
            @ParseConfig.deserialize(params['ParseConfig'])
          end
          unless params['Summary'].nil?
            @Summary = DocSummary.new
            @Summary.deserialize(params['Summary'])
          end
          unless params['Switch'].nil?
            @Switch = DocSwitch.new
            @Switch.deserialize(params['Switch'])
          end
          unless params['UpdatePeriod'].nil?
            @UpdatePeriod = DocUpdatePeriod.new
            @UpdatePeriod.deserialize(params['UpdatePeriod'])
          end
          unless params['UserAccessConfig'].nil?
            @UserAccessConfig = UserAccessConfig.new
            @UserAccessConfig.deserialize(params['UserAccessConfig'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDocSummaryList请求参数结构体
      class DescribeDocSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>过滤条件（多个 Filter 之间为 AND 关系，同一 Filter 的多个 Values 为 OR 关系）：Status-文档状态,枚举值,精确匹配; CategoryId-分类ID,精确匹配; SourceType-文档来源类型,枚举值,精确匹配; EffectiveDomain-生效作用域,精确匹配; IsCreatedQa-是否创建过问答,布尔值,true或false; CreateTime-创建时间,Unix秒,BETWEEN 传 [起始秒,结束秒]; UpdateTime-更新时间,Unix秒,BETWEEN 传 [起始秒,结束秒]</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param Query: <p>查询条件（关键词 + 查询范围）</p>
        # @type Query: :class:`Tencentcloud::Adp.v20260520.models.DocQuery`
        # @param SummaryListSwitch: <p>开关配置</p>
        # @type SummaryListSwitch: :class:`Tencentcloud::Adp.v20260520.models.SummaryListSwitch`
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :FilterList, :PageNumber, :PageSize, :Query, :SummaryListSwitch, :SpaceId

        def initialize(kbid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, summarylistswitch=nil, spaceid=nil)
          @KbId = kbid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SummaryListSwitch = summarylistswitch
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['Query'].nil?
            @Query = DocQuery.new
            @Query.deserialize(params['Query'])
          end
          unless params['SummaryListSwitch'].nil?
            @SummaryListSwitch = SummaryListSwitch.new
            @SummaryListSwitch.deserialize(params['SummaryListSwitch'])
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeDocSummaryList返回参数结构体
      class DescribeDocSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param DocList: <p>文档列表</p>
        # @type DocList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DocList, :TotalCount, :RequestId

        def initialize(doclist=nil, totalcount=nil, requestid=nil)
          @DocList = doclist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DocList'].nil?
            @DocList = []
            params['DocList'].each do |i|
              docsummary_tmp = DocSummary.new
              docsummary_tmp.deserialize(i)
              @DocList << docsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeKB请求参数结构体
      class DescribeKBRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param SpaceId: <p>工作空间 ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :SpaceId

        def initialize(kbid=nil, spaceid=nil)
          @KbId = kbid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeKB返回参数结构体
      class DescribeKBResponse < TencentCloud::Common::AbstractModel
        # @param AppIdList: <p>关联的应用 ID 列表</p>
        # @type AppIdList: Array
        # @param CapacityInfo: <p>容量信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CapacityInfo: :class:`Tencentcloud::Adp.v20260520.models.KBCapacity`
        # @param EsConfig: <p>ES 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsConfig: :class:`Tencentcloud::Adp.v20260520.models.ESConfig`
        # @param ModelConfig: <p>模型配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelConfig: :class:`Tencentcloud::Adp.v20260520.models.KBModelConfig`
        # @param Owner: <p>所有者信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: :class:`Tencentcloud::Adp.v20260520.models.Operator`
        # @param Summary: <p>知识库摘要信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Summary: :class:`Tencentcloud::Adp.v20260520.models.KBSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppIdList, :CapacityInfo, :EsConfig, :ModelConfig, :Owner, :Summary, :RequestId

        def initialize(appidlist=nil, capacityinfo=nil, esconfig=nil, modelconfig=nil, owner=nil, summary=nil, requestid=nil)
          @AppIdList = appidlist
          @CapacityInfo = capacityinfo
          @EsConfig = esconfig
          @ModelConfig = modelconfig
          @Owner = owner
          @Summary = summary
          @RequestId = requestid
        end

        def deserialize(params)
          @AppIdList = params['AppIdList']
          unless params['CapacityInfo'].nil?
            @CapacityInfo = KBCapacity.new
            @CapacityInfo.deserialize(params['CapacityInfo'])
          end
          unless params['EsConfig'].nil?
            @EsConfig = ESConfig.new
            @EsConfig.deserialize(params['EsConfig'])
          end
          unless params['ModelConfig'].nil?
            @ModelConfig = KBModelConfig.new
            @ModelConfig.deserialize(params['ModelConfig'])
          end
          unless params['Owner'].nil?
            @Owner = Operator.new
            @Owner.deserialize(params['Owner'])
          end
          unless params['Summary'].nil?
            @Summary = KBSummary.new
            @Summary.deserialize(params['Summary'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKBSummaryList请求参数结构体
      class DescribeKBSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>工作空间 ID</p>
        # @type SpaceId: String
        # @param FilterList: <p>通用过滤</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param Query: <p>关键词</p>
        # @type Query: String

        attr_accessor :SpaceId, :FilterList, :PageNumber, :PageSize, :Query

        def initialize(spaceid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil)
          @SpaceId = spaceid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
        end
      end

      # DescribeKBSummaryList返回参数结构体
      class DescribeKBSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param KbList: <p>知识库列表</p>
        # @type KbList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KbList, :TotalCount, :RequestId

        def initialize(kblist=nil, totalcount=nil, requestid=nil)
          @KbList = kblist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KbList'].nil?
            @KbList = []
            params['KbList'].each do |i|
              kbsummary_tmp = KBSummary.new
              kbsummary_tmp.deserialize(i)
              @KbList << kbsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLabel请求参数结构体
      class DescribeLabelRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param LabelId: <p>标签 ID</p>
        # @type LabelId: String
        # @param FilterList: <p>通用过滤</p>
        # @type FilterList: Array
        # @param LastTermId: <p>滚动加载游标的标准词 ID（首次请求传 0，后续传上一页最后一条的 TermId）</p>
        # @type LastTermId: String
        # @param Limit: <p>每次加载数量，默认 10，最大 100</p>
        # @type Limit: Integer
        # @param Query: <p>关键词搜索</p>
        # @type Query: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :LabelId, :FilterList, :LastTermId, :Limit, :Query, :SpaceId

        def initialize(kbid=nil, labelid=nil, filterlist=nil, lasttermid=nil, limit=nil, query=nil, spaceid=nil)
          @KbId = kbid
          @LabelId = labelid
          @FilterList = filterlist
          @LastTermId = lasttermid
          @Limit = limit
          @Query = query
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @LabelId = params['LabelId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @LastTermId = params['LastTermId']
          @Limit = params['Limit']
          @Query = params['Query']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeLabel返回参数结构体
      class DescribeLabelResponse < TencentCloud::Common::AbstractModel
        # @param Summary: <p>基础信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Summary: :class:`Tencentcloud::Adp.v20260520.models.LabelSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Summary, :RequestId

        def initialize(summary=nil, requestid=nil)
          @Summary = summary
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Summary'].nil?
            @Summary = LabelSummary.new
            @Summary.deserialize(params['Summary'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLabelSummaryList请求参数结构体
      class DescribeLabelSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>通用过滤</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param Query: <p>关键词搜索</p>
        # @type Query: String
        # @param SummaryListSwitch: <p>开关配置</p>
        # @type SummaryListSwitch: :class:`Tencentcloud::Adp.v20260520.models.SummaryListSwitch`
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :FilterList, :PageNumber, :PageSize, :Query, :SummaryListSwitch, :SpaceId

        def initialize(kbid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, summarylistswitch=nil, spaceid=nil)
          @KbId = kbid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SummaryListSwitch = summarylistswitch
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          unless params['SummaryListSwitch'].nil?
            @SummaryListSwitch = SummaryListSwitch.new
            @SummaryListSwitch.deserialize(params['SummaryListSwitch'])
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeLabelSummaryList返回参数结构体
      class DescribeLabelSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param LabelList: <p>标签列表</p>
        # @type LabelList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LabelList, :TotalCount, :RequestId

        def initialize(labellist=nil, totalcount=nil, requestid=nil)
          @LabelList = labellist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelsummary_tmp = LabelSummary.new
              labelsummary_tmp.deserialize(i)
              @LabelList << labelsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLatestRelease请求参数结构体
      class DescribeLatestReleaseRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String

        attr_accessor :AppId

        def initialize(appid=nil)
          @AppId = appid
        end

        def deserialize(params)
          @AppId = params['AppId']
        end
      end

      # DescribeLatestRelease返回参数结构体
      class DescribeLatestReleaseResponse < TencentCloud::Common::AbstractModel
        # @param IsChanged: 是否有发布变更
        # @type IsChanged: Boolean
        # @param ReleaseSummary: 发布信息
        # @type ReleaseSummary: :class:`Tencentcloud::Adp.v20260520.models.ReleaseSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :IsChanged, :ReleaseSummary, :RequestId

        def initialize(ischanged=nil, releasesummary=nil, requestid=nil)
          @IsChanged = ischanged
          @ReleaseSummary = releasesummary
          @RequestId = requestid
        end

        def deserialize(params)
          @IsChanged = params['IsChanged']
          unless params['ReleaseSummary'].nil?
            @ReleaseSummary = ReleaseSummary.new
            @ReleaseSummary.deserialize(params['ReleaseSummary'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMetricOverviewList请求参数结构体
      class DescribeMetricOverviewListRequest < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>看板域，必填，决定返回哪个域的 KPI 数据</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>RESOURCE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>RESOURCE_TYPE_MODEL</td><td>1</td><td>模型用量</td></tr><tr><td>RESOURCE_TYPE_PLUGIN</td><td>2</td><td>插件用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_PLATFORM</td><td>3</td><td>平台功能用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_MODEL_CONCURRENCY</td><td>4</td><td>模型并发超限（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_KB_CAPACITY</td><td>5</td><td>知识库容量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_USAGE_SUMMARY</td><td>6</td><td>用量汇总（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_RESOURCE_CONSUME</td><td>7</td><td>资源消耗（计费明细）（预留，暂不支持）</td></tr></tbody></table>
        # @type ResourceType: Integer
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：企业视图 / 空间视图</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param FilterList: <p>扩展过滤（resource_type=MODEL）。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：model_name（模型名）、user_id（用户ID）、space_id（空间ID）、resource_id/source_id（来源ID）、metric_source_type（METRIC_SOURCE_TYPE_* 枚举名或整数）</p>
        # @type FilterList: Array
        # @param SpaceId: <p>空间 ID，用于服务端校验当前用户的空间权限；空间或应用视图需传入，企业视图可不传。VIEW_TYPE_SPACE 时应与 ViewScope.ScopeId 一致，VIEW_TYPE_APP 时须校验应用归属该空间；与 FilterList 的 space_id 同传须一致。服务端不得仅凭请求中的 SpaceId 授权</p>
        # @type SpaceId: String

        attr_accessor :ResourceType, :TimeRange, :ViewScope, :FilterList, :SpaceId

        def initialize(resourcetype=nil, timerange=nil, viewscope=nil, filterlist=nil, spaceid=nil)
          @ResourceType = resourcetype
          @TimeRange = timerange
          @ViewScope = viewscope
          @FilterList = filterlist
          @SpaceId = spaceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeMetricOverviewList返回参数结构体
      class DescribeMetricOverviewListResponse < TencentCloud::Common::AbstractModel
        # @param MetricList: <p>所有域 Overview 统一出参：KPI 卡片列表，key 字符串标识指标，客户端按 resource_type 解析；key 白名单参考 platform.common.v2.MetricOverview 注释</p>
        # @type MetricList: Array
        # @param TotalCount: <p>总记录数，等于 MetricList 长度，仅为列表接口一致性预留</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MetricList, :TotalCount, :RequestId

        def initialize(metriclist=nil, totalcount=nil, requestid=nil)
          @MetricList = metriclist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MetricList'].nil?
            @MetricList = []
            params['MetricList'].each do |i|
              metricoverview_tmp = MetricOverview.new
              metricoverview_tmp.deserialize(i)
              @MetricList << metricoverview_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeModelList请求参数结构体
      class DescribeModelListRequest < TencentCloud::Common::AbstractModel
        # @param ModelScene: <p>模型场景。0-不区分场景, 1-标准生成, 2-标准思考, 3-Agent思考, 4-多模态理解, 5-多模态问答, 6-改写, 7-长期记忆, 8-自然语言转SQL, 9-AI优化, 10-实时文件解析, 11-文件解析, 12-GraphRAG, 13-OpenClaw, 14-多模态Embedding, 15-Rerank, 16-文本Embedding, 17-Widget, 18-Claw模式, 19-工作流代码生成, 20-工作流大模型节点, 21-工作流节点专用向量化, 22-工作流参数提取, 23-工作流大模型知识问答, 24-工作流标签提取, 25-工作流意图识别, 26-工作流选项卡, 27-工作流逻辑判断, 28-文档生成问答, 29-知识库Schema</p><p>枚举值：</p><ul><li>0： 不区分场景</li><li>1： 标准生成</li><li>2： 标准思考</li><li>3： Agent思考</li><li>4： 多模态理解</li><li>5： 多模态问答</li><li>6： 改写</li><li>7： 长期记忆</li><li>8： 自然语言转SQL</li><li>9： AI优化</li><li>10： 实时文件解析</li><li>11： 文件解析</li><li>12： GraphRAG</li><li>13： OpenClaw</li><li>14： 多模态Embedding</li><li>15： Rerank</li><li>16： 文本Embedding</li><li>17： Widget</li><li>18： Claw模式</li><li>19： 工作流代码生成</li><li>20： 工作流大模型节点</li><li>21： 工作流节点专用向量化</li><li>22： 工作流参数提取</li><li>23： 工作流大模型知识问答</li><li>24： 工作流标签提取</li><li>25： 工作流意图识别</li><li>26： 工作流选项卡</li><li>27： 工作流逻辑判断</li><li>28： 文档生成问答</li><li>29： 知识库Schema</li></ul>
        # @type ModelScene: Integer
        # @param FilterList: <p>过滤条件(多个 Filter 之间为 AND, 同一 Filter 多 Values 为 OR)<br>DeveloperName： 模型作者名称<br>ProviderName： 模型提供商名称<br>ProviderType：模型提供商类型</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码。从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认20，最大100</p>
        # @type PageSize: Integer
        # @param Query: <p>关键词模糊搜索</p>
        # @type Query: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :ModelScene, :FilterList, :PageNumber, :PageSize, :Query, :SpaceId

        def initialize(modelscene=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, spaceid=nil)
          @ModelScene = modelscene
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SpaceId = spaceid
        end

        def deserialize(params)
          @ModelScene = params['ModelScene']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeModelList返回参数结构体
      class DescribeModelListResponse < TencentCloud::Common::AbstractModel
        # @param ModelList: <p>模型列表</p>
        # @type ModelList: Array
        # @param TotalCount: <p>模型总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ModelList, :TotalCount, :RequestId

        def initialize(modellist=nil, totalcount=nil, requestid=nil)
          @ModelList = modellist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ModelList'].nil?
            @ModelList = []
            params['ModelList'].each do |i|
              model_tmp = Model.new
              model_tmp.deserialize(i)
              @ModelList << model_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMsgRecordCategoryList请求参数结构体
      class DescribeMsgRecordCategoryListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String

        attr_accessor :AppId

        def initialize(appid=nil)
          @AppId = appid
        end

        def deserialize(params)
          @AppId = params['AppId']
        end
      end

      # DescribeMsgRecordCategoryList返回参数结构体
      class DescribeMsgRecordCategoryListResponse < TencentCloud::Common::AbstractModel
        # @param CategoryList: <p>消息记录分类树列表</p>
        # @type CategoryList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryList, :RequestId

        def initialize(categorylist=nil, requestid=nil)
          @CategoryList = categorylist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CategoryList'].nil?
            @CategoryList = []
            params['CategoryList'].each do |i|
              msgrecordcategory_tmp = MsgRecordCategory.new
              msgrecordcategory_tmp.deserialize(i)
              @CategoryList << msgrecordcategory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMsgRecordList请求参数结构体
      class DescribeMsgRecordListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param FilterList: <ul><li><strong>ChannelType</strong> :   0-表示全部 2-体验页面（腾讯云）3-调试页面（腾讯云）4-体验页面（手机号）5-对话端API接入 6-应用评测 7-调试API&#39; 10000-微信服务号 10001-微信订阅号 10002-企微应用 10004-微信客服 10005-微信小程序 10006-腾讯元器 10007-应用宝 10009-企微智能机器人 10014-企微智能机器人 10011-LINE 10012-Telegram 10013-钉钉机器人 10016-飞书机器人 30000-定时任务 30001-触发器 </li><li><strong>FeedbackType</strong> :   反馈类型，-1-表示全部 0-未评价 1-点赞 2-点踩 </li><li><strong>QueryType</strong> :    检索类型（按平台约定取值）, SessionId-sessionID Question-问题  Answer-回复 Intent-意图 User-用户 </li><li><strong>Query</strong> : 对应QueryType输入的过滤条件 </li><li><strong>CategoryId</strong> :  分类ID </li><li><strong>ReplyMethod</strong> :  回复类型 0-全部回复类型  1-拒答问题回复 2-问答直接回复 3-审核失败回复 4-知识润色回复 6-工作流回复 8-图片理解回复 9-搜索引擎回复 10-大模型直接回复 11-兜底回复 </li><li><strong>StartTime</strong> : 开始时间，秒级时间戳 </li><li><strong>EndTime</strong>:  结束时间，秒级时间戳 </li><li><strong>Cursor</strong> : 游标信息，上一页取响应 PrevCursor，下一页取响应 NextCursor  </li><li><strong>Direction</strong> : 方向，next 下一页，prev 上一页</li><li><strong>CallResult</strong> : 调用结果：0 全部 / 1 成功 / 2 失败 / 3 用户取消 &lt;</li><li><strong>FailReason</strong> : 失败原因 0-全部  1-审核失败 2-达到QPM上限 3-达到TPM上限 4-达到并发上限  5-系统异常 </li><li><strong>Intent</strong> :  意图</li></ul>
        # @type FilterList: Array
        # @param PageNumber: <p>页码，从 0 开始；不传时按 0 处理</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，最大 100；不传或传 0 时按默认分页大小处理</p>
        # @type PageSize: Integer
        # @param Sort: <p>排序条件，只支持按 CreateTime 排序</p>
        # @type Sort: :class:`Tencentcloud::Adp.v20260520.models.Sort`

        attr_accessor :AppId, :FilterList, :PageNumber, :PageSize, :Sort

        def initialize(appid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, sort=nil)
          @AppId = appid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Sort = sort
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['Sort'].nil?
            @Sort = Sort.new
            @Sort.deserialize(params['Sort'])
          end
        end
      end

      # DescribeMsgRecordList返回参数结构体
      class DescribeMsgRecordListResponse < TencentCloud::Common::AbstractModel
        # @param HasMore: <p>是否有更多页</p>
        # @type HasMore: Boolean
        # @param MsgRecordList: <p>消息记录列表</p>
        # @type MsgRecordList: Array
        # @param NextCursor: <p>下一页游标信息</p>
        # @type NextCursor: String
        # @param PrevCursor: <p>上一页游标信息</p>
        # @type PrevCursor: String
        # @param TotalCount: <p>符合条件的总记录数，用于前端分页显示</p>
        # @type TotalCount: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HasMore, :MsgRecordList, :NextCursor, :PrevCursor, :TotalCount, :RequestId

        def initialize(hasmore=nil, msgrecordlist=nil, nextcursor=nil, prevcursor=nil, totalcount=nil, requestid=nil)
          @HasMore = hasmore
          @MsgRecordList = msgrecordlist
          @NextCursor = nextcursor
          @PrevCursor = prevcursor
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @HasMore = params['HasMore']
          unless params['MsgRecordList'].nil?
            @MsgRecordList = []
            params['MsgRecordList'].each do |i|
              msgrecord_tmp = MsgRecord.new
              msgrecord_tmp.deserialize(i)
              @MsgRecordList << msgrecord_tmp
            end
          end
          @NextCursor = params['NextCursor']
          @PrevCursor = params['PrevCursor']
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNodeBatchRun请求参数结构体
      class DescribeNodeBatchRunRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Index: <p>索引号</p>
        # @type Index: Integer
        # @param NodeId: <p>工作流节点ID</p>
        # @type NodeId: String
        # @param SubWorkflowNodePath: <p>子工作流所属节点</p><p>node_id_a.node_id_b[1]</p>
        # @type SubWorkflowNodePath: String
        # @param WorkflowRunId: <p>工作流运行ID</p>
        # @type WorkflowRunId: String

        attr_accessor :AppId, :Index, :NodeId, :SubWorkflowNodePath, :WorkflowRunId

        def initialize(appid=nil, index=nil, nodeid=nil, subworkflownodepath=nil, workflowrunid=nil)
          @AppId = appid
          @Index = index
          @NodeId = nodeid
          @SubWorkflowNodePath = subworkflownodepath
          @WorkflowRunId = workflowrunid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Index = params['Index']
          @NodeId = params['NodeId']
          @SubWorkflowNodePath = params['SubWorkflowNodePath']
          @WorkflowRunId = params['WorkflowRunId']
        end
      end

      # DescribeNodeBatchRun返回参数结构体
      class DescribeNodeBatchRunResponse < TencentCloud::Common::AbstractModel
        # @param FailCode: <p>错误码</p>
        # @type FailCode: String
        # @param FailMessage: <p>错误描述</p>
        # @type FailMessage: String
        # @param Input: <p>输入参数</p>
        # @type Input: String
        # @param InputRef: <p>输入参数Cos地址</p>
        # @type InputRef: String
        # @param Output: <p>输出参数</p>
        # @type Output: String
        # @param OutputRef: <p>输出参数Cos地址</p>
        # @type OutputRef: String
        # @param Status: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>NODE_BATCH_RUN_STATUS_UNSPECIFIED</td><td>0</td><td>未定义</td></tr><tr><td>NODE_BATCH_RUN_STATUS_INIT</td><td>1</td><td>初始状态</td></tr><tr><td>NODE_BATCH_RUN_STATUS_RUNNING</td><td>2</td><td>运行中</td></tr><tr><td>NODE_BATCH_RUN_STATUS_SUCCESS</td><td>3</td><td>运行成功</td></tr><tr><td>NODE_BATCH_RUN_STATUS_FAILED</td><td>4</td><td>运行失败</td></tr><tr><td>NODE_BATCH_RUN_STATUS_CANCELED</td><td>5</td><td>已取消</td></tr><tr><td>NODE_BATCH_RUN_STATUS_WAITING_INPUT</td><td>6</td><td>待处理</td></tr></tbody></table>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :FailCode, :FailMessage, :Input, :InputRef, :Output, :OutputRef, :Status, :RequestId

        def initialize(failcode=nil, failmessage=nil, input=nil, inputref=nil, output=nil, outputref=nil, status=nil, requestid=nil)
          @FailCode = failcode
          @FailMessage = failmessage
          @Input = input
          @InputRef = inputref
          @Output = output
          @OutputRef = outputref
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @FailCode = params['FailCode']
          @FailMessage = params['FailMessage']
          @Input = params['Input']
          @InputRef = params['InputRef']
          @Output = params['Output']
          @OutputRef = params['OutputRef']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNodeRunDetail请求参数结构体
      class DescribeNodeRunDetailRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param NodeRunId: <p>节点运行实例ID</p>
        # @type NodeRunId: String

        attr_accessor :AppId, :NodeRunId

        def initialize(appid=nil, noderunid=nil)
          @AppId = appid
          @NodeRunId = noderunid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @NodeRunId = params['NodeRunId']
        end
      end

      # DescribeNodeRunDetail返回参数结构体
      class DescribeNodeRunDetailResponse < TencentCloud::Common::AbstractModel
        # @param NodeRunDetail: <p>节点运行实例详情</p>
        # @type NodeRunDetail: :class:`Tencentcloud::Adp.v20260520.models.NodeRunDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NodeRunDetail, :RequestId

        def initialize(noderundetail=nil, requestid=nil)
          @NodeRunDetail = noderundetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NodeRunDetail'].nil?
            @NodeRunDetail = NodeRunDetail.new
            @NodeRunDetail.deserialize(params['NodeRunDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePlugin请求参数结构体
      class DescribePluginRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param SpaceId: <p>当前空间id</p>
        # @type SpaceId: String
        # @param FieldMask: <p>获取指定字段</p>
        # @type FieldMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param Module: <p>插件展示场景。不传或取 0 时不限定场景。</p><p>枚举值：</p><ul><li>0：不限定场景</li><li>1：Agent 模式</li><li>2：工作流</li><li>3：智能工作台</li></ul>
        # @type Module: Integer

        attr_accessor :PluginId, :SpaceId, :FieldMask, :Module

        def initialize(pluginid=nil, spaceid=nil, fieldmask=nil, _module=nil)
          @PluginId = pluginid
          @SpaceId = spaceid
          @FieldMask = fieldmask
          @Module = _module
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @SpaceId = params['SpaceId']
          unless params['FieldMask'].nil?
            @FieldMask = FieldMask.new
            @FieldMask.deserialize(params['FieldMask'])
          end
          @Module = params['Module']
        end
      end

      # DescribePlugin返回参数结构体
      class DescribePluginResponse < TencentCloud::Common::AbstractModel
        # @param Plugin: <p>插件详情</p>
        # @type Plugin: :class:`Tencentcloud::Adp.v20260520.models.Plugin`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Plugin, :RequestId

        def initialize(plugin=nil, requestid=nil)
          @Plugin = plugin
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Plugin'].nil?
            @Plugin = Plugin.new
            @Plugin.deserialize(params['Plugin'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePluginSummaryList请求参数结构体
      class DescribePluginSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID，查询空间内的插件列表时使用</p>
        # @type SpaceId: String
        # @param FilterList: <p>过滤条件列表，支持 PluginKind、CategoryKey、PluginSource、PluginId、PluginClass、BillingType、AuthType、IsShared、IsCreatedByMe</p>
        # @type FilterList: Array
        # @param IsFavoriteOnly: <p>是否只返回已收藏插件。取 true 时，仅返回当前用户已收藏的插件；取 false 或不传时不按收藏状态过滤。</p>
        # @type IsFavoriteOnly: Boolean
        # @param Module: <p>插件展示场景。不传或取 0 时不限定场景。</p><p>枚举值：</p><ul><li>0：不限定场景</li><li>1：Agent 模式</li><li>2：工作流</li><li>3：智能工作台</li></ul>
        # @type Module: Integer
        # @param PageNumber: <p>页码 从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p>
        # @type PageSize: Integer
        # @param Query: <p>查询内容 模糊匹配：插件名称/插件描述/工具名称/工具描述</p>
        # @type Query: String
        # @param SortType: <p>排序方式。</p><p>枚举值：</p><ul><li>0：未指定，默认排序</li><li>1：按相关性排序</li><li>2：按更新时间排序</li><li>3：默认排序</li><li>4：按热度排序</li></ul>
        # @type SortType: Integer
        # @param PluginSpaceRelation: <p>筛选当前空间/企业共享插件</p><p>取值范围：[0, 2]</p>
        # @type PluginSpaceRelation: Integer

        attr_accessor :SpaceId, :FilterList, :IsFavoriteOnly, :Module, :PageNumber, :PageSize, :Query, :SortType, :PluginSpaceRelation

        def initialize(spaceid=nil, filterlist=nil, isfavoriteonly=nil, _module=nil, pagenumber=nil, pagesize=nil, query=nil, sorttype=nil, pluginspacerelation=nil)
          @SpaceId = spaceid
          @FilterList = filterlist
          @IsFavoriteOnly = isfavoriteonly
          @Module = _module
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SortType = sorttype
          @PluginSpaceRelation = pluginspacerelation
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @IsFavoriteOnly = params['IsFavoriteOnly']
          @Module = params['Module']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
          @SortType = params['SortType']
          @PluginSpaceRelation = params['PluginSpaceRelation']
        end
      end

      # DescribePluginSummaryList返回参数结构体
      class DescribePluginSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param PluginList: <p>plugin_list</p>
        # @type PluginList: Array
        # @param TotalCount: <p>total_count</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PluginList, :TotalCount, :RequestId

        def initialize(pluginlist=nil, totalcount=nil, requestid=nil)
          @PluginList = pluginlist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PluginList'].nil?
            @PluginList = []
            params['PluginList'].each do |i|
              pluginsummary_tmp = PluginSummary.new
              pluginsummary_tmp.deserialize(i)
              @PluginList << pluginsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePromptTemplateCategoryList请求参数结构体
      class DescribePromptTemplateCategoryListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribePromptTemplateCategoryList返回参数结构体
      class DescribePromptTemplateCategoryListResponse < TencentCloud::Common::AbstractModel
        # @param CategoryGroupList: <p>分类分组列表</p>
        # @type CategoryGroupList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryGroupList, :RequestId

        def initialize(categorygrouplist=nil, requestid=nil)
          @CategoryGroupList = categorygrouplist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CategoryGroupList'].nil?
            @CategoryGroupList = []
            params['CategoryGroupList'].each do |i|
              prompttemplatecategorygroup_tmp = PromptTemplateCategoryGroup.new
              prompttemplatecategorygroup_tmp.deserialize(i)
              @CategoryGroupList << prompttemplatecategorygroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePromptTemplateLabelList请求参数结构体
      class DescribePromptTemplateLabelListRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码，从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目，最大100</p>
        # @type PageSize: Integer
        # @param Query: <p>关键词模糊搜索</p>
        # @type Query: String

        attr_accessor :PageNumber, :PageSize, :Query

        def initialize(pagenumber=nil, pagesize=nil, query=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
        end
      end

      # DescribePromptTemplateLabelList返回参数结构体
      class DescribePromptTemplateLabelListResponse < TencentCloud::Common::AbstractModel
        # @param PromptTemplateLabelList: <p>标签列表</p>
        # @type PromptTemplateLabelList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PromptTemplateLabelList, :TotalCount, :RequestId

        def initialize(prompttemplatelabellist=nil, totalcount=nil, requestid=nil)
          @PromptTemplateLabelList = prompttemplatelabellist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PromptTemplateLabelList'].nil?
            @PromptTemplateLabelList = []
            params['PromptTemplateLabelList'].each do |i|
              prompttemplatelabel_tmp = PromptTemplateLabel.new
              prompttemplatelabel_tmp.deserialize(i)
              @PromptTemplateLabelList << prompttemplatelabel_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePromptTemplate请求参数结构体
      class DescribePromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :PromptTemplateId, :SpaceId

        def initialize(prompttemplateid=nil, spaceid=nil)
          @PromptTemplateId = prompttemplateid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @PromptTemplateId = params['PromptTemplateId']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribePromptTemplate返回参数结构体
      class DescribePromptTemplateResponse < TencentCloud::Common::AbstractModel
        # @param PromptTemplate: <p>提示词模板完整信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PromptTemplate: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplate`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PromptTemplate, :RequestId

        def initialize(prompttemplate=nil, requestid=nil)
          @PromptTemplate = prompttemplate
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PromptTemplate'].nil?
            @PromptTemplate = PromptTemplate.new
            @PromptTemplate.deserialize(params['PromptTemplate'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribePromptTemplateSummaryList请求参数结构体
      class DescribePromptTemplateSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码，从0开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数目，最大100</p>
        # @type PageSize: Integer
        # @param FilterList: <p>过滤条件列表</p>
        # @type FilterList: Array
        # @param IsFavorite: <p>是否只查询收藏的模板</p>
        # @type IsFavorite: Boolean
        # @param Query: <p>关键词模糊搜索</p>
        # @type Query: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :PageNumber, :PageSize, :FilterList, :IsFavorite, :Query, :SpaceId

        def initialize(pagenumber=nil, pagesize=nil, filterlist=nil, isfavorite=nil, query=nil, spaceid=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @FilterList = filterlist
          @IsFavorite = isfavorite
          @Query = query
          @SpaceId = spaceid
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @IsFavorite = params['IsFavorite']
          @Query = params['Query']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribePromptTemplateSummaryList返回参数结构体
      class DescribePromptTemplateSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param PromptTemplateSummaryList: <p>提示词模板摘要列表</p>
        # @type PromptTemplateSummaryList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PromptTemplateSummaryList, :TotalCount, :RequestId

        def initialize(prompttemplatesummarylist=nil, totalcount=nil, requestid=nil)
          @PromptTemplateSummaryList = prompttemplatesummarylist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['PromptTemplateSummaryList'].nil?
            @PromptTemplateSummaryList = []
            params['PromptTemplateSummaryList'].each do |i|
              prompttemplatesummary_tmp = PromptTemplateSummary.new
              prompttemplatesummary_tmp.deserialize(i)
              @PromptTemplateSummaryList << prompttemplatesummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeQA请求参数结构体
      class DescribeQARequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param QaId: <p>QA ID</p>
        # @type QaId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :QaId, :SpaceId

        def initialize(kbid=nil, qaid=nil, spaceid=nil)
          @KbId = kbid
          @QaId = qaid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          @QaId = params['QaId']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeQA返回参数结构体
      class DescribeQAResponse < TencentCloud::Common::AbstractModel
        # @param HighlightList: <p>分片高亮信息</p>
        # @type HighlightList: Array
        # @param PageContent: <p>分片内容</p>
        # @type PageContent: String
        # @param QuestionDescription: <p>问题描述</p>
        # @type QuestionDescription: String
        # @param SimilarQuestionList: <p>相似问列表</p>
        # @type SimilarQuestionList: Array
        # @param Summary: <p>基础信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Summary: :class:`Tencentcloud::Adp.v20260520.models.QASummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :HighlightList, :PageContent, :QuestionDescription, :SimilarQuestionList, :Summary, :RequestId

        def initialize(highlightlist=nil, pagecontent=nil, questiondescription=nil, similarquestionlist=nil, summary=nil, requestid=nil)
          @HighlightList = highlightlist
          @PageContent = pagecontent
          @QuestionDescription = questiondescription
          @SimilarQuestionList = similarquestionlist
          @Summary = summary
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['HighlightList'].nil?
            @HighlightList = []
            params['HighlightList'].each do |i|
              qasegmenthighlight_tmp = QASegmentHighlight.new
              qasegmenthighlight_tmp.deserialize(i)
              @HighlightList << qasegmenthighlight_tmp
            end
          end
          @PageContent = params['PageContent']
          @QuestionDescription = params['QuestionDescription']
          unless params['SimilarQuestionList'].nil?
            @SimilarQuestionList = []
            params['SimilarQuestionList'].each do |i|
              similarquestion_tmp = SimilarQuestion.new
              similarquestion_tmp.deserialize(i)
              @SimilarQuestionList << similarquestion_tmp
            end
          end
          unless params['Summary'].nil?
            @Summary = QASummary.new
            @Summary.deserialize(params['Summary'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeQASummaryList请求参数结构体
      class DescribeQASummaryListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>过滤条件（多个 Filter 之间为 AND 关系，同一 Filter 的多个 Values 为 OR 关系）：Status-QA状态,枚举值,精确匹配; CategoryId-分类ID,精确匹配; SourceType-QA来源类型,枚举值,精确匹配; EffectiveDomain-生效作用域,精确匹配; DocId-关联文档ID,精确匹配;  CreateTime-创建时间,Unix秒,BETWEEN 传 [起始秒,结束秒]; UpdateTime-更新时间,Unix秒,BETWEEN 传 [起始秒,结束秒]</p>
        # @type FilterList: Array
        # @param PageNumber: <p>分页页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认 10，最大 100</p>
        # @type PageSize: Integer
        # @param Query: <p>查询条件（关键词 + 查询范围）</p>
        # @type Query: :class:`Tencentcloud::Adp.v20260520.models.QAQuery`
        # @param SummaryListSwitch: <p>开关配置</p>
        # @type SummaryListSwitch: :class:`Tencentcloud::Adp.v20260520.models.SummaryListSwitch`
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :KbId, :FilterList, :PageNumber, :PageSize, :Query, :SummaryListSwitch, :SpaceId

        def initialize(kbid=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil, summarylistswitch=nil, spaceid=nil)
          @KbId = kbid
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
          @SummaryListSwitch = summarylistswitch
          @SpaceId = spaceid
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          unless params['Query'].nil?
            @Query = QAQuery.new
            @Query.deserialize(params['Query'])
          end
          unless params['SummaryListSwitch'].nil?
            @SummaryListSwitch = SummaryListSwitch.new
            @SummaryListSwitch.deserialize(params['SummaryListSwitch'])
          end
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeQASummaryList返回参数结构体
      class DescribeQASummaryListResponse < TencentCloud::Common::AbstractModel
        # @param NotAcceptedCount: <p>未采纳数量</p>
        # @type NotAcceptedCount: Integer
        # @param PendingVerifyCount: <p>待校验数量</p>
        # @type PendingVerifyCount: Integer
        # @param QaList: <p>QA 列表</p>
        # @type QaList: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NotAcceptedCount, :PendingVerifyCount, :QaList, :TotalCount, :RequestId

        def initialize(notacceptedcount=nil, pendingverifycount=nil, qalist=nil, totalcount=nil, requestid=nil)
          @NotAcceptedCount = notacceptedcount
          @PendingVerifyCount = pendingverifycount
          @QaList = qalist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          @NotAcceptedCount = params['NotAcceptedCount']
          @PendingVerifyCount = params['PendingVerifyCount']
          unless params['QaList'].nil?
            @QaList = []
            params['QaList'].each do |i|
              qasummary_tmp = QASummary.new
              qasummary_tmp.deserialize(i)
              @QaList << qasummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeReleaseList请求参数结构体
      class DescribeReleaseListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String
        # @param PageNumber: 页码(从0开始)
        # @type PageNumber: Integer
        # @param PageSize: 每页数量(最大值:100)
        # @type PageSize: Integer

        attr_accessor :AppId, :PageNumber, :PageSize

        def initialize(appid=nil, pagenumber=nil, pagesize=nil)
          @AppId = appid
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @AppId = params['AppId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # DescribeReleaseList返回参数结构体
      class DescribeReleaseListResponse < TencentCloud::Common::AbstractModel
        # @param ReleaseList: release_list
        # @type ReleaseList: Array
        # @param TotalCount: total_count
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReleaseList, :TotalCount, :RequestId

        def initialize(releaselist=nil, totalcount=nil, requestid=nil)
          @ReleaseList = releaselist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReleaseList'].nil?
            @ReleaseList = []
            params['ReleaseList'].each do |i|
              releaserecord_tmp = ReleaseRecord.new
              releaserecord_tmp.deserialize(i)
              @ReleaseList << releaserecord_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeReleaseSummary请求参数结构体
      class DescribeReleaseSummaryRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param ReleaseId: release_id
        # @type ReleaseId: String

        attr_accessor :AppId, :ReleaseId

        def initialize(appid=nil, releaseid=nil)
          @AppId = appid
          @ReleaseId = releaseid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ReleaseId = params['ReleaseId']
        end
      end

      # DescribeReleaseSummary返回参数结构体
      class DescribeReleaseSummaryResponse < TencentCloud::Common::AbstractModel
        # @param ReleaseSummary: 发布信息
        # @type ReleaseSummary: :class:`Tencentcloud::Adp.v20260520.models.ReleaseSummary`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReleaseSummary, :RequestId

        def initialize(releasesummary=nil, requestid=nil)
          @ReleaseSummary = releasesummary
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReleaseSummary'].nil?
            @ReleaseSummary = ReleaseSummary.new
            @ReleaseSummary.deserialize(params['ReleaseSummary'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceSummary请求参数结构体
      class DescribeResourceSummaryRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeResourceSummary返回参数结构体
      class DescribeResourceSummaryResponse < TencentCloud::Common::AbstractModel
        # @param ResourcePackage: <p>计费套餐包用量信息</p>
        # @type ResourcePackage: :class:`Tencentcloud::Adp.v20260520.models.ResourcePackageInfo`
        # @param AddOnPackage: <p>计费增值包用量信息</p>
        # @type AddOnPackage: :class:`Tencentcloud::Adp.v20260520.models.AddOnPackageInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourcePackage, :AddOnPackage, :RequestId

        def initialize(resourcepackage=nil, addonpackage=nil, requestid=nil)
          @ResourcePackage = resourcepackage
          @AddOnPackage = addonpackage
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourcePackage'].nil?
            @ResourcePackage = ResourcePackageInfo.new
            @ResourcePackage.deserialize(params['ResourcePackage'])
          end
          unless params['AddOnPackage'].nil?
            @AddOnPackage = AddOnPackageInfo.new
            @AddOnPackage.deserialize(params['AddOnPackage'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceUsageList请求参数结构体
      class DescribeResourceUsageListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间 ID；当前版本忽略该参数，一律按企业维度聚合返回</p>
        # @type SpaceId: String

        attr_accessor :SpaceId

        def initialize(spaceid=nil)
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeResourceUsageList返回参数结构体
      class DescribeResourceUsageListResponse < TencentCloud::Common::AbstractModel
        # @param ResourceUsage: <p>各项资源的配额与用量；每条记录均带资源类型（ResourceType）与计量单位（ResourceUnit），未购买的资源配额为 0</p>
        # @type ResourceUsage: Array
        # @param TotalCount: <p>包数量</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceUsage, :TotalCount, :RequestId

        def initialize(resourceusage=nil, totalcount=nil, requestid=nil)
          @ResourceUsage = resourceusage
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceUsage'].nil?
            @ResourceUsage = []
            params['ResourceUsage'].each do |i|
              resourceusage_tmp = ResourceUsage.new
              resourceusage_tmp.deserialize(i)
              @ResourceUsage << resourceusage_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillCategoryList请求参数结构体
      class DescribeSkillCategoryListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeSkillCategoryList返回参数结构体
      class DescribeSkillCategoryListResponse < TencentCloud::Common::AbstractModel
        # @param CategoryList: Skill 分类列表
        # @type CategoryList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :CategoryList, :RequestId

        def initialize(categorylist=nil, requestid=nil)
          @CategoryList = categorylist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['CategoryList'].nil?
            @CategoryList = []
            params['CategoryList'].each do |i|
              skillcategory_tmp = SkillCategory.new
              skillcategory_tmp.deserialize(i)
              @CategoryList << skillcategory_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillDetail请求参数结构体
      class DescribeSkillDetailRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>skillID</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param VersionFilterList: <p>版本过滤条件(多个Filter之间为AND关系,同一Filter的多个Values为OR关系): - Perspective: 视角枚举,字符串单值,Values 长度必须为 1,多值视为非法;仅作用于详情返回的 version_list 裁剪,不决定接口本身可见性;不传默认 USER (USER=使用者视角,version_list 仅返回已上线版本 / EDITOR=编辑者视角,version_list 返回全部存活版本 / ALL=全量视角,同 EDITOR)</p>
        # @type VersionFilterList: Array

        attr_accessor :SkillId, :SpaceId, :VersionFilterList

        def initialize(skillid=nil, spaceid=nil, versionfilterlist=nil)
          @SkillId = skillid
          @SpaceId = spaceid
          @VersionFilterList = versionfilterlist
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
          unless params['VersionFilterList'].nil?
            @VersionFilterList = []
            params['VersionFilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @VersionFilterList << filter_tmp
            end
          end
        end
      end

      # DescribeSkillDetail返回参数结构体
      class DescribeSkillDetailResponse < TencentCloud::Common::AbstractModel
        # @param SkillDetail: <p>skill详情</p>
        # @type SkillDetail: :class:`Tencentcloud::Adp.v20260520.models.SkillDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SkillDetail, :RequestId

        def initialize(skilldetail=nil, requestid=nil)
          @SkillDetail = skilldetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SkillDetail'].nil?
            @SkillDetail = SkillDetail.new
            @SkillDetail.deserialize(params['SkillDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillReferenceList请求参数结构体
      class DescribeSkillReferenceListRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>Skill ID，必填</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID，必填</p>
        # @type SpaceId: String

        attr_accessor :SkillId, :SpaceId

        def initialize(skillid=nil, spaceid=nil)
          @SkillId = skillid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeSkillReferenceList返回参数结构体
      class DescribeSkillReferenceListResponse < TencentCloud::Common::AbstractModel
        # @param ReferenceList: <p>按 SkillRefType 分组的引用汇总：某类型 total_count = 0 时不入组（不返回空占位） 本期同时落 OPENCLAW / AGENT / CORP_ASSISTANT 三路</p>
        # @type ReferenceList: Array
        # @param AllowForceModify: <p>当前用户是否允许强制删除有引用的Skill</p>
        # @type AllowForceModify: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ReferenceList, :AllowForceModify, :RequestId

        def initialize(referencelist=nil, allowforcemodify=nil, requestid=nil)
          @ReferenceList = referencelist
          @AllowForceModify = allowforcemodify
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ReferenceList'].nil?
            @ReferenceList = []
            params['ReferenceList'].each do |i|
              skillreferencegroup_tmp = SkillReferenceGroup.new
              skillreferencegroup_tmp.deserialize(i)
              @ReferenceList << skillreferencegroup_tmp
            end
          end
          @AllowForceModify = params['AllowForceModify']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSkillSummaryList请求参数结构体
      class DescribeSkillSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: 空间ID，必填
        # @type SpaceId: String
        # @param FavoriteOnly: 仅查询当前用户收藏的 Skill
        # @type FavoriteOnly: Boolean
        # @param FilterList:    过滤条件(多个Filter之间为AND关系,同一Filter的多个Values为OR关系):
        #    - SkillIdList: Skill ID列表,字符串数组,精确匹配
        #    - ProviderType: Skill 提供方类型,枚举值数组,精确匹配
        #      (SKILL_PROVIDER_TYPE_OFFICIAL=1/SKILL_PROVIDER_TYPE_THIRD_PARTY=2/SKILL_PROVIDER_TYPE_CUSTOM=3/SKILL_PROVIDER_TYPE_CUSTOM_SHARED=4)
        #    - CategoryKey: 分类标识,字符串数组,精确匹配
        #    - AnalysisStatus: 安全检测状态,枚举值数组,精确匹配
        #      (SKILL_ANALYSIS_PENDING=0/SKILL_ANALYSIS_RUNNING=1/SKILL_ANALYSIS_AVAILABLE=2/SKILL_ANALYSIS_UNAVAILABLE=3/SKILL_ANALYSIS_FAILED=4)
        #    - RiskLevel: 风险等级,枚举值数组,精确匹配
        #      (SKILL_RISK_NONE=0/SKILL_RISK_LOW=1/SKILL_RISK_MEDIUM=2/SKILL_RISK_HIGH=3)
        # - SkillStatus: Skill 维度发布状态,枚举值数组,精确匹配,多值之间 OR;仅在 Perspective=EDITOR/ALL 时有实际意义
        # (SKILL_STATUS_INITIALIZED=0/SKILL_STATUS_AUDITING=1/SKILL_STATUS_PENDING_RELEASE=2/SKILL_STATUS_RELEASED=3)
        #    - ShareStatus: 共享状态,枚举值数组,精确匹配,仅在ProviderType包含SKILL_PROVIDER_TYPE_CUSTOM/SKILL_PROVIDER_TYPE_CUSTOM_SHARED时生效
        #      (SHARE_STATUS_UNSHARED=0/SHARE_STATUS_SHARED=1/SHARE_STATUS_APPROVING=2)
        #    - Perspective: 视角枚举,字符串单值,Values 长度必须为 1,多值视为非法;仅在 ProviderType=SKILL_PROVIDER_TYPE_CUSTOM 时生效;不传默认 USER
        #      (USER=使用者视角,仅返回仅有使用权限的 Skill / EDITOR=编辑者视角,仅返回有编辑权限的 Skill / ALL=全量视角,返回有任一权限位的 Skill)
        #   - Creator: 创建者过滤,字符串单值,Values 长度必须为 1,多值视为非法;仅在 ProviderType=SKILL_PROVIDER_TYPE_CUSTOM 时生效
        #    当前仅支持占位符 "$self",表示仅返回当前调用者创建的 Skill
        #    后续如需扩展为指定身份,再在此处追加约定
        # @type FilterList: Array
        # @param PageNumber: 页码，从 0 开始
        # @type PageNumber: Integer
        # @param PageSize: 每页数量，最大值 100
        # @type PageSize: Integer
        # @param Query: 名称/展示名称模糊搜索
        # @type Query: String

        attr_accessor :SpaceId, :FavoriteOnly, :FilterList, :PageNumber, :PageSize, :Query

        def initialize(spaceid=nil, favoriteonly=nil, filterlist=nil, pagenumber=nil, pagesize=nil, query=nil)
          @SpaceId = spaceid
          @FavoriteOnly = favoriteonly
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @FavoriteOnly = params['FavoriteOnly']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
        end
      end

      # DescribeSkillSummaryList返回参数结构体
      class DescribeSkillSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param SkillSummaryList: Skill 摘要列表
        # @type SkillSummaryList: Array
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SkillSummaryList, :TotalCount, :RequestId

        def initialize(skillsummarylist=nil, totalcount=nil, requestid=nil)
          @SkillSummaryList = skillsummarylist
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SkillSummaryList'].nil?
            @SkillSummaryList = []
            params['SkillSummaryList'].each do |i|
              skillsummary_tmp = SkillSummary.new
              skillsummary_tmp.deserialize(i)
              @SkillSummaryList << skillsummary_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSpaceList请求参数结构体
      class DescribeSpaceListRequest < TencentCloud::Common::AbstractModel
        # @param Query: 支持空间名称模糊搜索
        # @type Query: String

        attr_accessor :Query

        def initialize(query=nil)
          @Query = query
        end

        def deserialize(params)
          @Query = params['Query']
        end
      end

      # DescribeSpaceList返回参数结构体
      class DescribeSpaceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # @type TotalCount: String
        # @param SpaceList: 空间列表
        # @type SpaceList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SpaceList, :RequestId

        def initialize(totalcount=nil, spacelist=nil, requestid=nil)
          @TotalCount = totalcount
          @SpaceList = spacelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['SpaceList'].nil?
            @SpaceList = []
            params['SpaceList'].each do |i|
              space_tmp = Space.new
              space_tmp.deserialize(i)
              @SpaceList << space_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSystemVariableList请求参数结构体
      class DescribeSystemVariableListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String

        attr_accessor :AppId

        def initialize(appid=nil)
          @AppId = appid
        end

        def deserialize(params)
          @AppId = params['AppId']
        end
      end

      # DescribeSystemVariableList返回参数结构体
      class DescribeSystemVariableListResponse < TencentCloud::Common::AbstractModel
        # @param SystemVariableList: system_variable_list
        # @type SystemVariableList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SystemVariableList, :RequestId

        def initialize(systemvariablelist=nil, requestid=nil)
          @SystemVariableList = systemvariablelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['SystemVariableList'].nil?
            @SystemVariableList = []
            params['SystemVariableList'].each do |i|
              systemvariable_tmp = SystemVariable.new
              systemvariable_tmp.deserialize(i)
              @SystemVariableList << systemvariable_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUsageDetailList请求参数结构体
      class DescribeUsageDetailListRequest < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型，限定为 RESOURCE_TYPE_MODEL / RESOURCE_TYPE_PLUGIN</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>RESOURCE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>RESOURCE_TYPE_MODEL</td><td>1</td><td>模型用量</td></tr><tr><td>RESOURCE_TYPE_PLUGIN</td><td>2</td><td>插件用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_PLATFORM</td><td>3</td><td>平台功能用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_MODEL_CONCURRENCY</td><td>4</td><td>模型并发超限（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_KB_CAPACITY</td><td>5</td><td>知识库容量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_USAGE_SUMMARY</td><td>6</td><td>用量汇总（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_RESOURCE_CONSUME</td><td>7</td><td>资源消耗（计费明细）（预留，暂不支持）</td></tr></tbody></table>
        # @type ResourceType: Integer
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：企业视图 / 空间视图 / 应用视图</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param FilterList: <p>扩展过滤（resource_type=MODEL）。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：model_name、user_id、space_id、resource_id/source_id、metric_source_type（METRIC_SOURCE_TYPE_* 或整数）、call_type（调用类型）</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，最大 100</p>
        # @type PageSize: Integer
        # @param SpaceId: <p>空间 ID；空间或应用视图必传，由服务端校验空间权限</p>
        # @type SpaceId: String

        attr_accessor :ResourceType, :TimeRange, :ViewScope, :FilterList, :PageNumber, :PageSize, :SpaceId

        def initialize(resourcetype=nil, timerange=nil, viewscope=nil, filterlist=nil, pagenumber=nil, pagesize=nil, spaceid=nil)
          @ResourceType = resourcetype
          @TimeRange = timerange
          @ViewScope = viewscope
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @SpaceId = spaceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeUsageDetailList返回参数结构体
      class DescribeUsageDetailListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总记录数，用于前端分页</p>
        # @type TotalCount: String
        # @param UsageDetailList: <p>资源调用时序明细列表</p>
        # @type UsageDetailList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :UsageDetailList, :RequestId

        def initialize(totalcount=nil, usagedetaillist=nil, requestid=nil)
          @TotalCount = totalcount
          @UsageDetailList = usagedetaillist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['UsageDetailList'].nil?
            @UsageDetailList = []
            params['UsageDetailList'].each do |i|
              usagedetail_tmp = UsageDetail.new
              usagedetail_tmp.deserialize(i)
              @UsageDetailList << usagedetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeUsageSummaryList请求参数结构体
      class DescribeUsageSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型，限定为 MODEL / PLUGIN / PLATFORM</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>RESOURCE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>RESOURCE_TYPE_MODEL</td><td>1</td><td>模型用量</td></tr><tr><td>RESOURCE_TYPE_PLUGIN</td><td>2</td><td>插件用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_PLATFORM（预留，暂不支持）</td><td>3</td><td>平台功能用量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_MODEL_CONCURRENCY</td><td>4</td><td>模型并发超限（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_KB_CAPACITY</td><td>5</td><td>知识库容量（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_USAGE_SUMMARY</td><td>6</td><td>用量汇总（预留，暂不支持）</td></tr><tr><td>RESOURCE_TYPE_RESOURCE_CONSUME</td><td>7</td><td>资源消耗（计费明细）（预留，暂不支持）</td></tr></tbody></table>
        # @type ResourceType: Integer
        # @param TimeRange: <p>查询时间范围（Unix 秒）</p>
        # @type TimeRange: :class:`Tencentcloud::Adp.v20260520.models.TimeRange`
        # @param ViewScope: <p>视图范围：企业视图 / 空间视图 / 应用视图</p>
        # @type ViewScope: :class:`Tencentcloud::Adp.v20260520.models.ViewScope`
        # @param FilterList: <p>扩展过滤（resource_type=MODEL）。Filter 组合规则：多项 AND，同项 value_list OR。支持 Name：model_name（模型名）、user_id（用户ID）、space_id（空间ID）、resource_id/source_id（来源ID）、metric_source_type（METRIC_SOURCE_TYPE_* 枚举名或整数）</p>
        # @type FilterList: Array
        # @param PageNumber: <p>页码，从 0 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，最大 100</p>
        # @type PageSize: Integer
        # @param SpaceId: <p>空间 ID，空间或应用视图必传；服务端据登录态校验空间权限</p>
        # @type SpaceId: String

        attr_accessor :ResourceType, :TimeRange, :ViewScope, :FilterList, :PageNumber, :PageSize, :SpaceId

        def initialize(resourcetype=nil, timerange=nil, viewscope=nil, filterlist=nil, pagenumber=nil, pagesize=nil, spaceid=nil)
          @ResourceType = resourcetype
          @TimeRange = timerange
          @ViewScope = viewscope
          @FilterList = filterlist
          @PageNumber = pagenumber
          @PageSize = pagesize
          @SpaceId = spaceid
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          unless params['TimeRange'].nil?
            @TimeRange = TimeRange.new
            @TimeRange.deserialize(params['TimeRange'])
          end
          unless params['ViewScope'].nil?
            @ViewScope = ViewScope.new
            @ViewScope.deserialize(params['ViewScope'])
          end
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @SpaceId = params['SpaceId']
        end
      end

      # DescribeUsageSummaryList返回参数结构体
      class DescribeUsageSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总记录数，用于前端分页</p>
        # @type TotalCount: String
        # @param UsageSummaryList: <p>资源用量聚合明细列表</p>
        # @type UsageSummaryList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :UsageSummaryList, :RequestId

        def initialize(totalcount=nil, usagesummarylist=nil, requestid=nil)
          @TotalCount = totalcount
          @UsageSummaryList = usagesummarylist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['UsageSummaryList'].nil?
            @UsageSummaryList = []
            params['UsageSummaryList'].each do |i|
              usagesummary_tmp = UsageSummary.new
              usagesummary_tmp.deserialize(i)
              @UsageSummaryList << usagesummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVariableList请求参数结构体
      class DescribeVariableListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String
        # @param FilterList: 过滤条件(支持: VariableIdList-变量ID列表, VariableType-变量类型)
        # @type FilterList: Array
        # @param ModuleType: 模块类型。枚举值: 1:环境参数, 2:应用参数, 3:系统参数, -1:所有参数
        # @type ModuleType: Integer
        # @param NeedInternalVariable: 是否需要内部变量
        # @type NeedInternalVariable: Boolean
        # @param PageNumber: 页码(从0开始)
        # @type PageNumber: Integer
        # @param PageSize: 每页数量(最大值:100)
        # @type PageSize: Integer
        # @param Query: 查询关键词
        # @type Query: String

        attr_accessor :AppId, :FilterList, :ModuleType, :NeedInternalVariable, :PageNumber, :PageSize, :Query

        def initialize(appid=nil, filterlist=nil, moduletype=nil, needinternalvariable=nil, pagenumber=nil, pagesize=nil, query=nil)
          @AppId = appid
          @FilterList = filterlist
          @ModuleType = moduletype
          @NeedInternalVariable = needinternalvariable
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Query = query
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          @ModuleType = params['ModuleType']
          @NeedInternalVariable = params['NeedInternalVariable']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Query = params['Query']
        end
      end

      # DescribeVariableList返回参数结构体
      class DescribeVariableListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: total_count
        # @type TotalCount: Integer
        # @param VariableList: variable_list
        # @type VariableList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :VariableList, :RequestId

        def initialize(totalcount=nil, variablelist=nil, requestid=nil)
          @TotalCount = totalcount
          @VariableList = variablelist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['VariableList'].nil?
            @VariableList = []
            params['VariableList'].each do |i|
              variable_tmp = Variable.new
              variable_tmp.deserialize(i)
              @VariableList << variable_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeVariable请求参数结构体
      class DescribeVariableRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param VariableId: variable_id
        # @type VariableId: String
        # @param ModuleType: module_type。枚举值: 1:环境参数, 2:应用参数, 3:系统参数, -1:所有参数
        # @type ModuleType: Integer

        attr_accessor :AppId, :VariableId, :ModuleType

        def initialize(appid=nil, variableid=nil, moduletype=nil)
          @AppId = appid
          @VariableId = variableid
          @ModuleType = moduletype
        end

        def deserialize(params)
          @AppId = params['AppId']
          @VariableId = params['VariableId']
          @ModuleType = params['ModuleType']
        end
      end

      # DescribeVariable返回参数结构体
      class DescribeVariableResponse < TencentCloud::Common::AbstractModel
        # @param Variable: 变量信息
        # @type Variable: :class:`Tencentcloud::Adp.v20260520.models.Variable`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Variable, :RequestId

        def initialize(variable=nil, requestid=nil)
          @Variable = variable
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Variable'].nil?
            @Variable = Variable.new
            @Variable.deserialize(params['Variable'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkflowRun请求参数结构体
      class DescribeWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID, 获取方法参看如何获取 <a href="https://cloud.tencent.com/document/product/1759/109469#4eecb8c1-6ce4-45f5-8fa2-b269449d8efa">AppId</a></p>
        # @type AppId: String
        # @param WorkflowRunId: <p>工作流运行实例ID</p>
        # @type WorkflowRunId: String
        # @param SubWorkflowNodePath: <p>指定的子工作流对应的NodePath。 格式：[&lt;node_id&gt;[&lt;index&gt;].]*&lt;node_id&gt;[&lt;index&gt;]  此路径用于定位一个具体的工作流实例（Workflow Run），可以是主工作流实例或某个子工作流节点产生的子实例。 路径由点号（.）分隔的节点标识符组成，每个节点标识符格式为 节点ID[实例索引]。 节点ID (node_id)：子工作流所属的节点的ID。 实例索引 (index)：“实例索引” 在工作流节点的时候为空，循环、批处理节点非空，从1开始。 示例： &quot;&quot; 或 不设置 -&gt; 查询主工作流实例 (父工作流) &quot;node_id_a&quot; -&gt; 查询由主工作流中工作流节点node_id_a对应的子工作流实例 &quot;node_id_a.node_id_b[1]&quot; -&gt; 查询工作流节点node_id_a对应的子工作流的循环节点node_id_b的第1轮循环的子工作流运行状态</p>
        # @type SubWorkflowNodePath: String
        # @param IncludeWorkflowGraph: <p>是否需要返回工作流的流程图配置</p>
        # @type IncludeWorkflowGraph: Boolean

        attr_accessor :AppId, :WorkflowRunId, :SubWorkflowNodePath, :IncludeWorkflowGraph

        def initialize(appid=nil, workflowrunid=nil, subworkflownodepath=nil, includeworkflowgraph=nil)
          @AppId = appid
          @WorkflowRunId = workflowrunid
          @SubWorkflowNodePath = subworkflownodepath
          @IncludeWorkflowGraph = includeworkflowgraph
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkflowRunId = params['WorkflowRunId']
          @SubWorkflowNodePath = params['SubWorkflowNodePath']
          @IncludeWorkflowGraph = params['IncludeWorkflowGraph']
        end
      end

      # DescribeWorkflowRun返回参数结构体
      class DescribeWorkflowRunResponse < TencentCloud::Common::AbstractModel
        # @param WorkflowRun: <p>工作流运行实例详情</p>
        # @type WorkflowRun: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRun`
        # @param NodeRunList: <p>节点列表</p>
        # @type NodeRunList: Array
        # @param SubWorkflowNodePath: <p>子工作流对应的NodePath</p>
        # @type SubWorkflowNodePath: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WorkflowRun, :NodeRunList, :SubWorkflowNodePath, :RequestId

        def initialize(workflowrun=nil, noderunlist=nil, subworkflownodepath=nil, requestid=nil)
          @WorkflowRun = workflowrun
          @NodeRunList = noderunlist
          @SubWorkflowNodePath = subworkflownodepath
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WorkflowRun'].nil?
            @WorkflowRun = WorkflowRun.new
            @WorkflowRun.deserialize(params['WorkflowRun'])
          end
          unless params['NodeRunList'].nil?
            @NodeRunList = []
            params['NodeRunList'].each do |i|
              noderun_tmp = NodeRun.new
              noderun_tmp.deserialize(i)
              @NodeRunList << noderun_tmp
            end
          end
          @SubWorkflowNodePath = params['SubWorkflowNodePath']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWorkflowRunSummaryList请求参数结构体
      class DescribeWorkflowRunSummaryListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID, 获取方法参看如何获取 <a href="https://cloud.tencent.com/document/product/1759/109469#4eecb8c1-6ce4-45f5-8fa2-b269449d8efa">AppId</a></p>
        # @type AppId: String
        # @param PageSize: <p>每页数量(取值范围1-200)</p>
        # @type PageSize: Integer
        # @param PageNumber: <p>页码(必须大于0)</p>
        # @type PageNumber: Integer
        # @param Domain: <p>运行环境。1:开发域，2:生产域    -</p>
        # @type Domain: Integer
        # @param FilterList: <p>参数过滤</p>
        # @type FilterList: Array

        attr_accessor :AppId, :PageSize, :PageNumber, :Domain, :FilterList

        def initialize(appid=nil, pagesize=nil, pagenumber=nil, domain=nil, filterlist=nil)
          @AppId = appid
          @PageSize = pagesize
          @PageNumber = pagenumber
          @Domain = domain
          @FilterList = filterlist
        end

        def deserialize(params)
          @AppId = params['AppId']
          @PageSize = params['PageSize']
          @PageNumber = params['PageNumber']
          @Domain = params['Domain']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
        end
      end

      # DescribeWorkflowRunSummaryList返回参数结构体
      class DescribeWorkflowRunSummaryListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param WorkflowRunSummaryList: <p>工作流运行实例列表</p>
        # @type WorkflowRunSummaryList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :WorkflowRunSummaryList, :RequestId

        def initialize(totalcount=nil, workflowrunsummarylist=nil, requestid=nil)
          @TotalCount = totalcount
          @WorkflowRunSummaryList = workflowrunsummarylist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['WorkflowRunSummaryList'].nil?
            @WorkflowRunSummaryList = []
            params['WorkflowRunSummaryList'].each do |i|
              workflowrunsummary_tmp = WorkflowRunSummary.new
              workflowrunsummary_tmp.deserialize(i)
              @WorkflowRunSummaryList << workflowrunsummary_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 对话端自定义配置(所有模式共用,允许对话中动态修改配置)
      class DialogCustomConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启对话端动态修改配置</p>
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 数智人配置
      class DigitalHumanConfig < TencentCloud::Common::AbstractModel
        # @param AssetKey: 数智人形象资产id
        # @type AssetKey: String
        # @param Avatar: 数智人图片
        # @type Avatar: String
        # @param Name: 数智人形象名称
        # @type Name: String
        # @param PreviewUrl: 数智人预览地址
        # @type PreviewUrl: String

        attr_accessor :AssetKey, :Avatar, :Name, :PreviewUrl

        def initialize(assetkey=nil, avatar=nil, name=nil, previewurl=nil)
          @AssetKey = assetkey
          @Avatar = avatar
          @Name = name
          @PreviewUrl = previewurl
        end

        def deserialize(params)
          @AssetKey = params['AssetKey']
          @Avatar = params['Avatar']
          @Name = params['Name']
          @PreviewUrl = params['PreviewUrl']
        end
      end

      # 钉钉机器人渠道配置
      class DingTalkChannelConfig < TencentCloud::Common::AbstractModel
        # @param AppKey: <p>钉钉机器人ClientId（AppKey）</p>
        # @type AppKey: String
        # @param AppSecret: <p>钉钉机器人ClientSecret（AppSecret）</p>
        # @type AppSecret: String

        attr_accessor :AppKey, :AppSecret

        def initialize(appkey=nil, appsecret=nil)
          @AppKey = appkey
          @AppSecret = appsecret
        end

        def deserialize(params)
          @AppKey = params['AppKey']
          @AppSecret = params['AppSecret']
        end
      end

      # 回复类型分布项
      class Distribution < TencentCloud::Common::AbstractModel
        # @param CallCount: <p>该回复方式的调用次数</p>
        # @type CallCount: String
        # @param Percentage: <p>该回复方式在总调用次数中的占比（百分比，0~100，保留两位小数；无数据时全为 0，有数据时各项之和为 100）</p>
        # @type Percentage: Float
        # @param ReplyName: <p>回复方式名称（已按请求语言国际化；i18n 缺失时兜底为 reply_method 的枚举名）</p>
        # @type ReplyName: String

        attr_accessor :CallCount, :Percentage, :ReplyName

        def initialize(callcount=nil, percentage=nil, replyname=nil)
          @CallCount = callcount
          @Percentage = percentage
          @ReplyName = replyname
        end

        def deserialize(params)
          @CallCount = params['CallCount']
          @Percentage = params['Percentage']
          @ReplyName = params['ReplyName']
        end
      end

      # 文档外部链接信息
      class DocExternalLink < TencentCloud::Common::AbstractModel
        # @param ExternalUrl: <p>外部链接地址</p>
        # @type ExternalUrl: String
        # @param ReplaceOriginEnabled: <p>是否替换原文展示</p>
        # @type ReplaceOriginEnabled: Boolean

        attr_accessor :ExternalUrl, :ReplaceOriginEnabled

        def initialize(externalurl=nil, replaceoriginenabled=nil)
          @ExternalUrl = externalurl
          @ReplaceOriginEnabled = replaceoriginenabled
        end

        def deserialize(params)
          @ExternalUrl = params['ExternalUrl']
          @ReplaceOriginEnabled = params['ReplaceOriginEnabled']
        end
      end

      # 文档导入规格（一次性输入的非持久化数据）
      class DocImportSpec < TencentCloud::Common::AbstractModel
        # @param FileId: <p>文件 ID（通过文件管理服务获取的文件标识，不可为空）</p>
        # @type FileId: String
        # @param CategoryId: <p>归属分类 ID</p>
        # @type CategoryId: String
        # @param DeDuplicateStrategyList: <p>重复文件处理规则列表</p>
        # @type DeDuplicateStrategyList: Array
        # @param EffectiveDomain: <p>知识生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param ExternalLink: <p>外部链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalLink: :class:`Tencentcloud::Adp.v20260520.models.DocExternalLink`
        # @param LabelRefList: <p>适用范围（标签条件）</p>
        # @type LabelRefList: Array
        # @param ParseConfig: <p>解析配置（分割规则、内容过滤等）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParseConfig: :class:`Tencentcloud::Adp.v20260520.models.DocParseConfig`
        # @param Switch: <p>开关配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: :class:`Tencentcloud::Adp.v20260520.models.DocSwitch`
        # @param UpdatePeriod: <p>更新周期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatePeriod: :class:`Tencentcloud::Adp.v20260520.models.DocUpdatePeriod`
        # @param UserAccessConfig: <p>用户访问配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserAccessConfig: :class:`Tencentcloud::Adp.v20260520.models.UserAccessConfig`

        attr_accessor :FileId, :CategoryId, :DeDuplicateStrategyList, :EffectiveDomain, :ExpirationPolicy, :ExternalLink, :LabelRefList, :ParseConfig, :Switch, :UpdatePeriod, :UserAccessConfig

        def initialize(fileid=nil, categoryid=nil, deduplicatestrategylist=nil, effectivedomain=nil, expirationpolicy=nil, externallink=nil, labelreflist=nil, parseconfig=nil, switch=nil, updateperiod=nil, useraccessconfig=nil)
          @FileId = fileid
          @CategoryId = categoryid
          @DeDuplicateStrategyList = deduplicatestrategylist
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @ExternalLink = externallink
          @LabelRefList = labelreflist
          @ParseConfig = parseconfig
          @Switch = switch
          @UpdatePeriod = updateperiod
          @UserAccessConfig = useraccessconfig
        end

        def deserialize(params)
          @FileId = params['FileId']
          @CategoryId = params['CategoryId']
          unless params['DeDuplicateStrategyList'].nil?
            @DeDuplicateStrategyList = []
            params['DeDuplicateStrategyList'].each do |i|
              deduplicatestrategy_tmp = DeDuplicateStrategy.new
              deduplicatestrategy_tmp.deserialize(i)
              @DeDuplicateStrategyList << deduplicatestrategy_tmp
            end
          end
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          unless params['ExternalLink'].nil?
            @ExternalLink = DocExternalLink.new
            @ExternalLink.deserialize(params['ExternalLink'])
          end
          unless params['LabelRefList'].nil?
            @LabelRefList = []
            params['LabelRefList'].each do |i|
              labelrefidentity_tmp = LabelRefIdentity.new
              labelrefidentity_tmp.deserialize(i)
              @LabelRefList << labelrefidentity_tmp
            end
          end
          unless params['ParseConfig'].nil?
            @ParseConfig = DocParseConfig.new
            @ParseConfig.deserialize(params['ParseConfig'])
          end
          unless params['Switch'].nil?
            @Switch = DocSwitch.new
            @Switch.deserialize(params['Switch'])
          end
          unless params['UpdatePeriod'].nil?
            @UpdatePeriod = DocUpdatePeriod.new
            @UpdatePeriod.deserialize(params['UpdatePeriod'])
          end
          unless params['UserAccessConfig'].nil?
            @UserAccessConfig = UserAccessConfig.new
            @UserAccessConfig.deserialize(params['UserAccessConfig'])
          end
        end
      end

      # 文档生命周期信息
      class DocLifecycle < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间（Unix 秒）</p>
        # @type CreateTime: String
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param Status: <p>文档状态：1=解析中，2=解析失败，3=导入失败，4=审核中，5=审核失败，6=学习中，7=学习失败，8=导入完成，9=已过期，10=超量失效，11=超量失效恢复中，12=重命名审核失败，13=重命名申诉失败，14=人工申诉中，15=人工申诉失败<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOC_STATUS_UNKNOWN</td><td>0</td><td></td></tr><tr><td>DOC_STATUS_PARSING</td><td>1</td><td>解析中</td></tr><tr><td>DOC_STATUS_PARSE_FAIL</td><td>2</td><td>解析失败</td></tr><tr><td>DOC_STATUS_IMPORT_FAIL</td><td>3</td><td>导入失败</td></tr><tr><td>DOC_STATUS_AUDITING</td><td>4</td><td>审核中</td></tr><tr><td>DOC_STATUS_AUDIT_FAIL</td><td>5</td><td>审核失败</td></tr><tr><td>DOC_STATUS_LEARNING</td><td>6</td><td>学习中</td></tr><tr><td>DOC_STATUS_LEARN_FAIL</td><td>7</td><td>学习失败</td></tr><tr><td>DOC_STATUS_IMPORTED</td><td>8</td><td>导入完成</td></tr><tr><td>DOC_STATUS_EXPIRED</td><td>9</td><td>已过期</td></tr><tr><td>DOC_STATUS_QUOTA_INVALID</td><td>10</td><td>超量失效</td></tr><tr><td>DOC_STATUS_QUOTA_RECOVERING</td><td>11</td><td>超量失效恢复中</td></tr><tr><td>DOC_STATUS_RENAME_AUDIT_FAIL</td><td>12</td><td>重命名审核失败</td></tr><tr><td>DOC_STATUS_RENAME_APPEAL_FAIL</td><td>13</td><td>重命名申诉失败</td></tr><tr><td>DOC_STATUS_MANUAL_APPEALING</td><td>14</td><td>人工申诉中</td></tr><tr><td>DOC_STATUS_MANUAL_APPEAL_FAIL</td><td>15</td><td>人工申诉失败</td></tr></tbody></table></p>
        # @type Status: Integer
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param StatusMessage: <p>状态附加信息</p>
        # @type StatusMessage: String
        # @param UpdateTime: <p>更新时间（Unix 秒）</p>
        # @type UpdateTime: String

        attr_accessor :CreateTime, :ExpirationPolicy, :Status, :StatusDesc, :StatusMessage, :UpdateTime

        def initialize(createtime=nil, expirationpolicy=nil, status=nil, statusdesc=nil, statusmessage=nil, updatetime=nil)
          @CreateTime = createtime
          @ExpirationPolicy = expirationpolicy
          @Status = status
          @StatusDesc = statusdesc
          @StatusMessage = statusmessage
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @StatusMessage = params['StatusMessage']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 文档链接
      class DocLink < TencentCloud::Common::AbstractModel
        # @param CosUrl: <p>COS 链接地址，可用作预览和下载</p>
        # @type CosUrl: String
        # @param ExternalLink: <p>外部链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalLink: :class:`Tencentcloud::Adp.v20260520.models.DocExternalLink`

        attr_accessor :CosUrl, :ExternalLink

        def initialize(cosurl=nil, externallink=nil)
          @CosUrl = cosurl
          @ExternalLink = externallink
        end

        def deserialize(params)
          @CosUrl = params['CosUrl']
          unless params['ExternalLink'].nil?
            @ExternalLink = DocExternalLink.new
            @ExternalLink.deserialize(params['ExternalLink'])
          end
        end
      end

      # 文档元信息
      class DocMetadata < TencentCloud::Common::AbstractModel
        # @param DocCharCount: <p>文档字符数</p>
        # @type DocCharCount: String
        # @param FileName: <p>文件名</p>
        # @type FileName: String
        # @param FileSize: <p>文件大小（字节）</p>
        # @type FileSize: String
        # @param FileType: <p>文件类型/扩展名</p>
        # @type FileType: String
        # @param RefFieldNameList: <p>元数据引用字段名列表（用于显示文档哪些分类和属性被设置为元数据）</p>
        # @type RefFieldNameList: Array
        # @param SourceDesc: <p>来源描述</p>
        # @type SourceDesc: String
        # @param SourceType: <p>文档来源类型：1=本地上传，2=网页链接，3=COS 对接，4=外部导入<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOC_SOURCE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>DOC_SOURCE_TYPE_LOCAL</td><td>1</td><td>本地上传</td></tr><tr><td>DOC_SOURCE_TYPE_URL</td><td>2</td><td>网页链接</td></tr><tr><td>DOC_SOURCE_TYPE_COS</td><td>3</td><td>COS 对接</td></tr><tr><td>DOC_SOURCE_TYPE_IMPORT</td><td>4</td><td>外部导入</td></tr></tbody></table></p>
        # @type SourceType: Integer

        attr_accessor :DocCharCount, :FileName, :FileSize, :FileType, :RefFieldNameList, :SourceDesc, :SourceType

        def initialize(doccharcount=nil, filename=nil, filesize=nil, filetype=nil, reffieldnamelist=nil, sourcedesc=nil, sourcetype=nil)
          @DocCharCount = doccharcount
          @FileName = filename
          @FileSize = filesize
          @FileType = filetype
          @RefFieldNameList = reffieldnamelist
          @SourceDesc = sourcedesc
          @SourceType = sourcetype
        end

        def deserialize(params)
          @DocCharCount = params['DocCharCount']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @FileType = params['FileType']
          @RefFieldNameList = params['RefFieldNameList']
          @SourceDesc = params['SourceDesc']
          @SourceType = params['SourceType']
        end
      end

      # 文档可修改字段集合（配合 update_mask 使用）
      class DocModifyFields < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>归属分类 ID</p>
        # @type CategoryId: String
        # @param EffectiveDomain: <p>生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param ExternalLink: <p>外部链接</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalLink: :class:`Tencentcloud::Adp.v20260520.models.DocExternalLink`
        # @param LabelRefList: <p>标签列表</p>
        # @type LabelRefList: Array
        # @param Name: <p>文档名</p>
        # @type Name: String
        # @param ParseConfig: <p>解析配置（分割规则、内容过滤等）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParseConfig: :class:`Tencentcloud::Adp.v20260520.models.DocParseConfig`
        # @param Switch: <p>开关配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Switch: :class:`Tencentcloud::Adp.v20260520.models.DocSwitch`
        # @param UpdatePeriod: <p>更新周期</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatePeriod: :class:`Tencentcloud::Adp.v20260520.models.DocUpdatePeriod`
        # @param UserAccessConfig: <p>用户访问配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserAccessConfig: :class:`Tencentcloud::Adp.v20260520.models.UserAccessConfig`

        attr_accessor :CategoryId, :EffectiveDomain, :ExpirationPolicy, :ExternalLink, :LabelRefList, :Name, :ParseConfig, :Switch, :UpdatePeriod, :UserAccessConfig

        def initialize(categoryid=nil, effectivedomain=nil, expirationpolicy=nil, externallink=nil, labelreflist=nil, name=nil, parseconfig=nil, switch=nil, updateperiod=nil, useraccessconfig=nil)
          @CategoryId = categoryid
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @ExternalLink = externallink
          @LabelRefList = labelreflist
          @Name = name
          @ParseConfig = parseconfig
          @Switch = switch
          @UpdatePeriod = updateperiod
          @UserAccessConfig = useraccessconfig
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          unless params['ExternalLink'].nil?
            @ExternalLink = DocExternalLink.new
            @ExternalLink.deserialize(params['ExternalLink'])
          end
          unless params['LabelRefList'].nil?
            @LabelRefList = []
            params['LabelRefList'].each do |i|
              labelrefidentity_tmp = LabelRefIdentity.new
              labelrefidentity_tmp.deserialize(i)
              @LabelRefList << labelrefidentity_tmp
            end
          end
          @Name = params['Name']
          unless params['ParseConfig'].nil?
            @ParseConfig = DocParseConfig.new
            @ParseConfig.deserialize(params['ParseConfig'])
          end
          unless params['Switch'].nil?
            @Switch = DocSwitch.new
            @Switch.deserialize(params['Switch'])
          end
          unless params['UpdatePeriod'].nil?
            @UpdatePeriod = DocUpdatePeriod.new
            @UpdatePeriod.deserialize(params['UpdatePeriod'])
          end
          unless params['UserAccessConfig'].nil?
            @UserAccessConfig = UserAccessConfig.new
            @UserAccessConfig.deserialize(params['UserAccessConfig'])
          end
        end
      end

      # 文档操作者信息
      class DocOperator < TencentCloud::Common::AbstractModel
        # @param Modifier: <p>修改人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Modifier: :class:`Tencentcloud::Adp.v20260520.models.Operator`
        # @param Permission: <p>操作权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permission: :class:`Tencentcloud::Adp.v20260520.models.DocPermission`

        attr_accessor :Modifier, :Permission

        def initialize(modifier=nil, permission=nil)
          @Modifier = modifier
          @Permission = permission
        end

        def deserialize(params)
          unless params['Modifier'].nil?
            @Modifier = Operator.new
            @Modifier.deserialize(params['Modifier'])
          end
          unless params['Permission'].nil?
            @Permission = DocPermission.new
            @Permission.deserialize(params['Permission'])
          end
        end
      end

      # 文档解析配置
      class DocParseConfig < TencentCloud::Common::AbstractModel
        # @param ContentFilter: <p>内容过滤配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentFilter: :class:`Tencentcloud::Adp.v20260520.models.ContentFilter`
        # @param ParseStrategy: <p>文档解析策略：1=OCR解析 2=智能解析 3=MLLM解析；不传默认智能解析<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOC_PARSE_STRATEGY_UNKNOWN</td><td>0</td><td>未指定，走服务端默认（智能解析）</td></tr><tr><td>DOC_PARSE_STRATEGY_OCR</td><td>1</td><td>OCR 解析</td></tr><tr><td>DOC_PARSE_STRATEGY_SMART</td><td>2</td><td>智能解析（按图片类型自动选择：数据图/思维导图/架构图/流程图用 MLLM，其他图片用 OCR）</td></tr><tr><td>DOC_PARSE_STRATEGY_MLLM</td><td>3</td><td>MLLM 解析</td></tr></tbody></table></p>
        # @type ParseStrategy: Integer
        # @param SplitRule: <p>分割规则</p>
        # @type SplitRule: String

        attr_accessor :ContentFilter, :ParseStrategy, :SplitRule

        def initialize(contentfilter=nil, parsestrategy=nil, splitrule=nil)
          @ContentFilter = contentfilter
          @ParseStrategy = parsestrategy
          @SplitRule = splitrule
        end

        def deserialize(params)
          unless params['ContentFilter'].nil?
            @ContentFilter = ContentFilter.new
            @ContentFilter.deserialize(params['ContentFilter'])
          end
          @ParseStrategy = params['ParseStrategy']
          @SplitRule = params['SplitRule']
        end
      end

      # 文档操作权限信息
      class DocPermission < TencentCloud::Common::AbstractModel
        # @param CanDelete: <p>是否可删除</p>
        # @type CanDelete: Boolean
        # @param CanEdit: <p>是否可编辑</p>
        # @type CanEdit: Boolean
        # @param CanRestart: <p>是否可重新生成</p>
        # @type CanRestart: Boolean
        # @param CanRetry: <p>是否可重试</p>
        # @type CanRetry: Boolean

        attr_accessor :CanDelete, :CanEdit, :CanRestart, :CanRetry

        def initialize(candelete=nil, canedit=nil, canrestart=nil, canretry=nil)
          @CanDelete = candelete
          @CanEdit = canedit
          @CanRestart = canrestart
          @CanRetry = canretry
        end

        def deserialize(params)
          @CanDelete = params['CanDelete']
          @CanEdit = params['CanEdit']
          @CanRestart = params['CanRestart']
          @CanRetry = params['CanRetry']
        end
      end

      # 文档查询条件
      class DocQuery < TencentCloud::Common::AbstractModel
        # @param Query: <p>查询关键词（名称模糊搜索）</p>
        # @type Query: String
        # @param QueryScopeList: <p>查询范围（query 作用的字段）：1=文件名，2=标签或标签值；支持多选，缺省时无效</p>
        # @type QueryScopeList: Array

        attr_accessor :Query, :QueryScopeList

        def initialize(query=nil, queryscopelist=nil)
          @Query = query
          @QueryScopeList = queryscopelist
        end

        def deserialize(params)
          @Query = params['Query']
          @QueryScopeList = params['QueryScopeList']
        end
      end

      # 文档检索配置
      class DocRetrievalConfig < TencentCloud::Common::AbstractModel
        # @param Confidence: 置信度阈值
        # @type Confidence: Float
        # @param Enabled: 是否启用
        # @type Enabled: Boolean
        # @param TopN: 返回前 N 条
        # @type TopN: Integer

        attr_accessor :Confidence, :Enabled, :TopN

        def initialize(confidence=nil, enabled=nil, topn=nil)
          @Confidence = confidence
          @Enabled = enabled
          @TopN = topn
        end

        def deserialize(params)
          @Confidence = params['Confidence']
          @Enabled = params['Enabled']
          @TopN = params['TopN']
        end
      end

      # 文档摘要信息
      class DocSummary < TencentCloud::Common::AbstractModel
        # @param CategoryPath: <p>所属分类路径（包含分类 ID、从根节点开始的分类 ID 路径和分类名称路径）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CategoryPath: :class:`Tencentcloud::Adp.v20260520.models.CategoryPath`
        # @param DocId: <p>文档 ID</p>
        # @type DocId: String
        # @param KnowledgeScope: <p>知识生效范围（聚合生效作用域 + 标签条件）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KnowledgeScope: :class:`Tencentcloud::Adp.v20260520.models.KnowledgeScope`
        # @param Lifecycle: <p>生命周期信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Lifecycle: :class:`Tencentcloud::Adp.v20260520.models.DocLifecycle`
        # @param Metadata: <p>元信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metadata: :class:`Tencentcloud::Adp.v20260520.models.DocMetadata`
        # @param OperatorInfo: <p>操作者信息（聚合修改人 + 操作权限）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperatorInfo: :class:`Tencentcloud::Adp.v20260520.models.DocOperator`
        # @param TaskStatus: <p>任务状态信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: :class:`Tencentcloud::Adp.v20260520.models.DocTaskStatus`

        attr_accessor :CategoryPath, :DocId, :KnowledgeScope, :Lifecycle, :Metadata, :OperatorInfo, :TaskStatus

        def initialize(categorypath=nil, docid=nil, knowledgescope=nil, lifecycle=nil, metadata=nil, operatorinfo=nil, taskstatus=nil)
          @CategoryPath = categorypath
          @DocId = docid
          @KnowledgeScope = knowledgescope
          @Lifecycle = lifecycle
          @Metadata = metadata
          @OperatorInfo = operatorinfo
          @TaskStatus = taskstatus
        end

        def deserialize(params)
          unless params['CategoryPath'].nil?
            @CategoryPath = CategoryPath.new
            @CategoryPath.deserialize(params['CategoryPath'])
          end
          @DocId = params['DocId']
          unless params['KnowledgeScope'].nil?
            @KnowledgeScope = KnowledgeScope.new
            @KnowledgeScope.deserialize(params['KnowledgeScope'])
          end
          unless params['Lifecycle'].nil?
            @Lifecycle = DocLifecycle.new
            @Lifecycle.deserialize(params['Lifecycle'])
          end
          unless params['Metadata'].nil?
            @Metadata = DocMetadata.new
            @Metadata.deserialize(params['Metadata'])
          end
          unless params['OperatorInfo'].nil?
            @OperatorInfo = DocOperator.new
            @OperatorInfo.deserialize(params['OperatorInfo'])
          end
          unless params['TaskStatus'].nil?
            @TaskStatus = DocTaskStatus.new
            @TaskStatus.deserialize(params['TaskStatus'])
          end
        end
      end

      # 文档开关配置
      class DocSwitch < TencentCloud::Common::AbstractModel
        # @param DownloadEnabled: <p>是否可下载</p>
        # @type DownloadEnabled: Boolean
        # @param ReferEnabled: <p>是否在参考来源中展示</p>
        # @type ReferEnabled: Boolean

        attr_accessor :DownloadEnabled, :ReferEnabled

        def initialize(downloadenabled=nil, referenabled=nil)
          @DownloadEnabled = downloadenabled
          @ReferEnabled = referenabled
        end

        def deserialize(params)
          @DownloadEnabled = params['DownloadEnabled']
          @ReferEnabled = params['ReferEnabled']
        end
      end

      # 文档任务状态信息
      class DocTaskStatus < TencentCloud::Common::AbstractModel
        # @param CompletedTaskTypeList: <p>已完成的历史任务类型列表</p>
        # @type CompletedTaskTypeList: Array
        # @param OngoingTaskTypeList: <p>正在进行中的任务类型列表</p>
        # @type OngoingTaskTypeList: Array

        attr_accessor :CompletedTaskTypeList, :OngoingTaskTypeList

        def initialize(completedtasktypelist=nil, ongoingtasktypelist=nil)
          @CompletedTaskTypeList = completedtasktypelist
          @OngoingTaskTypeList = ongoingtasktypelist
        end

        def deserialize(params)
          @CompletedTaskTypeList = params['CompletedTaskTypeList']
          @OngoingTaskTypeList = params['OngoingTaskTypeList']
        end
      end

      # 文档更新周期配置
      class DocUpdatePeriod < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否开启周期性更新</p>
        # @type Enabled: Boolean
        # @param PeriodHour: <p>更新周期（小时）</p>
        # @type PeriodHour: Integer

        attr_accessor :Enabled, :PeriodHour

        def initialize(enabled=nil, periodhour=nil)
          @Enabled = enabled
          @PeriodHour = periodhour
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @PeriodHour = params['PeriodHour']
        end
      end

      # 文档解析单次调用明细
      class DocumentParseUsageDetail < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param ConsumptionPu: <p>消耗资源数（PU）</p>
        # @type ConsumptionPu: Float
        # @param DocId: <p>文档 ID</p>
        # @type DocId: String
        # @param DocUsageMethod: <p>文档解析方式：离线文档解析、实时文档解析。上报值 OfflineUpload 对应离线文档解析；RealtimeUpload、RealTimeDocParse 对应实时文档解析</p>
        # @type DocUsageMethod: String
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param ParsedPageCount: <p>解析页数</p>
        # @type ParsedPageCount: String

        attr_accessor :AppId, :ConsumptionPu, :DocId, :DocUsageMethod, :KbId, :ParsedPageCount

        def initialize(appid=nil, consumptionpu=nil, docid=nil, docusagemethod=nil, kbid=nil, parsedpagecount=nil)
          @AppId = appid
          @ConsumptionPu = consumptionpu
          @DocId = docid
          @DocUsageMethod = docusagemethod
          @KbId = kbid
          @ParsedPageCount = parsedpagecount
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ConsumptionPu = params['ConsumptionPu']
          @DocId = params['DocId']
          @DocUsageMethod = params['DocUsageMethod']
          @KbId = params['KbId']
          @ParsedPageCount = params['ParsedPageCount']
        end
      end

      # DuplexBilling
      class DuplexBilling < TencentCloud::Common::AbstractModel
        # @param BillingUnit: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>UNKNOW</td><td>0</td><td></td></tr><tr><td>TOKEN</td><td>1</td><td>按token</td></tr><tr><td>PAGE_COUNT</td><td>2</td><td>按页数</td></tr><tr><td>TIMES</td><td>3</td><td>按次数</td></tr><tr><td>TIMES_THOUSAND</td><td>4</td><td>按千次数</td></tr><tr><td>SECOND</td><td>5</td><td>按时长</td></tr><tr><td>CHARACTER</td><td>6</td><td>按字符数</td></tr><tr><td>CHARACTER_THOUSAND</td><td>7</td><td>按千字符数</td></tr><tr><td>SHEET</td><td>8</td><td>按张</td></tr><tr><td>NUMBER</td><td>9</td><td>按个数</td></tr></tbody></table>
        # @type BillingUnit: Integer
        # @param InputCashPrice: <p>输入现金价格</p><p>单位：元</p>
        # @type InputCashPrice: Float
        # @param InputPuPrice: <p>输入pu价格</p><p>单位：pu</p>
        # @type InputPuPrice: Float
        # @param OutputCashPrice: <p>输出现金价格</p><p>单位：元</p>
        # @type OutputCashPrice: Float
        # @param OutputPuPrice: <p>输出pu价格</p><p>单位：pu</p>
        # @type OutputPuPrice: Float

        attr_accessor :BillingUnit, :InputCashPrice, :InputPuPrice, :OutputCashPrice, :OutputPuPrice

        def initialize(billingunit=nil, inputcashprice=nil, inputpuprice=nil, outputcashprice=nil, outputpuprice=nil)
          @BillingUnit = billingunit
          @InputCashPrice = inputcashprice
          @InputPuPrice = inputpuprice
          @OutputCashPrice = outputcashprice
          @OutputPuPrice = outputpuprice
        end

        def deserialize(params)
          @BillingUnit = params['BillingUnit']
          @InputCashPrice = params['InputCashPrice']
          @InputPuPrice = params['InputPuPrice']
          @OutputCashPrice = params['OutputCashPrice']
          @OutputPuPrice = params['OutputPuPrice']
        end
      end

      # ES 配置
      class ESConfig < TencentCloud::Common::AbstractModel
        # @param CanModify: <p>是否支持修改存储方式</p>
        # @type CanModify: Boolean
        # @param EncryptedPassword: <p>ES 密码（加密后）</p>
        # @type EncryptedPassword: String
        # @param InstanceId: <p>ES 集群 ID</p>
        # @type InstanceId: String
        # @param StorageType: <p>存储类型：1=默认存储，2=自定义存储<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>ES_STORAGE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>ES_STORAGE_TYPE_DEFAULT</td><td>1</td><td>默认存储</td></tr><tr><td>ES_STORAGE_TYPE_CUSTOM</td><td>2</td><td>自定义存储</td></tr></tbody></table></p>
        # @type StorageType: Integer
        # @param UserName: <p>ES 用户名</p>
        # @type UserName: String

        attr_accessor :CanModify, :EncryptedPassword, :InstanceId, :StorageType, :UserName

        def initialize(canmodify=nil, encryptedpassword=nil, instanceid=nil, storagetype=nil, username=nil)
          @CanModify = canmodify
          @EncryptedPassword = encryptedpassword
          @InstanceId = instanceid
          @StorageType = storagetype
          @UserName = username
        end

        def deserialize(params)
          @CanModify = params['CanModify']
          @EncryptedPassword = params['EncryptedPassword']
          @InstanceId = params['InstanceId']
          @StorageType = params['StorageType']
          @UserName = params['UserName']
        end
      end

      # 有效期
      class EffectivePeriod < TencentCloud::Common::AbstractModel
        # @param EndTime: <p>有效期结束时间（Unix 秒，0 表示永久有效）</p>
        # @type EndTime: String
        # @param StartTime: <p>有效期开始时间（Unix 秒）</p>
        # @type StartTime: String

        attr_accessor :EndTime, :StartTime

        def initialize(endtime=nil, starttime=nil)
          @EndTime = endtime
          @StartTime = starttime
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
        end
      end

      # ExecuteConfig
      class ExecuteConfig < TencentCloud::Common::AbstractModel
        # @param PromptConfig: <p>Prompt配置</p>
        # @type PromptConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerPromptExecuteConfig`
        # @param WorkflowConfig: <p>工作流配置</p>
        # @type WorkflowConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWorkflowExecuteConfig`

        attr_accessor :PromptConfig, :WorkflowConfig

        def initialize(promptconfig=nil, workflowconfig=nil)
          @PromptConfig = promptconfig
          @WorkflowConfig = workflowconfig
        end

        def deserialize(params)
          unless params['PromptConfig'].nil?
            @PromptConfig = AppTriggerPromptExecuteConfig.new
            @PromptConfig.deserialize(params['PromptConfig'])
          end
          unless params['WorkflowConfig'].nil?
            @WorkflowConfig = AppTriggerWorkflowExecuteConfig.new
            @WorkflowConfig.deserialize(params['WorkflowConfig'])
          end
        end
      end

      # 时效性检索增强配置
      class ExpirationAwareness < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用时效性检索，开启后检索结果会结合知识的有效时间进行排序
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 过期策略（有效时间与超过有效时间后的行为）
      class ExpirationPolicy < TencentCloud::Common::AbstractModel
        # @param EffectivePeriod: <p>有效时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EffectivePeriod: :class:`Tencentcloud::Adp.v20260520.models.EffectivePeriod`
        # @param ExpireBehavior: <p>超过有效时间后的行为：1=NOT_RETRIEVABLE 不可被检索，2=RETRIEVABLE 仍可被检索；永久有效时无意义<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>EXPIRE_BEHAVIOR_UNKNOWN</td><td>0</td><td>未指定（服务端按默认处理）</td></tr><tr><td>EXPIRE_BEHAVIOR_NOT_RETRIEVABLE</td><td>1</td><td>不可被检索（到期下架）</td></tr><tr><td>EXPIRE_BEHAVIOR_RETRIEVABLE</td><td>2</td><td>仍可被检索（到期不下架，仅标记时效范围）</td></tr></tbody></table></p>
        # @type ExpireBehavior: Integer

        attr_accessor :EffectivePeriod, :ExpireBehavior

        def initialize(effectiveperiod=nil, expirebehavior=nil)
          @EffectivePeriod = effectiveperiod
          @ExpireBehavior = expirebehavior
        end

        def deserialize(params)
          unless params['EffectivePeriod'].nil?
            @EffectivePeriod = EffectivePeriod.new
            @EffectivePeriod.deserialize(params['EffectivePeriod'])
          end
          @ExpireBehavior = params['ExpireBehavior']
        end
      end

      # ExportQA请求参数结构体
      class ExportQARequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param FilterList: <p>过滤条件（多个 Filter 之间为 AND 关系，同一 Filter 的多个 Values 为 OR 关系）：Status-QA状态,枚举值,精确匹配; CategoryId-分类ID,精确匹配; SourceType-QA来源类型,枚举值,精确匹配; EffectiveDomain-生效作用域,精确匹配; DocId-关联文档ID,精确匹配; CreateTime-创建时间,Unix秒,BETWEEN 传 [起始秒,结束秒]; UpdateTime-更新时间,Unix秒,BETWEEN 传 [起始秒,结束秒]; QaId-QA ID列表,精确匹配,支持多值</p>
        # @type FilterList: Array
        # @param Query: <p>查询条件（关键词 + 查询范围），与 DescribeQASummaryList 保持一致</p>
        # @type Query: :class:`Tencentcloud::Adp.v20260520.models.QAQuery`

        attr_accessor :KbId, :FilterList, :Query

        def initialize(kbid=nil, filterlist=nil, query=nil)
          @KbId = kbid
          @FilterList = filterlist
          @Query = query
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['FilterList'].nil?
            @FilterList = []
            params['FilterList'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @FilterList << filter_tmp
            end
          end
          unless params['Query'].nil?
            @Query = QAQuery.new
            @Query.deserialize(params['Query'])
          end
        end
      end

      # ExportQA返回参数结构体
      class ExportQAResponse < TencentCloud::Common::AbstractModel
        # @param ExportTaskId: <p>导出任务 ID（通过 DescribeAsyncTaskStatus 查询完成状态）</p>
        # @type ExportTaskId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExportTaskId, :RequestId

        def initialize(exporttaskid=nil, requestid=nil)
          @ExportTaskId = exporttaskid
          @RequestId = requestid
        end

        def deserialize(params)
          @ExportTaskId = params['ExportTaskId']
          @RequestId = params['RequestId']
        end
      end

      # FavoritePlugin请求参数结构体
      class FavoritePluginRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param SpaceId: <p>当前空间id</p>
        # @type SpaceId: String

        attr_accessor :PluginId, :SpaceId

        def initialize(pluginid=nil, spaceid=nil)
          @PluginId = pluginid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @SpaceId = params['SpaceId']
        end
      end

      # FavoritePlugin返回参数结构体
      class FavoritePluginResponse < TencentCloud::Common::AbstractModel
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

      # FavoritePromptTemplate请求参数结构体
      class FavoritePromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String

        attr_accessor :SpaceId, :PromptTemplateId

        def initialize(spaceid=nil, prompttemplateid=nil)
          @SpaceId = spaceid
          @PromptTemplateId = prompttemplateid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @PromptTemplateId = params['PromptTemplateId']
        end
      end

      # FavoritePromptTemplate返回参数结构体
      class FavoritePromptTemplateResponse < TencentCloud::Common::AbstractModel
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

      # FavoriteSkill请求参数结构体
      class FavoriteSkillRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>SkillId</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :SkillId, :SpaceId

        def initialize(skillid=nil, spaceid=nil)
          @SkillId = skillid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
        end
      end

      # FavoriteSkill返回参数结构体
      class FavoriteSkillResponse < TencentCloud::Common::AbstractModel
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

      # FieldMask
      class FieldMask < TencentCloud::Common::AbstractModel
        # @param Paths: <p>参数名称</p><p>参数格式：需要获取的指定字段路径</p>
        # @type Paths: Array

        attr_accessor :Paths

        def initialize(paths=nil)
          @Paths = paths
        end

        def deserialize(params)
          @Paths = params['Paths']
        end
      end

      # 文档解析模型参数
      class FileParseModel < TencentCloud::Common::AbstractModel
        # @param Alias: 模型别名
        # @type Alias: String
        # @param Description: 模型描述
        # @type Description: String
        # @param EnhancementMode: 增强模式
        # @type EnhancementMode: String
        # @param ModelId: 模型唯一ID
        # @type ModelId: String
        # @param ModelProviderType: 模型类型
        # @type ModelProviderType: String
        # @param EnableFormulaEnhancement: 是否启用公式增强
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableFormulaEnhancement: Boolean
        # @param EnableLLMEnhancement: 是否启用 LLM 增强
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnableLLMEnhancement: Boolean
        # @param OutputHtmlTable: 是否输出 HTML 表格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputHtmlTable: Boolean
        # @param SupportedFileList: 支持的文件类型列表
        # @type SupportedFileList: Array

        attr_accessor :Alias, :Description, :EnhancementMode, :ModelId, :ModelProviderType, :EnableFormulaEnhancement, :EnableLLMEnhancement, :OutputHtmlTable, :SupportedFileList

        def initialize(_alias=nil, description=nil, enhancementmode=nil, modelid=nil, modelprovidertype=nil, enableformulaenhancement=nil, enablellmenhancement=nil, outputhtmltable=nil, supportedfilelist=nil)
          @Alias = _alias
          @Description = description
          @EnhancementMode = enhancementmode
          @ModelId = modelid
          @ModelProviderType = modelprovidertype
          @EnableFormulaEnhancement = enableformulaenhancement
          @EnableLLMEnhancement = enablellmenhancement
          @OutputHtmlTable = outputhtmltable
          @SupportedFileList = supportedfilelist
        end

        def deserialize(params)
          @Alias = params['Alias']
          @Description = params['Description']
          @EnhancementMode = params['EnhancementMode']
          @ModelId = params['ModelId']
          @ModelProviderType = params['ModelProviderType']
          @EnableFormulaEnhancement = params['EnableFormulaEnhancement']
          @EnableLLMEnhancement = params['EnableLLMEnhancement']
          @OutputHtmlTable = params['OutputHtmlTable']
          unless params['SupportedFileList'].nil?
            @SupportedFileList = []
            params['SupportedFileList'].each do |i|
              supportedfiletype_tmp = SupportedFileType.new
              supportedfiletype_tmp.deserialize(i)
              @SupportedFileList << supportedfiletype_tmp
            end
          end
        end
      end

      # 实时文档切分模型
      class FileSplitModel < TencentCloud::Common::AbstractModel
        # @param Model: <p>实时文档解析模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 应用沙箱中的云盘挂载配置。
      class FileVolumeMount < TencentCloud::Common::AbstractModel
        # @param AccessMode: <p>访问模式：RO=只读，RW=读写；必填。挂载到 /workdir 时只能使用 RW。</p>
        # @type AccessMode: String
        # @param MountPath: <p>沙箱内的绝对挂载目录；/workdir 最多挂载一条且只能使用 RW。</p>
        # @type MountPath: String
        # @param VolumeId: <p>云盘标识</p>
        # @type VolumeId: String
        # @param MountId: <p>服务端生成的挂载标识，修改保留，新增可不传</p>
        # @type MountId: String
        # @param RelativePath: <p>相对云盘 data 根目录的路径；空字符串表示挂载整个 data 根目录。</p>
        # @type RelativePath: String
        # @param VolumeName: <p>云盘名称，仅在查询应用配置时由服务端补充，修改时忽略；不可获取时为空且不影响挂载配置</p>
        # @type VolumeName: String

        attr_accessor :AccessMode, :MountPath, :VolumeId, :MountId, :RelativePath, :VolumeName

        def initialize(accessmode=nil, mountpath=nil, volumeid=nil, mountid=nil, relativepath=nil, volumename=nil)
          @AccessMode = accessmode
          @MountPath = mountpath
          @VolumeId = volumeid
          @MountId = mountid
          @RelativePath = relativepath
          @VolumeName = volumename
        end

        def deserialize(params)
          @AccessMode = params['AccessMode']
          @MountPath = params['MountPath']
          @VolumeId = params['VolumeId']
          @MountId = params['MountId']
          @RelativePath = params['RelativePath']
          @VolumeName = params['VolumeName']
        end
      end

      # 列表通用过滤条件（多个 Filter 之间为 AND 关系，同一 Filter 的多个 value_list 为 OR 关系；BETWEEN 时 value_list 必须恰好 2 个元素表示闭区间 [start, end]）
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤字段名
        # @type Name: String
        # @param Operator: 操作符，默认 IN（向后兼容）<table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>FILTER_OPERATOR_IN</td><td>0</td><td>属于 value_list（默认值，向后兼容；value_list 不可为空）</td></tr><tr><td>FILTER_OPERATOR_NOT_IN</td><td>1</td><td>不属于 value_list（value_list 不可为空）</td></tr><tr><td>FILTER_OPERATOR_BETWEEN</td><td>2</td><td>之间（闭区间 [start, end]；value_list 必须恰好 2 个元素，允许其一为空表示单边开区间）</td></tr></table>
        # @type Operator: Integer
        # @param ValueList: 过滤值数组
        # @type ValueList: Array

        attr_accessor :Name, :Operator, :ValueList

        def initialize(name=nil, operator=nil, valuelist=nil)
          @Name = name
          @Operator = operator
          @ValueList = valuelist
        end

        def deserialize(params)
          @Name = params['Name']
          @Operator = params['Operator']
          @ValueList = params['ValueList']
        end
      end

      # 最终 rerank 配置
      class FinalRerankConfig < TencentCloud::Common::AbstractModel
        # @param ModelName: 模型名称
        # @type ModelName: String

        attr_accessor :ModelName

        def initialize(modelname=nil)
          @ModelName = modelname
        end

        def deserialize(params)
          @ModelName = params['ModelName']
        end
      end

      # 定义工具的默认值
      class FixedValue < TencentCloud::Common::AbstractModel
        # @param Value: <p>固定值</p>
        # @type Value: String

        attr_accessor :Value

        def initialize(value=nil)
          @Value = value
        end

        def deserialize(params)
          @Value = params['Value']
        end
      end

      # 生成模型配置
      class GenerateModel < TencentCloud::Common::AbstractModel
        # @param Model: 生成模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # GraphRAG 配置
      class GraphRAG < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 表头拆分模型
      class HeaderExtractModel < TencentCloud::Common::AbstractModel
        # @param Model: <p>实时文档解析模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 通用身份信息（支持数字 ID 与字符串 ID 两种形态）
      class Identity < TencentCloud::Common::AbstractModel
        # @param Description: 描述
        # @type Description: String
        # @param Id: 数字 ID
        # @type Id: String
        # @param Name: 名称
        # @type Name: String
        # @param StrId: 字符串 ID
        # @type StrId: String

        attr_accessor :Description, :Id, :Name, :StrId

        def initialize(description=nil, id=nil, name=nil, strid=nil)
          @Description = description
          @Id = id
          @Name = name
          @StrId = strid
        end

        def deserialize(params)
          @Description = params['Description']
          @Id = params['Id']
          @Name = params['Name']
          @StrId = params['StrId']
        end
      end

      # ImportDocList请求参数结构体
      class ImportDocListRequest < TencentCloud::Common::AbstractModel
        # @param DocList: <p>待导入文档列表（数量：1~20）</p>
        # @type DocList: Array
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String

        attr_accessor :DocList, :KbId

        def initialize(doclist=nil, kbid=nil)
          @DocList = doclist
          @KbId = kbid
        end

        def deserialize(params)
          unless params['DocList'].nil?
            @DocList = []
            params['DocList'].each do |i|
              docimportspec_tmp = DocImportSpec.new
              docimportspec_tmp.deserialize(i)
              @DocList << docimportspec_tmp
            end
          end
          @KbId = params['KbId']
        end
      end

      # ImportDocList返回参数结构体
      class ImportDocListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量导入结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 输入框配置
      class InputBoxConfig < TencentCloud::Common::AbstractModel
        # @param InputBoxButtons: 输入框按钮，1：上传图片、2：上传文档，3：腾讯文档，4：联网搜索
        # @type InputBoxButtons: Array

        attr_accessor :InputBoxButtons

        def initialize(inputboxbuttons=nil)
          @InputBoxButtons = inputboxbuttons
        end

        def deserialize(params)
          @InputBoxButtons = params['InputBoxButtons']
        end
      end

      # 意图达成信息
      class IntentAchievementInfo < TencentCloud::Common::AbstractModel
        # @param Description: 描述
        # @type Description: String
        # @param Name: 名称
        # @type Name: String

        attr_accessor :Description, :Name

        def initialize(description=nil, name=nil)
          @Description = description
          @Name = name
        end

        def deserialize(params)
          @Description = params['Description']
          @Name = params['Name']
        end
      end

      # IntervalSchedule
      class IntervalSchedule < TencentCloud::Common::AbstractModel
        # @param StartAt: 开始时间
        # @type StartAt: String
        # @param Unit: 枚举值:
        # | 枚举值 | uint |
        # | --- | --- |
        # | INTERVAL_UNIT_UNSPECIFIED | 0 |
        # | INTERVAL_UNIT_HOUR | 1 |
        # | INTERVAL_UNIT_DAY | 2 |
        # @type Unit: Integer
        # @param Value: 值
        # @type Value: Integer

        attr_accessor :StartAt, :Unit, :Value

        def initialize(startat=nil, unit=nil, value=nil)
          @StartAt = startat
          @Unit = unit
          @Value = value
        end

        def deserialize(params)
          @StartAt = params['StartAt']
          @Unit = params['Unit']
          @Value = params['Value']
        end
      end

      # 知识库容量信息
      class KBCapacity < TencentCloud::Common::AbstractModel
        # @param MaxCharSize: <p>最大字符数</p>
        # @type MaxCharSize: String
        # @param OverCharSize: <p>超量字符数</p>
        # @type OverCharSize: String
        # @param UsedCharSize: <p>已用字符数</p>
        # @type UsedCharSize: String
        # @param CharacterSize: <p>字符数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CharacterSize: :class:`Tencentcloud::Adp.v20260520.models.CharacterSize`
        # @param ByteCapacity: <p>容量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ByteCapacity: :class:`Tencentcloud::Adp.v20260520.models.ByteCapacity`
        # @param CapacityStatus: <p>知识库容量状态</p><p>枚举值：</p><ul><li>1： 正常</li><li>2： 超量但可用（pu 抵扣）</li><li>3： 超量不可用</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CapacityStatus: Integer

        attr_accessor :MaxCharSize, :OverCharSize, :UsedCharSize, :CharacterSize, :ByteCapacity, :CapacityStatus

        def initialize(maxcharsize=nil, overcharsize=nil, usedcharsize=nil, charactersize=nil, bytecapacity=nil, capacitystatus=nil)
          @MaxCharSize = maxcharsize
          @OverCharSize = overcharsize
          @UsedCharSize = usedcharsize
          @CharacterSize = charactersize
          @ByteCapacity = bytecapacity
          @CapacityStatus = capacitystatus
        end

        def deserialize(params)
          @MaxCharSize = params['MaxCharSize']
          @OverCharSize = params['OverCharSize']
          @UsedCharSize = params['UsedCharSize']
          unless params['CharacterSize'].nil?
            @CharacterSize = CharacterSize.new
            @CharacterSize.deserialize(params['CharacterSize'])
          end
          unless params['ByteCapacity'].nil?
            @ByteCapacity = ByteCapacity.new
            @ByteCapacity.deserialize(params['ByteCapacity'])
          end
          @CapacityStatus = params['CapacityStatus']
        end
      end

      # 知识库分类信息（含元数据配置）
      class KBCategory < TencentCloud::Common::AbstractModel
        # @param CanAdd: <p>是否可新增</p>
        # @type CanAdd: Boolean
        # @param CanDelete: <p>是否可删除</p>
        # @type CanDelete: Boolean
        # @param CanEdit: <p>是否可编辑</p>
        # @type CanEdit: Boolean
        # @param CategoryId: <p>分类 ID</p>
        # @type CategoryId: String
        # @param ChildList: <p>子分类列表</p>
        # @type ChildList: Array
        # @param IsLeaf: <p>是否为叶子节点（无子分类）</p>
        # @type IsLeaf: Boolean
        # @param ItemCount: <p>分类对象的数量</p>
        # @type ItemCount: Integer
        # @param MetaValue: <p>元数据配置（该分类被设置为元数据时的配置信息）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaValue: :class:`Tencentcloud::Adp.v20260520.models.MetaValue`
        # @param Name: <p>分类名称</p>
        # @type Name: String

        attr_accessor :CanAdd, :CanDelete, :CanEdit, :CategoryId, :ChildList, :IsLeaf, :ItemCount, :MetaValue, :Name

        def initialize(canadd=nil, candelete=nil, canedit=nil, categoryid=nil, childlist=nil, isleaf=nil, itemcount=nil, metavalue=nil, name=nil)
          @CanAdd = canadd
          @CanDelete = candelete
          @CanEdit = canedit
          @CategoryId = categoryid
          @ChildList = childlist
          @IsLeaf = isleaf
          @ItemCount = itemcount
          @MetaValue = metavalue
          @Name = name
        end

        def deserialize(params)
          @CanAdd = params['CanAdd']
          @CanDelete = params['CanDelete']
          @CanEdit = params['CanEdit']
          @CategoryId = params['CategoryId']
          unless params['ChildList'].nil?
            @ChildList = []
            params['ChildList'].each do |i|
              kbcategory_tmp = KBCategory.new
              kbcategory_tmp.deserialize(i)
              @ChildList << kbcategory_tmp
            end
          end
          @IsLeaf = params['IsLeaf']
          @ItemCount = params['ItemCount']
          unless params['MetaValue'].nil?
            @MetaValue = MetaValue.new
            @MetaValue.deserialize(params['MetaValue'])
          end
          @Name = params['Name']
        end
      end

      # 知识库模型配置
      class KBModelConfig < TencentCloud::Common::AbstractModel
        # @param EmbeddingModel: <p>Embedding 模型</p>
        # @type EmbeddingModel: String
        # @param QaExtractModel: <p>QA 抽取模型</p>
        # @type QaExtractModel: String
        # @param SchemaModel: <p>Schema 生成模型</p>
        # @type SchemaModel: String

        attr_accessor :EmbeddingModel, :QaExtractModel, :SchemaModel

        def initialize(embeddingmodel=nil, qaextractmodel=nil, schemamodel=nil)
          @EmbeddingModel = embeddingmodel
          @QaExtractModel = qaextractmodel
          @SchemaModel = schemamodel
        end

        def deserialize(params)
          @EmbeddingModel = params['EmbeddingModel']
          @QaExtractModel = params['QaExtractModel']
          @SchemaModel = params['SchemaModel']
        end
      end

      # 知识库修改扩展字段（用于触发特殊操作）
      class KBModifyExtendFields < TencentCloud::Common::AbstractModel
        # @param Action: <p>扩展操作：1=触发恢复超量<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KB_EXTENDED_ACTION_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KB_EXTENDED_ACTION_RESUME_EXCEEDED</td><td>1</td><td>触发恢复超量（将知识库从超量状态恢复为正常状态）</td></tr></tbody></table></p>
        # @type Action: Integer

        attr_accessor :Action

        def initialize(action=nil)
          @Action = action
        end

        def deserialize(params)
          @Action = params['Action']
        end
      end

      # 知识库操作权限信息
      class KBPermission < TencentCloud::Common::AbstractModel
        # @param CanDelete: <p>是否可删除</p>
        # @type CanDelete: Boolean
        # @param CanEdit: <p>是否可编辑</p>
        # @type CanEdit: Boolean
        # @param CanShare: <p>能否被共享</p>
        # @type CanShare: Boolean
        # @param CanView: <p>是否可查看</p>
        # @type CanView: Boolean

        attr_accessor :CanDelete, :CanEdit, :CanShare, :CanView

        def initialize(candelete=nil, canedit=nil, canshare=nil, canview=nil)
          @CanDelete = candelete
          @CanEdit = canedit
          @CanShare = canshare
          @CanView = canview
        end

        def deserialize(params)
          @CanDelete = params['CanDelete']
          @CanEdit = params['CanEdit']
          @CanShare = params['CanShare']
          @CanView = params['CanView']
        end
      end

      # 单个知识库检索配置
      class KBRetrievalConfig < TencentCloud::Common::AbstractModel
        # @param DbRetrievalConfig: 数据库检索配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DbRetrievalConfig: :class:`Tencentcloud::Adp.v20260520.models.DBRetrievalConfig`
        # @param DocRetrievalConfig: 文档检索配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DocRetrievalConfig: :class:`Tencentcloud::Adp.v20260520.models.DocRetrievalConfig`
        # @param KbId: 知识库 ID
        # @type KbId: String
        # @param OptionConfig: 检索可选配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptionConfig: :class:`Tencentcloud::Adp.v20260520.models.RetrievalOption`
        # @param QaRetrievalConfig: QA 检索配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QaRetrievalConfig: :class:`Tencentcloud::Adp.v20260520.models.QARetrievalConfig`
        # @param RerankConfig: rerank 配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RerankConfig: :class:`Tencentcloud::Adp.v20260520.models.RerankConfig`
        # @param SearchFilterConfig: 检索过滤配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SearchFilterConfig: :class:`Tencentcloud::Adp.v20260520.models.SearchFilterConfig`
        # @param StrategyType: 检索策略：1=混合，2=语义，3=关键词，4=无<table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SEARCH_STRATEGY_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SEARCH_STRATEGY_TYPE_MIXING</td><td>1</td><td>混合检索</td></tr><tr><td>SEARCH_STRATEGY_TYPE_SEMANTIC</td><td>2</td><td>语义检索</td></tr><tr><td>SEARCH_STRATEGY_TYPE_KEYWORD</td><td>3</td><td>关键词检索</td></tr><tr><td>SEARCH_STRATEGY_TYPE_NONE</td><td>4</td><td>无语义/向量检索</td></tr></table>
        # @type StrategyType: Integer
        # @param TextToSqlModel: text2sql 模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TextToSqlModel: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :DbRetrievalConfig, :DocRetrievalConfig, :KbId, :OptionConfig, :QaRetrievalConfig, :RerankConfig, :SearchFilterConfig, :StrategyType, :TextToSqlModel

        def initialize(dbretrievalconfig=nil, docretrievalconfig=nil, kbid=nil, optionconfig=nil, qaretrievalconfig=nil, rerankconfig=nil, searchfilterconfig=nil, strategytype=nil, texttosqlmodel=nil)
          @DbRetrievalConfig = dbretrievalconfig
          @DocRetrievalConfig = docretrievalconfig
          @KbId = kbid
          @OptionConfig = optionconfig
          @QaRetrievalConfig = qaretrievalconfig
          @RerankConfig = rerankconfig
          @SearchFilterConfig = searchfilterconfig
          @StrategyType = strategytype
          @TextToSqlModel = texttosqlmodel
        end

        def deserialize(params)
          unless params['DbRetrievalConfig'].nil?
            @DbRetrievalConfig = DBRetrievalConfig.new
            @DbRetrievalConfig.deserialize(params['DbRetrievalConfig'])
          end
          unless params['DocRetrievalConfig'].nil?
            @DocRetrievalConfig = DocRetrievalConfig.new
            @DocRetrievalConfig.deserialize(params['DocRetrievalConfig'])
          end
          @KbId = params['KbId']
          unless params['OptionConfig'].nil?
            @OptionConfig = RetrievalOption.new
            @OptionConfig.deserialize(params['OptionConfig'])
          end
          unless params['QaRetrievalConfig'].nil?
            @QaRetrievalConfig = QARetrievalConfig.new
            @QaRetrievalConfig.deserialize(params['QaRetrievalConfig'])
          end
          unless params['RerankConfig'].nil?
            @RerankConfig = RerankConfig.new
            @RerankConfig.deserialize(params['RerankConfig'])
          end
          unless params['SearchFilterConfig'].nil?
            @SearchFilterConfig = SearchFilterConfig.new
            @SearchFilterConfig.deserialize(params['SearchFilterConfig'])
          end
          @StrategyType = params['StrategyType']
          unless params['TextToSqlModel'].nil?
            @TextToSqlModel = ModelDetailInfo.new
            @TextToSqlModel.deserialize(params['TextToSqlModel'])
          end
        end
      end

      # 知识库子状态信息
      class KBShareStatus < TencentCloud::Common::AbstractModel
        # @param ApprovalId: <p>审批Id</p>
        # @type ApprovalId: String
        # @param SubStatusList: <p>审批/共享状态：1=PENDING 审批中，2=REJECTED 已驳回， 3=APPROVED 同意, 4=CANCELLED 已取消</p>
        # @type SubStatusList: Array

        attr_accessor :ApprovalId, :SubStatusList

        def initialize(approvalid=nil, substatuslist=nil)
          @ApprovalId = approvalid
          @SubStatusList = substatuslist
        end

        def deserialize(params)
          @ApprovalId = params['ApprovalId']
          @SubStatusList = params['SubStatusList']
        end
      end

      # 知识库空间共享信息
      class KBSpaceShare < TencentCloud::Common::AbstractModel
        # @param IsSpaceShared: <p>是否已被其他空间引用</p>
        # @type IsSpaceShared: Boolean
        # @param SharedSpaceList: <p>被引用空间信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SharedSpaceList: Array
        # @param SubStatus: <p>共享状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubStatus: :class:`Tencentcloud::Adp.v20260520.models.KBShareStatus`
        # @param Enable: <p>是否允许操作</p>
        # @type Enable: Boolean

        attr_accessor :IsSpaceShared, :SharedSpaceList, :SubStatus, :Enable

        def initialize(isspaceshared=nil, sharedspacelist=nil, substatus=nil, enable=nil)
          @IsSpaceShared = isspaceshared
          @SharedSpaceList = sharedspacelist
          @SubStatus = substatus
          @Enable = enable
        end

        def deserialize(params)
          @IsSpaceShared = params['IsSpaceShared']
          unless params['SharedSpaceList'].nil?
            @SharedSpaceList = []
            params['SharedSpaceList'].each do |i|
              identity_tmp = Identity.new
              identity_tmp.deserialize(i)
              @SharedSpaceList << identity_tmp
            end
          end
          unless params['SubStatus'].nil?
            @SubStatus = KBShareStatus.new
            @SubStatus.deserialize(params['SubStatus'])
          end
          @Enable = params['Enable']
        end
      end

      # 知识库可写属性集合（配合 update_mask 使用）
      class KBSpec < TencentCloud::Common::AbstractModel
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param EsConfig: <p>ES 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EsConfig: :class:`Tencentcloud::Adp.v20260520.models.ESConfig`
        # @param ModelConfig: <p>模型配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelConfig: :class:`Tencentcloud::Adp.v20260520.models.KBModelConfig`
        # @param Name: <p>知识库名称</p>
        # @type Name: String
        # @param OwnerId: <p>所有者 ID</p>
        # @type OwnerId: String

        attr_accessor :Description, :EsConfig, :ModelConfig, :Name, :OwnerId

        def initialize(description=nil, esconfig=nil, modelconfig=nil, name=nil, ownerid=nil)
          @Description = description
          @EsConfig = esconfig
          @ModelConfig = modelconfig
          @Name = name
          @OwnerId = ownerid
        end

        def deserialize(params)
          @Description = params['Description']
          unless params['EsConfig'].nil?
            @EsConfig = ESConfig.new
            @EsConfig.deserialize(params['EsConfig'])
          end
          unless params['ModelConfig'].nil?
            @ModelConfig = KBModelConfig.new
            @ModelConfig.deserialize(params['ModelConfig'])
          end
          @Name = params['Name']
          @OwnerId = params['OwnerId']
        end
      end

      # 知识库摘要信息
      class KBSummary < TencentCloud::Common::AbstractModel
        # @param AppList: <p>关联的应用列表，仅共享知识库返回</p>
        # @type AppList: Array
        # @param CreateTime: <p>创建时间（Unix 秒）</p>
        # @type CreateTime: String
        # @param Creator: <p>创建人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: :class:`Tencentcloud::Adp.v20260520.models.Operator`
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param DocCount: <p>文档数</p>
        # @type DocCount: Integer
        # @param IsExceeded: <p>是否超量</p>
        # @type IsExceeded: Boolean
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param KbType: <p>类型：1=默认知识库，2=共享知识库<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KB_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KB_TYPE_DEFAULT</td><td>1</td><td>默认知识库</td></tr><tr><td>KB_TYPE_SHARED</td><td>2</td><td>共享知识库</td></tr></tbody></table></p>
        # @type KbType: Integer
        # @param LatestOperator: <p>最后操作人，仅共享知识库返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestOperator: :class:`Tencentcloud::Adp.v20260520.models.Operator`
        # @param Name: <p>知识库名称</p>
        # @type Name: String
        # @param Permission: <p>操作权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permission: :class:`Tencentcloud::Adp.v20260520.models.KBPermission`
        # @param ProcessingFlagList: <p>处理中状态列表</p>
        # @type ProcessingFlagList: Array
        # @param SharedSubType: <p>共享子类型：1=普通，2=公众号<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SHARED_KB_SUB_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SHARED_KB_SUB_TYPE_NORMAL</td><td>1</td><td>普通</td></tr><tr><td>SHARED_KB_SUB_TYPE_PUBLIC_ACCOUNT</td><td>2</td><td>公众号</td></tr></tbody></table></p>
        # @type SharedSubType: Integer
        # @param UpdateTime: <p>更新时间（Unix 秒）</p>
        # @type UpdateTime: String
        # @param SpaceShare: <p>知识库空间共享信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpaceShare: :class:`Tencentcloud::Adp.v20260520.models.KBSpaceShare`

        attr_accessor :AppList, :CreateTime, :Creator, :Description, :DocCount, :IsExceeded, :KbId, :KbType, :LatestOperator, :Name, :Permission, :ProcessingFlagList, :SharedSubType, :UpdateTime, :SpaceShare

        def initialize(applist=nil, createtime=nil, creator=nil, description=nil, doccount=nil, isexceeded=nil, kbid=nil, kbtype=nil, latestoperator=nil, name=nil, permission=nil, processingflaglist=nil, sharedsubtype=nil, updatetime=nil, spaceshare=nil)
          @AppList = applist
          @CreateTime = createtime
          @Creator = creator
          @Description = description
          @DocCount = doccount
          @IsExceeded = isexceeded
          @KbId = kbid
          @KbType = kbtype
          @LatestOperator = latestoperator
          @Name = name
          @Permission = permission
          @ProcessingFlagList = processingflaglist
          @SharedSubType = sharedsubtype
          @UpdateTime = updatetime
          @SpaceShare = spaceshare
        end

        def deserialize(params)
          unless params['AppList'].nil?
            @AppList = []
            params['AppList'].each do |i|
              identity_tmp = Identity.new
              identity_tmp.deserialize(i)
              @AppList << identity_tmp
            end
          end
          @CreateTime = params['CreateTime']
          unless params['Creator'].nil?
            @Creator = Operator.new
            @Creator.deserialize(params['Creator'])
          end
          @Description = params['Description']
          @DocCount = params['DocCount']
          @IsExceeded = params['IsExceeded']
          @KbId = params['KbId']
          @KbType = params['KbType']
          unless params['LatestOperator'].nil?
            @LatestOperator = Operator.new
            @LatestOperator.deserialize(params['LatestOperator'])
          end
          @Name = params['Name']
          unless params['Permission'].nil?
            @Permission = KBPermission.new
            @Permission.deserialize(params['Permission'])
          end
          @ProcessingFlagList = params['ProcessingFlagList']
          @SharedSubType = params['SharedSubType']
          @UpdateTime = params['UpdateTime']
          unless params['SpaceShare'].nil?
            @SpaceShare = KBSpaceShare.new
            @SpaceShare.deserialize(params['SpaceShare'])
          end
        end
      end

      # 通用键值对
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

      # 单条检索结果
      class KnowledgeResult < TencentCloud::Common::AbstractModel
        # @param Confidence: <p>置信度</p>
        # @type Confidence: Float
        # @param KnowledgeType: <p>命中知识类型：1=问答，2=文档片段，3=数据库，4=图谱<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_SOURCE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_SOURCE_TYPE_QA</td><td>1</td><td>问答</td></tr><tr><td>KNOWLEDGE_SOURCE_TYPE_DOC</td><td>2</td><td>文档片段</td></tr><tr><td>KNOWLEDGE_SOURCE_TYPE_DB</td><td>3</td><td>数据库</td></tr><tr><td>KNOWLEDGE_SOURCE_TYPE_GRAPH</td><td>4</td><td>图谱</td></tr></tbody></table></p>
        # @type KnowledgeType: Integer
        # @param RecallTypeList: <p>召回类型列表</p>
        # @type RecallTypeList: Array
        # @param ResultPayload: <p>结果负载</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultPayload: :class:`Tencentcloud::Adp.v20260520.models.SearchResultPayload`
        # @param ResultType: <p>检索结果类型<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SEARCH_RESULT_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SEARCH_RESULT_TYPE_RETRIEVAL</td><td>1</td><td>普通检索结果</td></tr><tr><td>SEARCH_RESULT_TYPE_TEXT_TO_SQL</td><td>2</td><td>text2sql 结果</td></tr><tr><td>SEARCH_RESULT_TYPE_IMAGE_SEARCH_IMAGE</td><td>3</td><td></td></tr><tr><td>SEARCH_RESULT_TYPE_TEXT_SEARCH_IMAGE</td><td>4</td><td></td></tr></tbody></table></p>
        # @type ResultType: Integer
        # @param SimilarQuestionExtra: <p>相似问额外信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SimilarQuestionExtra: :class:`Tencentcloud::Adp.v20260520.models.SimilarQuestionExtra`
        # @param SnippetProfile: <p>知识片段基础信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SnippetProfile: :class:`Tencentcloud::Adp.v20260520.models.KnowledgeSnippetProfile`
        # @param SourceInfo: <p>知识来源信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceInfo: :class:`Tencentcloud::Adp.v20260520.models.KnowledgeSource`

        attr_accessor :Confidence, :KnowledgeType, :RecallTypeList, :ResultPayload, :ResultType, :SimilarQuestionExtra, :SnippetProfile, :SourceInfo

        def initialize(confidence=nil, knowledgetype=nil, recalltypelist=nil, resultpayload=nil, resulttype=nil, similarquestionextra=nil, snippetprofile=nil, sourceinfo=nil)
          @Confidence = confidence
          @KnowledgeType = knowledgetype
          @RecallTypeList = recalltypelist
          @ResultPayload = resultpayload
          @ResultType = resulttype
          @SimilarQuestionExtra = similarquestionextra
          @SnippetProfile = snippetprofile
          @SourceInfo = sourceinfo
        end

        def deserialize(params)
          @Confidence = params['Confidence']
          @KnowledgeType = params['KnowledgeType']
          @RecallTypeList = params['RecallTypeList']
          unless params['ResultPayload'].nil?
            @ResultPayload = SearchResultPayload.new
            @ResultPayload.deserialize(params['ResultPayload'])
          end
          @ResultType = params['ResultType']
          unless params['SimilarQuestionExtra'].nil?
            @SimilarQuestionExtra = SimilarQuestionExtra.new
            @SimilarQuestionExtra.deserialize(params['SimilarQuestionExtra'])
          end
          unless params['SnippetProfile'].nil?
            @SnippetProfile = KnowledgeSnippetProfile.new
            @SnippetProfile.deserialize(params['SnippetProfile'])
          end
          unless params['SourceInfo'].nil?
            @SourceInfo = KnowledgeSource.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
        end
      end

      # 知识生效范围
      class KnowledgeScope < TencentCloud::Common::AbstractModel
        # @param EffectiveDomain: <p>生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param LabelRefList: <p>适用范围（标签条件）</p>
        # @type LabelRefList: Array

        attr_accessor :EffectiveDomain, :LabelRefList

        def initialize(effectivedomain=nil, labelreflist=nil)
          @EffectiveDomain = effectivedomain
          @LabelRefList = labelreflist
        end

        def deserialize(params)
          @EffectiveDomain = params['EffectiveDomain']
          unless params['LabelRefList'].nil?
            @LabelRefList = []
            params['LabelRefList'].each do |i|
              labelref_tmp = LabelRef.new
              labelref_tmp.deserialize(i)
              @LabelRefList << labelref_tmp
            end
          end
        end
      end

      # 知识片段基础信息
      class KnowledgeSnippetProfile < TencentCloud::Common::AbstractModel
        # @param Content: <p>内容</p>
        # @type Content: String
        # @param DocId: <p>关联文档 ID</p>
        # @type DocId: String
        # @param DocName: <p>文档名</p>
        # @type DocName: String
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param KnowledgeId: <p>知识 ID</p>
        # @type KnowledgeId: String
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param Title: <p>文档标题</p>
        # @type Title: String

        attr_accessor :Content, :DocId, :DocName, :KbId, :KnowledgeId, :Question, :Title

        def initialize(content=nil, docid=nil, docname=nil, kbid=nil, knowledgeid=nil, question=nil, title=nil)
          @Content = content
          @DocId = docid
          @DocName = docname
          @KbId = kbid
          @KnowledgeId = knowledgeid
          @Question = question
          @Title = title
        end

        def deserialize(params)
          @Content = params['Content']
          @DocId = params['DocId']
          @DocName = params['DocName']
          @KbId = params['KbId']
          @KnowledgeId = params['KnowledgeId']
          @Question = params['Question']
          @Title = params['Title']
        end
      end

      # 知识来源信息
      class KnowledgeSource < TencentCloud::Common::AbstractModel
        # @param IsBigData: <p>是否为大数据</p>
        # @type IsBigData: Boolean
        # @param IsShared: <p>是否为共享知识库</p>
        # @type IsShared: Boolean
        # @param KbName: <p>知识库名</p>
        # @type KbName: String

        attr_accessor :IsBigData, :IsShared, :KbName

        def initialize(isbigdata=nil, isshared=nil, kbname=nil)
          @IsBigData = isbigdata
          @IsShared = isshared
          @KbName = kbname
        end

        def deserialize(params)
          @IsBigData = params['IsBigData']
          @IsShared = params['IsShared']
          @KbName = params['KbName']
        end
      end

      # 标签可修改字段集合（配合 update_mask 使用）
      class LabelModifyFields < TencentCloud::Common::AbstractModel
        # @param Name: <p>标签名称</p>
        # @type Name: String
        # @param TermModifyList: <p>标准词增量修改列表（增/改/删）</p>
        # @type TermModifyList: Array

        attr_accessor :Name, :TermModifyList

        def initialize(name=nil, termmodifylist=nil)
          @Name = name
          @TermModifyList = termmodifylist
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['TermModifyList'].nil?
            @TermModifyList = []
            params['TermModifyList'].each do |i|
              labeltermmodifyitem_tmp = LabelTermModifyItem.new
              labeltermmodifyitem_tmp.deserialize(i)
              @TermModifyList << labeltermmodifyitem_tmp
            end
          end
        end
      end

      # 标签引用（出参用）
      class LabelRef < TencentCloud::Common::AbstractModel
        # @param LabelId: <p>标签 ID</p>
        # @type LabelId: String
        # @param LabelName: <p>标签名称</p>
        # @type LabelName: String
        # @param LabelTermIdList: <p>标签标准词 ID 列表</p>
        # @type LabelTermIdList: Array
        # @param LabelTermList: <p>标签标准词列表</p>
        # @type LabelTermList: Array

        attr_accessor :LabelId, :LabelName, :LabelTermIdList, :LabelTermList

        def initialize(labelid=nil, labelname=nil, labeltermidlist=nil, labeltermlist=nil)
          @LabelId = labelid
          @LabelName = labelname
          @LabelTermIdList = labeltermidlist
          @LabelTermList = labeltermlist
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @LabelTermIdList = params['LabelTermIdList']
          @LabelTermList = params['LabelTermList']
        end
      end

      # 标签引用身份标识（入参用）
      class LabelRefIdentity < TencentCloud::Common::AbstractModel
        # @param LabelId: <p>标签 ID</p>
        # @type LabelId: String
        # @param LabelTermIdList: <p>标签标准词 ID 列表</p>
        # @type LabelTermIdList: Array

        attr_accessor :LabelId, :LabelTermIdList

        def initialize(labelid=nil, labeltermidlist=nil)
          @LabelId = labelid
          @LabelTermIdList = labeltermidlist
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelTermIdList = params['LabelTermIdList']
        end
      end

      # 标签引用列表
      class LabelRefIdentityList < TencentCloud::Common::AbstractModel
        # @param ItemList: <p>标签引用列表</p>
        # @type ItemList: Array

        attr_accessor :ItemList

        def initialize(itemlist=nil)
          @ItemList = itemlist
        end

        def deserialize(params)
          unless params['ItemList'].nil?
            @ItemList = []
            params['ItemList'].each do |i|
              labelrefidentity_tmp = LabelRefIdentity.new
              labelrefidentity_tmp.deserialize(i)
              @ItemList << labelrefidentity_tmp
            end
          end
        end
      end

      # 标签摘要
      class LabelSummary < TencentCloud::Common::AbstractModel
        # @param LabelId: <p>标签 ID</p>
        # @type LabelId: String
        # @param MetaValue: <p>元数据配置（该标签被设置为元数据时的配置信息）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaValue: :class:`Tencentcloud::Adp.v20260520.models.MetaValue`
        # @param Name: <p>标签名称</p>
        # @type Name: String
        # @param RefCount: <p>引用该标签的资源数</p>
        # @type RefCount: Integer
        # @param TermList: <p>标签值（标准词 + 同义词列表）</p>
        # @type TermList: Array
        # @param TermTotalCount: <p>标签值总数</p>
        # @type TermTotalCount: Integer

        attr_accessor :LabelId, :MetaValue, :Name, :RefCount, :TermList, :TermTotalCount

        def initialize(labelid=nil, metavalue=nil, name=nil, refcount=nil, termlist=nil, termtotalcount=nil)
          @LabelId = labelid
          @MetaValue = metavalue
          @Name = name
          @RefCount = refcount
          @TermList = termlist
          @TermTotalCount = termtotalcount
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          unless params['MetaValue'].nil?
            @MetaValue = MetaValue.new
            @MetaValue.deserialize(params['MetaValue'])
          end
          @Name = params['Name']
          @RefCount = params['RefCount']
          unless params['TermList'].nil?
            @TermList = []
            params['TermList'].each do |i|
              labelterm_tmp = LabelTerm.new
              labelterm_tmp.deserialize(i)
              @TermList << labelterm_tmp
            end
          end
          @TermTotalCount = params['TermTotalCount']
        end
      end

      # 标准词（标签值的一项）
      class LabelTerm < TencentCloud::Common::AbstractModel
        # @param SynonymList: <p>同义词列表</p>
        # @type SynonymList: Array
        # @param Term: <p>标准词</p>
        # @type Term: String
        # @param TermId: <p>标准词 ID（由后台生成，创建时不传）</p>
        # @type TermId: String

        attr_accessor :SynonymList, :Term, :TermId

        def initialize(synonymlist=nil, term=nil, termid=nil)
          @SynonymList = synonymlist
          @Term = term
          @TermId = termid
        end

        def deserialize(params)
          @SynonymList = params['SynonymList']
          @Term = params['Term']
          @TermId = params['TermId']
        end
      end

      # 标准词校验项
      class LabelTermCheckResult < TencentCloud::Common::AbstractModel
        # @param CheckResult: 校验结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CheckResult: :class:`Tencentcloud::Adp.v20260520.models.CheckResult`
        # @param Term: 待校验的标准词
        # @type Term: String
        # @param TermId: 已存在时返回对应标准词 ID
        # @type TermId: String

        attr_accessor :CheckResult, :Term, :TermId

        def initialize(checkresult=nil, term=nil, termid=nil)
          @CheckResult = checkresult
          @Term = term
          @TermId = termid
        end

        def deserialize(params)
          unless params['CheckResult'].nil?
            @CheckResult = CheckResult.new
            @CheckResult.deserialize(params['CheckResult'])
          end
          @Term = params['Term']
          @TermId = params['TermId']
        end
      end

      # 标签标准词修改项（增量更新）
      class LabelTermModifyItem < TencentCloud::Common::AbstractModel
        # @param ModifyAction: <p>操作类型（不可为 0，取值：1=新增，2=修改，3=删除）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODIFY_ACTION_UNKNOWN</td><td>0</td><td></td></tr><tr><td>MODIFY_ACTION_CREATE</td><td>1</td><td>新增</td></tr><tr><td>MODIFY_ACTION_UPDATE</td><td>2</td><td>修改</td></tr><tr><td>MODIFY_ACTION_DELETE</td><td>3</td><td>删除</td></tr></tbody></table></p>
        # @type ModifyAction: Integer
        # @param SynonymList: <p>同义词列表（CREATE 与 UPDATE 时传完整同义词集合，覆盖式更新）</p>
        # @type SynonymList: Array
        # @param Term: <p>标准词（CREATE 与 UPDATE 必填，DELETE 可留空）</p>
        # @type Term: String
        # @param TermId: <p>标准词 ID（UPDATE 与 DELETE 必填，CREATE 留空由后台生成）</p>
        # @type TermId: String

        attr_accessor :ModifyAction, :SynonymList, :Term, :TermId

        def initialize(modifyaction=nil, synonymlist=nil, term=nil, termid=nil)
          @ModifyAction = modifyaction
          @SynonymList = synonymlist
          @Term = term
          @TermId = termid
        end

        def deserialize(params)
          @ModifyAction = params['ModifyAction']
          @SynonymList = params['SynonymList']
          @Term = params['Term']
          @TermId = params['TermId']
        end
      end

      # 飞书机器人渠道配置
      class LarkChannelConfig < TencentCloud::Common::AbstractModel
        # @param AppId: <p>飞书机器人AppId</p>
        # @type AppId: String
        # @param AppSecret: <p>飞书机器人AppSecret</p>
        # @type AppSecret: String

        attr_accessor :AppId, :AppSecret

        def initialize(appid=nil, appsecret=nil)
          @AppId = appid
          @AppSecret = appsecret
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AppSecret = params['AppSecret']
        end
      end

      # LINE渠道配置
      class LineChannelConfig < TencentCloud::Common::AbstractModel
        # @param AccessToken: <p>LINE Channel Access Token</p>
        # @type AccessToken: String
        # @param CallbackUrl: <p>LINE回调地址</p>
        # @type CallbackUrl: String
        # @param ChannelSecret: <p>LINE Channel Secret</p>
        # @type ChannelSecret: String

        attr_accessor :AccessToken, :CallbackUrl, :ChannelSecret

        def initialize(accesstoken=nil, callbackurl=nil, channelsecret=nil)
          @AccessToken = accesstoken
          @CallbackUrl = callbackurl
          @ChannelSecret = channelsecret
        end

        def deserialize(params)
          @AccessToken = params['AccessToken']
          @CallbackUrl = params['CallbackUrl']
          @ChannelSecret = params['ChannelSecret']
        end
      end

      # MCP插件配置信息
      class MCPPluginConfig < TencentCloud::Common::AbstractModel
        # @param ExternalMCPServerUrl: <p>MCP插件外部访问地址</p>
        # @type ExternalMCPServerUrl: String
        # @param MCPServerUrl: <p>MCP server地址</p>
        # @type MCPServerUrl: String
        # @param MCPTransport: <p>MCP传输类型: SSE/Streamable<br>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 | SSE + HTTP 模式 |<br>| 1 | Streamable HTTP 模式 |</p>
        # @type MCPTransport: Integer
        # @param PluginHeader: <p>MCP插件的header参数</p>
        # @type PluginHeader: Array
        # @param PluginQuery: <p>MCP插件的query参数</p>
        # @type PluginQuery: Array
        # @param SSEReadTimeout: <p>SSE长连接超时时间，单位秒</p>
        # @type SSEReadTimeout: Integer
        # @param Timeout: <p>请求超时时间，单位秒</p>
        # @type Timeout: Integer
        # @param AuthConfig: <p>授权信息</p>
        # @type AuthConfig: :class:`Tencentcloud::Adp.v20260520.models.AuthConfig`
        # @param SupportsApps: <p>是否支持交互界面（MCP Apps），插件级标签，默认false</p>
        # @type SupportsApps: Boolean

        attr_accessor :ExternalMCPServerUrl, :MCPServerUrl, :MCPTransport, :PluginHeader, :PluginQuery, :SSEReadTimeout, :Timeout, :AuthConfig, :SupportsApps

        def initialize(externalmcpserverurl=nil, mcpserverurl=nil, mcptransport=nil, pluginheader=nil, pluginquery=nil, ssereadtimeout=nil, timeout=nil, authconfig=nil, supportsapps=nil)
          @ExternalMCPServerUrl = externalmcpserverurl
          @MCPServerUrl = mcpserverurl
          @MCPTransport = mcptransport
          @PluginHeader = pluginheader
          @PluginQuery = pluginquery
          @SSEReadTimeout = ssereadtimeout
          @Timeout = timeout
          @AuthConfig = authconfig
          @SupportsApps = supportsapps
        end

        def deserialize(params)
          @ExternalMCPServerUrl = params['ExternalMCPServerUrl']
          @MCPServerUrl = params['MCPServerUrl']
          @MCPTransport = params['MCPTransport']
          unless params['PluginHeader'].nil?
            @PluginHeader = []
            params['PluginHeader'].each do |i|
              pluginparam_tmp = PluginParam.new
              pluginparam_tmp.deserialize(i)
              @PluginHeader << pluginparam_tmp
            end
          end
          unless params['PluginQuery'].nil?
            @PluginQuery = []
            params['PluginQuery'].each do |i|
              pluginparam_tmp = PluginParam.new
              pluginparam_tmp.deserialize(i)
              @PluginQuery << pluginparam_tmp
            end
          end
          @SSEReadTimeout = params['SSEReadTimeout']
          @Timeout = params['Timeout']
          unless params['AuthConfig'].nil?
            @AuthConfig = AuthConfig.new
            @AuthConfig.deserialize(params['AuthConfig'])
          end
          @SupportsApps = params['SupportsApps']
        end
      end

      # MCP ResourceContents，chat-manage 侧不解析内部字段，仅结构透传
      class MCPResourceContents < TencentCloud::Common::AbstractModel
        # @param Blob: <p>二进制内容，与 text 二选一</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Blob: String
        # @param Meta: <p>JSON：单个资源的 _meta 原文</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Meta: String
        # @param MimeType: <p>MIME 类型，MCP App 的 HTML 为 text/html;profile=mcp-app</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MimeType: String
        # @param Text: <p>文本内容，与 blob 二选一</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param Uri: <p>资源 URI</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Uri: String

        attr_accessor :Blob, :Meta, :MimeType, :Text, :Uri

        def initialize(blob=nil, meta=nil, mimetype=nil, text=nil, uri=nil)
          @Blob = blob
          @Meta = meta
          @MimeType = mimetype
          @Text = text
          @Uri = uri
        end

        def deserialize(params)
          @Blob = params['Blob']
          @Meta = params['Meta']
          @MimeType = params['MimeType']
          @Text = params['Text']
          @Uri = params['Uri']
        end
      end

      # MCPToolConfig
      class MCPToolConfig < TencentCloud::Common::AbstractModel
        # @param Inputs: <p>输入参数</p>
        # @type Inputs: Array
        # @param Outputs: <p>输出参数</p>
        # @type Outputs: Array
        # @param Meta: <p>工具meta信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Meta: :class:`Tencentcloud::Adp.v20260520.models.MCPToolMeta`
        # @param SupportsApps: <p>是否支持交互界面（MCP Apps），插件级标签  默认值：false</p>
        # @type SupportsApps: Boolean

        attr_accessor :Inputs, :Outputs, :Meta, :SupportsApps

        def initialize(inputs=nil, outputs=nil, meta=nil, supportsapps=nil)
          @Inputs = inputs
          @Outputs = outputs
          @Meta = meta
          @SupportsApps = supportsapps
        end

        def deserialize(params)
          unless params['Inputs'].nil?
            @Inputs = []
            params['Inputs'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @Inputs << requestparam_tmp
            end
          end
          unless params['Outputs'].nil?
            @Outputs = []
            params['Outputs'].each do |i|
              responseparam_tmp = ResponseParam.new
              responseparam_tmp.deserialize(i)
              @Outputs << responseparam_tmp
            end
          end
          unless params['Meta'].nil?
            @Meta = MCPToolMeta.new
            @Meta.deserialize(params['Meta'])
          end
          @SupportsApps = params['SupportsApps']
        end
      end

      # 对应 MCP 协议工具 _meta，承载 MCP Apps 工具的 UI 元信息（本期仅消费 resourceUri）
      class MCPToolMeta < TencentCloud::Common::AbstractModel
        # @param Ui: <p>工具的 UI 扩展元信息，对应 MCP 协议的 _meta.ui，声明工具关联的交互式界面资源（ResourceUri）及调用方可见性（Visibility）。仅当工具支持 MCP Apps 或声明了可见性时返回；纯文本工具该字段为空。详见 MCPToolUIMeta 结构定义。</p>
        # @type Ui: :class:`Tencentcloud::Adp.v20260520.models.MCPToolUIMeta`

        attr_accessor :Ui

        def initialize(ui=nil)
          @Ui = ui
        end

        def deserialize(params)
          unless params['Ui'].nil?
            @Ui = MCPToolUIMeta.new
            @Ui.deserialize(params['Ui'])
          end
        end
      end

      # 对应 MCP 协议 _meta.ui，定义 MCP Apps 工具的交互界面元信息（本期仅消费 resourceUri，visibility）
      class MCPToolUIMeta < TencentCloud::Common::AbstractModel
        # @param ResourceUri: <p>关联的 UI 资源 URI，ui:// scheme，格式为 ui://&lt;插件标识&gt;/&lt;资源名&gt;-&lt;版本&gt;。该字段是 MCP Apps 交互式界面的入口，非空时表示工具支持 Apps（&quot;文本 + 交互式界面&quot;展示），为空则为纯文本工具。由工具同步结果自动识别填充，不支持手工编辑。</p>
        # @type ResourceUri: String
        # @param Visibility: <p>工具的调用方可见性声明，取值范围：model（模型可调用）、app（应用界面可调用），可多选，如 [&quot;model&quot;,&quot;app&quot;]。与 ResourceUri 相互独立（SEP-1865），可单独存在，例如纯后端 app-only 工具为 [&quot;app&quot;]。当 ResourceUri 非空且本字段缺省时，按规范归一化为 [&quot;model&quot;,&quot;app&quot;]；存量非 Apps 工具保持为空。</p><p>枚举值：</p><ul><li>model： 支持model</li><li>app： 支持app</li></ul>
        # @type Visibility: Array

        attr_accessor :ResourceUri, :Visibility

        def initialize(resourceuri=nil, visibility=nil)
          @ResourceUri = resourceuri
          @Visibility = visibility
        end

        def deserialize(params)
          @ResourceUri = params['ResourceUri']
          @Visibility = params['Visibility']
        end
      end

      # ManualOnlySchedule
      class ManualOnlySchedule < TencentCloud::Common::AbstractModel
        # @param Enabled: 启用
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # 元数据值
      class MetaValue < TencentCloud::Common::AbstractModel
        # @param Name: <p>元数据值名称（仅展示使用）</p>
        # @type Name: String
        # @param RefAll: <p>是否引用该类型下的全部值（true 时 ref_value_id 应为 0）</p>
        # @type RefAll: Boolean
        # @param RefValueId: <p>元数据引用的业务 ID（属性 ID、分类 ID 等）；ref_all=true 时该字段应为 0</p>
        # @type RefValueId: String
        # @param Scene: <p>元数据使用场景：1=仅检索使用，2=检索和生成都使用<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>META_SCENE_UNKNOWN</td><td>0</td><td>未知</td></tr><tr><td>META_SCENE_SEARCH_ONLY</td><td>1</td><td>仅检索使用</td></tr><tr><td>META_SCENE_ALL</td><td>2</td><td>检索和生成都使用</td></tr></tbody></table></p>
        # @type Scene: Integer
        # @param ValueType: <p>元数据值类型：1=属性标签，2=文档分类，3=问答分类<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>META_VALUE_TYPE_UNKNOWN</td><td>0</td><td>未知</td></tr><tr><td>META_VALUE_TYPE_TAG</td><td>1</td><td>属性标签</td></tr><tr><td>META_VALUE_TYPE_DOC_CATEGORY</td><td>2</td><td>文档分类</td></tr><tr><td>META_VALUE_TYPE_QA_CATEGORY</td><td>3</td><td>问答分类</td></tr></tbody></table></p>
        # @type ValueType: Integer

        attr_accessor :Name, :RefAll, :RefValueId, :Scene, :ValueType

        def initialize(name=nil, refall=nil, refvalueid=nil, scene=nil, valuetype=nil)
          @Name = name
          @RefAll = refall
          @RefValueId = refvalueid
          @Scene = scene
          @ValueType = valuetype
        end

        def deserialize(params)
          @Name = params['Name']
          @RefAll = params['RefAll']
          @RefValueId = params['RefValueId']
          @Scene = params['Scene']
          @ValueType = params['ValueType']
        end
      end

      # 总览 KPI 卡片指标项
      class MetricOverview < TencentCloud::Common::AbstractModel
        # @param Key: <p>指标键，取值参考 MetricOverview 注释中的 key 白名单</p>
        # @type Key: String
        # @param Mom: <p>环比百分比，无环比时填 0</p>
        # @type Mom: Float
        # @param Unit: <p>指标单位，枚举值 DosageUnit；key 与 unit 的对应关系参考 MetricOverview 注释白名单</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOSAGE_UNIT_TOKEN</td><td>0</td><td>token（默认）</td></tr><tr><td>DOSAGE_UNIT_PAGE_COUNT</td><td>1</td><td>page_count（页数）</td></tr><tr><td>DOSAGE_UNIT_TIMES</td><td>2</td><td>times（次数）</td></tr><tr><td>DOSAGE_UNIT_SECOND</td><td>3</td><td>second（秒）</td></tr><tr><td>DOSAGE_UNIT_ITEM</td><td>4</td><td>item（条）</td></tr><tr><td>DOSAGE_UNIT_SHEET</td><td>5</td><td>sheet（张）</td></tr><tr><td>DOSAGE_UNIT_CHARACTER</td><td>6</td><td>character（字符）</td></tr><tr><td>DOSAGE_UNIT_GB</td><td>7</td><td>GB</td></tr><tr><td>DOSAGE_UNIT_NUMBER</td><td>8</td><td>number（个数）</td></tr><tr><td>DOSAGE_UNIT_MILL_SECOND</td><td>9</td><td>mill_second（毫秒）</td></tr></tbody></table>
        # @type Unit: Integer
        # @param Value: <p>指标数值</p>
        # @type Value: Float

        attr_accessor :Key, :Mom, :Unit, :Value

        def initialize(key=nil, mom=nil, unit=nil, value=nil)
          @Key = key
          @Mom = mom
          @Unit = unit
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Mom = params['Mom']
          @Unit = params['Unit']
          @Value = params['Value']
        end
      end

      # <p>模型完整信息</p>
      class Model < TencentCloud::Common::AbstractModel
        # @param BadgeList: <p>模型徽章列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BadgeList: Array
        # @param DeveloperInfo: <p>模型作者信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeveloperInfo: :class:`Tencentcloud::Adp.v20260520.models.ModelDeveloperBasic`
        # @param LimitInfo: <p>模型限制信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LimitInfo: :class:`Tencentcloud::Adp.v20260520.models.ModelLimit`
        # @param ModelBasic: <p>模型基本信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelBasic: :class:`Tencentcloud::Adp.v20260520.models.ModelBasic`
        # @param ParameterList: <p>模型超参配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParameterList: Array
        # @param PropertyList: <p>模型属性配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PropertyList: Array
        # @param ProviderInfo: <p>模型提供商信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProviderInfo: :class:`Tencentcloud::Adp.v20260520.models.ModelProviderBasic`
        # @param StatusInfo: <p>模型状态信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StatusInfo: :class:`Tencentcloud::Adp.v20260520.models.ModelStatus`
        # @param TagList: <p>模型标签列表</p>
        # @type TagList: Array

        attr_accessor :BadgeList, :DeveloperInfo, :LimitInfo, :ModelBasic, :ParameterList, :PropertyList, :ProviderInfo, :StatusInfo, :TagList

        def initialize(badgelist=nil, developerinfo=nil, limitinfo=nil, modelbasic=nil, parameterlist=nil, propertylist=nil, providerinfo=nil, statusinfo=nil, taglist=nil)
          @BadgeList = badgelist
          @DeveloperInfo = developerinfo
          @LimitInfo = limitinfo
          @ModelBasic = modelbasic
          @ParameterList = parameterlist
          @PropertyList = propertylist
          @ProviderInfo = providerinfo
          @StatusInfo = statusinfo
          @TagList = taglist
        end

        def deserialize(params)
          unless params['BadgeList'].nil?
            @BadgeList = []
            params['BadgeList'].each do |i|
              modelbadge_tmp = ModelBadge.new
              modelbadge_tmp.deserialize(i)
              @BadgeList << modelbadge_tmp
            end
          end
          unless params['DeveloperInfo'].nil?
            @DeveloperInfo = ModelDeveloperBasic.new
            @DeveloperInfo.deserialize(params['DeveloperInfo'])
          end
          unless params['LimitInfo'].nil?
            @LimitInfo = ModelLimit.new
            @LimitInfo.deserialize(params['LimitInfo'])
          end
          unless params['ModelBasic'].nil?
            @ModelBasic = ModelBasic.new
            @ModelBasic.deserialize(params['ModelBasic'])
          end
          unless params['ParameterList'].nil?
            @ParameterList = []
            params['ParameterList'].each do |i|
              modelparameter_tmp = ModelParameter.new
              modelparameter_tmp.deserialize(i)
              @ParameterList << modelparameter_tmp
            end
          end
          unless params['PropertyList'].nil?
            @PropertyList = []
            params['PropertyList'].each do |i|
              modelproperty_tmp = ModelProperty.new
              modelproperty_tmp.deserialize(i)
              @PropertyList << modelproperty_tmp
            end
          end
          unless params['ProviderInfo'].nil?
            @ProviderInfo = ModelProviderBasic.new
            @ProviderInfo.deserialize(params['ProviderInfo'])
          end
          unless params['StatusInfo'].nil?
            @StatusInfo = ModelStatus.new
            @StatusInfo.deserialize(params['StatusInfo'])
          end
          @TagList = params['TagList']
        end
      end

      # <p>模型徽章（对外，用户端可见）：所有文案已渲染为最终展示内容，不暴露模板参数</p>
      class ModelBadge < TencentCloud::Common::AbstractModel
        # @param Text: <p>展示文案（已渲染为最终文案）</p>
        # @type Text: String
        # @param Theme: <p>样式主题</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODEL_BADGE_THEME_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>MODEL_BADGE_THEME_INFO</td><td>1</td><td>信息（蓝色）</td></tr><tr><td>MODEL_BADGE_THEME_SUCCESS</td><td>2</td><td>成功（绿色）</td></tr><tr><td>MODEL_BADGE_THEME_WARNING</td><td>3</td><td>警告（橙色）</td></tr><tr><td>MODEL_BADGE_THEME_DANGER</td><td>4</td><td>危险（红色）</td></tr></table>
        # @type Theme: Integer
        # @param Tips: <p>tooltip 文案（已渲染为最终文案），为空则不展示</p>
        # @type Tips: String
        # @param Type: <p>徽章类型</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODEL_BADGE_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>MODEL_BADGE_TYPE_FREE_TRIAL</td><td>1</td><td>限时免费</td></tr><tr><td>MODEL_BADGE_TYPE_DEPRECATING</td><td>2</td><td>即将下线</td></tr><tr><td>MODEL_BADGE_TYPE_NEW</td><td>3</td><td>新模型</td></tr><tr><td>MODEL_BADGE_TYPE_HOT</td><td>4</td><td>热门</td></tr></table>
        # @type Type: Integer

        attr_accessor :Text, :Theme, :Tips, :Type

        def initialize(text=nil, theme=nil, tips=nil, type=nil)
          @Text = text
          @Theme = theme
          @Tips = tips
          @Type = type
        end

        def deserialize(params)
          @Text = params['Text']
          @Theme = params['Theme']
          @Tips = params['Tips']
          @Type = params['Type']
        end
      end

      # <p>模型基本信息（已弃用，请使用 ModelProfile）</p>
      class ModelBasic < TencentCloud::Common::AbstractModel
        # @param Description: <p>模型描述</p>
        # @type Description: String
        # @param IconUrl: <p>模型图标地址</p>
        # @type IconUrl: String
        # @param ModelId: <p>模型ID</p>
        # @type ModelId: String
        # @param ModelType: <p>模型类型</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODEL_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>MODEL_TYPE_LLM</td><td>1</td><td>LLM模型</td></tr><tr><td>MODEL_TYPE_RERANK</td><td>2</td><td>Rerank模型</td></tr><tr><td>MODEL_TYPE_EMBEDDING</td><td>3</td><td>Embedding模型</td></tr><tr><td>MODEL_TYPE_FILE_PARSE</td><td>4</td><td>文档解析模型</td></tr></table>
        # @type ModelType: Integer
        # @param Name: <p>模型名称</p>
        # @type Name: String

        attr_accessor :Description, :IconUrl, :ModelId, :ModelType, :Name

        def initialize(description=nil, iconurl=nil, modelid=nil, modeltype=nil, name=nil)
          @Description = description
          @IconUrl = iconurl
          @ModelId = modelid
          @ModelType = modeltype
          @Name = name
        end

        def deserialize(params)
          @Description = params['Description']
          @IconUrl = params['IconUrl']
          @ModelId = params['ModelId']
          @ModelType = params['ModelType']
          @Name = params['Name']
        end
      end

      # 模型详细信息
      class ModelDetailInfo < TencentCloud::Common::AbstractModel
        # @param Alias: 模型别名
        # @type Alias: String
        # @param HistoryLimit: 历史对话条数限制
        # @type HistoryLimit: Integer
        # @param ModelId: 模型唯一 ID
        # @type ModelId: String
        # @param ModelParams: 模型参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModelParams: :class:`Tencentcloud::Adp.v20260520.models.ModelParams`

        attr_accessor :Alias, :HistoryLimit, :ModelId, :ModelParams

        def initialize(_alias=nil, historylimit=nil, modelid=nil, modelparams=nil)
          @Alias = _alias
          @HistoryLimit = historylimit
          @ModelId = modelid
          @ModelParams = modelparams
        end

        def deserialize(params)
          @Alias = params['Alias']
          @HistoryLimit = params['HistoryLimit']
          @ModelId = params['ModelId']
          unless params['ModelParams'].nil?
            @ModelParams = ModelParams.new
            @ModelParams.deserialize(params['ModelParams'])
          end
        end
      end

      # <p>模型作者基本信息（已弃用）</p>
      class ModelDeveloperBasic < TencentCloud::Common::AbstractModel
        # @param Alias: <p>作者别名</p>
        # @type Alias: String
        # @param Name: <p>作者标识</p>
        # @type Name: String

        attr_accessor :Alias, :Name

        def initialize(_alias=nil, name=nil)
          @Alias = _alias
          @Name = name
        end

        def deserialize(params)
          @Alias = params['Alias']
          @Name = params['Name']
        end
      end

      # <p>模型限制信息</p>
      class ModelLimit < TencentCloud::Common::AbstractModel
        # @param ContextLengthDescription: <p>模型上下文长度展示文案（如 128K、1000K）</p>
        # @type ContextLengthDescription: String
        # @param InputLengthLimit: <p>模型对话框输入长度字符数限制</p>
        # @type InputLengthLimit: Integer
        # @param MaxInputTokensDescription: <p>最大输入 Tokens 展示文案（如 960k，服务端格式化，未配置为空串）</p>
        # @type MaxInputTokensDescription: String
        # @param MaxOutputTokensDescription: <p>最大输出 Tokens 展示文案（如 64k，服务端格式化，未配置为空串）</p>
        # @type MaxOutputTokensDescription: String
        # @param PromptLengthLimit: <p>模型提示词长度字符数限制</p>
        # @type PromptLengthLimit: Integer

        attr_accessor :ContextLengthDescription, :InputLengthLimit, :MaxInputTokensDescription, :MaxOutputTokensDescription, :PromptLengthLimit

        def initialize(contextlengthdescription=nil, inputlengthlimit=nil, maxinputtokensdescription=nil, maxoutputtokensdescription=nil, promptlengthlimit=nil)
          @ContextLengthDescription = contextlengthdescription
          @InputLengthLimit = inputlengthlimit
          @MaxInputTokensDescription = maxinputtokensdescription
          @MaxOutputTokensDescription = maxoutputtokensdescription
          @PromptLengthLimit = promptlengthlimit
        end

        def deserialize(params)
          @ContextLengthDescription = params['ContextLengthDescription']
          @InputLengthLimit = params['InputLengthLimit']
          @MaxInputTokensDescription = params['MaxInputTokensDescription']
          @MaxOutputTokensDescription = params['MaxOutputTokensDescription']
          @PromptLengthLimit = params['PromptLengthLimit']
        end
      end

      # 模型超参
      class ModelParameter < TencentCloud::Common::AbstractModel
        # @param DefaultValue: <p>默认值</p>
        # @type DefaultValue: String
        # @param EnumValueList: <p>可选值列表</p>
        # @type EnumValueList: Array
        # @param MaxValue: <p>最大值（仅数值类型有效）</p>
        # @type MaxValue: Float
        # @param MinValue: <p>最小值（仅数值类型有效）</p>
        # @type MinValue: Float
        # @param Name: <p>超参名称</p>
        # @type Name: String
        # @param Type: <p>超参类型。1-浮点数, 2-整数, 3-字符串</p>
        # @type Type: Integer

        attr_accessor :DefaultValue, :EnumValueList, :MaxValue, :MinValue, :Name, :Type

        def initialize(defaultvalue=nil, enumvaluelist=nil, maxvalue=nil, minvalue=nil, name=nil, type=nil)
          @DefaultValue = defaultvalue
          @EnumValueList = enumvaluelist
          @MaxValue = maxvalue
          @MinValue = minvalue
          @Name = name
          @Type = type
        end

        def deserialize(params)
          @DefaultValue = params['DefaultValue']
          @EnumValueList = params['EnumValueList']
          @MaxValue = params['MaxValue']
          @MinValue = params['MinValue']
          @Name = params['Name']
          @Type = params['Type']
        end
      end

      # 模型参数
      class ModelParams < TencentCloud::Common::AbstractModel
        # @param DeepThinking: <p>是否开启深度思考</p>
        # @type DeepThinking: String
        # @param FrequencyPenalty: <p>频率惩罚</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FrequencyPenalty: Float
        # @param MaxTokens: <p>最大输出长度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxTokens: Integer
        # @param PresencePenalty: <p>存在惩罚</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PresencePenalty: Float
        # @param ReasoningEffort: <p>深度思考效果</p>
        # @type ReasoningEffort: String
        # @param RepetitionPenalty: <p>重复惩罚</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RepetitionPenalty: Float
        # @param ReplyFormat: <p>输出格式（text、json_object）</p>
        # @type ReplyFormat: String
        # @param Seed: <p>seed 随机种子</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Seed: Integer
        # @param StopSequenceList: <p>停止序列</p>
        # @type StopSequenceList: Array
        # @param Temperature: <p>温度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Temperature: Float
        # @param TopK: <p>top_k</p>
        # @type TopK: Integer
        # @param TopP: <p>top_p</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopP: Float

        attr_accessor :DeepThinking, :FrequencyPenalty, :MaxTokens, :PresencePenalty, :ReasoningEffort, :RepetitionPenalty, :ReplyFormat, :Seed, :StopSequenceList, :Temperature, :TopK, :TopP

        def initialize(deepthinking=nil, frequencypenalty=nil, maxtokens=nil, presencepenalty=nil, reasoningeffort=nil, repetitionpenalty=nil, replyformat=nil, seed=nil, stopsequencelist=nil, temperature=nil, topk=nil, topp=nil)
          @DeepThinking = deepthinking
          @FrequencyPenalty = frequencypenalty
          @MaxTokens = maxtokens
          @PresencePenalty = presencepenalty
          @ReasoningEffort = reasoningeffort
          @RepetitionPenalty = repetitionpenalty
          @ReplyFormat = replyformat
          @Seed = seed
          @StopSequenceList = stopsequencelist
          @Temperature = temperature
          @TopK = topk
          @TopP = topp
        end

        def deserialize(params)
          @DeepThinking = params['DeepThinking']
          @FrequencyPenalty = params['FrequencyPenalty']
          @MaxTokens = params['MaxTokens']
          @PresencePenalty = params['PresencePenalty']
          @ReasoningEffort = params['ReasoningEffort']
          @RepetitionPenalty = params['RepetitionPenalty']
          @ReplyFormat = params['ReplyFormat']
          @Seed = params['Seed']
          @StopSequenceList = params['StopSequenceList']
          @Temperature = params['Temperature']
          @TopK = params['TopK']
          @TopP = params['TopP']
        end
      end

      # <p>模型属性（支持工作流类型/AI 通话类型/是否关闭模型参数/是否支持深度思考/是否限时免费/是否默认模型等）</p>
      class ModelProperty < TencentCloud::Common::AbstractModel
        # @param Name: <p>属性名称</p>
        # @type Name: String
        # @param Value: <p>属性值</p>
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

      # <p>模型提供商基本信息（已弃用，请使用 ModelProviderProfile）</p>
      class ModelProviderBasic < TencentCloud::Common::AbstractModel
        # @param Alias: <p>模型提供商别名</p>
        # @type Alias: String
        # @param Name: <p>模型提供商名称</p>
        # @type Name: String
        # @param ProviderType: <p>模型提供商类型</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODEL_PROVIDER_TYPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>MODEL_PROVIDER_TYPE_SELF</td><td>1</td><td>自有提供商</td></tr><tr><td>MODEL_PROVIDER_TYPE_CUSTOM</td><td>2</td><td>自定义模型提供商</td></tr><tr><td>MODEL_PROVIDER_TYPE_THIRD</td><td>3</td><td>第三方模型提供商</td></tr></table>
        # @type ProviderType: Integer

        attr_accessor :Alias, :Name, :ProviderType

        def initialize(_alias=nil, name=nil, providertype=nil)
          @Alias = _alias
          @Name = name
          @ProviderType = providertype
        end

        def deserialize(params)
          @Alias = params['Alias']
          @Name = params['Name']
          @ProviderType = params['ProviderType']
        end
      end

      # <p>模型状态</p>
      class ModelStatus < TencentCloud::Common::AbstractModel
        # @param Concurrency: <p>专属并发数</p>
        # @type Concurrency: Integer
        # @param IsExclusive: <p>是否专属并发</p>
        # @type IsExclusive: Boolean
        # @param IsExperienceSupported: <p>是否支持在智能工作台直接体验（模型广场详情页：依赖 space_id 动态判定；false 时前端置灰「立即体验」按钮）</p>
        # @type IsExperienceSupported: Boolean
        # @param ResourceStatus: <p>资源状态</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>RESOURCE_STATUS_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>RESOURCE_STATUS_AVAILABLE</td><td>1</td><td>资源可用</td></tr><tr><td>RESOURCE_STATUS_EXHAUSTED</td><td>2</td><td>资源已用尽</td></tr></table>
        # @type ResourceStatus: Integer
        # @param RpmLimit: <p>调用 RPM 上限（当前账号维度：有配置取配置，无配置取默认；0 表示未获取到）</p>
        # @type RpmLimit: String
        # @param TpmLimit: <p>调用 TPM 上限（当前账号维度：有配置取配置，无配置取默认；0 表示未获取到）</p>
        # @type TpmLimit: String

        attr_accessor :Concurrency, :IsExclusive, :IsExperienceSupported, :ResourceStatus, :RpmLimit, :TpmLimit

        def initialize(concurrency=nil, isexclusive=nil, isexperiencesupported=nil, resourcestatus=nil, rpmlimit=nil, tpmlimit=nil)
          @Concurrency = concurrency
          @IsExclusive = isexclusive
          @IsExperienceSupported = isexperiencesupported
          @ResourceStatus = resourcestatus
          @RpmLimit = rpmlimit
          @TpmLimit = tpmlimit
        end

        def deserialize(params)
          @Concurrency = params['Concurrency']
          @IsExclusive = params['IsExclusive']
          @IsExperienceSupported = params['IsExperienceSupported']
          @ResourceStatus = params['ResourceStatus']
          @RpmLimit = params['RpmLimit']
          @TpmLimit = params['TpmLimit']
        end
      end

      # 模型调用明细
      class ModelUsageDetail < TencentCloud::Common::AbstractModel
        # @param ApiKeyDisplay: <p>API Key 别名或脱敏值；禁止返回明文密钥</p>
        # @type ApiKeyDisplay: String
        # @param BillingType: <p>计费方式；非模型 API 或历史数据可为未指定；后付费不产生 PU</p>
        # @type BillingType: Integer
        # @param CallType: <p>调用类型，来源于计费 scene_billing（与 filter.call_type 对应）</p>
        # @type CallType: String
        # @param ConsumptionPU: <p>本次调用消耗 PU 量</p>
        # @type ConsumptionPU: Float
        # @param IsDefaultKB: <p>是否默认知识库，仅ResourceType=5（知识库容量）业务下有意义</p>
        # @type IsDefaultKB: Boolean
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param ResourceConsumptionList: <p>MODEL 域单次调用的消耗计量列表（权威字段）：按单位+label 分项列出每类计量。unit=TOKEN 时 label 区分 Token 子类别(input、output、avg、cache)，label 为空表示 total_tokens；unit=PAGE_COUNT 表示模型消耗页数</p>
        # @type ResourceConsumptionList: Array

        attr_accessor :ApiKeyDisplay, :BillingType, :CallType, :ConsumptionPU, :IsDefaultKB, :ModelName, :ResourceConsumptionList

        def initialize(apikeydisplay=nil, billingtype=nil, calltype=nil, consumptionpu=nil, isdefaultkb=nil, modelname=nil, resourceconsumptionlist=nil)
          @ApiKeyDisplay = apikeydisplay
          @BillingType = billingtype
          @CallType = calltype
          @ConsumptionPU = consumptionpu
          @IsDefaultKB = isdefaultkb
          @ModelName = modelname
          @ResourceConsumptionList = resourceconsumptionlist
        end

        def deserialize(params)
          @ApiKeyDisplay = params['ApiKeyDisplay']
          @BillingType = params['BillingType']
          @CallType = params['CallType']
          @ConsumptionPU = params['ConsumptionPU']
          @IsDefaultKB = params['IsDefaultKB']
          @ModelName = params['ModelName']
          unless params['ResourceConsumptionList'].nil?
            @ResourceConsumptionList = []
            params['ResourceConsumptionList'].each do |i|
              resourceconsumption_tmp = ResourceConsumption.new
              resourceconsumption_tmp.deserialize(i)
              @ResourceConsumptionList << resourceconsumption_tmp
            end
          end
        end
      end

      # 模型资源用量聚合明细（MODEL 域专属）
      class ModelUsageSummary < TencentCloud::Common::AbstractModel
        # @param CallCount: <p>调用次数（业务调用维度的顶层计数）</p>
        # @type CallCount: Float
        # @param ConsumptionPU: <p>模型消耗 PU 总量（聚合维度内的 PU 消耗之和）</p>
        # @type ConsumptionPU: Float
        # @param IsDefaultKB: <p>是否默认知识库</p>
        # @type IsDefaultKB: Boolean
        # @param ModelName: <p>模型名称，标识使用的 AI 模型</p>
        # @type ModelName: String
        # @param ResourceConsumptionList: <p>MODEL 域消耗计量列表（权威字段）：按单位+label 分项列出每类计量。unit=TOKEN 时 label 区分 Token 子类别(input、output、avg、cache)，label 为空表示 total_tokens；unit=PAGE_COUNT 表示模型消耗页数</p>
        # @type ResourceConsumptionList: Array

        attr_accessor :CallCount, :ConsumptionPU, :IsDefaultKB, :ModelName, :ResourceConsumptionList

        def initialize(callcount=nil, consumptionpu=nil, isdefaultkb=nil, modelname=nil, resourceconsumptionlist=nil)
          @CallCount = callcount
          @ConsumptionPU = consumptionpu
          @IsDefaultKB = isdefaultkb
          @ModelName = modelname
          @ResourceConsumptionList = resourceconsumptionlist
        end

        def deserialize(params)
          @CallCount = params['CallCount']
          @ConsumptionPU = params['ConsumptionPU']
          @IsDefaultKB = params['IsDefaultKB']
          @ModelName = params['ModelName']
          unless params['ResourceConsumptionList'].nil?
            @ResourceConsumptionList = []
            params['ResourceConsumptionList'].each do |i|
              resourceconsumption_tmp = ResourceConsumption.new
              resourceconsumption_tmp.deserialize(i)
              @ResourceConsumptionList << resourceconsumption_tmp
            end
          end
        end
      end

      # ModifyAgent请求参数结构体
      class ModifyAgentRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用Id</p>
        # @type AppId: String
        # @param AgentId: <p>Agent Id</p>
        # @type AgentId: String
        # @param Agent: <p>修改后的Agent的信息</p>
        # @type Agent: :class:`Tencentcloud::Adp.v20260520.models.AgentSpec`
        # @param UpdateMask: <p>需要更新的字段路径，如 ["Profile.Name", "Profile.IconUrl", "Instructions", "Model", "ToolList", "PluginList", "SkillList", "AdvancedConfig"]</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :AppId, :AgentId, :Agent, :UpdateMask

        def initialize(appid=nil, agentid=nil, agent=nil, updatemask=nil)
          @AppId = appid
          @AgentId = agentid
          @Agent = agent
          @UpdateMask = updatemask
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AgentId = params['AgentId']
          unless params['Agent'].nil?
            @Agent = AgentSpec.new
            @Agent.deserialize(params['Agent'])
          end
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyAgent返回参数结构体
      class ModifyAgentResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApp请求参数结构体
      class ModifyAppRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param AppMode: <p>应用模式。枚举值: 1:标准模式, 2:Agent模式, 3:单工作流模式, 4:ClawAgent模式</p>
        # @type AppMode: Integer
        # @param Avatar: <p>应用头像</p>
        # @type Avatar: String
        # @param Config: <p>应用配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.AppConfig`
        # @param Description: <p>应用描述</p>
        # @type Description: String
        # @param Name: <p>应用名称</p>
        # @type Name: String
        # @param SharedKbIdList: <p>引用的共享知识库ID列表(全量覆盖)</p>
        # @type SharedKbIdList: Array
        # @param FileVolumeMountList: <p>应用挂载云盘</p>
        # @type FileVolumeMountList: Array
        # @param UpdateMask: <p>字段掩码，指定需要更新的字段(Paths为空则不更新任何字段)。Paths枚举值：<br>【顶层】Name, Avatar, Description, AppMode, SharedKbIdList, FileVolumeMountList<br>【Greeting】Config.Greeting, Config.Greeting.Greeting, Config.Greeting.OpeningQuestionList<br>【Model】Config.Model, Config.Model.ThinkModel, Config.Model.GenerateModel, Config.Model.AiOptimizeModel, Config.Model.FileParseModel, Config.Model.PromptRewriteModel, Config.Model.MultiModalQaModel, Config.Model.MultiModalUnderstandingModel,Config.Model.FileSplitModel,Config.Model.HeaderExtractModel<br>【WebSearch】Config.WebSearch<br>【Memory】Config.Memory, Config.Memory.Enabled, Config.Memory.LongMemoryDay, Config.Memory.Model, Config.Memory.PromptMode, Config.Memory.PromptContent<br>【Mode】Config.Mode, Config.Mode.MultiAgentConfig, Config.Mode.SingleWorkflowConfig,Config.Mode.ClawAgentConfig<br> 【Mode.ClawAgentConfig】 Config.Mode.ClawAgentConfig.LongMemoryConfig, Config.Mode.ClawAgentConfig.AgentTeamConfig, Config.Mode.ClawAgentConfig.ChannelContextTimeoutConfig<br>【Experience】Config.Experience, Config.Experience.Conversation, Config.Experience.Role, Config.Experience.Advanced<br>【Experience.Conversation】Config.Experience.Conversation.AiCall, Config.Experience.Conversation.BackgroundImage, Config.Experience.Conversation.Method, Config.Experience.Conversation.FallbackReply, Config.Experience.Conversation.Recommended, Config.Experience.Conversation.InputBoxConfig, Config.Experience.Conversation.WebSearch,Config.Experience.Conversation.NewMessageInterrupt<br>【Experience.Conversation.AiCall】Config.Experience.Conversation.AiCall.VoiceInteract, Config.Experience.Conversation.AiCall.VoiceCall, Config.Experience.Conversation.AiCall.DigitalHuman<br>【Experience.Advanced】Config.Experience.Advanced.ContextRewrite, Config.Experience.Advanced.ImageTextRetrieval, Config.Experience.Advanced.IntentAchievement, Config.Experience.Advanced.ReplyFlexibility</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :AppId, :AppMode, :Avatar, :Config, :Description, :Name, :SharedKbIdList, :FileVolumeMountList, :UpdateMask

        def initialize(appid=nil, appmode=nil, avatar=nil, config=nil, description=nil, name=nil, sharedkbidlist=nil, filevolumemountlist=nil, updatemask=nil)
          @AppId = appid
          @AppMode = appmode
          @Avatar = avatar
          @Config = config
          @Description = description
          @Name = name
          @SharedKbIdList = sharedkbidlist
          @FileVolumeMountList = filevolumemountlist
          @UpdateMask = updatemask
        end

        def deserialize(params)
          @AppId = params['AppId']
          @AppMode = params['AppMode']
          @Avatar = params['Avatar']
          unless params['Config'].nil?
            @Config = AppConfig.new
            @Config.deserialize(params['Config'])
          end
          @Description = params['Description']
          @Name = params['Name']
          @SharedKbIdList = params['SharedKbIdList']
          unless params['FileVolumeMountList'].nil?
            @FileVolumeMountList = []
            params['FileVolumeMountList'].each do |i|
              appfilevolumemount_tmp = AppFileVolumeMount.new
              appfilevolumemount_tmp.deserialize(i)
              @FileVolumeMountList << appfilevolumemount_tmp
            end
          end
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyApp返回参数结构体
      class ModifyAppResponse < TencentCloud::Common::AbstractModel
        # @param AppId: <p>app_id</p>
        # @type AppId: String
        # @param UpdateTime: <p>更新时间 (Unix时间戳,秒级)</p>
        # @type UpdateTime: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AppId, :UpdateTime, :RequestId

        def initialize(appid=nil, updatetime=nil, requestid=nil)
          @AppId = appid
          @UpdateTime = updatetime
          @RequestId = requestid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @UpdateTime = params['UpdateTime']
          @RequestId = params['RequestId']
        end
      end

      # ModifyAppTrigger请求参数结构体
      class ModifyAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param Trigger: <p>触发器信息</p>
        # @type Trigger: :class:`Tencentcloud::Adp.v20260520.models.AppTrigger`
        # @param TriggerId: <p>触发器唯一ID</p>
        # @type TriggerId: String
        # @param UpdateMask: <p>修改字段</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :Trigger, :TriggerId, :UpdateMask, :UserId

        def initialize(appid=nil, scope=nil, trigger=nil, triggerid=nil, updatemask=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @Trigger = trigger
          @TriggerId = triggerid
          @UpdateMask = updatemask
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          unless params['Trigger'].nil?
            @Trigger = AppTrigger.new
            @Trigger.deserialize(params['Trigger'])
          end
          @TriggerId = params['TriggerId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
          @UserId = params['UserId']
        end
      end

      # ModifyAppTrigger返回参数结构体
      class ModifyAppTriggerResponse < TencentCloud::Common::AbstractModel
        # @param Credential: <p>工蜂/TAPD 触发器绑定的凭证；其他触发器不返回</p>
        # @type Credential: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookCredential`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Credential, :RequestId

        def initialize(credential=nil, requestid=nil)
          @Credential = credential
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Credential'].nil?
            @Credential = AppTriggerWebhookCredential.new
            @Credential.deserialize(params['Credential'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyCategory请求参数结构体
      class ModifyCategoryRequest < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>待修改的分类 ID（必须大于 0）</p>
        # @type CategoryId: String
        # @param CategoryType: <p>分类类型（不可为 0，取值：1=文档分类，2=问答分类）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CATEGORY_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>CATEGORY_TYPE_DOC</td><td>1</td><td>文档分类</td></tr><tr><td>CATEGORY_TYPE_QA</td><td>2</td><td>问答分类</td></tr></tbody></table></p>
        # @type CategoryType: Integer
        # @param Fields: <p>修改字段内容（不可为空，与 update_mask 配合使用）</p>
        # @type Fields: :class:`Tencentcloud::Adp.v20260520.models.CategoryModifyFields`
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param UpdateMask: <p>字段掩码：指定要修改的字段（支持的 Paths：Name）</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :CategoryId, :CategoryType, :Fields, :KbId, :UpdateMask

        def initialize(categoryid=nil, categorytype=nil, fields=nil, kbid=nil, updatemask=nil)
          @CategoryId = categoryid
          @CategoryType = categorytype
          @Fields = fields
          @KbId = kbid
          @UpdateMask = updatemask
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          @CategoryType = params['CategoryType']
          unless params['Fields'].nil?
            @Fields = CategoryModifyFields.new
            @Fields.deserialize(params['Fields'])
          end
          @KbId = params['KbId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyCategory返回参数结构体
      class ModifyCategoryResponse < TencentCloud::Common::AbstractModel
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

      # ModifyChannel请求参数结构体
      class ModifyChannelRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用业务ID</p>
        # @type AppId: String
        # @param ChannelId: <p>渠道业务ID</p>
        # @type ChannelId: String
        # @param Scene: <p>渠道场景：0-B端场景，1-C端场景</p>
        # @type Scene: Integer
        # @param Spec: <p>待更新的渠道规格</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.ChannelSpec`
        # @param UpdateMask: <p>更新字段掩码,<br>B端(Scene=0)：支持：【spec.description&quot; ,&quot;spec.wecom_robot.callback.wecom_robot_id&quot;】<br>C端(Scene=1)：支持：【&quot;spec.description&quot; , &quot;spec.wecom_robot.websocket.bot_id&quot; ,&quot;spec.wecom_robot.websocket.bot_secret&quot;】</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :AppId, :ChannelId, :Scene, :Spec, :UpdateMask

        def initialize(appid=nil, channelid=nil, scene=nil, spec=nil, updatemask=nil)
          @AppId = appid
          @ChannelId = channelid
          @Scene = scene
          @Spec = spec
          @UpdateMask = updatemask
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ChannelId = params['ChannelId']
          @Scene = params['Scene']
          unless params['Spec'].nil?
            @Spec = ChannelSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyChannel返回参数结构体
      class ModifyChannelResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConflictQA请求参数结构体
      class ModifyConflictQARequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param ConflictGroupId: <p>冲突组 ID（全局忽略时可不传）</p>
        # @type ConflictGroupId: String
        # @param IsIgnoreAll: <p>是否全局忽略（忽略当前KB下所有待处理冲突问）</p>
        # @type IsIgnoreAll: Boolean
        # @param QaIdList: <p>决策涉及的 QA ID 列表（KEEP 与 DELETE 必填）</p>
        # @type QaIdList: Array
        # @param Resolution: <p>冲突解决策略：1=保留，2=忽略，3=删除（全局忽略时可不传）<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CONFLICT_RESOLUTION_UNKNOWN</td><td>0</td><td>-</td></tr><tr><td>CONFLICT_RESOLUTION_KEEP</td><td>1</td><td>保留</td></tr><tr><td>CONFLICT_RESOLUTION_IGNORE</td><td>2</td><td>忽略</td></tr><tr><td>CONFLICT_RESOLUTION_DELETE</td><td>3</td><td>删除</td></tr></tbody></table></p>
        # @type Resolution: Integer

        attr_accessor :KbId, :ConflictGroupId, :IsIgnoreAll, :QaIdList, :Resolution

        def initialize(kbid=nil, conflictgroupid=nil, isignoreall=nil, qaidlist=nil, resolution=nil)
          @KbId = kbid
          @ConflictGroupId = conflictgroupid
          @IsIgnoreAll = isignoreall
          @QaIdList = qaidlist
          @Resolution = resolution
        end

        def deserialize(params)
          @KbId = params['KbId']
          @ConflictGroupId = params['ConflictGroupId']
          @IsIgnoreAll = params['IsIgnoreAll']
          @QaIdList = params['QaIdList']
          @Resolution = params['Resolution']
        end
      end

      # ModifyConflictQA返回参数结构体
      class ModifyConflictQAResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConversation请求参数结构体
      class ModifyConversationRequest < TencentCloud::Common::AbstractModel
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>登录用户子账号(集成商模式必填)</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>登录用户主账号(集成商模式必填)</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String
        # @param ConversationId: 会话ID
        # @type ConversationId: String
        # @param Title: 会话标题
        # @type Title: String

        attr_accessor :Type, :AppId, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId, :ConversationId, :Title

        def initialize(type=nil, appid=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil, conversationid=nil, title=nil)
          @Type = type
          @AppId = appid
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
          @ConversationId = conversationid
          @Title = title
        end

        def deserialize(params)
          @Type = params['Type']
          @AppId = params['AppId']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
          @ConversationId = params['ConversationId']
          @Title = params['Title']
        end
      end

      # ModifyConversation返回参数结构体
      class ModifyConversationResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDocList请求参数结构体
      class ModifyDocListRequest < TencentCloud::Common::AbstractModel
        # @param DocIdList: <p>待修改的文档 ID 列表（数量：1~20）</p>
        # @type DocIdList: Array
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param CategoryId: <p>归属分类 ID</p>
        # @type CategoryId: String
        # @param EffectiveDomain: <p>生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param ExternalLink: <p>外部链接</p>
        # @type ExternalLink: :class:`Tencentcloud::Adp.v20260520.models.DocExternalLink`
        # @param LabelRefList: <p>标签列表</p>
        # @type LabelRefList: :class:`Tencentcloud::Adp.v20260520.models.LabelRefIdentityList`
        # @param Switch: <p>开关配置</p>
        # @type Switch: :class:`Tencentcloud::Adp.v20260520.models.DocSwitch`

        attr_accessor :DocIdList, :KbId, :CategoryId, :EffectiveDomain, :ExpirationPolicy, :ExternalLink, :LabelRefList, :Switch

        def initialize(docidlist=nil, kbid=nil, categoryid=nil, effectivedomain=nil, expirationpolicy=nil, externallink=nil, labelreflist=nil, switch=nil)
          @DocIdList = docidlist
          @KbId = kbid
          @CategoryId = categoryid
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @ExternalLink = externallink
          @LabelRefList = labelreflist
          @Switch = switch
        end

        def deserialize(params)
          @DocIdList = params['DocIdList']
          @KbId = params['KbId']
          @CategoryId = params['CategoryId']
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          unless params['ExternalLink'].nil?
            @ExternalLink = DocExternalLink.new
            @ExternalLink.deserialize(params['ExternalLink'])
          end
          unless params['LabelRefList'].nil?
            @LabelRefList = LabelRefIdentityList.new
            @LabelRefList.deserialize(params['LabelRefList'])
          end
          unless params['Switch'].nil?
            @Switch = DocSwitch.new
            @Switch.deserialize(params['Switch'])
          end
        end
      end

      # ModifyDocList返回参数结构体
      class ModifyDocListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量修改结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyDoc请求参数结构体
      class ModifyDocRequest < TencentCloud::Common::AbstractModel
        # @param DocId: <p>文档 ID</p>
        # @type DocId: String
        # @param Fields: <p>修改字段内容（不可为空，与 update_mask 配合使用）</p>
        # @type Fields: :class:`Tencentcloud::Adp.v20260520.models.DocModifyFields`
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param UpdateMask: <p>字段掩码：指定要修改的字段（支持的 Paths：Name, CategoryId, EffectiveDomain, LabelRefList, ExternalLink, ExpirationPolicy, UpdatePeriod, Switch, ParseConfig, UserAccessConfig）</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :DocId, :Fields, :KbId, :UpdateMask

        def initialize(docid=nil, fields=nil, kbid=nil, updatemask=nil)
          @DocId = docid
          @Fields = fields
          @KbId = kbid
          @UpdateMask = updatemask
        end

        def deserialize(params)
          @DocId = params['DocId']
          unless params['Fields'].nil?
            @Fields = DocModifyFields.new
            @Fields.deserialize(params['Fields'])
          end
          @KbId = params['KbId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyDoc返回参数结构体
      class ModifyDocResponse < TencentCloud::Common::AbstractModel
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

      # ModifyKB请求参数结构体
      class ModifyKBRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>知识库 ID</p>
        # @type KbId: String
        # @param Spec: <p>可写属性（与 update_mask 配合使用）</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.KBSpec`
        # @param UpdateMask: <p>字段掩码：指定要修改的字段（蛇形字段名），未列出的字段忽略</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param ExtendFields: <p>扩展操作（用于承载无法归类到常规字段修改的特殊操作，例如触发超量恢复等；需在 update_mask 中同时传入 &#39;extend_fields&#39; 才会生效，取值参见 KBExtendedAction：1=触发恢复超量）</p>
        # @type ExtendFields: :class:`Tencentcloud::Adp.v20260520.models.KBModifyExtendFields`

        attr_accessor :KbId, :Spec, :UpdateMask, :ExtendFields

        def initialize(kbid=nil, spec=nil, updatemask=nil, extendfields=nil)
          @KbId = kbid
          @Spec = spec
          @UpdateMask = updatemask
          @ExtendFields = extendfields
        end

        def deserialize(params)
          @KbId = params['KbId']
          unless params['Spec'].nil?
            @Spec = KBSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
          unless params['ExtendFields'].nil?
            @ExtendFields = KBModifyExtendFields.new
            @ExtendFields.deserialize(params['ExtendFields'])
          end
        end
      end

      # ModifyKB返回参数结构体
      class ModifyKBResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLabel请求参数结构体
      class ModifyLabelRequest < TencentCloud::Common::AbstractModel
        # @param Fields: <p>修改字段内容（不可为空，与 update_mask 配合使用）</p>
        # @type Fields: :class:`Tencentcloud::Adp.v20260520.models.LabelModifyFields`
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param LabelId: <p>待修改的标签 ID</p>
        # @type LabelId: String
        # @param UpdateMask: <p>字段掩码：指定要修改的字段（支持的 Paths：Name, TermModifyList）</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :Fields, :KbId, :LabelId, :UpdateMask

        def initialize(fields=nil, kbid=nil, labelid=nil, updatemask=nil)
          @Fields = fields
          @KbId = kbid
          @LabelId = labelid
          @UpdateMask = updatemask
        end

        def deserialize(params)
          unless params['Fields'].nil?
            @Fields = LabelModifyFields.new
            @Fields.deserialize(params['Fields'])
          end
          @KbId = params['KbId']
          @LabelId = params['LabelId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyLabel返回参数结构体
      class ModifyLabelResponse < TencentCloud::Common::AbstractModel
        # @param TermList: <p>修改后的标签值（标准词 + 同义词列表）</p>
        # @type TermList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TermList, :RequestId

        def initialize(termlist=nil, requestid=nil)
          @TermList = termlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['TermList'].nil?
            @TermList = []
            params['TermList'].each do |i|
              labelterm_tmp = LabelTerm.new
              labelterm_tmp.deserialize(i)
              @TermList << labelterm_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyMessageRecordFeedback请求参数结构体
      class ModifyMessageRecordFeedbackRequest < TencentCloud::Common::AbstractModel
        # @param RecordId: <p>需要反馈的消息记录ID</p>
        # @type RecordId: String
        # @param AppKey: <p>消息记录所属应用的授权AppKey</p>
        # @type AppKey: String
        # @param Score: <p>反馈分值</p><p>枚举值：</p><ul><li>0： 取消点赞或点踩</li><li>1： 点赞</li><li>2： 点踩</li></ul>
        # @type Score: Integer
        # @param ReasonList: <p>反馈的原因列表</p>
        # @type ReasonList: Array
        # @param FeedbackContent: <p>反馈的补充内容</p>
        # @type FeedbackContent: String
        # @param AppId: <p>消息记录所属的应用ID</p>
        # @type AppId: String

        attr_accessor :RecordId, :AppKey, :Score, :ReasonList, :FeedbackContent, :AppId

        def initialize(recordid=nil, appkey=nil, score=nil, reasonlist=nil, feedbackcontent=nil, appid=nil)
          @RecordId = recordid
          @AppKey = appkey
          @Score = score
          @ReasonList = reasonlist
          @FeedbackContent = feedbackcontent
          @AppId = appid
        end

        def deserialize(params)
          @RecordId = params['RecordId']
          @AppKey = params['AppKey']
          @Score = params['Score']
          @ReasonList = params['ReasonList']
          @FeedbackContent = params['FeedbackContent']
          @AppId = params['AppId']
        end
      end

      # ModifyMessageRecordFeedback返回参数结构体
      class ModifyMessageRecordFeedbackResponse < TencentCloud::Common::AbstractModel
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

      # ModifyMsgRecordCategory请求参数结构体
      class ModifyMsgRecordCategoryRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用 ID</p>
        # @type AppId: String
        # @param CategoryId: <p>待修改的分类业务 ID</p>
        # @type CategoryId: String
        # @param Name: <p>修改后的分类名称</p>
        # @type Name: String

        attr_accessor :AppId, :CategoryId, :Name

        def initialize(appid=nil, categoryid=nil, name=nil)
          @AppId = appid
          @CategoryId = categoryid
          @Name = name
        end

        def deserialize(params)
          @AppId = params['AppId']
          @CategoryId = params['CategoryId']
          @Name = params['Name']
        end
      end

      # ModifyMsgRecordCategory返回参数结构体
      class ModifyMsgRecordCategoryResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPlugin请求参数结构体
      class ModifyPluginRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param PluginVersion: <p>插件版本号</p>
        # @type PluginVersion: Integer
        # @param Profile: <p>插件基础资料</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PluginProfile`
        # @param Config: <p>插件类型配置</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.PluginConfig`
        # @param UpdateMask: <p>指定需要更新的字段，避免全量覆盖</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param ToolList: <p>插件的工具列表，mcp插件不传</p>
        # @type ToolList: Array
        # @param LoginUin: <p>登录用户主账号(集成商模式必填)</p>
        # @type LoginUin: String
        # @param LoginSubAccountUin: <p>登录用户子账号(集成商模式必填)</p>
        # @type LoginSubAccountUin: String

        attr_accessor :PluginId, :PluginVersion, :Profile, :Config, :UpdateMask, :ToolList, :LoginUin, :LoginSubAccountUin

        def initialize(pluginid=nil, pluginversion=nil, profile=nil, config=nil, updatemask=nil, toollist=nil, loginuin=nil, loginsubaccountuin=nil)
          @PluginId = pluginid
          @PluginVersion = pluginversion
          @Profile = profile
          @Config = config
          @UpdateMask = updatemask
          @ToolList = toollist
          @LoginUin = loginuin
          @LoginSubAccountUin = loginsubaccountuin
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @PluginVersion = params['PluginVersion']
          unless params['Profile'].nil?
            @Profile = PluginProfile.new
            @Profile.deserialize(params['Profile'])
          end
          unless params['Config'].nil?
            @Config = PluginConfig.new
            @Config.deserialize(params['Config'])
          end
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              tool_tmp = Tool.new
              tool_tmp.deserialize(i)
              @ToolList << tool_tmp
            end
          end
          @LoginUin = params['LoginUin']
          @LoginSubAccountUin = params['LoginSubAccountUin']
        end
      end

      # ModifyPlugin返回参数结构体
      class ModifyPluginResponse < TencentCloud::Common::AbstractModel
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

      # ModifyPromptTemplate请求参数结构体
      class ModifyPromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String
        # @param UpdateMask: <p>要更新的字段掩码</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`
        # @param Spec: <p>提示词规格</p>
        # @type Spec: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplateSpec`

        attr_accessor :SpaceId, :PromptTemplateId, :UpdateMask, :Spec

        def initialize(spaceid=nil, prompttemplateid=nil, updatemask=nil, spec=nil)
          @SpaceId = spaceid
          @PromptTemplateId = prompttemplateid
          @UpdateMask = updatemask
          @Spec = spec
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @PromptTemplateId = params['PromptTemplateId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
          unless params['Spec'].nil?
            @Spec = PromptTemplateSpec.new
            @Spec.deserialize(params['Spec'])
          end
        end
      end

      # ModifyPromptTemplate返回参数结构体
      class ModifyPromptTemplateResponse < TencentCloud::Common::AbstractModel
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

      # ModifyQAList请求参数结构体
      class ModifyQAListRequest < TencentCloud::Common::AbstractModel
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param QaIdList: <p>待修改的 QA ID 列表（数量：1~20）</p>
        # @type QaIdList: Array
        # @param CategoryId: <p>分类 ID</p>
        # @type CategoryId: String
        # @param EffectiveDomain: <p>生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param IsAccepted: <p>是否采纳（校验通过）</p>
        # @type IsAccepted: Boolean
        # @param LabelRefList: <p>适用范围（标签条件列表）</p>
        # @type LabelRefList: :class:`Tencentcloud::Adp.v20260520.models.LabelRefIdentityList`

        attr_accessor :KbId, :QaIdList, :CategoryId, :EffectiveDomain, :ExpirationPolicy, :IsAccepted, :LabelRefList

        def initialize(kbid=nil, qaidlist=nil, categoryid=nil, effectivedomain=nil, expirationpolicy=nil, isaccepted=nil, labelreflist=nil)
          @KbId = kbid
          @QaIdList = qaidlist
          @CategoryId = categoryid
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @IsAccepted = isaccepted
          @LabelRefList = labelreflist
        end

        def deserialize(params)
          @KbId = params['KbId']
          @QaIdList = params['QaIdList']
          @CategoryId = params['CategoryId']
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          @IsAccepted = params['IsAccepted']
          unless params['LabelRefList'].nil?
            @LabelRefList = LabelRefIdentityList.new
            @LabelRefList.deserialize(params['LabelRefList'])
          end
        end
      end

      # ModifyQAList返回参数结构体
      class ModifyQAListResponse < TencentCloud::Common::AbstractModel
        # @param ResultList: <p>批量修改结果</p>
        # @type ResultList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultList, :RequestId

        def initialize(resultlist=nil, requestid=nil)
          @ResultList = resultlist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResultList'].nil?
            @ResultList = []
            params['ResultList'].each do |i|
              operationresult_tmp = OperationResult.new
              operationresult_tmp.deserialize(i)
              @ResultList << operationresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # ModifyQA请求参数结构体
      class ModifyQARequest < TencentCloud::Common::AbstractModel
        # @param Fields: <p>修改字段内容（与 update_mask 配合使用）</p>
        # @type Fields: :class:`Tencentcloud::Adp.v20260520.models.QAModifyFields`
        # @param KbId: <p>所属知识库 ID</p>
        # @type KbId: String
        # @param QaId: <p>QA ID</p>
        # @type QaId: String
        # @param UpdateMask: <p>字段掩码：指定要修改的字段（支持的 Paths：Question, Answer, CategoryId, DocId, LabelRefList, QuestionDescription, ExpirationPolicy, SimilarQuestionList, EffectiveDomain, IsAccepted）</p>
        # @type UpdateMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :Fields, :KbId, :QaId, :UpdateMask

        def initialize(fields=nil, kbid=nil, qaid=nil, updatemask=nil)
          @Fields = fields
          @KbId = kbid
          @QaId = qaid
          @UpdateMask = updatemask
        end

        def deserialize(params)
          unless params['Fields'].nil?
            @Fields = QAModifyFields.new
            @Fields.deserialize(params['Fields'])
          end
          @KbId = params['KbId']
          @QaId = params['QaId']
          unless params['UpdateMask'].nil?
            @UpdateMask = FieldMask.new
            @UpdateMask.deserialize(params['UpdateMask'])
          end
        end
      end

      # ModifyQA返回参数结构体
      class ModifyQAResponse < TencentCloud::Common::AbstractModel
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

      # ModifySkill请求参数结构体
      class ModifySkillRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>SkillId</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param DisplayDescription: <p>skill描述</p>
        # @type DisplayDescription: String
        # @param DisplayName: <p>skill名称</p>
        # @type DisplayName: String
        # @param FileUrl: <p>skill包文件地址（zip）；传入则触发新版本生成，需与SkillVersion、UpdateDescription配套传入</p>
        # @type FileUrl: String
        # @param IconUrl: <p>图标地址</p>
        # @type IconUrl: String
        # @param SkillVersion: <p>skill版本号（与FileUrl配套传入）</p>
        # @type SkillVersion: String
        # @param UpdateDescription: <p>版本变更说明（与FileUrl配套传入）</p>
        # @type UpdateDescription: String

        attr_accessor :SkillId, :SpaceId, :DisplayDescription, :DisplayName, :FileUrl, :IconUrl, :SkillVersion, :UpdateDescription

        def initialize(skillid=nil, spaceid=nil, displaydescription=nil, displayname=nil, fileurl=nil, iconurl=nil, skillversion=nil, updatedescription=nil)
          @SkillId = skillid
          @SpaceId = spaceid
          @DisplayDescription = displaydescription
          @DisplayName = displayname
          @FileUrl = fileurl
          @IconUrl = iconurl
          @SkillVersion = skillversion
          @UpdateDescription = updatedescription
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
          @DisplayDescription = params['DisplayDescription']
          @DisplayName = params['DisplayName']
          @FileUrl = params['FileUrl']
          @IconUrl = params['IconUrl']
          @SkillVersion = params['SkillVersion']
          @UpdateDescription = params['UpdateDescription']
        end
      end

      # ModifySkill返回参数结构体
      class ModifySkillResponse < TencentCloud::Common::AbstractModel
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

      # ModifySpace请求参数结构体
      class ModifySpaceRequest < TencentCloud::Common::AbstractModel
        # @param Name: 工作空间名称,长度最大30个字符
        # @type Name: String
        # @param Description: 空间描述，长度最大150个字符
        # @type Description: String
        # @param SpaceId: 空间id
        # @type SpaceId: String
        # @param FieldMask: 指定需要更新的字段，支持Name和Description
        # @type FieldMask: :class:`Tencentcloud::Adp.v20260520.models.FieldMask`

        attr_accessor :Name, :Description, :SpaceId, :FieldMask

        def initialize(name=nil, description=nil, spaceid=nil, fieldmask=nil)
          @Name = name
          @Description = description
          @SpaceId = spaceid
          @FieldMask = fieldmask
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @SpaceId = params['SpaceId']
          unless params['FieldMask'].nil?
            @FieldMask = FieldMask.new
            @FieldMask.deserialize(params['FieldMask'])
          end
        end
      end

      # ModifySpace返回参数结构体
      class ModifySpaceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyVariable请求参数结构体
      class ModifyVariableRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param Variable: 变量信息
        # @type Variable: :class:`Tencentcloud::Adp.v20260520.models.Variable`

        attr_accessor :AppId, :Variable

        def initialize(appid=nil, variable=nil)
          @AppId = appid
          @Variable = variable
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['Variable'].nil?
            @Variable = Variable.new
            @Variable.deserialize(params['Variable'])
          end
        end
      end

      # ModifyVariable返回参数结构体
      class ModifyVariableResponse < TencentCloud::Common::AbstractModel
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

      # MsgRecord
      class MsgRecord < TencentCloud::Common::AbstractModel
        # @param Answer: 答案
        # @type Answer: String
        # @param AppId: 应用ID
        # @type AppId: String
        # @param CategoryId: 分类ID
        # @type CategoryId: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param Intent: 意图
        # @type Intent: String
        # @param IntentCategory: 意图分类
        # @type IntentCategory: String
        # @param IsSmart: 是否是智能分类
        # @type IsSmart: Boolean
        # @param Question: 问题
        # @type Question: String
        # @param RecordId: 记录ID
        # @type RecordId: String
        # @param ReplyMethod: 表示消息的回复方式，枚举 ReplyMethod：0=未指定, 1=大模型直接回复, 2=保守回复, 3=拒答, 4=敏感回复, 5=问答对优先回复, 6=欢迎语, 7=并发超限, 8=全局干预知识, 9=任务流程过程回复, 10=任务流程答案, 11=搜索引擎, 12=知识润色, 13=图片理解, 14=实时文档, 15=澄清确认, 16=工作流回复, 17=工作流结束, 18=智能体回复, 19=多意图, 20=中断, 21=智能体计划预览, 22=智能体计划结果, 23=智能体结构化输出。
        # @type ReplyMethod: Integer
        # @param Result: 返回结果
        # @type Result: :class:`Tencentcloud::Adp.v20260520.models.MsgRecordResult`
        # @param Score: 分数
        # @type Score: Integer
        # @param SessionId: 会话ID
        # @type SessionId: String
        # @param Source: 来源
        # @type Source: :class:`Tencentcloud::Adp.v20260520.models.MsgRecordSource`
        # @param TraceId: trace_id
        # @type TraceId: String

        attr_accessor :Answer, :AppId, :CategoryId, :CreateTime, :Intent, :IntentCategory, :IsSmart, :Question, :RecordId, :ReplyMethod, :Result, :Score, :SessionId, :Source, :TraceId

        def initialize(answer=nil, appid=nil, categoryid=nil, createtime=nil, intent=nil, intentcategory=nil, issmart=nil, question=nil, recordid=nil, replymethod=nil, result=nil, score=nil, sessionid=nil, source=nil, traceid=nil)
          @Answer = answer
          @AppId = appid
          @CategoryId = categoryid
          @CreateTime = createtime
          @Intent = intent
          @IntentCategory = intentcategory
          @IsSmart = issmart
          @Question = question
          @RecordId = recordid
          @ReplyMethod = replymethod
          @Result = result
          @Score = score
          @SessionId = sessionid
          @Source = source
          @TraceId = traceid
        end

        def deserialize(params)
          @Answer = params['Answer']
          @AppId = params['AppId']
          @CategoryId = params['CategoryId']
          @CreateTime = params['CreateTime']
          @Intent = params['Intent']
          @IntentCategory = params['IntentCategory']
          @IsSmart = params['IsSmart']
          @Question = params['Question']
          @RecordId = params['RecordId']
          @ReplyMethod = params['ReplyMethod']
          unless params['Result'].nil?
            @Result = MsgRecordResult.new
            @Result.deserialize(params['Result'])
          end
          @Score = params['Score']
          @SessionId = params['SessionId']
          unless params['Source'].nil?
            @Source = MsgRecordSource.new
            @Source.deserialize(params['Source'])
          end
          @TraceId = params['TraceId']
        end
      end

      # MsgRecordCategory
      class MsgRecordCategory < TencentCloud::Common::AbstractModel
        # @param CategoryId: <p>分类的业务 ID</p>
        # @type CategoryId: String
        # @param Children: <p>子分类列表，树形嵌套</p>
        # @type Children: Array
        # @param Name: <p>分类名称</p>
        # @type Name: String
        # @param Permission: <p>当前用户对该分类的操作权限</p>
        # @type Permission: :class:`Tencentcloud::Adp.v20260520.models.CategoryPermission`
        # @param TotalCount: <p>该分类下消息记录的数量</p>
        # @type TotalCount: String

        attr_accessor :CategoryId, :Children, :Name, :Permission, :TotalCount

        def initialize(categoryid=nil, children=nil, name=nil, permission=nil, totalcount=nil)
          @CategoryId = categoryid
          @Children = children
          @Name = name
          @Permission = permission
          @TotalCount = totalcount
        end

        def deserialize(params)
          @CategoryId = params['CategoryId']
          unless params['Children'].nil?
            @Children = []
            params['Children'].each do |i|
              msgrecordcategory_tmp = MsgRecordCategory.new
              msgrecordcategory_tmp.deserialize(i)
              @Children << msgrecordcategory_tmp
            end
          end
          @Name = params['Name']
          unless params['Permission'].nil?
            @Permission = CategoryPermission.new
            @Permission.deserialize(params['Permission'])
          end
          @TotalCount = params['TotalCount']
        end
      end

      # MsgRecordResult
      class MsgRecordResult < TencentCloud::Common::AbstractModel
        # @param CallResult: 表示该条消息的调用结果：0=CALL_RESULT_UNKNOWN（全部/未知）, 1=CALL_RESULT_SUCCESS（成功）, 2=CALL_RESULT_FAILED（失败）；fail_reason（string）为调用失败时的失败原因描述。
        # @type CallResult: Integer
        # @param CustomerVariable: 自定义变量，json字符串
        # @type CustomerVariable: String
        # @param FailReason: 失败原因
        # @type FailReason: String
        # @param FirstTokenLatency: 首token耗时
        # @type FirstTokenLatency: Integer
        # @param InputToken: 输入token数
        # @type InputToken: Integer
        # @param OutputToken: 输出token数
        # @type OutputToken: Integer
        # @param TotalToken: 总token数
        # @type TotalToken: Integer
        # @param TotalTokenLatency: 总token耗时
        # @type TotalTokenLatency: Integer

        attr_accessor :CallResult, :CustomerVariable, :FailReason, :FirstTokenLatency, :InputToken, :OutputToken, :TotalToken, :TotalTokenLatency

        def initialize(callresult=nil, customervariable=nil, failreason=nil, firsttokenlatency=nil, inputtoken=nil, outputtoken=nil, totaltoken=nil, totaltokenlatency=nil)
          @CallResult = callresult
          @CustomerVariable = customervariable
          @FailReason = failreason
          @FirstTokenLatency = firsttokenlatency
          @InputToken = inputtoken
          @OutputToken = outputtoken
          @TotalToken = totaltoken
          @TotalTokenLatency = totaltokenlatency
        end

        def deserialize(params)
          @CallResult = params['CallResult']
          @CustomerVariable = params['CustomerVariable']
          @FailReason = params['FailReason']
          @FirstTokenLatency = params['FirstTokenLatency']
          @InputToken = params['InputToken']
          @OutputToken = params['OutputToken']
          @TotalToken = params['TotalToken']
          @TotalTokenLatency = params['TotalTokenLatency']
        end
      end

      # MsgRecordSource
      class MsgRecordSource < TencentCloud::Common::AbstractModel
        # @param ChannelType: 对话消息的接入渠道类型：0=未指定, 1=坐席, 2=体验页面(腾讯云), 3=评测端对话, 4=体验页面(手机号), 5=对话端API接入, 6=评测任务对话, 10=工作流调试, 10000=微信公众号, 10001=微信服务号, 10002=企微应用, 10003=网页组件, 10004=微信客服, 10005=微信小程序, 10006=元器, 10007=应用宝, 10008=元宝, 10009=企微智能机器人, 10010=元器API, 10011=LINE, 10012=Telegram, 10100=电脑管家, 20001=荣耀智能体平台, 20002=小米应用商店；user_id（string）为该渠道下的访客唯一标识。
        # @type ChannelType: Integer
        # @param FromId: 用户ID
        # @type FromId: String
        # @param FromType: 消息发送者的用户来源类型：1=用户（访客/C端用户）, 2=机器人（AI回复）, 3=坐席（人工客服）；from_id（string）为该来源类型下的用户唯一标识 ID。
        # @type FromType: Integer
        # @param UserAvatar: 用户头像
        # @type UserAvatar: String
        # @param UserId: 访客ID
        # @type UserId: String
        # @param UserNickname: 访客名称
        # @type UserNickname: String

        attr_accessor :ChannelType, :FromId, :FromType, :UserAvatar, :UserId, :UserNickname

        def initialize(channeltype=nil, fromid=nil, fromtype=nil, useravatar=nil, userid=nil, usernickname=nil)
          @ChannelType = channeltype
          @FromId = fromid
          @FromType = fromtype
          @UserAvatar = useravatar
          @UserId = userid
          @UserNickname = usernickname
        end

        def deserialize(params)
          @ChannelType = params['ChannelType']
          @FromId = params['FromId']
          @FromType = params['FromType']
          @UserAvatar = params['UserAvatar']
          @UserId = params['UserId']
          @UserNickname = params['UserNickname']
        end
      end

      # 多智能体配置
      class MultiAgentConfig < TencentCloud::Common::AbstractModel
        # @param AgentCollaboration: Agent协同配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AgentCollaboration: :class:`Tencentcloud::Adp.v20260520.models.AgentCollaborationConfig`

        attr_accessor :AgentCollaboration

        def initialize(agentcollaboration=nil)
          @AgentCollaboration = agentcollaboration
        end

        def deserialize(params)
          unless params['AgentCollaboration'].nil?
            @AgentCollaboration = AgentCollaborationConfig.new
            @AgentCollaboration.deserialize(params['AgentCollaboration'])
          end
        end
      end

      # 多模态问答模型配置
      class MultiModalQAModel < TencentCloud::Common::AbstractModel
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 多模态理解模型配置
      class MultiModalUnderstandingModel < TencentCloud::Common::AbstractModel
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 节点运行的基本信息
      class NodeRun < TencentCloud::Common::AbstractModel
        # @param NodeRunId: 节点运行的ID
        # @type NodeRunId: String
        # @param NodeId: 节点ID
        # @type NodeId: String
        # @param WorkflowRunId: 工作流运行实例的ID
        # @type WorkflowRunId: String
        # @param NodeName: 节点名称
        # @type NodeName: String
        # @param NodeType: 节点类型。
        # 1： 开始节点
        # 2：参数提取节点
        # 3：大模型节点
        # 4：知识问答节点
        # 5：知识检索节点
        # 6：标签提取节点
        # 7：代码执行节点
        # 8：工具节点
        # 9：逻辑判断节点
        # 10：回复节点
        # 11：选项卡节点
        # 12：循环节点
        # 13：意图识别节点
        # 14：工作流节点
        # 15：插件节点
        # 16：结束节点
        # 17: 变量聚合节点数据
        # 18: 批处理节点
        # 19: 消息队列节点
        # 20: 数据库节点
        # 21: 变量赋值节点数据
        # 22: 变量转换节点数据
        # 23: Agent节点
        # 24: 注释节点
        # 25: 文件收集节点
        # 26: 文本收集节点
        # 27: Widget节点
        # @type NodeType: Integer
        # @param Status: 运行状态。1: 初始状态；2: 运行中；3: 运行成功； 4: 运行失败； 5: 已取消
        # @type Status: Integer
        # @param FailMessage: 错误信息
        # @type FailMessage: String
        # @param TotalCostMs: 消耗的总时间（毫秒）
        # @type TotalCostMs: Integer
        # @param TotalTokens: 消耗的token总数
        # @type TotalTokens: Integer
        # @param FailCode: 错误码
        # @type FailCode: String
        # @param BranchIndexList: 分支下标的列表
        # @type BranchIndexList: Array

        attr_accessor :NodeRunId, :NodeId, :WorkflowRunId, :NodeName, :NodeType, :Status, :FailMessage, :TotalCostMs, :TotalTokens, :FailCode, :BranchIndexList

        def initialize(noderunid=nil, nodeid=nil, workflowrunid=nil, nodename=nil, nodetype=nil, status=nil, failmessage=nil, totalcostms=nil, totaltokens=nil, failcode=nil, branchindexlist=nil)
          @NodeRunId = noderunid
          @NodeId = nodeid
          @WorkflowRunId = workflowrunid
          @NodeName = nodename
          @NodeType = nodetype
          @Status = status
          @FailMessage = failmessage
          @TotalCostMs = totalcostms
          @TotalTokens = totaltokens
          @FailCode = failcode
          @BranchIndexList = branchindexlist
        end

        def deserialize(params)
          @NodeRunId = params['NodeRunId']
          @NodeId = params['NodeId']
          @WorkflowRunId = params['WorkflowRunId']
          @NodeName = params['NodeName']
          @NodeType = params['NodeType']
          @Status = params['Status']
          @FailMessage = params['FailMessage']
          @TotalCostMs = params['TotalCostMs']
          @TotalTokens = params['TotalTokens']
          @FailCode = params['FailCode']
          @BranchIndexList = params['BranchIndexList']
        end
      end

      # 节点运行的内容
      class NodeRunContent < TencentCloud::Common::AbstractModel
        # @param Input: 输入变量信息
        # @type Input: String
        # @param Output: 输出变量信息
        # @type Output: String
        # @param OriginalOutput: 原始输出信息。部分节点才有值，如工具节点、代码节点
        # @type OriginalOutput: String
        # @param InputRef: 节点输入的完整内容的链接。（当Input内容超过限制的时候此字段才有值）
        # @type InputRef: String
        # @param OutputRef: 节点输出的完整内容的链接。（当Output内容超过限制的时候此字段才有值）
        # @type OutputRef: String
        # @param OriginalOutputRef: 任务的原始输出的完整内容的链接。（当TaskOutput内容超过限制的时候此字段才有值）
        # @type OriginalOutputRef: String

        attr_accessor :Input, :Output, :OriginalOutput, :InputRef, :OutputRef, :OriginalOutputRef

        def initialize(input=nil, output=nil, originaloutput=nil, inputref=nil, outputref=nil, originaloutputref=nil)
          @Input = input
          @Output = output
          @OriginalOutput = originaloutput
          @InputRef = inputref
          @OutputRef = outputref
          @OriginalOutputRef = originaloutputref
        end

        def deserialize(params)
          @Input = params['Input']
          @Output = params['Output']
          @OriginalOutput = params['OriginalOutput']
          @InputRef = params['InputRef']
          @OutputRef = params['OutputRef']
          @OriginalOutputRef = params['OriginalOutputRef']
        end
      end

      # 工作流节点运行详情
      class NodeRunDetail < TencentCloud::Common::AbstractModel
        # @param NodeRun: <p>节点运行信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeRun: :class:`Tencentcloud::Adp.v20260520.models.NodeRun`
        # @param NodeRunContent: <p>节点运行内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeRunContent: :class:`Tencentcloud::Adp.v20260520.models.NodeRunContent`
        # @param NodeRunExecution: <p>节点运行过程</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeRunExecution: :class:`Tencentcloud::Adp.v20260520.models.NodeRunExecution`
        # @param NodeRunLog: <p>节点运行日志</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeRunLog: :class:`Tencentcloud::Adp.v20260520.models.NodeRunLog`
        # @param StatisticList: <p>统计信息</p>
        # @type StatisticList: Array

        attr_accessor :NodeRun, :NodeRunContent, :NodeRunExecution, :NodeRunLog, :StatisticList

        def initialize(noderun=nil, noderuncontent=nil, noderunexecution=nil, noderunlog=nil, statisticlist=nil)
          @NodeRun = noderun
          @NodeRunContent = noderuncontent
          @NodeRunExecution = noderunexecution
          @NodeRunLog = noderunlog
          @StatisticList = statisticlist
        end

        def deserialize(params)
          unless params['NodeRun'].nil?
            @NodeRun = NodeRun.new
            @NodeRun.deserialize(params['NodeRun'])
          end
          unless params['NodeRunContent'].nil?
            @NodeRunContent = NodeRunContent.new
            @NodeRunContent.deserialize(params['NodeRunContent'])
          end
          unless params['NodeRunExecution'].nil?
            @NodeRunExecution = NodeRunExecution.new
            @NodeRunExecution.deserialize(params['NodeRunExecution'])
          end
          unless params['NodeRunLog'].nil?
            @NodeRunLog = NodeRunLog.new
            @NodeRunLog.deserialize(params['NodeRunLog'])
          end
          unless params['StatisticList'].nil?
            @StatisticList = []
            params['StatisticList'].each do |i|
              statistic_tmp = Statistic.new
              statistic_tmp.deserialize(i)
              @StatisticList << statistic_tmp
            end
          end
        end
      end

      # NodeRunExecution
      class NodeRunExecution < TencentCloud::Common::AbstractModel
        # @param BatchRunSummary: <p>批次运行汇总</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchRunSummary: :class:`Tencentcloud::Adp.v20260520.models.BatchRunSummary`
        # @param EndTime: <p>结束时间（毫秒时间戳）</p>
        # @type EndTime: String
        # @param StartTime: <p>开始时间（毫秒时间戳）</p>
        # @type StartTime: String

        attr_accessor :BatchRunSummary, :EndTime, :StartTime

        def initialize(batchrunsummary=nil, endtime=nil, starttime=nil)
          @BatchRunSummary = batchrunsummary
          @EndTime = endtime
          @StartTime = starttime
        end

        def deserialize(params)
          unless params['BatchRunSummary'].nil?
            @BatchRunSummary = BatchRunSummary.new
            @BatchRunSummary.deserialize(params['BatchRunSummary'])
          end
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
        end
      end

      # NodeRunLog
      class NodeRunLog < TencentCloud::Common::AbstractModel
        # @param Log: <p>节点的日志。</p>
        # @type Log: String
        # @param LogRef: <p>节点的日志的完整内容的链接志（当Log内容超过限制的时候才有值）</p>
        # @type LogRef: String

        attr_accessor :Log, :LogRef

        def initialize(log=nil, logref=nil)
          @Log = log
          @LogRef = logref
        end

        def deserialize(params)
          @Log = params['Log']
          @LogRef = params['LogRef']
        end
      end

      # OAuth2.0授权信息
      class OAuthConfig < TencentCloud::Common::AbstractModel
        # @param AuthorizationUrl: OAuth服务方授权页url地址
        # @type AuthorizationUrl: String
        # @param ClientId: 客户端ID
        # @type ClientId: String
        # @param ClientSecret: 客户端密钥
        # @type ClientSecret: String
        # @param ScopeList: 请求授权的数据范围
        # @type ScopeList: Array
        # @param TokenUrl: 获取access token的url地址
        # @type TokenUrl: String

        attr_accessor :AuthorizationUrl, :ClientId, :ClientSecret, :ScopeList, :TokenUrl

        def initialize(authorizationurl=nil, clientid=nil, clientsecret=nil, scopelist=nil, tokenurl=nil)
          @AuthorizationUrl = authorizationurl
          @ClientId = clientid
          @ClientSecret = clientsecret
          @ScopeList = scopelist
          @TokenUrl = tokenurl
        end

        def deserialize(params)
          @AuthorizationUrl = params['AuthorizationUrl']
          @ClientId = params['ClientId']
          @ClientSecret = params['ClientSecret']
          @ScopeList = params['ScopeList']
          @TokenUrl = params['TokenUrl']
        end
      end

      # OnceSchedule
      class OnceSchedule < TencentCloud::Common::AbstractModel
        # @param FireTime: 触发时间
        # @type FireTime: String

        attr_accessor :FireTime

        def initialize(firetime=nil)
          @FireTime = firetime
        end

        def deserialize(params)
          @FireTime = params['FireTime']
        end
      end

      # 通用操作结果项
      class OperationResult < TencentCloud::Common::AbstractModel
        # @param Id: 资源 ID
        # @type Id: String
        # @param Reason: 失败原因（succeeded=false 时填充）
        # @type Reason: String
        # @param Succeeded: 是否成功
        # @type Succeeded: Boolean

        attr_accessor :Id, :Reason, :Succeeded

        def initialize(id=nil, reason=nil, succeeded=nil)
          @Id = id
          @Reason = reason
          @Succeeded = succeeded
        end

        def deserialize(params)
          @Id = params['Id']
          @Reason = params['Reason']
          @Succeeded = params['Succeeded']
        end
      end

      # 通用操作人信息
      class Operator < TencentCloud::Common::AbstractModel
        # @param UserId: 用户 ID
        # @type UserId: String
        # @param UserName: 用户姓名
        # @type UserName: String

        attr_accessor :UserId, :UserName

        def initialize(userid=nil, username=nil)
          @UserId = userid
          @UserName = username
        end

        def deserialize(params)
          @UserId = params['UserId']
          @UserName = params['UserName']
        end
      end

      # 工具入参配置
      class ParamValueConfig < TencentCloud::Common::AbstractModel
        # @param ParamValueSource: <p>参数配置来源</p><p>取值范围：[0, 2]</p><p>默认值：1</p><p>用户指定数据来源</p>
        # @type ParamValueSource: Integer
        # @param FixedValue: <p>用户指定数据</p>
        # @type FixedValue: :class:`Tencentcloud::Adp.v20260520.models.FixedValue`
        # @param SystemVariable: <p>系统参数来源</p>
        # @type SystemVariable: :class:`Tencentcloud::Adp.v20260520.models.SystemVariable`

        attr_accessor :ParamValueSource, :FixedValue, :SystemVariable

        def initialize(paramvaluesource=nil, fixedvalue=nil, systemvariable=nil)
          @ParamValueSource = paramvaluesource
          @FixedValue = fixedvalue
          @SystemVariable = systemvariable
        end

        def deserialize(params)
          @ParamValueSource = params['ParamValueSource']
          unless params['FixedValue'].nil?
            @FixedValue = FixedValue.new
            @FixedValue.deserialize(params['FixedValue'])
          end
          unless params['SystemVariable'].nil?
            @SystemVariable = SystemVariable.new
            @SystemVariable.deserialize(params['SystemVariable'])
          end
        end
      end

      # PauseAppTrigger请求参数结构体
      class PauseAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # PauseAppTrigger返回参数结构体
      class PauseAppTriggerResponse < TencentCloud::Common::AbstractModel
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

      # 平台资源用量聚合明细（PLATFORM 域专属）
      class PlatformUsageSummary < TencentCloud::Common::AbstractModel
        # @param ResourceConsumptionList: <p>PLATFORM 域消耗计量列表（权威字段）：按单位+label 分项列出每类计量，label 取 PlatformBizType 枚举名称字符串；典型如 unit=TIMES + label=PLATFORM_BIZ_TYPE_SECURITY_AUDIT/WEB_SEARCH/OPEN_CLAW/APP_INVOKE，unit=ITEM + label=PLATFORM_BIZ_TYPE_LONG_TERM_MEMORY</p>
        # @type ResourceConsumptionList: Array

        attr_accessor :ResourceConsumptionList

        def initialize(resourceconsumptionlist=nil)
          @ResourceConsumptionList = resourceconsumptionlist
        end

        def deserialize(params)
          unless params['ResourceConsumptionList'].nil?
            @ResourceConsumptionList = []
            params['ResourceConsumptionList'].each do |i|
              resourceconsumption_tmp = ResourceConsumption.new
              resourceconsumption_tmp.deserialize(i)
              @ResourceConsumptionList << resourceconsumption_tmp
            end
          end
        end
      end

      # 插件详情
      class Plugin < TencentCloud::Common::AbstractModel
        # @param Config: <p>插件配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.PluginConfig`
        # @param CreateTime: <p>创建时间，unix时间戳</p>
        # @type CreateTime: String
        # @param Operation: <p>插件运营管理信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operation: :class:`Tencentcloud::Adp.v20260520.models.PluginOperation`
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param PluginVersion: <p>插件版本号</p>
        # @type PluginVersion: Integer
        # @param Profile: <p>插件基础信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PluginProfile`
        # @param Statistics: <p>插件统计信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Statistics: :class:`Tencentcloud::Adp.v20260520.models.PluginStatistics`
        # @param Status: <p>插件状态，1:可用，2:不可用 </p><p>枚举值：</p><ul><li>1： 可用</li><li>2： 不可用</li></ul>
        # @type Status: Integer
        # @param ToolList: <p>工具列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolList: Array
        # @param UpdateTime: <p>更新时间，Unix时间戳</p>
        # @type UpdateTime: String
        # @param UserState: <p>用户维度的插件状态信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserState: :class:`Tencentcloud::Adp.v20260520.models.PluginUserState`

        attr_accessor :Config, :CreateTime, :Operation, :PluginId, :PluginVersion, :Profile, :Statistics, :Status, :ToolList, :UpdateTime, :UserState

        def initialize(config=nil, createtime=nil, operation=nil, pluginid=nil, pluginversion=nil, profile=nil, statistics=nil, status=nil, toollist=nil, updatetime=nil, userstate=nil)
          @Config = config
          @CreateTime = createtime
          @Operation = operation
          @PluginId = pluginid
          @PluginVersion = pluginversion
          @Profile = profile
          @Statistics = statistics
          @Status = status
          @ToolList = toollist
          @UpdateTime = updatetime
          @UserState = userstate
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = PluginConfig.new
            @Config.deserialize(params['Config'])
          end
          @CreateTime = params['CreateTime']
          unless params['Operation'].nil?
            @Operation = PluginOperation.new
            @Operation.deserialize(params['Operation'])
          end
          @PluginId = params['PluginId']
          @PluginVersion = params['PluginVersion']
          unless params['Profile'].nil?
            @Profile = PluginProfile.new
            @Profile.deserialize(params['Profile'])
          end
          unless params['Statistics'].nil?
            @Statistics = PluginStatistics.new
            @Statistics.deserialize(params['Statistics'])
          end
          @Status = params['Status']
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              tool_tmp = Tool.new
              tool_tmp.deserialize(i)
              @ToolList << tool_tmp
            end
          end
          @UpdateTime = params['UpdateTime']
          unless params['UserState'].nil?
            @UserState = PluginUserState.new
            @UserState.deserialize(params['UserState'])
          end
        end
      end

      # 插件配置
      class PluginConfig < TencentCloud::Common::AbstractModel
        # @param ApiPluginConfig: API插件配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ApiPluginConfig: :class:`Tencentcloud::Adp.v20260520.models.ApiPluginConfig`
        # @param AppPluginConfig: 应用插件配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppPluginConfig: :class:`Tencentcloud::Adp.v20260520.models.AppPluginConfig`
        # @param MCPPluginConfig: mcp插件配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MCPPluginConfig: :class:`Tencentcloud::Adp.v20260520.models.MCPPluginConfig`

        attr_accessor :ApiPluginConfig, :AppPluginConfig, :MCPPluginConfig

        def initialize(apipluginconfig=nil, apppluginconfig=nil, mcppluginconfig=nil)
          @ApiPluginConfig = apipluginconfig
          @AppPluginConfig = apppluginconfig
          @MCPPluginConfig = mcppluginconfig
        end

        def deserialize(params)
          unless params['ApiPluginConfig'].nil?
            @ApiPluginConfig = ApiPluginConfig.new
            @ApiPluginConfig.deserialize(params['ApiPluginConfig'])
          end
          unless params['AppPluginConfig'].nil?
            @AppPluginConfig = AppPluginConfig.new
            @AppPluginConfig.deserialize(params['AppPluginConfig'])
          end
          unless params['MCPPluginConfig'].nil?
            @MCPPluginConfig = MCPPluginConfig.new
            @MCPPluginConfig.deserialize(params['MCPPluginConfig'])
          end
        end
      end

      # PluginOperation
      class PluginOperation < TencentCloud::Common::AbstractModel
        # @param AllowExternalAccess: 是否允许外部调用
        # @type AllowExternalAccess: Boolean
        # @param BillingType: <p>计费类型。</p><p>枚举值：</p><ul><li>0：免费</li><li>1：公测</li><li>2：官方收费</li></ul>
        # @type BillingType: Integer
        # @param CategoryKey: 插件分类标识
        # @type CategoryKey: String
        # @param Introduction: 插件概述
        # @type Introduction: String
        # @param IsRecommended: 是否精选
        # @type IsRecommended: Boolean

        attr_accessor :AllowExternalAccess, :BillingType, :CategoryKey, :Introduction, :IsRecommended

        def initialize(allowexternalaccess=nil, billingtype=nil, categorykey=nil, introduction=nil, isrecommended=nil)
          @AllowExternalAccess = allowexternalaccess
          @BillingType = billingtype
          @CategoryKey = categorykey
          @Introduction = introduction
          @IsRecommended = isrecommended
        end

        def deserialize(params)
          @AllowExternalAccess = params['AllowExternalAccess']
          @BillingType = params['BillingType']
          @CategoryKey = params['CategoryKey']
          @Introduction = params['Introduction']
          @IsRecommended = params['IsRecommended']
        end
      end

      # MCP插件参数信息
      class PluginParam < TencentCloud::Common::AbstractModel
        # @param IsGlobalHidden: <p>参数配置是否隐藏不可见</p>
        # @type IsGlobalHidden: Boolean
        # @param IsRequired: <p>参数是否必填</p>
        # @type IsRequired: Boolean
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param Value: <p>参数值</p>
        # @type Value: String
        # @param DefaultValueConfig: <p>默认值配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultValueConfig: :class:`Tencentcloud::Adp.v20260520.models.ParamValueConfig`

        attr_accessor :IsGlobalHidden, :IsRequired, :Name, :Value, :DefaultValueConfig

        def initialize(isglobalhidden=nil, isrequired=nil, name=nil, value=nil, defaultvalueconfig=nil)
          @IsGlobalHidden = isglobalhidden
          @IsRequired = isrequired
          @Name = name
          @Value = value
          @DefaultValueConfig = defaultvalueconfig
        end

        def deserialize(params)
          @IsGlobalHidden = params['IsGlobalHidden']
          @IsRequired = params['IsRequired']
          @Name = params['Name']
          @Value = params['Value']
          unless params['DefaultValueConfig'].nil?
            @DefaultValueConfig = ParamValueConfig.new
            @DefaultValueConfig.deserialize(params['DefaultValueConfig'])
          end
        end
      end

      # PluginProfile
      class PluginProfile < TencentCloud::Common::AbstractModel
        # @param Author: 插件作者
        # @type Author: String
        # @param Description: 插件描述
        # @type Description: String
        # @param IconUrl: 插件图标url
        # @type IconUrl: String
        # @param Name: 插件名称
        # @type Name: String
        # @param PluginClass: <p>插件产品分类</p><p>枚举值：</p><ul><li>0：普通插件</li><li>1：连接器类插件</li></ul>
        # @type PluginClass: Integer
        # @param PluginKind: <p>插件类型</p><p>枚举值：</p><ul><li>0：API接口</li><li>1：代码</li><li>2：MCP</li><li>3：应用</li></ul>
        # @type PluginKind: Integer
        # @param PluginSource: <p>插件来源</p><p>枚举值：</p><ul><li>0：自定义插件</li><li>1：官方插件</li><li>2：第三方插件</li></ul>
        # @type PluginSource: Integer

        attr_accessor :Author, :Description, :IconUrl, :Name, :PluginClass, :PluginKind, :PluginSource

        def initialize(author=nil, description=nil, iconurl=nil, name=nil, pluginclass=nil, pluginkind=nil, pluginsource=nil)
          @Author = author
          @Description = description
          @IconUrl = iconurl
          @Name = name
          @PluginClass = pluginclass
          @PluginKind = pluginkind
          @PluginSource = pluginsource
        end

        def deserialize(params)
          @Author = params['Author']
          @Description = params['Description']
          @IconUrl = params['IconUrl']
          @Name = params['Name']
          @PluginClass = params['PluginClass']
          @PluginKind = params['PluginKind']
          @PluginSource = params['PluginSource']
        end
      end

      # PluginStatistics
      class PluginStatistics < TencentCloud::Common::AbstractModel
        # @param CallCount: 插件调用量
        # @type CallCount: Integer
        # @param ToolCount: 工具数量
        # @type ToolCount: Integer

        attr_accessor :CallCount, :ToolCount

        def initialize(callcount=nil, toolcount=nil)
          @CallCount = callcount
          @ToolCount = toolcount
        end

        def deserialize(params)
          @CallCount = params['CallCount']
          @ToolCount = params['ToolCount']
        end
      end

      # 插件概要信息（用于插件列表）
      class PluginSummary < TencentCloud::Common::AbstractModel
        # @param Config: <p>插件配置信息</p>
        # @type Config: :class:`Tencentcloud::Adp.v20260520.models.PluginConfig`
        # @param IsShared: <p>是否已配置共享</p>
        # @type IsShared: Boolean
        # @param Operation: <p>插件运营管理信息</p>
        # @type Operation: :class:`Tencentcloud::Adp.v20260520.models.PluginOperation`
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param Profile: <p>插件基础信息</p>
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PluginProfile`
        # @param SpaceId: <p>插件所属空间 ID；内置插件为空</p>
        # @type SpaceId: String
        # @param Statistics: <p>插件统计信息</p>
        # @type Statistics: :class:`Tencentcloud::Adp.v20260520.models.PluginStatistics`
        # @param Status: <p>插件状态，1:可用，2:不可用 </p><p>枚举值：</p><ul><li>1： 可用</li><li>2： 不可用</li></ul>
        # @type Status: Integer
        # @param ToolList: <p>工具信息</p>
        # @type ToolList: Array
        # @param UserState: <p>用户维度的插件状态信息</p>
        # @type UserState: :class:`Tencentcloud::Adp.v20260520.models.PluginUserState`
        # @param UpdateTime: <p>更新时间，Unix时间戳</p><p>单位：秒</p>
        # @type UpdateTime: String

        attr_accessor :Config, :IsShared, :Operation, :PluginId, :Profile, :SpaceId, :Statistics, :Status, :ToolList, :UserState, :UpdateTime

        def initialize(config=nil, isshared=nil, operation=nil, pluginid=nil, profile=nil, spaceid=nil, statistics=nil, status=nil, toollist=nil, userstate=nil, updatetime=nil)
          @Config = config
          @IsShared = isshared
          @Operation = operation
          @PluginId = pluginid
          @Profile = profile
          @SpaceId = spaceid
          @Statistics = statistics
          @Status = status
          @ToolList = toollist
          @UserState = userstate
          @UpdateTime = updatetime
        end

        def deserialize(params)
          unless params['Config'].nil?
            @Config = PluginConfig.new
            @Config.deserialize(params['Config'])
          end
          @IsShared = params['IsShared']
          unless params['Operation'].nil?
            @Operation = PluginOperation.new
            @Operation.deserialize(params['Operation'])
          end
          @PluginId = params['PluginId']
          unless params['Profile'].nil?
            @Profile = PluginProfile.new
            @Profile.deserialize(params['Profile'])
          end
          @SpaceId = params['SpaceId']
          unless params['Statistics'].nil?
            @Statistics = PluginStatistics.new
            @Statistics.deserialize(params['Statistics'])
          end
          @Status = params['Status']
          unless params['ToolList'].nil?
            @ToolList = []
            params['ToolList'].each do |i|
              toolsummary_tmp = ToolSummary.new
              toolsummary_tmp.deserialize(i)
              @ToolList << toolsummary_tmp
            end
          end
          unless params['UserState'].nil?
            @UserState = PluginUserState.new
            @UserState.deserialize(params['UserState'])
          end
          @UpdateTime = params['UpdateTime']
        end
      end

      # 插件调用明细
      class PluginUsageDetail < TencentCloud::Common::AbstractModel
        # @param PluginName: <p>连接器与工具名称</p>
        # @type PluginName: String
        # @param ResourceConsumptionList: <p>插件单次调用计量：TOKEN 总量用 total_tokens（兼容空 Label），输入/输出用 input/output；其余消耗量按 Unit 区分，PU 的 Label 为 total_pu</p>
        # @type ResourceConsumptionList: Array
        # @param ToolName: <p>工具名称</p>
        # @type ToolName: String

        attr_accessor :PluginName, :ResourceConsumptionList, :ToolName

        def initialize(pluginname=nil, resourceconsumptionlist=nil, toolname=nil)
          @PluginName = pluginname
          @ResourceConsumptionList = resourceconsumptionlist
          @ToolName = toolname
        end

        def deserialize(params)
          @PluginName = params['PluginName']
          unless params['ResourceConsumptionList'].nil?
            @ResourceConsumptionList = []
            params['ResourceConsumptionList'].each do |i|
              resourceconsumption_tmp = ResourceConsumption.new
              resourceconsumption_tmp.deserialize(i)
              @ResourceConsumptionList << resourceconsumption_tmp
            end
          end
          @ToolName = params['ToolName']
        end
      end

      # 插件资源用量聚合明细（PLUGIN 域专属）
      class PluginUsageSummary < TencentCloud::Common::AbstractModel
        # @param CallCount: <p>调用次数（业务调用维度的顶层计数）</p>
        # @type CallCount: Float
        # @param ResourceConsumptionList: <p>PLUGIN 域消耗计量列表（权威字段）：按单位+label 分项列出每类计量。unit=TOKEN 时 label 区分 Token 子类别（input/output/avg_*），label 为空表示 total_tokens</p>
        # @type ResourceConsumptionList: Array

        attr_accessor :CallCount, :ResourceConsumptionList

        def initialize(callcount=nil, resourceconsumptionlist=nil)
          @CallCount = callcount
          @ResourceConsumptionList = resourceconsumptionlist
        end

        def deserialize(params)
          @CallCount = params['CallCount']
          unless params['ResourceConsumptionList'].nil?
            @ResourceConsumptionList = []
            params['ResourceConsumptionList'].each do |i|
              resourceconsumption_tmp = ResourceConsumption.new
              resourceconsumption_tmp.deserialize(i)
              @ResourceConsumptionList << resourceconsumption_tmp
            end
          end
        end
      end

      # PluginUserState
      class PluginUserState < TencentCloud::Common::AbstractModel
        # @param IsFavorite: 是否已收藏该插件
        # @type IsFavorite: Boolean
        # @param IsInWhiteList: 是否在插件白名单内
        # @type IsInWhiteList: Boolean
        # @param WhiteListType: <p>白名单类型，用于表示当前用户是否可直接使用该插件。</p><p>枚举值：</p><ul><li>0：非白名单插件，全量开放</li><li>1：当前用户在白名单内</li><li>2：当前用户不在白名单内，需提交申请</li></ul>
        # @type WhiteListType: Integer

        attr_accessor :IsFavorite, :IsInWhiteList, :WhiteListType

        def initialize(isfavorite=nil, isinwhitelist=nil, whitelisttype=nil)
          @IsFavorite = isfavorite
          @IsInWhiteList = isinwhitelist
          @WhiteListType = whitelisttype
        end

        def deserialize(params)
          @IsFavorite = params['IsFavorite']
          @IsInWhiteList = params['IsInWhiteList']
          @WhiteListType = params['WhiteListType']
        end
      end

      # PortalShareConfig
      class PortalShareConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>企业共享开关</p>
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # Prompt改写配置
      class PromptRewriteModel < TencentCloud::Common::AbstractModel
        # @param Model: 模型配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 提示词模板完整信息
      class PromptTemplate < TencentCloud::Common::AbstractModel
        # @param Profile: <p>提示词模板Profile</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplateProfile`
        # @param CustomVariableList: <p>自定义变量列表</p>
        # @type CustomVariableList: Array
        # @param LabelList: <p>标签列表</p>
        # @type LabelList: Array
        # @param PromptContent: <p>提示词内容</p>
        # @type PromptContent: String

        attr_accessor :Profile, :CustomVariableList, :LabelList, :PromptContent

        def initialize(profile=nil, customvariablelist=nil, labellist=nil, promptcontent=nil)
          @Profile = profile
          @CustomVariableList = customvariablelist
          @LabelList = labellist
          @PromptContent = promptcontent
        end

        def deserialize(params)
          unless params['Profile'].nil?
            @Profile = PromptTemplateProfile.new
            @Profile.deserialize(params['Profile'])
          end
          @CustomVariableList = params['CustomVariableList']
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              prompttemplatelabel_tmp = PromptTemplateLabel.new
              prompttemplatelabel_tmp.deserialize(i)
              @LabelList << prompttemplatelabel_tmp
            end
          end
          @PromptContent = params['PromptContent']
        end
      end

      # 提示词模板分类
      class PromptTemplateCategory < TencentCloud::Common::AbstractModel
        # @param Key: 分类标识
        # @type Key: String
        # @param Name: 分类名称
        # @type Name: String

        attr_accessor :Key, :Name

        def initialize(key=nil, name=nil)
          @Key = key
          @Name = name
        end

        def deserialize(params)
          @Key = params['Key']
          @Name = params['Name']
        end
      end

      # 提示词模板分类分组
      class PromptTemplateCategoryGroup < TencentCloud::Common::AbstractModel
        # @param CategoryList: 分类列表
        # @type CategoryList: Array
        # @param Module: 模块标识
        # @type Module: String

        attr_accessor :CategoryList, :Module

        def initialize(categorylist=nil, _module=nil)
          @CategoryList = categorylist
          @Module = _module
        end

        def deserialize(params)
          unless params['CategoryList'].nil?
            @CategoryList = []
            params['CategoryList'].each do |i|
              prompttemplatecategory_tmp = PromptTemplateCategory.new
              prompttemplatecategory_tmp.deserialize(i)
              @CategoryList << prompttemplatecategory_tmp
            end
          end
          @Module = params['Module']
        end
      end

      # 提示词模板标签
      class PromptTemplateLabel < TencentCloud::Common::AbstractModel
        # @param Content: 标签内容
        # @type Content: String
        # @param PromptTemplateLabelId: 标签ID
        # @type PromptTemplateLabelId: String
        # @param PromptTemplateLabelType: 标签类型。1-系统标签, 2-自定义标签
        # @type PromptTemplateLabelType: Integer

        attr_accessor :Content, :PromptTemplateLabelId, :PromptTemplateLabelType

        def initialize(content=nil, prompttemplatelabelid=nil, prompttemplatelabeltype=nil)
          @Content = content
          @PromptTemplateLabelId = prompttemplatelabelid
          @PromptTemplateLabelType = prompttemplatelabeltype
        end

        def deserialize(params)
          @Content = params['Content']
          @PromptTemplateLabelId = params['PromptTemplateLabelId']
          @PromptTemplateLabelType = params['PromptTemplateLabelType']
        end
      end

      # 提示词模板基本信息
      class PromptTemplateProfile < TencentCloud::Common::AbstractModel
        # @param Category: <p>分类</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Category: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplateCategory`
        # @param Description: <p>描述</p>
        # @type Description: String
        # @param Name: <p>模板名称</p>
        # @type Name: String
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String
        # @param PromptTemplateType: <p>模板类型。1-预置模板, 2-自定义模板</p>
        # @type PromptTemplateType: Integer
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param Audit: <p>审计信息</p>
        # @type Audit: :class:`Tencentcloud::Adp.v20260520.models.Audit`

        attr_accessor :Category, :Description, :Name, :PromptTemplateId, :PromptTemplateType, :SpaceId, :Audit

        def initialize(category=nil, description=nil, name=nil, prompttemplateid=nil, prompttemplatetype=nil, spaceid=nil, audit=nil)
          @Category = category
          @Description = description
          @Name = name
          @PromptTemplateId = prompttemplateid
          @PromptTemplateType = prompttemplatetype
          @SpaceId = spaceid
          @Audit = audit
        end

        def deserialize(params)
          unless params['Category'].nil?
            @Category = PromptTemplateCategory.new
            @Category.deserialize(params['Category'])
          end
          @Description = params['Description']
          @Name = params['Name']
          @PromptTemplateId = params['PromptTemplateId']
          @PromptTemplateType = params['PromptTemplateType']
          @SpaceId = params['SpaceId']
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
        end
      end

      # 提示词模板规格参数（创建/修改）
      class PromptTemplateSpec < TencentCloud::Common::AbstractModel
        # @param CategoryKey: 分类标识
        # @type CategoryKey: String
        # @param CustomVariableList: 自定义变量列表
        # @type CustomVariableList: Array
        # @param Description: 描述
        # @type Description: String
        # @param LabelIdList: 标签ID列表
        # @type LabelIdList: Array
        # @param Name: 模板名称
        # @type Name: String
        # @param PromptContent: 提示词内容
        # @type PromptContent: String

        attr_accessor :CategoryKey, :CustomVariableList, :Description, :LabelIdList, :Name, :PromptContent

        def initialize(categorykey=nil, customvariablelist=nil, description=nil, labelidlist=nil, name=nil, promptcontent=nil)
          @CategoryKey = categorykey
          @CustomVariableList = customvariablelist
          @Description = description
          @LabelIdList = labelidlist
          @Name = name
          @PromptContent = promptcontent
        end

        def deserialize(params)
          @CategoryKey = params['CategoryKey']
          @CustomVariableList = params['CustomVariableList']
          @Description = params['Description']
          @LabelIdList = params['LabelIdList']
          @Name = params['Name']
          @PromptContent = params['PromptContent']
        end
      end

      # 提示词模板摘要信息
      class PromptTemplateSummary < TencentCloud::Common::AbstractModel
        # @param Profile: <p>提示词模板Profile</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.PromptTemplateProfile`
        # @param LabelList: <p>标签列表</p>
        # @type LabelList: Array
        # @param IsFavorite: <p>是否已收藏</p>
        # @type IsFavorite: Boolean
        # @param PermissionIdList: <p>权限列表</p>
        # @type PermissionIdList: Array

        attr_accessor :Profile, :LabelList, :IsFavorite, :PermissionIdList

        def initialize(profile=nil, labellist=nil, isfavorite=nil, permissionidlist=nil)
          @Profile = profile
          @LabelList = labellist
          @IsFavorite = isfavorite
          @PermissionIdList = permissionidlist
        end

        def deserialize(params)
          unless params['Profile'].nil?
            @Profile = PromptTemplateProfile.new
            @Profile.deserialize(params['Profile'])
          end
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              prompttemplatelabel_tmp = PromptTemplateLabel.new
              prompttemplatelabel_tmp.deserialize(i)
              @LabelList << prompttemplatelabel_tmp
            end
          end
          @IsFavorite = params['IsFavorite']
          @PermissionIdList = params['PermissionIdList']
        end
      end

      # QA 创建规格（一次性输入的非持久化数据）
      class QACreateSpec < TencentCloud::Common::AbstractModel
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param Answer: <p>答案</p>
        # @type Answer: String
        # @param CategoryId: <p>分类 ID</p>
        # @type CategoryId: String
        # @param DocId: <p>关联文档 ID</p>
        # @type DocId: String
        # @param EffectiveDomain: <p>知识生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param LabelRefList: <p>适用范围（标签条件）</p>
        # @type LabelRefList: Array
        # @param QuestionDescription: <p>问题描述</p>
        # @type QuestionDescription: String
        # @param SimilarQuestionList: <p>相似问列表</p>
        # @type SimilarQuestionList: Array

        attr_accessor :Question, :Answer, :CategoryId, :DocId, :EffectiveDomain, :ExpirationPolicy, :LabelRefList, :QuestionDescription, :SimilarQuestionList

        def initialize(question=nil, answer=nil, categoryid=nil, docid=nil, effectivedomain=nil, expirationpolicy=nil, labelreflist=nil, questiondescription=nil, similarquestionlist=nil)
          @Question = question
          @Answer = answer
          @CategoryId = categoryid
          @DocId = docid
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @LabelRefList = labelreflist
          @QuestionDescription = questiondescription
          @SimilarQuestionList = similarquestionlist
        end

        def deserialize(params)
          @Question = params['Question']
          @Answer = params['Answer']
          @CategoryId = params['CategoryId']
          @DocId = params['DocId']
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          unless params['LabelRefList'].nil?
            @LabelRefList = []
            params['LabelRefList'].each do |i|
              labelrefidentity_tmp = LabelRefIdentity.new
              labelrefidentity_tmp.deserialize(i)
              @LabelRefList << labelrefidentity_tmp
            end
          end
          @QuestionDescription = params['QuestionDescription']
          @SimilarQuestionList = params['SimilarQuestionList']
        end
      end

      # QA 生命周期信息
      class QALifecycle < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间（Unix 秒）</p>
        # @type CreateTime: String
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param Status: <p>状态：1=待校验，2=未采纳，3=导入失败，4=审核中，5=审核失败，6=学习中，7=学习失败，8=导入完成，9=已过期，10=超量失效，11=超量失效恢复中，12=人工申诉中，13=人工申诉失败<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>QA_STATUS_UNKNOWN</td><td>0</td><td></td></tr><tr><td>QA_STATUS_PENDING_VERIFY</td><td>1</td><td>待校验</td></tr><tr><td>QA_STATUS_NOT_ACCEPTED</td><td>2</td><td>未采纳</td></tr><tr><td>QA_STATUS_IMPORT_FAIL</td><td>3</td><td>导入失败</td></tr><tr><td>QA_STATUS_AUDITING</td><td>4</td><td>审核中</td></tr><tr><td>QA_STATUS_AUDIT_FAIL</td><td>5</td><td>审核失败</td></tr><tr><td>QA_STATUS_LEARNING</td><td>6</td><td>学习中</td></tr><tr><td>QA_STATUS_LEARN_FAIL</td><td>7</td><td>学习失败</td></tr><tr><td>QA_STATUS_IMPORTED</td><td>8</td><td>导入完成</td></tr><tr><td>QA_STATUS_EXPIRED</td><td>9</td><td>已过期</td></tr><tr><td>QA_STATUS_QUOTA_INVALID</td><td>10</td><td>超量失效</td></tr><tr><td>QA_STATUS_QUOTA_RECOVERING</td><td>11</td><td>超量失效恢复中</td></tr><tr><td>QA_STATUS_MANUAL_APPEALING</td><td>12</td><td>人工申诉中</td></tr><tr><td>QA_STATUS_MANUAL_APPEAL_FAIL</td><td>13</td><td>人工申诉失败</td></tr></tbody></table></p>
        # @type Status: Integer
        # @param StatusDesc: <p>状态描述</p>
        # @type StatusDesc: String
        # @param StatusMessage: <p>状态附加信息</p>
        # @type StatusMessage: String
        # @param UpdateTime: <p>更新时间（Unix 秒）</p>
        # @type UpdateTime: String

        attr_accessor :CreateTime, :ExpirationPolicy, :Status, :StatusDesc, :StatusMessage, :UpdateTime

        def initialize(createtime=nil, expirationpolicy=nil, status=nil, statusdesc=nil, statusmessage=nil, updatetime=nil)
          @CreateTime = createtime
          @ExpirationPolicy = expirationpolicy
          @Status = status
          @StatusDesc = statusdesc
          @StatusMessage = statusmessage
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          @Status = params['Status']
          @StatusDesc = params['StatusDesc']
          @StatusMessage = params['StatusMessage']
          @UpdateTime = params['UpdateTime']
        end
      end

      # QA 元信息
      class QAMetadata < TencentCloud::Common::AbstractModel
        # @param Answer: <p>答案</p>
        # @type Answer: String
        # @param QaCharCount: <p>问答字符数</p>
        # @type QaCharCount: String
        # @param QaSize: <p>问答大小（字节，含相似问）</p>
        # @type QaSize: String
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param RefFieldNameList: <p>元数据引用字段名列表（用于显示问答哪些分类和属性被设置为元数据）</p>
        # @type RefFieldNameList: Array

        attr_accessor :Answer, :QaCharCount, :QaSize, :Question, :RefFieldNameList

        def initialize(answer=nil, qacharcount=nil, qasize=nil, question=nil, reffieldnamelist=nil)
          @Answer = answer
          @QaCharCount = qacharcount
          @QaSize = qasize
          @Question = question
          @RefFieldNameList = reffieldnamelist
        end

        def deserialize(params)
          @Answer = params['Answer']
          @QaCharCount = params['QaCharCount']
          @QaSize = params['QaSize']
          @Question = params['Question']
          @RefFieldNameList = params['RefFieldNameList']
        end
      end

      # QA 可修改字段集合（配合 update_mask 使用）
      class QAModifyFields < TencentCloud::Common::AbstractModel
        # @param Answer: <p>答案</p>
        # @type Answer: String
        # @param CategoryId: <p>分类 ID</p>
        # @type CategoryId: String
        # @param DocId: <p>关联文档 ID</p>
        # @type DocId: String
        # @param EffectiveDomain: <p>知识生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type EffectiveDomain: Integer
        # @param ExpirationPolicy: <p>过期策略（有效时间与超过有效时间后的行为）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationPolicy: :class:`Tencentcloud::Adp.v20260520.models.ExpirationPolicy`
        # @param IsAccepted: <p>是否采纳（校验通过）</p>
        # @type IsAccepted: Boolean
        # @param LabelRefList: <p>适用范围（标签条件）</p>
        # @type LabelRefList: Array
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param QuestionDescription: <p>问题描述</p>
        # @type QuestionDescription: String
        # @param SimilarQuestionList: <p>相似问修改列表</p>
        # @type SimilarQuestionList: Array

        attr_accessor :Answer, :CategoryId, :DocId, :EffectiveDomain, :ExpirationPolicy, :IsAccepted, :LabelRefList, :Question, :QuestionDescription, :SimilarQuestionList

        def initialize(answer=nil, categoryid=nil, docid=nil, effectivedomain=nil, expirationpolicy=nil, isaccepted=nil, labelreflist=nil, question=nil, questiondescription=nil, similarquestionlist=nil)
          @Answer = answer
          @CategoryId = categoryid
          @DocId = docid
          @EffectiveDomain = effectivedomain
          @ExpirationPolicy = expirationpolicy
          @IsAccepted = isaccepted
          @LabelRefList = labelreflist
          @Question = question
          @QuestionDescription = questiondescription
          @SimilarQuestionList = similarquestionlist
        end

        def deserialize(params)
          @Answer = params['Answer']
          @CategoryId = params['CategoryId']
          @DocId = params['DocId']
          @EffectiveDomain = params['EffectiveDomain']
          unless params['ExpirationPolicy'].nil?
            @ExpirationPolicy = ExpirationPolicy.new
            @ExpirationPolicy.deserialize(params['ExpirationPolicy'])
          end
          @IsAccepted = params['IsAccepted']
          unless params['LabelRefList'].nil?
            @LabelRefList = []
            params['LabelRefList'].each do |i|
              labelrefidentity_tmp = LabelRefIdentity.new
              labelrefidentity_tmp.deserialize(i)
              @LabelRefList << labelrefidentity_tmp
            end
          end
          @Question = params['Question']
          @QuestionDescription = params['QuestionDescription']
          unless params['SimilarQuestionList'].nil?
            @SimilarQuestionList = []
            params['SimilarQuestionList'].each do |i|
              similarquestionmodifyspec_tmp = SimilarQuestionModifySpec.new
              similarquestionmodifyspec_tmp.deserialize(i)
              @SimilarQuestionList << similarquestionmodifyspec_tmp
            end
          end
        end
      end

      # QA 操作者信息
      class QAOperator < TencentCloud::Common::AbstractModel
        # @param Modifier: <p>修改人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Modifier: :class:`Tencentcloud::Adp.v20260520.models.Operator`
        # @param Permission: <p>操作权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permission: :class:`Tencentcloud::Adp.v20260520.models.QAPermission`

        attr_accessor :Modifier, :Permission

        def initialize(modifier=nil, permission=nil)
          @Modifier = modifier
          @Permission = permission
        end

        def deserialize(params)
          unless params['Modifier'].nil?
            @Modifier = Operator.new
            @Modifier.deserialize(params['Modifier'])
          end
          unless params['Permission'].nil?
            @Permission = QAPermission.new
            @Permission.deserialize(params['Permission'])
          end
        end
      end

      # QA 操作权限信息
      class QAPermission < TencentCloud::Common::AbstractModel
        # @param CanAccept: <p>是否可校验（采纳/不采纳）</p>
        # @type CanAccept: Boolean
        # @param CanDelete: <p>是否可删除</p>
        # @type CanDelete: Boolean
        # @param CanEdit: <p>是否可编辑</p>
        # @type CanEdit: Boolean

        attr_accessor :CanAccept, :CanDelete, :CanEdit

        def initialize(canaccept=nil, candelete=nil, canedit=nil)
          @CanAccept = canaccept
          @CanDelete = candelete
          @CanEdit = canedit
        end

        def deserialize(params)
          @CanAccept = params['CanAccept']
          @CanDelete = params['CanDelete']
          @CanEdit = params['CanEdit']
        end
      end

      # QA 查询条件
      class QAQuery < TencentCloud::Common::AbstractModel
        # @param Query: <p>查询关键词（模糊搜索）</p>
        # @type Query: String
        # @param QueryScopeList: <p>查询范围（query 作用的字段）：1=问题，2=标签或标签值，3=答案；支持多选，缺省时无效</p>
        # @type QueryScopeList: Array

        attr_accessor :Query, :QueryScopeList

        def initialize(query=nil, queryscopelist=nil)
          @Query = query
          @QueryScopeList = queryscopelist
        end

        def deserialize(params)
          @Query = params['Query']
          @QueryScopeList = params['QueryScopeList']
        end
      end

      # QA 检索配置
      class QARetrievalConfig < TencentCloud::Common::AbstractModel
        # @param Confidence: 置信度阈值
        # @type Confidence: Float
        # @param Enabled: 是否启用
        # @type Enabled: Boolean
        # @param TopN: 返回前 N 条
        # @type TopN: Integer

        attr_accessor :Confidence, :Enabled, :TopN

        def initialize(confidence=nil, enabled=nil, topn=nil)
          @Confidence = confidence
          @Enabled = enabled
          @TopN = topn
        end

        def deserialize(params)
          @Confidence = params['Confidence']
          @Enabled = params['Enabled']
          @TopN = params['TopN']
        end
      end

      # QA 分片高亮信息
      class QASegmentHighlight < TencentCloud::Common::AbstractModel
        # @param EndPos: <p>高亮结束位置</p>
        # @type EndPos: String
        # @param StartPos: <p>高亮起始位置</p>
        # @type StartPos: String

        attr_accessor :EndPos, :StartPos

        def initialize(endpos=nil, startpos=nil)
          @EndPos = endpos
          @StartPos = startpos
        end

        def deserialize(params)
          @EndPos = params['EndPos']
          @StartPos = params['StartPos']
        end
      end

      # QA 来源与关联文档信息
      class QASourceInfo < TencentCloud::Common::AbstractModel
        # @param DocEffectiveDomain: <p>关联文档的生效作用域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_UNKNOWN</td><td>0</td><td></td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_NONE</td><td>1</td><td>停用</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_DEV</td><td>2</td><td>仅开发域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_RELEASE</td><td>3</td><td>仅发布域</td></tr><tr><td>KNOWLEDGE_EFFECTIVE_DOMAIN_ALL</td><td>4</td><td>全域</td></tr></tbody></table></p>
        # @type DocEffectiveDomain: Integer
        # @param DocId: <p>关联文档 ID</p>
        # @type DocId: String
        # @param FileName: <p>关联文档名称</p>
        # @type FileName: String
        # @param FileType: <p>关联文档类型</p>
        # @type FileType: String
        # @param SourceDesc: <p>来源描述</p>
        # @type SourceDesc: String
        # @param SourceType: <p>来源类型：1=文档生成，2=批量导入，3=手动录入<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>QA_SOURCE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>QA_SOURCE_TYPE_DOC</td><td>1</td><td>文档生成</td></tr><tr><td>QA_SOURCE_TYPE_BATCH_IMPORT</td><td>2</td><td>批量导入</td></tr><tr><td>QA_SOURCE_TYPE_MANUAL</td><td>3</td><td>手动录入</td></tr></tbody></table></p>
        # @type SourceType: Integer

        attr_accessor :DocEffectiveDomain, :DocId, :FileName, :FileType, :SourceDesc, :SourceType

        def initialize(doceffectivedomain=nil, docid=nil, filename=nil, filetype=nil, sourcedesc=nil, sourcetype=nil)
          @DocEffectiveDomain = doceffectivedomain
          @DocId = docid
          @FileName = filename
          @FileType = filetype
          @SourceDesc = sourcedesc
          @SourceType = sourcetype
        end

        def deserialize(params)
          @DocEffectiveDomain = params['DocEffectiveDomain']
          @DocId = params['DocId']
          @FileName = params['FileName']
          @FileType = params['FileType']
          @SourceDesc = params['SourceDesc']
          @SourceType = params['SourceType']
        end
      end

      # QA 摘要信息
      class QASummary < TencentCloud::Common::AbstractModel
        # @param CategoryPath: <p>所属分类路径（包含分类 ID、从根节点开始的分类 ID 路径和分类名称路径）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CategoryPath: :class:`Tencentcloud::Adp.v20260520.models.CategoryPath`
        # @param KnowledgeScope: <p>知识生效范围</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KnowledgeScope: :class:`Tencentcloud::Adp.v20260520.models.KnowledgeScope`
        # @param Lifecycle: <p>生命周期信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Lifecycle: :class:`Tencentcloud::Adp.v20260520.models.QALifecycle`
        # @param Metadata: <p>元信息（问题/答案/大小统计）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metadata: :class:`Tencentcloud::Adp.v20260520.models.QAMetadata`
        # @param OperatorInfo: <p>操作者信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperatorInfo: :class:`Tencentcloud::Adp.v20260520.models.QAOperator`
        # @param QaId: <p>QA ID</p>
        # @type QaId: String
        # @param SimilarQuestion: <p>相似问统计</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SimilarQuestion: :class:`Tencentcloud::Adp.v20260520.models.SimilarQuestionStat`
        # @param SourceInfo: <p>来源信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceInfo: :class:`Tencentcloud::Adp.v20260520.models.QASourceInfo`

        attr_accessor :CategoryPath, :KnowledgeScope, :Lifecycle, :Metadata, :OperatorInfo, :QaId, :SimilarQuestion, :SourceInfo

        def initialize(categorypath=nil, knowledgescope=nil, lifecycle=nil, metadata=nil, operatorinfo=nil, qaid=nil, similarquestion=nil, sourceinfo=nil)
          @CategoryPath = categorypath
          @KnowledgeScope = knowledgescope
          @Lifecycle = lifecycle
          @Metadata = metadata
          @OperatorInfo = operatorinfo
          @QaId = qaid
          @SimilarQuestion = similarquestion
          @SourceInfo = sourceinfo
        end

        def deserialize(params)
          unless params['CategoryPath'].nil?
            @CategoryPath = CategoryPath.new
            @CategoryPath.deserialize(params['CategoryPath'])
          end
          unless params['KnowledgeScope'].nil?
            @KnowledgeScope = KnowledgeScope.new
            @KnowledgeScope.deserialize(params['KnowledgeScope'])
          end
          unless params['Lifecycle'].nil?
            @Lifecycle = QALifecycle.new
            @Lifecycle.deserialize(params['Lifecycle'])
          end
          unless params['Metadata'].nil?
            @Metadata = QAMetadata.new
            @Metadata.deserialize(params['Metadata'])
          end
          unless params['OperatorInfo'].nil?
            @OperatorInfo = QAOperator.new
            @OperatorInfo.deserialize(params['OperatorInfo'])
          end
          @QaId = params['QaId']
          unless params['SimilarQuestion'].nil?
            @SimilarQuestion = SimilarQuestionStat.new
            @SimilarQuestion.deserialize(params['SimilarQuestion'])
          end
          unless params['SourceInfo'].nil?
            @SourceInfo = QASourceInfo.new
            @SourceInfo.deserialize(params['SourceInfo'])
          end
        end
      end

      # ReadMCPResource请求参数结构体
      class ReadMCPResourceRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>能力边界：一次请求只能读该 plugin 的资源</p>
        # @type PluginId: String
        # @param ThreadId: <p>agent-exec 侧 thread</p>
        # @type ThreadId: String
        # @param Uri: <p>资源 URI，来源 tool 的 _meta.ui.resourceUri</p>
        # @type Uri: String

        attr_accessor :PluginId, :ThreadId, :Uri

        def initialize(pluginid=nil, threadid=nil, uri=nil)
          @PluginId = pluginid
          @ThreadId = threadid
          @Uri = uri
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @ThreadId = params['ThreadId']
          @Uri = params['Uri']
        end
      end

      # ReadMCPResource返回参数结构体
      class ReadMCPResourceResponse < TencentCloud::Common::AbstractModel
        # @param Contents: <p>MCP resources/read 返回的资源内容</p>
        # @type Contents: Array
        # @param ResourceMeta: <p>JSON：Resource 的 _meta 原文，MCP App 场景 Host 依据 ui.csp 强制 CSP 策略</p>
        # @type ResourceMeta: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Contents, :ResourceMeta, :RequestId

        def initialize(contents=nil, resourcemeta=nil, requestid=nil)
          @Contents = contents
          @ResourceMeta = resourcemeta
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Contents'].nil?
            @Contents = []
            params['Contents'].each do |i|
              mcpresourcecontents_tmp = MCPResourceContents.new
              mcpresourcecontents_tmp.deserialize(i)
              @Contents << mcpresourcecontents_tmp
            end
          end
          @ResourceMeta = params['ResourceMeta']
          @RequestId = params['RequestId']
        end
      end

      # 引用的来源应用详情
      class ReferenceAppDetail < TencentCloud::Common::AbstractModel
        # @param Name: <p>来源应用当前名称</p>
        # @type Name: String
        # @param AppMode: <p>来源应用模式</p><p>枚举值：</p><ul><li>1： 标准模式</li><li>2： Multi-Agent模式</li><li>3： 单工作流模式</li><li>4： Claw模式</li></ul>
        # @type AppMode: Integer
        # @param MainAgentName: <p>主 Agent 名称</p>
        # @type MainAgentName: String
        # @param SubAgentNameList: <p>子 Agent 名称列表</p>
        # @type SubAgentNameList: Array
        # @param Creator: <p>来源应用创建人</p>
        # @type Creator: String
        # @param UpdateTime: <p>来源应用修改时间</p>
        # @type UpdateTime: String

        attr_accessor :Name, :AppMode, :MainAgentName, :SubAgentNameList, :Creator, :UpdateTime

        def initialize(name=nil, appmode=nil, mainagentname=nil, subagentnamelist=nil, creator=nil, updatetime=nil)
          @Name = name
          @AppMode = appmode
          @MainAgentName = mainagentname
          @SubAgentNameList = subagentnamelist
          @Creator = creator
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Name = params['Name']
          @AppMode = params['AppMode']
          @MainAgentName = params['MainAgentName']
          @SubAgentNameList = params['SubAgentNameList']
          @Creator = params['Creator']
          @UpdateTime = params['UpdateTime']
        end
      end

      # [数据结构定义] 发布记录
      class ReleaseRecord < TencentCloud::Common::AbstractModel
        # @param CanExport: 是否可导出
        # @type CanExport: Boolean
        # @param CanRollback: 是否可回滚
        # @type CanRollback: Boolean
        # @param Description: 发布描述
        # @type Description: String
        # @param FailCount: 发布失败数
        # @type FailCount: Integer
        # @param Reason: 失败原因
        # @type Reason: String
        # @param ReleaseId: 发布ID
        # @type ReleaseId: String
        # @param ReleaseVersion: 发布版本
        # @type ReleaseVersion: String
        # @param Status: 发布状态。枚举值: 1:待发布, 2:发布中, 3:发布成功, 4:发布失败, 5:审核中, 6:审核成功, 7:审核失败, 8:发布成功回调处理中, 9:发布暂停, 10:申诉审核中, 11:申诉审核通过, 12:申诉审核不通过
        # @type Status: Integer
        # @param StatusDescription: 状态描述
        # @type StatusDescription: String
        # @param SuccessCount: 发布成功数
        # @type SuccessCount: Integer
        # @param UpdateTime: 更新时间 (Unix时间戳,秒级)
        # @type UpdateTime: String
        # @param Updater: 发布人
        # @type Updater: String
        # @param CompareMode: 对比模式(创建时固化)。枚举值: 0:老版配置对比: 读 t_release_config, 调用 DescribeReleasePreviewList, 1:结构化对比: 读结构化快照, 调用 DescribeReleaseShapePreview
        # @type CompareMode: Integer

        attr_accessor :CanExport, :CanRollback, :Description, :FailCount, :Reason, :ReleaseId, :ReleaseVersion, :Status, :StatusDescription, :SuccessCount, :UpdateTime, :Updater, :CompareMode

        def initialize(canexport=nil, canrollback=nil, description=nil, failcount=nil, reason=nil, releaseid=nil, releaseversion=nil, status=nil, statusdescription=nil, successcount=nil, updatetime=nil, updater=nil, comparemode=nil)
          @CanExport = canexport
          @CanRollback = canrollback
          @Description = description
          @FailCount = failcount
          @Reason = reason
          @ReleaseId = releaseid
          @ReleaseVersion = releaseversion
          @Status = status
          @StatusDescription = statusdescription
          @SuccessCount = successcount
          @UpdateTime = updatetime
          @Updater = updater
          @CompareMode = comparemode
        end

        def deserialize(params)
          @CanExport = params['CanExport']
          @CanRollback = params['CanRollback']
          @Description = params['Description']
          @FailCount = params['FailCount']
          @Reason = params['Reason']
          @ReleaseId = params['ReleaseId']
          @ReleaseVersion = params['ReleaseVersion']
          @Status = params['Status']
          @StatusDescription = params['StatusDescription']
          @SuccessCount = params['SuccessCount']
          @UpdateTime = params['UpdateTime']
          @Updater = params['Updater']
          @CompareMode = params['CompareMode']
        end
      end

      # ReleaseSkill请求参数结构体
      class ReleaseSkillRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>SkillId</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param VersionId: <p>版本ID</p>
        # @type VersionId: String

        attr_accessor :SkillId, :SpaceId, :VersionId

        def initialize(skillid=nil, spaceid=nil, versionid=nil)
          @SkillId = skillid
          @SpaceId = spaceid
          @VersionId = versionid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
          @VersionId = params['VersionId']
        end
      end

      # ReleaseSkill返回参数结构体
      class ReleaseSkillResponse < TencentCloud::Common::AbstractModel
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

      # 发布摘要信息
      class ReleaseSummary < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间 (Unix时间戳,秒级)</p>
        # @type CreateTime: String
        # @param Description: <p>发布描述</p>
        # @type Description: String
        # @param ReleaseId: <p>发布ID</p>
        # @type ReleaseId: String
        # @param Status: <p>发布状态。枚举值: 1:待发布, 2:发布中, 3:发布成功, 4:发布失败, 5:审核中, 6:审核成功, 7:审核失败, 8:发布成功回调处理中, 9:发布暂停, 10:申诉审核中, 11:申诉审核通过, 12:申诉审核不通过</p>
        # @type Status: Integer
        # @param StatusDescription: <p>状态描述</p>
        # @type StatusDescription: String
        # @param AppShareAccessControl: <p>应用分享访问控制</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppShareAccessControl: :class:`Tencentcloud::Adp.v20260520.models.AppShareAccessControl`
        # @param ChannelIdList: <p>发布渠道ID列表</p>
        # @type ChannelIdList: Array
        # @param CorpShareConfig: <p>企业共享配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CorpShareConfig: :class:`Tencentcloud::Adp.v20260520.models.CorpShareConfig`
        # @param PortalShareConfig: <p>portal配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PortalShareConfig: :class:`Tencentcloud::Adp.v20260520.models.PortalShareConfig`
        # @param A2AConfig: <p>A2A配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type A2AConfig: :class:`Tencentcloud::Adp.v20260520.models.A2AConfig`

        attr_accessor :CreateTime, :Description, :ReleaseId, :Status, :StatusDescription, :AppShareAccessControl, :ChannelIdList, :CorpShareConfig, :PortalShareConfig, :A2AConfig

        def initialize(createtime=nil, description=nil, releaseid=nil, status=nil, statusdescription=nil, appshareaccesscontrol=nil, channelidlist=nil, corpshareconfig=nil, portalshareconfig=nil, a2aconfig=nil)
          @CreateTime = createtime
          @Description = description
          @ReleaseId = releaseid
          @Status = status
          @StatusDescription = statusdescription
          @AppShareAccessControl = appshareaccesscontrol
          @ChannelIdList = channelidlist
          @CorpShareConfig = corpshareconfig
          @PortalShareConfig = portalshareconfig
          @A2AConfig = a2aconfig
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @Description = params['Description']
          @ReleaseId = params['ReleaseId']
          @Status = params['Status']
          @StatusDescription = params['StatusDescription']
          unless params['AppShareAccessControl'].nil?
            @AppShareAccessControl = AppShareAccessControl.new
            @AppShareAccessControl.deserialize(params['AppShareAccessControl'])
          end
          @ChannelIdList = params['ChannelIdList']
          unless params['CorpShareConfig'].nil?
            @CorpShareConfig = CorpShareConfig.new
            @CorpShareConfig.deserialize(params['CorpShareConfig'])
          end
          unless params['PortalShareConfig'].nil?
            @PortalShareConfig = PortalShareConfig.new
            @PortalShareConfig.deserialize(params['PortalShareConfig'])
          end
          unless params['A2AConfig'].nil?
            @A2AConfig = A2AConfig.new
            @A2AConfig.deserialize(params['A2AConfig'])
          end
        end
      end

      # 回复内容的详情
      class ReplyContent < TencentCloud::Common::AbstractModel
        # @param Type: <p>消息内容类型<br>text：文本<br>image：图片<br>file：文件<br>option_cards：选项卡<br>custom_params：用户自定义业务参数<br>sandbox：云桌面<br>custom_variables：自定义输入参数<br>web_search: 网页搜索内容<br>file_collection：文件收集信息<br>widget：widget信息<br>widget_action：用户端widget动作信息</p>
        # @type Type: String
        # @param Text: <p>文本内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Text: String
        # @param OptionCardList: <p>选项卡信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OptionCardList: Array
        # @param FileCollection: <p>文件收集信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileCollection: :class:`Tencentcloud::Adp.v20260520.models.ConversationFileCollection`
        # @param Widget: <p>Widget信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Widget: :class:`Tencentcloud::Adp.v20260520.models.ConversationWidget`

        attr_accessor :Type, :Text, :OptionCardList, :FileCollection, :Widget

        def initialize(type=nil, text=nil, optioncardlist=nil, filecollection=nil, widget=nil)
          @Type = type
          @Text = text
          @OptionCardList = optioncardlist
          @FileCollection = filecollection
          @Widget = widget
        end

        def deserialize(params)
          @Type = params['Type']
          @Text = params['Text']
          @OptionCardList = params['OptionCardList']
          unless params['FileCollection'].nil?
            @FileCollection = ConversationFileCollection.new
            @FileCollection.deserialize(params['FileCollection'])
          end
          unless params['Widget'].nil?
            @Widget = ConversationWidget.new
            @Widget.deserialize(params['Widget'])
          end
        end
      end

      # 回复消息
      class ReplyMessage < TencentCloud::Common::AbstractModel
        # @param ContentList: 消息数组，包含多个消息对象
        # @type ContentList: Array

        attr_accessor :ContentList

        def initialize(contentlist=nil)
          @ContentList = contentlist
        end

        def deserialize(params)
          unless params['ContentList'].nil?
            @ContentList = []
            params['ContentList'].each do |i|
              replycontent_tmp = ReplyContent.new
              replycontent_tmp.deserialize(i)
              @ContentList << replycontent_tmp
            end
          end
        end
      end

      # RequestParam
      class RequestParam < TencentCloud::Common::AbstractModel
        # @param AnyOf: <p>AnyOf类型的参数</p>
        # @type AnyOf: Array
        # @param DefaultValue: <p>默认值</p>
        # @type DefaultValue: String
        # @param Description: <p>参数描述</p>
        # @type Description: String
        # @param IsGlobalHidden: <p>全局隐藏不可见（区别于Agent场景的agent_hidden），true-全局隐藏不可见，false-可见</p>
        # @type IsGlobalHidden: Boolean
        # @param IsRequired: <p>是否必选</p>
        # @type IsRequired: Boolean
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param OneOf: <p>OneOf类型的参数</p>
        # @type OneOf: Array
        # @param SubParams: <p>子参数,ParamType 是OBJECT 或 ARRAY&lt;&gt;类型有用</p>
        # @type SubParams: Array
        # @param Type: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>PARAM_TYPE_STRING</td><td>0</td><td>字符串</td></tr><tr><td>PARAM_TYPE_INT</td><td>1</td><td>整数</td></tr><tr><td>PARAM_TYPE_FLOAT</td><td>2</td><td>浮点数</td></tr><tr><td>PARAM_TYPE_BOOL</td><td>3</td><td>布尔值</td></tr><tr><td>PARAM_TYPE_OBJECT</td><td>4</td><td>对象</td></tr><tr><td>PARAM_TYPE_ARRAY_STRING</td><td>5</td><td>字符串数组</td></tr><tr><td>PARAM_TYPE_ARRAY_INT</td><td>6</td><td>整数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_FLOAT</td><td>7</td><td>浮点数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_BOOL</td><td>8</td><td>布尔值数组</td></tr><tr><td>PARAM_TYPE_ARRAY_OBJECT</td><td>9</td><td>对象数组</td></tr><tr><td>PARAM_TYPE_ARRAY_ARRAY</td><td>20</td><td>数组嵌套</td></tr><tr><td>PARAM_TYPE_NULL</td><td>99</td><td>空值</td></tr><tr><td>PARAM_TYPE_UNSPECIFIED</td><td>100</td><td>未指定类型，用于OneOf和AnyOf场景</td></tr></tbody></table>
        # @type Type: Integer
        # @param DefaultValueConfig: <p>默认值配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultValueConfig: :class:`Tencentcloud::Adp.v20260520.models.ParamValueConfig`

        attr_accessor :AnyOf, :DefaultValue, :Description, :IsGlobalHidden, :IsRequired, :Name, :OneOf, :SubParams, :Type, :DefaultValueConfig

        def initialize(anyof=nil, defaultvalue=nil, description=nil, isglobalhidden=nil, isrequired=nil, name=nil, oneof=nil, subparams=nil, type=nil, defaultvalueconfig=nil)
          @AnyOf = anyof
          @DefaultValue = defaultvalue
          @Description = description
          @IsGlobalHidden = isglobalhidden
          @IsRequired = isrequired
          @Name = name
          @OneOf = oneof
          @SubParams = subparams
          @Type = type
          @DefaultValueConfig = defaultvalueconfig
        end

        def deserialize(params)
          unless params['AnyOf'].nil?
            @AnyOf = []
            params['AnyOf'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @AnyOf << requestparam_tmp
            end
          end
          @DefaultValue = params['DefaultValue']
          @Description = params['Description']
          @IsGlobalHidden = params['IsGlobalHidden']
          @IsRequired = params['IsRequired']
          @Name = params['Name']
          unless params['OneOf'].nil?
            @OneOf = []
            params['OneOf'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @OneOf << requestparam_tmp
            end
          end
          unless params['SubParams'].nil?
            @SubParams = []
            params['SubParams'].each do |i|
              requestparam_tmp = RequestParam.new
              requestparam_tmp.deserialize(i)
              @SubParams << requestparam_tmp
            end
          end
          @Type = params['Type']
          unless params['DefaultValueConfig'].nil?
            @DefaultValueConfig = ParamValueConfig.new
            @DefaultValueConfig.deserialize(params['DefaultValueConfig'])
          end
        end
      end

      # 重排配置
      class RerankConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用
        # @type Enabled: Boolean
        # @param ModelName: 模型名称
        # @type ModelName: String

        attr_accessor :Enabled, :ModelName

        def initialize(enabled=nil, modelname=nil)
          @Enabled = enabled
          @ModelName = modelname
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @ModelName = params['ModelName']
        end
      end

      # ResetConversation请求参数结构体
      class ResetConversationRequest < TencentCloud::Common::AbstractModel
        # @param ConversationId: <p>会话 ID</p>
        # @type ConversationId: String
        # @param Type: <p>会话类型 枚举值: 0-CONVERSATION_TYPE_UNSPECIFIED(未指定；列表查询时表示全部), 1-CONVERSATION_TYPE_VISITOR(访客端体验), 2-CONVERSATION_TYPE_EVALUATION(评测), 5-CONVERSATION_TYPE_API(API 接入), 10-CONVERSATION_TYPE_WORKFLOW(工作流调试), 20-CONVERSATION_TYPE_SHARE(分享链接)</p>
        # @type Type: Integer
        # @param AppKey: <p>Type=CONVERSATION_TYPE_API 时必填，应用密钥</p>
        # @type AppKey: String
        # @param LoginSubAccountUin: <p>子用户Uin</p>
        # @type LoginSubAccountUin: String
        # @param LoginUin: <p>主用户Uin</p>
        # @type LoginUin: String
        # @param ShareCode: <p>Type=CONVERSATION_TYPE_SHARE 时必填，分享码</p>
        # @type ShareCode: String
        # @param UserId: <p>Type=CONVERSATION_TYPE_API 时必填，访客ID</p>
        # @type UserId: String

        attr_accessor :ConversationId, :Type, :AppKey, :LoginSubAccountUin, :LoginUin, :ShareCode, :UserId

        def initialize(conversationid=nil, type=nil, appkey=nil, loginsubaccountuin=nil, loginuin=nil, sharecode=nil, userid=nil)
          @ConversationId = conversationid
          @Type = type
          @AppKey = appkey
          @LoginSubAccountUin = loginsubaccountuin
          @LoginUin = loginuin
          @ShareCode = sharecode
          @UserId = userid
        end

        def deserialize(params)
          @ConversationId = params['ConversationId']
          @Type = params['Type']
          @AppKey = params['AppKey']
          @LoginSubAccountUin = params['LoginSubAccountUin']
          @LoginUin = params['LoginUin']
          @ShareCode = params['ShareCode']
          @UserId = params['UserId']
        end
      end

      # ResetConversation返回参数结构体
      class ResetConversationResponse < TencentCloud::Common::AbstractModel
        # @param ResetTime: <p>重置时间，单位为ms</p>
        # @type ResetTime: String
        # @param ResetThroughRecordId: <p>重置前的最后一条记录的recordId</p>
        # @type ResetThroughRecordId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResetTime, :ResetThroughRecordId, :RequestId

        def initialize(resettime=nil, resetthroughrecordid=nil, requestid=nil)
          @ResetTime = resettime
          @ResetThroughRecordId = resetthroughrecordid
          @RequestId = requestid
        end

        def deserialize(params)
          @ResetTime = params['ResetTime']
          @ResetThroughRecordId = params['ResetThroughRecordId']
          @RequestId = params['RequestId']
        end
      end

      # 单项消耗计量
      class ResourceConsumption < TencentCloud::Common::AbstractModel
        # @param Label: <p>功能标签，PLATFORM 场景取 PlatformBizType 枚举名称；MODEL/PLUGIN 场景为空</p>
        # @type Label: String
        # @param Unit: <p>消耗计量单位</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>DOSAGE_UNIT_TOKEN</td><td>0</td><td>token（默认）</td></tr><tr><td>DOSAGE_UNIT_PAGE_COUNT</td><td>1</td><td>page_count（页数）</td></tr><tr><td>DOSAGE_UNIT_TIMES</td><td>2</td><td>times（次数）</td></tr><tr><td>DOSAGE_UNIT_SECOND</td><td>3</td><td>second（秒）</td></tr><tr><td>DOSAGE_UNIT_ITEM</td><td>4</td><td>item（条）</td></tr><tr><td>DOSAGE_UNIT_SHEET</td><td>5</td><td>sheet（张）</td></tr><tr><td>DOSAGE_UNIT_CHARACTER</td><td>6</td><td>character（字符）</td></tr><tr><td>DOSAGE_UNIT_GB</td><td>7</td><td>GB</td></tr><tr><td>DOSAGE_UNIT_NUMBER</td><td>8</td><td>number（个数）</td></tr><tr><td>DOSAGE_UNIT_MILL_SECOND</td><td>9</td><td>mill_second（毫秒）</td></tr></tbody></table>
        # @type Unit: Integer
        # @param Value: <p>消耗数值</p>
        # @type Value: Float

        attr_accessor :Label, :Unit, :Value

        def initialize(label=nil, unit=nil, value=nil)
          @Label = label
          @Unit = unit
          @Value = value
        end

        def deserialize(params)
          @Label = params['Label']
          @Unit = params['Unit']
          @Value = params['Value']
        end
      end

      # 计费套餐包用量信息
      class ResourcePackageInfo < TencentCloud::Common::AbstractModel
        # @param PackageType: <p>套餐类型</p><p>枚举值：</p><ul><li>1： 免费版</li><li>2： 专业版</li><li>3： 企业版</li></ul>
        # @type PackageType: Integer
        # @param ResourceTotal: <p>资源包总量</p>
        # @type ResourceTotal: Integer
        # @param ResourceUsage: <p>资源包用量</p>
        # @type ResourceUsage: Float
        # @param KnowledgeCapacity: <p>知识库容量</p>
        # @type KnowledgeCapacity: Float
        # @param KnowledgeUsage: <p>知识库用量</p>
        # @type KnowledgeUsage: Float
        # @param ResourceStatus: <p>资源包状态</p><p>枚举值：</p><ul><li>1： 正常</li><li>3： 已到期</li><li>4： 即将到期</li></ul>
        # @type ResourceStatus: Integer
        # @param CloudDiskCapacity: <p>云盘容量</p><p>单位：GB</p>
        # @type CloudDiskCapacity: Float
        # @param CloudDiskUsage: <p>云盘用量</p><p>单位：GB</p>
        # @type CloudDiskUsage: Float

        attr_accessor :PackageType, :ResourceTotal, :ResourceUsage, :KnowledgeCapacity, :KnowledgeUsage, :ResourceStatus, :CloudDiskCapacity, :CloudDiskUsage

        def initialize(packagetype=nil, resourcetotal=nil, resourceusage=nil, knowledgecapacity=nil, knowledgeusage=nil, resourcestatus=nil, clouddiskcapacity=nil, clouddiskusage=nil)
          @PackageType = packagetype
          @ResourceTotal = resourcetotal
          @ResourceUsage = resourceusage
          @KnowledgeCapacity = knowledgecapacity
          @KnowledgeUsage = knowledgeusage
          @ResourceStatus = resourcestatus
          @CloudDiskCapacity = clouddiskcapacity
          @CloudDiskUsage = clouddiskusage
        end

        def deserialize(params)
          @PackageType = params['PackageType']
          @ResourceTotal = params['ResourceTotal']
          @ResourceUsage = params['ResourceUsage']
          @KnowledgeCapacity = params['KnowledgeCapacity']
          @KnowledgeUsage = params['KnowledgeUsage']
          @ResourceStatus = params['ResourceStatus']
          @CloudDiskCapacity = params['CloudDiskCapacity']
          @CloudDiskUsage = params['CloudDiskUsage']
        end
      end

      # 单项计费资源的配额与用量
      class ResourceUsage < TencentCloud::Common::AbstractModel
        # @param ExpiringQuota: <p>最近7天即将到期的额度</p><p>单位：无</p><p>默认值：0</p>
        # @type ExpiringQuota: Float
        # @param Quota: <p>配额上限；未购买时为 0；IsUnlimited 为 true 时该值无意义</p>
        # @type Quota: Float
        # @param Unit: <p>计量单位，同时决定 Quota/Used 的取值范围；枚举值：RESOURCE_UNIT_COUNT(1) 个、RESOURCE_UNIT_BYTE(2) 字节、RESOURCE_UNIT_PU(3) PU（仅此单位允许小数）、RESOURCE_UNIT_QPM(4) 次/分钟、RESOURCE_UNIT_TPM(5) token/分钟、RESOURCE_UNIT_CONCURRENCY(6) 并发路数、RESOURCE_UNIT_COMPUTE_UNIT(7) 计算单元</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>RESOURCE_UNIT_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>RESOURCE_UNIT_COUNT</td><td>1</td><td>个（成员、空间、应用、共享知识库数量等）</td></tr><tr><td>RESOURCE_UNIT_BYTE</td><td>2</td><td>字节（知识库容量、云盘容量）</td></tr><tr><td>RESOURCE_UNIT_PU</td><td>3</td><td>PU</td></tr><tr><td>RESOURCE_UNIT_QPM</td><td>4</td><td>次/分钟（应用接口 QPM）</td></tr><tr><td>RESOURCE_UNIT_TPM</td><td>5</td><td>token/分钟（专属 TPM）</td></tr><tr><td>RESOURCE_UNIT_CONCURRENCY</td><td>6</td><td>并发路数（专属并发）</td></tr><tr><td>RESOURCE_UNIT_COMPUTE_UNIT</td><td>7</td><td>计算单元（专属算力）</td></tr></tbody></table>
        # @type Unit: Integer
        # @param Used: <p>已用量；规格型资源（专属并发/专属 TPM/专属算力/应用接口 QPM）无用量概念，恒为 -1</p>
        # @type Used: Float
        # @param ResourceType: <p>计费资源类型</p><p>枚举值：</p><ul><li>1： 套餐包</li><li>2： PU（资源包 PU / PU 扩容包）</li><li>3： 空间数量（工作空间扩容包）</li><li>4： 成员数量（坐席包，基础账号）</li><li>5： 知识库存储容量（知识库扩容包）</li><li>6： 共享知识库数量（知识库数量扩容包）</li><li>7： 应用数量（应用数量扩容包）</li><li>8：  云盘存储容量（云盘容量扩容包）</li><li>9： 应用接口 QPM（应用接口 QPM 并发扩容包）</li><li>10： 专属并发（规格型，无用量）</li><li>11：  专属 TPM（规格型，无用量）</li><li>12： 专属算力/计算单元（规格型，无用量）</li></ul>
        # @type ResourceType: Integer
        # @param SendQuota: <p>赠送额度</p><p>单位：无</p><p>默认值：0</p><p>单位：无</p>
        # @type SendQuota: Float
        # @param PlanQuota: <p>套餐包额度</p><p>单位：无</p><p>默认值：0</p>
        # @type PlanQuota: Float

        attr_accessor :ExpiringQuota, :Quota, :Unit, :Used, :ResourceType, :SendQuota, :PlanQuota

        def initialize(expiringquota=nil, quota=nil, unit=nil, used=nil, resourcetype=nil, sendquota=nil, planquota=nil)
          @ExpiringQuota = expiringquota
          @Quota = quota
          @Unit = unit
          @Used = used
          @ResourceType = resourcetype
          @SendQuota = sendquota
          @PlanQuota = planquota
        end

        def deserialize(params)
          @ExpiringQuota = params['ExpiringQuota']
          @Quota = params['Quota']
          @Unit = params['Unit']
          @Used = params['Used']
          @ResourceType = params['ResourceType']
          @SendQuota = params['SendQuota']
          @PlanQuota = params['PlanQuota']
        end
      end

      # ResponseParam
      class ResponseParam < TencentCloud::Common::AbstractModel
        # @param Description: <p>变量描述</p>
        # @type Description: String
        # @param Name: <p>参数名称</p>
        # @type Name: String
        # @param RenderMode: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>OUTPUT_RENDER_REPLACE</td><td>0</td><td>覆盖（全量替换）</td></tr><tr><td>OUTPUT_RENDER_APPEND</td><td>1</td><td>增量追加</td></tr></tbody></table>
        # @type RenderMode: Integer
        # @param SubParams: <p>只对 OBJECT 或 ARRAY_OBJECT 类型有用</p>
        # @type SubParams: Array
        # @param Type: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>PARAM_TYPE_STRING</td><td>0</td><td>字符串</td></tr><tr><td>PARAM_TYPE_INT</td><td>1</td><td>整数</td></tr><tr><td>PARAM_TYPE_FLOAT</td><td>2</td><td>浮点数</td></tr><tr><td>PARAM_TYPE_BOOL</td><td>3</td><td>布尔值</td></tr><tr><td>PARAM_TYPE_OBJECT</td><td>4</td><td>对象</td></tr><tr><td>PARAM_TYPE_ARRAY_STRING</td><td>5</td><td>字符串数组</td></tr><tr><td>PARAM_TYPE_ARRAY_INT</td><td>6</td><td>整数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_FLOAT</td><td>7</td><td>浮点数数组</td></tr><tr><td>PARAM_TYPE_ARRAY_BOOL</td><td>8</td><td>布尔值数组</td></tr><tr><td>PARAM_TYPE_ARRAY_OBJECT</td><td>9</td><td>对象数组</td></tr><tr><td>PARAM_TYPE_ARRAY_ARRAY</td><td>20</td><td>数组嵌套</td></tr><tr><td>PARAM_TYPE_NULL</td><td>99</td><td>空值</td></tr><tr><td>PARAM_TYPE_UNSPECIFIED</td><td>100</td><td>未指定类型，用于OneOf和AnyOf场景</td></tr></tbody></table>
        # @type Type: Integer

        attr_accessor :Description, :Name, :RenderMode, :SubParams, :Type

        def initialize(description=nil, name=nil, rendermode=nil, subparams=nil, type=nil)
          @Description = description
          @Name = name
          @RenderMode = rendermode
          @SubParams = subparams
          @Type = type
        end

        def deserialize(params)
          @Description = params['Description']
          @Name = params['Name']
          @RenderMode = params['RenderMode']
          unless params['SubParams'].nil?
            @SubParams = []
            params['SubParams'].each do |i|
              responseparam_tmp = ResponseParam.new
              responseparam_tmp.deserialize(i)
              @SubParams << responseparam_tmp
            end
          end
          @Type = params['Type']
        end
      end

      # ResumeAppTrigger请求参数结构体
      class ResumeAppTriggerRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # ResumeAppTrigger返回参数结构体
      class ResumeAppTriggerResponse < TencentCloud::Common::AbstractModel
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

      # ResumeWorkflowRun请求参数结构体
      class ResumeWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param WorkflowRunId: <p>工作流运行实例ID</p>
        # @type WorkflowRunId: String
        # @param Query: <p>用户输入的内容</p>
        # @type Query: String
        # @param FileList: <p>文件信息</p>
        # @type FileList: Array

        attr_accessor :AppId, :WorkflowRunId, :Query, :FileList

        def initialize(appid=nil, workflowrunid=nil, query=nil, filelist=nil)
          @AppId = appid
          @WorkflowRunId = workflowrunid
          @Query = query
          @FileList = filelist
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkflowRunId = params['WorkflowRunId']
          @Query = params['Query']
          unless params['FileList'].nil?
            @FileList = []
            params['FileList'].each do |i|
              conversationfileinfo_tmp = ConversationFileInfo.new
              conversationfileinfo_tmp.deserialize(i)
              @FileList << conversationfileinfo_tmp
            end
          end
        end
      end

      # ResumeWorkflowRun返回参数结构体
      class ResumeWorkflowRunResponse < TencentCloud::Common::AbstractModel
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

      # 检索可选配置
      class RetrievalOption < TencentCloud::Common::AbstractModel
        # @param ExpirationAwareness: 时效性检索增强配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpirationAwareness: :class:`Tencentcloud::Adp.v20260520.models.ExpirationAwareness`
        # @param GraphRag: GraphRAG配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GraphRag: :class:`Tencentcloud::Adp.v20260520.models.GraphRAG`
        # @param TableEnhancement: 表格增强配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableEnhancement: :class:`Tencentcloud::Adp.v20260520.models.TableEnhancement`

        attr_accessor :ExpirationAwareness, :GraphRag, :TableEnhancement

        def initialize(expirationawareness=nil, graphrag=nil, tableenhancement=nil)
          @ExpirationAwareness = expirationawareness
          @GraphRag = graphrag
          @TableEnhancement = tableenhancement
        end

        def deserialize(params)
          unless params['ExpirationAwareness'].nil?
            @ExpirationAwareness = ExpirationAwareness.new
            @ExpirationAwareness.deserialize(params['ExpirationAwareness'])
          end
          unless params['GraphRag'].nil?
            @GraphRag = GraphRAG.new
            @GraphRag.deserialize(params['GraphRag'])
          end
          unless params['TableEnhancement'].nil?
            @TableEnhancement = TableEnhancement.new
            @TableEnhancement.deserialize(params['TableEnhancement'])
          end
        end
      end

      # RetryRelease请求参数结构体
      class RetryReleaseRequest < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String
        # @param ReleaseId: 发布任务ID
        # @type ReleaseId: String

        attr_accessor :AppId, :ReleaseId

        def initialize(appid=nil, releaseid=nil)
          @AppId = appid
          @ReleaseId = releaseid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ReleaseId = params['ReleaseId']
        end
      end

      # RetryRelease返回参数结构体
      class RetryReleaseResponse < TencentCloud::Common::AbstractModel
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

      # 角色配置
      class RoleConfig < TencentCloud::Common::AbstractModel
        # @param RoleDescription: 角色描述
        # @type RoleDescription: String

        attr_accessor :RoleDescription

        def initialize(roledescription=nil)
          @RoleDescription = roledescription
        end

        def deserialize(params)
          @RoleDescription = params['RoleDescription']
        end
      end

      # RollbackRelease请求参数结构体
      class RollbackReleaseRequest < TencentCloud::Common::AbstractModel
        # @param AppId: app_id
        # @type AppId: String
        # @param ReleaseId: release_id
        # @type ReleaseId: String

        attr_accessor :AppId, :ReleaseId

        def initialize(appid=nil, releaseid=nil)
          @AppId = appid
          @ReleaseId = releaseid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @ReleaseId = params['ReleaseId']
        end
      end

      # RollbackRelease返回参数结构体
      class RollbackReleaseResponse < TencentCloud::Common::AbstractModel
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

      # RunAppTriggerNow请求参数结构体
      class RunAppTriggerNowRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param TriggerId: <p>应用触发器ID</p>
        # @type TriggerId: String
        # @param UserId: <p>访客ID</p>
        # @type UserId: String

        attr_accessor :AppId, :Scope, :TriggerId, :UserId

        def initialize(appid=nil, scope=nil, triggerid=nil, userid=nil)
          @AppId = appid
          @Scope = scope
          @TriggerId = triggerid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @Scope = params['Scope']
          @TriggerId = params['TriggerId']
          @UserId = params['UserId']
        end
      end

      # RunAppTriggerNow返回参数结构体
      class RunAppTriggerNowResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>应用触发器实例ID</p>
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

      # SaveWorkflowDebugContext请求参数结构体
      class SaveWorkflowDebugContextRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param AppVariableValueList: <p>应用变量列表</p>
        # @type AppVariableValueList: Array
        # @param SessionId: <p>会话ID</p>
        # @type SessionId: String
        # @param UserId: <p>自定义用户ID</p>
        # @type UserId: String

        attr_accessor :AppId, :AppVariableValueList, :SessionId, :UserId

        def initialize(appid=nil, appvariablevaluelist=nil, sessionid=nil, userid=nil)
          @AppId = appid
          @AppVariableValueList = appvariablevaluelist
          @SessionId = sessionid
          @UserId = userid
        end

        def deserialize(params)
          @AppId = params['AppId']
          unless params['AppVariableValueList'].nil?
            @AppVariableValueList = []
            params['AppVariableValueList'].each do |i|
              appvariablevalue_tmp = AppVariableValue.new
              appvariablevalue_tmp.deserialize(i)
              @AppVariableValueList << appvariablevalue_tmp
            end
          end
          @SessionId = params['SessionId']
          @UserId = params['UserId']
        end
      end

      # SaveWorkflowDebugContext返回参数结构体
      class SaveWorkflowDebugContextResponse < TencentCloud::Common::AbstractModel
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

      # SaveWorkflowToolNodeOutput请求参数结构体
      class SaveWorkflowToolNodeOutputRequest < TencentCloud::Common::AbstractModel
        # @param CallbackToken: <p>回调Token</p><p>Request Header X-ADP-Callback-Token</p>
        # @type CallbackToken: String
        # @param Result: <p>回调结果</p>
        # @type Result: String

        attr_accessor :CallbackToken, :Result

        def initialize(callbacktoken=nil, result=nil)
          @CallbackToken = callbacktoken
          @Result = result
        end

        def deserialize(params)
          @CallbackToken = params['CallbackToken']
          @Result = params['Result']
        end
      end

      # SaveWorkflowToolNodeOutput返回参数结构体
      class SaveWorkflowToolNodeOutputResponse < TencentCloud::Common::AbstractModel
        # @param Code: <p>状态码</p><p>枚举值：</p><ul><li>0： 成功</li><li>1000： 失败</li></ul>
        # @type Code: Integer
        # @param Msg: <p>错误描述</p>
        # @type Msg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Code, :Msg, :RequestId

        def initialize(code=nil, msg=nil, requestid=nil)
          @Code = code
          @Msg = msg
          @RequestId = requestid
        end

        def deserialize(params)
          @Code = params['Code']
          @Msg = params['Msg']
          @RequestId = params['RequestId']
        end
      end

      # 检索高级配置
      class SearchAdvancedConfig < TencentCloud::Common::AbstractModel
        # @param FinalRerankConfig: <p>最终 rerank 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FinalRerankConfig: :class:`Tencentcloud::Adp.v20260520.models.FinalRerankConfig`
        # @param KbRetrievalList: <p>各知识库的检索配置</p>
        # @type KbRetrievalList: Array
        # @param KnowledgeType: <p>检索知识类型：1=文档和问答，2=拒答<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SEARCH_KNOWLEDGE_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SEARCH_KNOWLEDGE_TYPE_DOC_QA</td><td>1</td><td>文档和问答</td></tr><tr><td>SEARCH_KNOWLEDGE_TYPE_REJECTED_QUESTION</td><td>2</td><td>拒答</td></tr></tbody></table></p>
        # @type KnowledgeType: Integer
        # @param RecallCount: <p>最终返回结果数</p>
        # @type RecallCount: Integer
        # @param GraphDecomposeModel: <p>图谱问题分解模型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GraphDecomposeModel: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :FinalRerankConfig, :KbRetrievalList, :KnowledgeType, :RecallCount, :GraphDecomposeModel

        def initialize(finalrerankconfig=nil, kbretrievallist=nil, knowledgetype=nil, recallcount=nil, graphdecomposemodel=nil)
          @FinalRerankConfig = finalrerankconfig
          @KbRetrievalList = kbretrievallist
          @KnowledgeType = knowledgetype
          @RecallCount = recallcount
          @GraphDecomposeModel = graphdecomposemodel
        end

        def deserialize(params)
          unless params['FinalRerankConfig'].nil?
            @FinalRerankConfig = FinalRerankConfig.new
            @FinalRerankConfig.deserialize(params['FinalRerankConfig'])
          end
          unless params['KbRetrievalList'].nil?
            @KbRetrievalList = []
            params['KbRetrievalList'].each do |i|
              kbretrievalconfig_tmp = KBRetrievalConfig.new
              kbretrievalconfig_tmp.deserialize(i)
              @KbRetrievalList << kbretrievalconfig_tmp
            end
          end
          @KnowledgeType = params['KnowledgeType']
          @RecallCount = params['RecallCount']
          unless params['GraphDecomposeModel'].nil?
            @GraphDecomposeModel = ModelDetailInfo.new
            @GraphDecomposeModel.deserialize(params['GraphDecomposeModel'])
          end
        end
      end

      # 检索计费信息
      class SearchBilling < TencentCloud::Common::AbstractModel
        # @param BillingTagList: <p>计费标签列表</p>
        # @type BillingTagList: Array
        # @param FinanceSubBusinessType: <p>计费子业务类型</p>
        # @type FinanceSubBusinessType: String

        attr_accessor :BillingTagList, :FinanceSubBusinessType

        def initialize(billingtaglist=nil, financesubbusinesstype=nil)
          @BillingTagList = billingtaglist
          @FinanceSubBusinessType = financesubbusinesstype
        end

        def deserialize(params)
          unless params['BillingTagList'].nil?
            @BillingTagList = []
            params['BillingTagList'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @BillingTagList << kvpair_tmp
            end
          end
          @FinanceSubBusinessType = params['FinanceSubBusinessType']
        end
      end

      # 检索请求上下文信息
      class SearchContext < TencentCloud::Common::AbstractModel
        # @param CallSource: <p>请求来源<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>CALL_SOURCE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>CALL_SOURCE_RAG</td><td>1</td><td>标准模式</td></tr><tr><td>CALL_SOURCE_WORKFLOW</td><td>2</td><td>工作流</td></tr><tr><td>CALL_SOURCE_PLUGIN</td><td>3</td><td>插件</td></tr><tr><td>CALL_SOURCE_OPENCLAW</td><td>4</td><td>openclaw</td></tr><tr><td>CALL_SOURCE_RECALL_TEST</td><td>5</td><td>召回测试</td></tr><tr><td>CALL_SOURCE_RECALL_TEST_DIFF</td><td>6</td><td>召回测试在对比的场景，同样需要触发检索接口。区别这种case前端不需要更新最新配置。因为对比1，2，3 可能最后保存的是2</td></tr></tbody></table></p>
        # @type CallSource: Integer
        # @param Domain: <p>adp域：1=开发域，2=生产域<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>ADP_DOMAIN_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>ADP_DOMAIN_DEV</td><td>1</td><td>开发域</td></tr><tr><td>ADP_DOMAIN_PROD</td><td>2</td><td>生产域</td></tr></tbody></table></p>
        # @type Domain: Integer
        # @param VisitorId: <p>访客 ID</p>
        # @type VisitorId: String
        # @param SpaceId: <p>空间 ID</p>
        # @type SpaceId: String

        attr_accessor :CallSource, :Domain, :VisitorId, :SpaceId

        def initialize(callsource=nil, domain=nil, visitorid=nil, spaceid=nil)
          @CallSource = callsource
          @Domain = domain
          @VisitorId = visitorid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @CallSource = params['CallSource']
          @Domain = params['Domain']
          @VisitorId = params['VisitorId']
          @SpaceId = params['SpaceId']
        end
      end

      # 检索过滤
      class SearchFilter < TencentCloud::Common::AbstractModel
        # @param FilterType: 检索过滤类型<table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SEARCH_FILTER_TYPE_UNKNOWN</td><td>0</td><td></td></tr><tr><td>SEARCH_FILTER_TYPE_CUSTOMER_LABEL_VALUE</td><td>1</td><td>用户自定义标签值</td></tr><tr><td>SEARCH_FILTER_TYPE_CUSTOMER_LABEL_VALUE_ID</td><td>2</td><td>用户自定义标签值ID</td></tr><tr><td>SEARCH_FILTER_TYPE_DOC_ID</td><td>3</td><td>指定文档 ID 检索</td></tr><tr><td>SEARCH_FILTER_TYPE_DOC_CATEGORY_ID</td><td>4</td><td>指定文档分类 ID 检索</td></tr><tr><td>SEARCH_FILTER_TYPE_DB_TABLE_ID</td><td>5</td><td>指定数据库表 ID 检索</td></tr><tr><td>SEARCH_FILTER_TYPE_KB_SCHEMA_ID</td><td>6</td><td>指定知识库 schema ID</td></tr></table>
        # @type FilterType: Integer
        # @param FilterValueList: 过滤值列表，根据SearchFilterType取值1：传自定义标签值；2：传自定义标签值ID；3：传文档ID；4：传分类ID
        # @type FilterValueList: Array
        # @param LabelId: 用户自定义标签 ID
        # @type LabelId: String
        # @param LogicOp: 逻辑运算符：AND 或 OR<table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>LOGIC_OPR_NOOP</td><td>0</td><td></td></tr><tr><td>LOGIC_OPR_AND</td><td>1</td><td></td></tr><tr><td>LOGIC_OPR_OR</td><td>2</td><td></td></tr></table>
        # @type LogicOp: Integer
        # @param SearchFilterList: 嵌套检索过滤
        # @type SearchFilterList: Array

        attr_accessor :FilterType, :FilterValueList, :LabelId, :LogicOp, :SearchFilterList

        def initialize(filtertype=nil, filtervaluelist=nil, labelid=nil, logicop=nil, searchfilterlist=nil)
          @FilterType = filtertype
          @FilterValueList = filtervaluelist
          @LabelId = labelid
          @LogicOp = logicop
          @SearchFilterList = searchfilterlist
        end

        def deserialize(params)
          @FilterType = params['FilterType']
          @FilterValueList = params['FilterValueList']
          @LabelId = params['LabelId']
          @LogicOp = params['LogicOp']
          unless params['SearchFilterList'].nil?
            @SearchFilterList = []
            params['SearchFilterList'].each do |i|
              searchfilter_tmp = SearchFilter.new
              searchfilter_tmp.deserialize(i)
              @SearchFilterList << searchfilter_tmp
            end
          end
        end
      end

      # 检索过滤配置
      class SearchFilterConfig < TencentCloud::Common::AbstractModel
        # @param OnlyRetrievalSelectedLabel: 是否仅检索选中标签，true:仅检索带有选中标签的知识，false:同时检索带有选中标签和不带任何标签的知识
        # @type OnlyRetrievalSelectedLabel: Boolean
        # @param SearchFilter: 检索过滤
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SearchFilter: :class:`Tencentcloud::Adp.v20260520.models.SearchFilter`

        attr_accessor :OnlyRetrievalSelectedLabel, :SearchFilter

        def initialize(onlyretrievalselectedlabel=nil, searchfilter=nil)
          @OnlyRetrievalSelectedLabel = onlyretrievalselectedlabel
          @SearchFilter = searchfilter
        end

        def deserialize(params)
          @OnlyRetrievalSelectedLabel = params['OnlyRetrievalSelectedLabel']
          unless params['SearchFilter'].nil?
            @SearchFilter = SearchFilter.new
            @SearchFilter.deserialize(params['SearchFilter'])
          end
        end
      end

      # 检索输入
      class SearchInput < TencentCloud::Common::AbstractModel
        # @param ImageUrlList: <p>图片 URL 列表</p>
        # @type ImageUrlList: Array
        # @param Question: <p>问题</p>
        # @type Question: String
        # @param SubQuestionList: <p>拆解的子问题列表</p>
        # @type SubQuestionList: Array

        attr_accessor :ImageUrlList, :Question, :SubQuestionList

        def initialize(imageurllist=nil, question=nil, subquestionlist=nil)
          @ImageUrlList = imageurllist
          @Question = question
          @SubQuestionList = subquestionlist
        end

        def deserialize(params)
          @ImageUrlList = params['ImageUrlList']
          @Question = params['Question']
          @SubQuestionList = params['SubQuestionList']
        end
      end

      # SearchKnowledge请求参数结构体
      class SearchKnowledgeRequest < TencentCloud::Common::AbstractModel
        # @param AdvancedConfig: <p>检索高级配置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Adp.v20260520.models.SearchAdvancedConfig`
        # @param Input: <p>检索输入</p>
        # @type Input: :class:`Tencentcloud::Adp.v20260520.models.SearchInput`
        # @param Context: <p>检索上下文</p>
        # @type Context: :class:`Tencentcloud::Adp.v20260520.models.SearchContext`
        # @param SearchBilling: <p>计费信息</p>
        # @type SearchBilling: :class:`Tencentcloud::Adp.v20260520.models.SearchBilling`

        attr_accessor :AdvancedConfig, :Input, :Context, :SearchBilling

        def initialize(advancedconfig=nil, input=nil, context=nil, searchbilling=nil)
          @AdvancedConfig = advancedconfig
          @Input = input
          @Context = context
          @SearchBilling = searchbilling
        end

        def deserialize(params)
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = SearchAdvancedConfig.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          unless params['Input'].nil?
            @Input = SearchInput.new
            @Input.deserialize(params['Input'])
          end
          unless params['Context'].nil?
            @Context = SearchContext.new
            @Context.deserialize(params['Context'])
          end
          unless params['SearchBilling'].nil?
            @SearchBilling = SearchBilling.new
            @SearchBilling.deserialize(params['SearchBilling'])
          end
        end
      end

      # SearchKnowledge返回参数结构体
      class SearchKnowledgeResponse < TencentCloud::Common::AbstractModel
        # @param KnowledgeList: <p>检索结果列表</p>
        # @type KnowledgeList: Array
        # @param TokenUsageList: <p>消耗的 token 统计</p>
        # @type TokenUsageList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :KnowledgeList, :TokenUsageList, :RequestId

        def initialize(knowledgelist=nil, tokenusagelist=nil, requestid=nil)
          @KnowledgeList = knowledgelist
          @TokenUsageList = tokenusagelist
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['KnowledgeList'].nil?
            @KnowledgeList = []
            params['KnowledgeList'].each do |i|
              knowledgeresult_tmp = KnowledgeResult.new
              knowledgeresult_tmp.deserialize(i)
              @KnowledgeList << knowledgeresult_tmp
            end
          end
          unless params['TokenUsageList'].nil?
            @TokenUsageList = []
            params['TokenUsageList'].each do |i|
              tokenusage_tmp = TokenUsage.new
              tokenusage_tmp.deserialize(i)
              @TokenUsageList << tokenusage_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 搜索资源状态信息
      class SearchResourceStatusInfo < TencentCloud::Common::AbstractModel
        # @param ResourceStatus: 搜索资源状态: AVAILABLE(1)=资源可用, EXHAUSTED(2)=资源已用尽。枚举值: 1:资源可用, 2:资源已用尽
        # @type ResourceStatus: Integer

        attr_accessor :ResourceStatus

        def initialize(resourcestatus=nil)
          @ResourceStatus = resourcestatus
        end

        def deserialize(params)
          @ResourceStatus = params['ResourceStatus']
        end
      end

      # 检索结果负载
      class SearchResultPayload < TencentCloud::Common::AbstractModel
        # @param GraphData: <p>图谱附加信息（JSON 字符串）</p>
        # @type GraphData: String
        # @param ImageUrlList: <p>命中的图片 URL 列表</p>
        # @type ImageUrlList: Array
        # @param SheetInfo: <p>表格附加信息（JSON 字符串）</p>
        # @type SheetInfo: String

        attr_accessor :GraphData, :ImageUrlList, :SheetInfo

        def initialize(graphdata=nil, imageurllist=nil, sheetinfo=nil)
          @GraphData = graphdata
          @ImageUrlList = imageurllist
          @SheetInfo = sheetinfo
        end

        def deserialize(params)
          @GraphData = params['GraphData']
          @ImageUrlList = params['ImageUrlList']
          @SheetInfo = params['SheetInfo']
        end
      end

      # QA 相似问
      class SimilarQuestion < TencentCloud::Common::AbstractModel
        # @param Content: <p>相似问内容</p>
        # @type Content: String
        # @param IsAiGenerated: <p>是否 AI 生成</p>
        # @type IsAiGenerated: Boolean
        # @param SimilarQuestionId: <p>相似问 ID</p>
        # @type SimilarQuestionId: String

        attr_accessor :Content, :IsAiGenerated, :SimilarQuestionId

        def initialize(content=nil, isaigenerated=nil, similarquestionid=nil)
          @Content = content
          @IsAiGenerated = isaigenerated
          @SimilarQuestionId = similarquestionid
        end

        def deserialize(params)
          @Content = params['Content']
          @IsAiGenerated = params['IsAiGenerated']
          @SimilarQuestionId = params['SimilarQuestionId']
        end
      end

      # 相似问额外信息
      class SimilarQuestionExtra < TencentCloud::Common::AbstractModel
        # @param Content: <p>相似问文本内容</p>
        # @type Content: String
        # @param SimilarQuestionId: <p>相似问 ID</p>
        # @type SimilarQuestionId: String

        attr_accessor :Content, :SimilarQuestionId

        def initialize(content=nil, similarquestionid=nil)
          @Content = content
          @SimilarQuestionId = similarquestionid
        end

        def deserialize(params)
          @Content = params['Content']
          @SimilarQuestionId = params['SimilarQuestionId']
        end
      end

      # QA 相似问修改项
      class SimilarQuestionModifySpec < TencentCloud::Common::AbstractModel
        # @param Content: <p>相似问内容（CREATE 与 UPDATE 必填）</p>
        # @type Content: String
        # @param ModifyAction: <p>操作类型：1=新增，2=修改，3=删除<table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>MODIFY_ACTION_UNKNOWN</td><td>0</td><td></td></tr><tr><td>MODIFY_ACTION_CREATE</td><td>1</td><td>新增</td></tr><tr><td>MODIFY_ACTION_UPDATE</td><td>2</td><td>修改</td></tr><tr><td>MODIFY_ACTION_DELETE</td><td>3</td><td>删除</td></tr></tbody></table></p>
        # @type ModifyAction: Integer
        # @param SimilarQuestionId: <p>相似问 ID（UPDATE 与 DELETE 必填）</p>
        # @type SimilarQuestionId: String

        attr_accessor :Content, :ModifyAction, :SimilarQuestionId

        def initialize(content=nil, modifyaction=nil, similarquestionid=nil)
          @Content = content
          @ModifyAction = modifyaction
          @SimilarQuestionId = similarquestionid
        end

        def deserialize(params)
          @Content = params['Content']
          @ModifyAction = params['ModifyAction']
          @SimilarQuestionId = params['SimilarQuestionId']
        end
      end

      # QA 相似问统计
      class SimilarQuestionStat < TencentCloud::Common::AbstractModel
        # @param SimilarQuestionCount: <p>相似问数量</p>
        # @type SimilarQuestionCount: Integer
        # @param SimilarQuestionTips: <p>相似问提示（展示一条相似问样例）</p>
        # @type SimilarQuestionTips: String

        attr_accessor :SimilarQuestionCount, :SimilarQuestionTips

        def initialize(similarquestioncount=nil, similarquestiontips=nil)
          @SimilarQuestionCount = similarquestioncount
          @SimilarQuestionTips = similarquestiontips
        end

        def deserialize(params)
          @SimilarQuestionCount = params['SimilarQuestionCount']
          @SimilarQuestionTips = params['SimilarQuestionTips']
        end
      end

      # 单工作流配置
      class SingleWorkflowConfig < TencentCloud::Common::AbstractModel
        # @param AsyncWorkflow: <p>是否开启异步工作流</p>
        # @type AsyncWorkflow: Boolean
        # @param Status: <p>状态 发布状态(UNPUBLISHED: 待发布 PUBLISHING: 发布中 PUBLISHED: 已发布 PUBLISHED_FAIL:发布失败；DRAFT：待调试)</p>
        # @type Status: String
        # @param WorkflowDescription: <p>工作流描述</p>
        # @type WorkflowDescription: String
        # @param WorkflowId: <p>工作流Id</p>
        # @type WorkflowId: String
        # @param WorkflowName: <p>工作流名称</p>
        # @type WorkflowName: String
        # @param Enabled: <p>工作流是否启用</p>
        # @type Enabled: Boolean

        attr_accessor :AsyncWorkflow, :Status, :WorkflowDescription, :WorkflowId, :WorkflowName, :Enabled

        def initialize(asyncworkflow=nil, status=nil, workflowdescription=nil, workflowid=nil, workflowname=nil, enabled=nil)
          @AsyncWorkflow = asyncworkflow
          @Status = status
          @WorkflowDescription = workflowdescription
          @WorkflowId = workflowid
          @WorkflowName = workflowname
          @Enabled = enabled
        end

        def deserialize(params)
          @AsyncWorkflow = params['AsyncWorkflow']
          @Status = params['Status']
          @WorkflowDescription = params['WorkflowDescription']
          @WorkflowId = params['WorkflowId']
          @WorkflowName = params['WorkflowName']
          @Enabled = params['Enabled']
        end
      end

      # SkillAnalysisInfo Skill 安全扫描信息。
      class SkillAnalysisInfo < TencentCloud::Common::AbstractModel
        # @param AnalysisStatus: 安全检测状态

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 待检测 |
        # | 1 | 检测中 |
        # | 2 | 可用 |
        # | 3 | 不可用 |
        # | 4 | 检测失败 |
        # @type AnalysisStatus: Integer
        # @param RiskDescription: 风险描述
        # @type RiskDescription: String
        # @param RiskLevel: 风险等级

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 无风险 |
        # | 1 | 低风险 |
        # | 2 | 中风险 |
        # | 3 | 高风险 |
        # @type RiskLevel: Integer
        # @param SecurityReportUrl: 安全报告跳转url;
        # @type SecurityReportUrl: String

        attr_accessor :AnalysisStatus, :RiskDescription, :RiskLevel, :SecurityReportUrl

        def initialize(analysisstatus=nil, riskdescription=nil, risklevel=nil, securityreporturl=nil)
          @AnalysisStatus = analysisstatus
          @RiskDescription = riskdescription
          @RiskLevel = risklevel
          @SecurityReportUrl = securityreporturl
        end

        def deserialize(params)
          @AnalysisStatus = params['AnalysisStatus']
          @RiskDescription = params['RiskDescription']
          @RiskLevel = params['RiskLevel']
          @SecurityReportUrl = params['SecurityReportUrl']
        end
      end

      # SkillCategory Skill 分类信息。
      class SkillCategory < TencentCloud::Common::AbstractModel
        # @param CategoryKey: 分类标识
        # @type CategoryKey: String
        # @param CategoryName: 分类名称
        # @type CategoryName: String

        attr_accessor :CategoryKey, :CategoryName

        def initialize(categorykey=nil, categoryname=nil)
          @CategoryKey = categorykey
          @CategoryName = categoryname
        end

        def deserialize(params)
          @CategoryKey = params['CategoryKey']
          @CategoryName = params['CategoryName']
        end
      end

      # SkillClassification Skill 分类与来源信息。
      class SkillClassification < TencentCloud::Common::AbstractModel
        # @param BillingType: Skill 计费类型

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 免费 |
        # | 1 | 付费 |
        # @type BillingType: Integer
        # @param BuiltinSource: Skill 内置来源，仅在 create_type 为 SKILL_CREATE_TYPE_BUILTIN 时生效

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 占位 |
        # | 1 | ADP 专有 |
        # | 2 | 腾讯专有 |
        # | 3 | SkillHub |
        # | 99 | 其他 |
        # @type BuiltinSource: Integer
        # @param CategoryKey: Skill 分类
        # @type CategoryKey: String
        # @param CreateType: Skill 创建方式

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 占位 |
        # | 1 | 文件上传 |
        # | 2 | 由企业级共享流程生成 |
        # | 3 | AIGC 生成 |
        # | 99 | 内置 Skill |
        # @type CreateType: Integer
        # @param ProviderType: Skill 提供方类型

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 占位 |
        # | 1 | 官方 |
        # | 2 | 第三方 |
        # | 3 | 自定义 |
        # | 4 | 自定义企业级共享 |
        # @type ProviderType: Integer
        # @param SourceLink: Skill 来源链接
        # @type SourceLink: String

        attr_accessor :BillingType, :BuiltinSource, :CategoryKey, :CreateType, :ProviderType, :SourceLink

        def initialize(billingtype=nil, builtinsource=nil, categorykey=nil, createtype=nil, providertype=nil, sourcelink=nil)
          @BillingType = billingtype
          @BuiltinSource = builtinsource
          @CategoryKey = categorykey
          @CreateType = createtype
          @ProviderType = providertype
          @SourceLink = sourcelink
        end

        def deserialize(params)
          @BillingType = params['BillingType']
          @BuiltinSource = params['BuiltinSource']
          @CategoryKey = params['CategoryKey']
          @CreateType = params['CreateType']
          @ProviderType = params['ProviderType']
          @SourceLink = params['SourceLink']
        end
      end

      # Skill 企业共享配置。
      class SkillCorpShareConfig < TencentCloud::Common::AbstractModel
        # @param ShareScope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SHARE_SCOPE_TYPE_UNSPECIFIED</td><td>0</td><td></td></tr><tr><td>SHARE_SCOPE_TYPE_ALL</td><td>1</td><td></td></tr><tr><td>SHARE_SCOPE_TYPE_ACCOUNT</td><td>2</td><td></td></tr><tr><td>SHARE_SCOPE_TYPE_SPACE</td><td>3</td><td></td></tr></tbody></table><p>枚举值：</p><ul><li>0： 未指定</li><li>1： 全企业共享</li><li>3： 按空间共享</li></ul>
        # @type ShareScope: Integer
        # @param ShareScopeList: <p>共享范围信息，仅支持空间；StrId 为空间ID，Name 为空间名称</p>
        # @type ShareScopeList: Array

        attr_accessor :ShareScope, :ShareScopeList

        def initialize(sharescope=nil, sharescopelist=nil)
          @ShareScope = sharescope
          @ShareScopeList = sharescopelist
        end

        def deserialize(params)
          @ShareScope = params['ShareScope']
          unless params['ShareScopeList'].nil?
            @ShareScopeList = []
            params['ShareScopeList'].each do |i|
              identity_tmp = Identity.new
              identity_tmp.deserialize(i)
              @ShareScopeList << identity_tmp
            end
          end
        end
      end

      # skill详情
      class SkillDetail < TencentCloud::Common::AbstractModel
        # @param ReferenceSummaryList: 调用情况摘要
        # @type ReferenceSummaryList: Array
        # @param SkillSummary: Skill 摘要
        # @type SkillSummary: :class:`Tencentcloud::Adp.v20260520.models.SkillSummary`
        # @param VersionList: 版本列表
        # @type VersionList: Array

        attr_accessor :ReferenceSummaryList, :SkillSummary, :VersionList

        def initialize(referencesummarylist=nil, skillsummary=nil, versionlist=nil)
          @ReferenceSummaryList = referencesummarylist
          @SkillSummary = skillsummary
          @VersionList = versionlist
        end

        def deserialize(params)
          unless params['ReferenceSummaryList'].nil?
            @ReferenceSummaryList = []
            params['ReferenceSummaryList'].each do |i|
              skillreferencesummary_tmp = SkillReferenceSummary.new
              skillreferencesummary_tmp.deserialize(i)
              @ReferenceSummaryList << skillreferencesummary_tmp
            end
          end
          unless params['SkillSummary'].nil?
            @SkillSummary = SkillSummary.new
            @SkillSummary.deserialize(params['SkillSummary'])
          end
          unless params['VersionList'].nil?
            @VersionList = []
            params['VersionList'].each do |i|
              skillversion_tmp = SkillVersion.new
              skillversion_tmp.deserialize(i)
              @VersionList << skillversion_tmp
            end
          end
        end
      end

      # Skill 异常通知。
      class SkillNotice < TencentCloud::Common::AbstractModel
        # @param Level: 通知级别

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 占位 |
        # | 1 | 成功，字符串面："success" |
        # | 2 | 警告，字符串面："warning" |
        # | 3 | 错误，字符串面："error" |
        # @type Level: Integer
        # @param NoticeContent: 文案（i18n 后字符串）
        # @type NoticeContent: String
        # @param TriggerVersionId: 触发本通知的 Skill 版本ID
        # @type TriggerVersionId: String
        # @param Type: 通知类型

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 占位 |
        # | 1 | 发布失败 |
        # | 2 | 共享审批被拒 |
        # @type Type: Integer

        attr_accessor :Level, :NoticeContent, :TriggerVersionId, :Type

        def initialize(level=nil, noticecontent=nil, triggerversionid=nil, type=nil)
          @Level = level
          @NoticeContent = noticecontent
          @TriggerVersionId = triggerversionid
          @Type = type
        end

        def deserialize(params)
          @Level = params['Level']
          @NoticeContent = params['NoticeContent']
          @TriggerVersionId = params['TriggerVersionId']
          @Type = params['Type']
        end
      end

      # SkillProfile Skill 基础展示信息。
      class SkillProfile < TencentCloud::Common::AbstractModel
        # @param CreateTime: <p>创建时间（Unix秒）</p>
        # @type CreateTime: String
        # @param Creator: <p>创建者</p>
        # @type Creator: String
        # @param Description: <p>Skill 描述</p>
        # @type Description: String
        # @param DisplayDescription: <p>Skill 展示描述</p>
        # @type DisplayDescription: String
        # @param DisplayName: <p>Skill 展示名称</p>
        # @type DisplayName: String
        # @param IconUrl: <p>Skill 图标</p>
        # @type IconUrl: String
        # @param Name: <p>Skill 名称</p>
        # @type Name: String
        # @param UpdateTime: <p>更新时间（Unix秒）</p>
        # @type UpdateTime: String
        # @param SpaceId: <p>空间</p>
        # @type SpaceId: String

        attr_accessor :CreateTime, :Creator, :Description, :DisplayDescription, :DisplayName, :IconUrl, :Name, :UpdateTime, :SpaceId

        def initialize(createtime=nil, creator=nil, description=nil, displaydescription=nil, displayname=nil, iconurl=nil, name=nil, updatetime=nil, spaceid=nil)
          @CreateTime = createtime
          @Creator = creator
          @Description = description
          @DisplayDescription = displaydescription
          @DisplayName = displayname
          @IconUrl = iconurl
          @Name = name
          @UpdateTime = updatetime
          @SpaceId = spaceid
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @Creator = params['Creator']
          @Description = params['Description']
          @DisplayDescription = params['DisplayDescription']
          @DisplayName = params['DisplayName']
          @IconUrl = params['IconUrl']
          @Name = params['Name']
          @UpdateTime = params['UpdateTime']
          @SpaceId = params['SpaceId']
        end
      end

      # 同一 SkillRefType 下的引用分组（含总数 + 引用详情列表）。 total_count 始终以未过滤的原始总量为准；reference_summary_list 受二次鉴权开关影响。
      class SkillReferenceGroup < TencentCloud::Common::AbstractModel
        # @param ReferenceSummaryList: <p>该类型下的引用详情列表</p>
        # @type ReferenceSummaryList: Array
        # @param ReferenceType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SKILL_REF_UNKNOWN</td><td>0</td><td>占位</td></tr><tr><td>SKILL_REF_OPENCLAW</td><td>1</td><td>openclaw</td></tr><tr><td>SKILL_REF_AGENT</td><td>2</td><td>agent</td></tr><tr><td>SKILL_REF_CORP_ASSISTANT</td><td>3</td><td>企业助手</td></tr></tbody></table>
        # @type ReferenceType: Integer
        # @param TotalCount: <p>该类型下的引用总数</p>
        # @type TotalCount: Integer

        attr_accessor :ReferenceSummaryList, :ReferenceType, :TotalCount

        def initialize(referencesummarylist=nil, referencetype=nil, totalcount=nil)
          @ReferenceSummaryList = referencesummarylist
          @ReferenceType = referencetype
          @TotalCount = totalcount
        end

        def deserialize(params)
          unless params['ReferenceSummaryList'].nil?
            @ReferenceSummaryList = []
            params['ReferenceSummaryList'].each do |i|
              skillreferencesummary_tmp = SkillReferenceSummary.new
              skillreferencesummary_tmp.deserialize(i)
              @ReferenceSummaryList << skillreferencesummary_tmp
            end
          end
          @ReferenceType = params['ReferenceType']
          @TotalCount = params['TotalCount']
        end
      end

      # 引用摘要（用于详情页展示，对应DB t_skill_reference）
      class SkillReferenceSummary < TencentCloud::Common::AbstractModel
        # @param ReferenceId: <p>关联ID</p>
        # @type ReferenceId: String
        # @param ReferenceName: <p>关联名称</p>
        # @type ReferenceName: String
        # @param ReferenceType: <p>关联类型</p><p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 | 占位 |<br>| 1 | ClawPro |<br>| 2 | agent |</p>
        # @type ReferenceType: Integer
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param SpaceName: <p>空间名称</p>
        # @type SpaceName: String
        # @param Owner: <p>Reference实例拥有者</p>
        # @type Owner: String
        # @param AppIdentity: <p>应用标识</p>
        # @type AppIdentity: :class:`Tencentcloud::Adp.v20260520.models.AppIdentity`

        attr_accessor :ReferenceId, :ReferenceName, :ReferenceType, :SpaceId, :SpaceName, :Owner, :AppIdentity

        def initialize(referenceid=nil, referencename=nil, referencetype=nil, spaceid=nil, spacename=nil, owner=nil, appidentity=nil)
          @ReferenceId = referenceid
          @ReferenceName = referencename
          @ReferenceType = referencetype
          @SpaceId = spaceid
          @SpaceName = spacename
          @Owner = owner
          @AppIdentity = appidentity
        end

        def deserialize(params)
          @ReferenceId = params['ReferenceId']
          @ReferenceName = params['ReferenceName']
          @ReferenceType = params['ReferenceType']
          @SpaceId = params['SpaceId']
          @SpaceName = params['SpaceName']
          @Owner = params['Owner']
          unless params['AppIdentity'].nil?
            @AppIdentity = AppIdentity.new
            @AppIdentity.deserialize(params['AppIdentity'])
          end
        end
      end

      # SkillShare Skill 企业共享信息。
      class SkillShare < TencentCloud::Common::AbstractModel
        # @param ApprovalId: <p>审批ID</p>
        # @type ApprovalId: String
        # @param ShareSkillId: <p>共享后关联的新 skill_id</p>
        # @type ShareSkillId: String
        # @param ShareVersion: <p>共享版本，如 1.0.0</p>
        # @type ShareVersion: String
        # @param ShareVersionId: <p>共享版本ID</p>
        # @type ShareVersionId: String
        # @param SkillId: <p>原 skill_id</p>
        # @type SkillId: String
        # @param Status: <p>共享状态</p><p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 | 未共享 |<br>| 1 | 已共享 |<br>| 2 | 审批中 |</p>
        # @type Status: Integer
        # @param CorpShareConfig: <p>企业共享范围</p>
        # @type CorpShareConfig: :class:`Tencentcloud::Adp.v20260520.models.SkillCorpShareConfig`

        attr_accessor :ApprovalId, :ShareSkillId, :ShareVersion, :ShareVersionId, :SkillId, :Status, :CorpShareConfig

        def initialize(approvalid=nil, shareskillid=nil, shareversion=nil, shareversionid=nil, skillid=nil, status=nil, corpshareconfig=nil)
          @ApprovalId = approvalid
          @ShareSkillId = shareskillid
          @ShareVersion = shareversion
          @ShareVersionId = shareversionid
          @SkillId = skillid
          @Status = status
          @CorpShareConfig = corpshareconfig
        end

        def deserialize(params)
          @ApprovalId = params['ApprovalId']
          @ShareSkillId = params['ShareSkillId']
          @ShareVersion = params['ShareVersion']
          @ShareVersionId = params['ShareVersionId']
          @SkillId = params['SkillId']
          @Status = params['Status']
          unless params['CorpShareConfig'].nil?
            @CorpShareConfig = SkillCorpShareConfig.new
            @CorpShareConfig.deserialize(params['CorpShareConfig'])
          end
        end
      end

      # SkillSummary 列表中的 Skill 摘要。
      class SkillSummary < TencentCloud::Common::AbstractModel
        # @param ClassificationInfo: 分类信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClassificationInfo: :class:`Tencentcloud::Adp.v20260520.models.SkillClassification`
        # @param CurrentVersionInfo: 当前版本信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CurrentVersionInfo: :class:`Tencentcloud::Adp.v20260520.models.SkillVersion`
        # @param IsFavorite: 当前用户是否收藏
        # @type IsFavorite: Boolean
        # @param Profile: 基础信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Profile: :class:`Tencentcloud::Adp.v20260520.models.SkillProfile`
        # @param SkillId: Skill ID
        # @type SkillId: String
        # @param NoticeList: Skill 异常通知列表
        # @type NoticeList: Array
        # @param PermissionIdList: 当前用户对该 Skill 的资源操作权限位列表；内置/共享 Skill 固定为空数组
        # @type PermissionIdList: Array
        # @param ShareList: 共享信息；可能有两条，一条是已共享的，一条是审核中的
        # @type ShareList: Array
        # @param SkillStatus: Skill状态

        # 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 | 初始化（无任何已发布版本，且最新版本处于 INITIALIZED/UNRELEASED） |
        # | 1 | 安全检测中（无任何已发布版本，且最新版本处于 AUDITING） |
        # | 2 | 待发布（无任何已发布版本，且最新版本处于 PENDING_RELEASE） |
        # | 3 | 已发布（存在任一 RELEASED 版本，吸收态） |
        # @type SkillStatus: Integer

        attr_accessor :ClassificationInfo, :CurrentVersionInfo, :IsFavorite, :Profile, :SkillId, :NoticeList, :PermissionIdList, :ShareList, :SkillStatus

        def initialize(classificationinfo=nil, currentversioninfo=nil, isfavorite=nil, profile=nil, skillid=nil, noticelist=nil, permissionidlist=nil, sharelist=nil, skillstatus=nil)
          @ClassificationInfo = classificationinfo
          @CurrentVersionInfo = currentversioninfo
          @IsFavorite = isfavorite
          @Profile = profile
          @SkillId = skillid
          @NoticeList = noticelist
          @PermissionIdList = permissionidlist
          @ShareList = sharelist
          @SkillStatus = skillstatus
        end

        def deserialize(params)
          unless params['ClassificationInfo'].nil?
            @ClassificationInfo = SkillClassification.new
            @ClassificationInfo.deserialize(params['ClassificationInfo'])
          end
          unless params['CurrentVersionInfo'].nil?
            @CurrentVersionInfo = SkillVersion.new
            @CurrentVersionInfo.deserialize(params['CurrentVersionInfo'])
          end
          @IsFavorite = params['IsFavorite']
          unless params['Profile'].nil?
            @Profile = SkillProfile.new
            @Profile.deserialize(params['Profile'])
          end
          @SkillId = params['SkillId']
          unless params['NoticeList'].nil?
            @NoticeList = []
            params['NoticeList'].each do |i|
              skillnotice_tmp = SkillNotice.new
              skillnotice_tmp.deserialize(i)
              @NoticeList << skillnotice_tmp
            end
          end
          @PermissionIdList = params['PermissionIdList']
          unless params['ShareList'].nil?
            @ShareList = []
            params['ShareList'].each do |i|
              skillshare_tmp = SkillShare.new
              skillshare_tmp.deserialize(i)
              @ShareList << skillshare_tmp
            end
          end
          @SkillStatus = params['SkillStatus']
        end
      end

      # SkillVersion Skill 版本信息。
      class SkillVersion < TencentCloud::Common::AbstractModel
        # @param AnalysisInfo: <p>检测信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisInfo: :class:`Tencentcloud::Adp.v20260520.models.SkillAnalysisInfo`
        # @param Version: <p>当前生效版本号</p>
        # @type Version: String
        # @param VersionId: <p>当前生效版本ID</p>
        # @type VersionId: String
        # @param VersionStatus: <p>Skill 版本发布流程状态：</p><pre><code>  - 0 INITIALIZED      初始化（版本初始态）  - 1 AUDITING         审核中（f_analysis_status ∈ {PENDING, RUNNING}）  - 2 PENDING_RELEASE  待发布（低/中风险，等用户确认上架）  - 3 RELEASED         已发布  - 4 UNRELEASED       未发布（HIGH / UNAVAILABLE / FAILED / 用户放弃，含历史&quot;不通过&quot;语义）与 SkillAnalysisStatus 解耦：前者是用户视角发布生命周期，后者是安全检测阶段。</code></pre>
        # @type VersionStatus: Integer
        # @param SkillMd5: <p>Skill包的md5信息</p>
        # @type SkillMd5: String
        # @param SkillUrl: <p>版本包地址</p>
        # @type SkillUrl: String
        # @param CreateTime: <p>版本创建时间（Unix秒）</p>
        # @type CreateTime: String
        # @param SkillMarkdownUrl: <p>skill md文档</p>
        # @type SkillMarkdownUrl: String
        # @param UpdateDesc: <p>版本变更说明</p>
        # @type UpdateDesc: String
        # @param Updater: <p>变更用户</p>
        # @type Updater: String

        attr_accessor :AnalysisInfo, :Version, :VersionId, :VersionStatus, :SkillMd5, :SkillUrl, :CreateTime, :SkillMarkdownUrl, :UpdateDesc, :Updater

        def initialize(analysisinfo=nil, version=nil, versionid=nil, versionstatus=nil, skillmd5=nil, skillurl=nil, createtime=nil, skillmarkdownurl=nil, updatedesc=nil, updater=nil)
          @AnalysisInfo = analysisinfo
          @Version = version
          @VersionId = versionid
          @VersionStatus = versionstatus
          @SkillMd5 = skillmd5
          @SkillUrl = skillurl
          @CreateTime = createtime
          @SkillMarkdownUrl = skillmarkdownurl
          @UpdateDesc = updatedesc
          @Updater = updater
        end

        def deserialize(params)
          unless params['AnalysisInfo'].nil?
            @AnalysisInfo = SkillAnalysisInfo.new
            @AnalysisInfo.deserialize(params['AnalysisInfo'])
          end
          @Version = params['Version']
          @VersionId = params['VersionId']
          @VersionStatus = params['VersionStatus']
          @SkillMd5 = params['SkillMd5']
          @SkillUrl = params['SkillUrl']
          @CreateTime = params['CreateTime']
          @SkillMarkdownUrl = params['SkillMarkdownUrl']
          @UpdateDesc = params['UpdateDesc']
          @Updater = params['Updater']
        end
      end

      # <p>排序条件</p>
      class Sort < TencentCloud::Common::AbstractModel
        # @param Name: <p>排序字段名，如 create_time</p>
        # @type Name: String
        # @param Direction: <p>排序方向，1 升序，2 降序</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>SORT_ORDER_INVALID</td><td>0</td><td>无效</td></tr><tr><td>SORT_ORDER_ASC</td><td>1</td><td>升序</td></tr><tr><td>SORT_ORDER_DESC</td><td>2</td><td>降序</td></tr></tbody></table>
        # @type Direction: Integer

        attr_accessor :Name, :Direction

        def initialize(name=nil, direction=nil)
          @Name = name
          @Direction = direction
        end

        def deserialize(params)
          @Name = params['Name']
          @Direction = params['Direction']
        end
      end

      # 空间信息
      class Space < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间id</p>
        # @type SpaceId: String
        # @param Name: <p>空间名称</p>
        # @type Name: String
        # @param Description: <p>空间描述</p>
        # @type Description: String
        # @param PermissionIdList: <p>空间权限</p>
        # @type PermissionIdList: Array
        # @param CreateTime: <p>创建时间</p><p>参数格式：秒时间戳</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：秒时间戳</p>
        # @type UpdateTime: String

        attr_accessor :SpaceId, :Name, :Description, :PermissionIdList, :CreateTime, :UpdateTime

        def initialize(spaceid=nil, name=nil, description=nil, permissionidlist=nil, createtime=nil, updatetime=nil)
          @SpaceId = spaceid
          @Name = name
          @Description = description
          @PermissionIdList = permissionidlist
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @Name = params['Name']
          @Description = params['Description']
          @PermissionIdList = params['PermissionIdList']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 特殊状态信息
      class SpecialStatusInfo < TencentCloud::Common::AbstractModel
        # @param Status: 状态 (0-不在特殊状态中, 1-在特殊状态中)。枚举值: 1:在特殊状态中
        # @type Status: Integer

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 统计信息
      class Statistic < TencentCloud::Common::AbstractModel
        # @param FirstTokenCostMs: <p>首token耗时</p>
        # @type FirstTokenCostMs: Integer
        # @param InputTokens: <p>输入token数量</p>
        # @type InputTokens: Integer
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param OutputTokens: <p>输出token数量</p>
        # @type OutputTokens: Integer
        # @param TotalCostMs: <p>推理总耗时</p>
        # @type TotalCostMs: Integer
        # @param TotalTokens: <p>输入+输出总token</p>
        # @type TotalTokens: Integer

        attr_accessor :FirstTokenCostMs, :InputTokens, :ModelName, :OutputTokens, :TotalCostMs, :TotalTokens

        def initialize(firsttokencostms=nil, inputtokens=nil, modelname=nil, outputtokens=nil, totalcostms=nil, totaltokens=nil)
          @FirstTokenCostMs = firsttokencostms
          @InputTokens = inputtokens
          @ModelName = modelname
          @OutputTokens = outputtokens
          @TotalCostMs = totalcostms
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @FirstTokenCostMs = params['FirstTokenCostMs']
          @InputTokens = params['InputTokens']
          @ModelName = params['ModelName']
          @OutputTokens = params['OutputTokens']
          @TotalCostMs = params['TotalCostMs']
          @TotalTokens = params['TotalTokens']
        end
      end

      # StopWorkflowRunList请求参数结构体
      class StopWorkflowRunListRequest < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param WorkflowRunIdList: <p>工作流运行实例ID列表</p>
        # @type WorkflowRunIdList: Array

        attr_accessor :AppId, :WorkflowRunIdList

        def initialize(appid=nil, workflowrunidlist=nil)
          @AppId = appid
          @WorkflowRunIdList = workflowrunidlist
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkflowRunIdList = params['WorkflowRunIdList']
        end
      end

      # StopWorkflowRunList返回参数结构体
      class StopWorkflowRunListResponse < TencentCloud::Common::AbstractModel
        # @param SuccessIdList: <p>停止成功的运行实例ID列表</p>
        # @type SuccessIdList: Array
        # @param FailedIdList: <p>停止失败的运行实例ID列表</p>
        # @type FailedIdList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SuccessIdList, :FailedIdList, :RequestId

        def initialize(successidlist=nil, failedidlist=nil, requestid=nil)
          @SuccessIdList = successidlist
          @FailedIdList = failedidlist
          @RequestId = requestid
        end

        def deserialize(params)
          @SuccessIdList = params['SuccessIdList']
          @FailedIdList = params['FailedIdList']
          @RequestId = params['RequestId']
        end
      end

      # 摘要列表查询通用开关配置
      class SummaryListSwitch < TencentCloud::Common::AbstractModel
        # @param ShowMetadataEnabled: <p>是否显示元数据</p>
        # @type ShowMetadataEnabled: Boolean

        attr_accessor :ShowMetadataEnabled

        def initialize(showmetadataenabled=nil)
          @ShowMetadataEnabled = showmetadataenabled
        end

        def deserialize(params)
          @ShowMetadataEnabled = params['ShowMetadataEnabled']
        end
      end

      # 支持的文件类型
      class SupportedFileType < TencentCloud::Common::AbstractModel
        # @param Description: <p>描述信息</p>
        # @type Description: String
        # @param FileExt: <p>文件类型（如 txt、pdf、jpg，建议用扩展名）</p>
        # @type FileExt: String
        # @param MaxSizeBytes: <p>文件大小限制（单位：字节）</p>
        # @type MaxSizeBytes: String

        attr_accessor :Description, :FileExt, :MaxSizeBytes

        def initialize(description=nil, fileext=nil, maxsizebytes=nil)
          @Description = description
          @FileExt = fileext
          @MaxSizeBytes = maxsizebytes
        end

        def deserialize(params)
          @Description = params['Description']
          @FileExt = params['FileExt']
          @MaxSizeBytes = params['MaxSizeBytes']
        end
      end

      # 系统变量
      class SystemVariable < TencentCloud::Common::AbstractModel
        # @param Description: 变量描述
        # @type Description: String
        # @param Name: 变量名称
        # @type Name: String

        attr_accessor :Description, :Name

        def initialize(description=nil, name=nil)
          @Description = description
          @Name = name
        end

        def deserialize(params)
          @Description = params['Description']
          @Name = params['Name']
        end
      end

      # 表格增强配置
      class TableEnhancement < TencentCloud::Common::AbstractModel
        # @param Enabled: 是否启用
        # @type Enabled: Boolean

        attr_accessor :Enabled

        def initialize(enabled=nil)
          @Enabled = enabled
        end

        def deserialize(params)
          @Enabled = params['Enabled']
        end
      end

      # Telegram渠道配置
      class TelegramChannelConfig < TencentCloud::Common::AbstractModel
        # @param BotToken: <p>Telegram Bot Token</p>
        # @type BotToken: String

        attr_accessor :BotToken

        def initialize(bottoken=nil)
          @BotToken = bottoken
        end

        def deserialize(params)
          @BotToken = params['BotToken']
        end
      end

      # 思考模型配置
      class ThinkModel < TencentCloud::Common::AbstractModel
        # @param Model: 思考模型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelDetailInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelDetailInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # 查询时间范围（Unix 秒）
      class TimeRange < TencentCloud::Common::AbstractModel
        # @param EndTime: <p>结束时间，Unix 秒</p>
        # @type EndTime: String
        # @param StartTime: <p>开始时间，Unix 秒</p>
        # @type StartTime: String

        attr_accessor :EndTime, :StartTime

        def initialize(endtime=nil, starttime=nil)
          @EndTime = endtime
          @StartTime = starttime
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @StartTime = params['StartTime']
        end
      end

      # TimerPushConfig
      class TimerPushConfig < TencentCloud::Common::AbstractModel
        # @param PushChannel: <p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 |  |<br>| 1 | 不推送 |<br>| 2 | 微信公众号 |<br>| 3 | 企业微信 AI 机器人 |<br>| 4 | 企业微信 webhook 推送机器人 |<br>| 5 | 钉钉机器人 |<br>| 6 | 飞书机器人 |</p>
        # @type PushChannel: Integer
        # @param PushTargetId: <p>推送会话ID</p>
        # @type PushTargetId: String
        # @param PushTargetType: <p>枚举值:<br>| uint | 描述 |<br>| --- | --- |<br>| 0 |  |<br>| 1 | 用户 (微信公众号 openid) |<br>| 2 | 群聊 (企微机器人 chat_id) |</p>
        # @type PushTargetType: Integer
        # @param PushWebhookUrl: <p>推送webhook的url</p>
        # @type PushWebhookUrl: String

        attr_accessor :PushChannel, :PushTargetId, :PushTargetType, :PushWebhookUrl

        def initialize(pushchannel=nil, pushtargetid=nil, pushtargettype=nil, pushwebhookurl=nil)
          @PushChannel = pushchannel
          @PushTargetId = pushtargetid
          @PushTargetType = pushtargettype
          @PushWebhookUrl = pushwebhookurl
        end

        def deserialize(params)
          @PushChannel = params['PushChannel']
          @PushTargetId = params['PushTargetId']
          @PushTargetType = params['PushTargetType']
          @PushWebhookUrl = params['PushWebhookUrl']
        end
      end

      # TimerScheduleConfig
      class TimerScheduleConfig < TencentCloud::Common::AbstractModel
        # @param Cron: cron配置
        # @type Cron: :class:`Tencentcloud::Adp.v20260520.models.CronSchedule`
        # @param Daily: 每日触发
        # @type Daily: :class:`Tencentcloud::Adp.v20260520.models.DailySchedule`
        # @param Interval: 固定间隔
        # @type Interval: :class:`Tencentcloud::Adp.v20260520.models.IntervalSchedule`
        # @param ManualOnly: 仅手动
        # @type ManualOnly: :class:`Tencentcloud::Adp.v20260520.models.ManualOnlySchedule`
        # @param Once: 单次
        # @type Once: :class:`Tencentcloud::Adp.v20260520.models.OnceSchedule`
        # @param ScheduleType: 枚举值:
        # | uint | 描述 |
        # | --- | --- |
        # | 0 |  |
        # | 1 | 仅手动 |
        # | 2 | 每天 |
        # | 3 | 每周 |
        # | 4 | 按间隔 |
        # | 5 | 一次性 |
        # | 6 | Cron |
        # @type ScheduleType: Integer
        # @param Timezone: 时区
        # @type Timezone: String
        # @param Weekly: 每周固定时间触发
        # @type Weekly: :class:`Tencentcloud::Adp.v20260520.models.WeeklySchedule`

        attr_accessor :Cron, :Daily, :Interval, :ManualOnly, :Once, :ScheduleType, :Timezone, :Weekly

        def initialize(cron=nil, daily=nil, interval=nil, manualonly=nil, once=nil, scheduletype=nil, timezone=nil, weekly=nil)
          @Cron = cron
          @Daily = daily
          @Interval = interval
          @ManualOnly = manualonly
          @Once = once
          @ScheduleType = scheduletype
          @Timezone = timezone
          @Weekly = weekly
        end

        def deserialize(params)
          unless params['Cron'].nil?
            @Cron = CronSchedule.new
            @Cron.deserialize(params['Cron'])
          end
          unless params['Daily'].nil?
            @Daily = DailySchedule.new
            @Daily.deserialize(params['Daily'])
          end
          unless params['Interval'].nil?
            @Interval = IntervalSchedule.new
            @Interval.deserialize(params['Interval'])
          end
          unless params['ManualOnly'].nil?
            @ManualOnly = ManualOnlySchedule.new
            @ManualOnly.deserialize(params['ManualOnly'])
          end
          unless params['Once'].nil?
            @Once = OnceSchedule.new
            @Once.deserialize(params['Once'])
          end
          @ScheduleType = params['ScheduleType']
          @Timezone = params['Timezone']
          unless params['Weekly'].nil?
            @Weekly = WeeklySchedule.new
            @Weekly.deserialize(params['Weekly'])
          end
        end
      end

      # Token 使用统计
      class TokenUsage < TencentCloud::Common::AbstractModel
        # @param CompletionTokens: <p>completion token 数</p>
        # @type CompletionTokens: Integer
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param PromptTokens: <p>prompt token 数</p>
        # @type PromptTokens: Integer
        # @param TotalTokens: <p>总 token 数</p>
        # @type TotalTokens: Integer

        attr_accessor :CompletionTokens, :ModelName, :PromptTokens, :TotalTokens

        def initialize(completiontokens=nil, modelname=nil, prompttokens=nil, totaltokens=nil)
          @CompletionTokens = completiontokens
          @ModelName = modelname
          @PromptTokens = prompttokens
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @CompletionTokens = params['CompletionTokens']
          @ModelName = params['ModelName']
          @PromptTokens = params['PromptTokens']
          @TotalTokens = params['TotalTokens']
        end
      end

      # Tool
      class Tool < TencentCloud::Common::AbstractModel
        # @param Billing: <p>工具计费信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Billing: :class:`Tencentcloud::Adp.v20260520.models.ToolBilling`
        # @param CallCount: <p>工具调用次数</p><p>单位：次数</p>
        # @type CallCount: Integer
        # @param Description: <p>工具描述信息</p>
        # @type Description: String
        # @param Name: <p>工具名称</p>
        # @type Name: String
        # @param PluginId: <p>插件ID</p>
        # @type PluginId: String
        # @param ToolAccessMode: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>TOOL_ACCESS_MODE_UNKNOWN</td><td>0</td><td>未指定</td></tr><tr><td>TOOL_ACCESS_MODE_READ_ONLY</td><td>1</td><td>只读</td></tr><tr><td>TOOL_ACCESS_MODE_WRITE_DELETE</td><td>2</td><td>写/删除</td></tr></tbody></table>
        # @type ToolAccessMode: Integer
        # @param ToolConfig: <p>工具配置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ToolConfig: :class:`Tencentcloud::Adp.v20260520.models.ToolConfig`
        # @param ToolId: <p>工具ID</p>
        # @type ToolId: String

        attr_accessor :Billing, :CallCount, :Description, :Name, :PluginId, :ToolAccessMode, :ToolConfig, :ToolId

        def initialize(billing=nil, callcount=nil, description=nil, name=nil, pluginid=nil, toolaccessmode=nil, toolconfig=nil, toolid=nil)
          @Billing = billing
          @CallCount = callcount
          @Description = description
          @Name = name
          @PluginId = pluginid
          @ToolAccessMode = toolaccessmode
          @ToolConfig = toolconfig
          @ToolId = toolid
        end

        def deserialize(params)
          unless params['Billing'].nil?
            @Billing = ToolBilling.new
            @Billing.deserialize(params['Billing'])
          end
          @CallCount = params['CallCount']
          @Description = params['Description']
          @Name = params['Name']
          @PluginId = params['PluginId']
          @ToolAccessMode = params['ToolAccessMode']
          unless params['ToolConfig'].nil?
            @ToolConfig = ToolConfig.new
            @ToolConfig.deserialize(params['ToolConfig'])
          end
          @ToolId = params['ToolId']
        end
      end

      # ToolBilling
      class ToolBilling < TencentCloud::Common::AbstractModel
        # @param BasicBilling: <p>基础计费信息</p>
        # @type BasicBilling: :class:`Tencentcloud::Adp.v20260520.models.BasicBilling`
        # @param BillingType: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>BILLING_TYPE_FREE</td><td>0</td><td>免费</td></tr><tr><td>BILLING_TYPE_LIMITED_FREE</td><td>1</td><td>限时免费</td></tr><tr><td>BILLING_TYPE_OFFICIAL_PAID</td><td>2</td><td>官方收费</td></tr><tr><td>BILLING_TYPE_OFFICIAL_PAID_OLD_FREE</td><td>3</td><td>官方收费（新/升级用户收费，存量老用户限时免费）</td></tr></tbody></table>
        # @type BillingType: Integer
        # @param ComplexBilling: <p>复合类型计费信息</p>
        # @type ComplexBilling: :class:`Tencentcloud::Adp.v20260520.models.ComplexBilling`
        # @param DuplexBilling: <p>双向计费信息</p>
        # @type DuplexBilling: :class:`Tencentcloud::Adp.v20260520.models.DuplexBilling`

        attr_accessor :BasicBilling, :BillingType, :ComplexBilling, :DuplexBilling

        def initialize(basicbilling=nil, billingtype=nil, complexbilling=nil, duplexbilling=nil)
          @BasicBilling = basicbilling
          @BillingType = billingtype
          @ComplexBilling = complexbilling
          @DuplexBilling = duplexbilling
        end

        def deserialize(params)
          unless params['BasicBilling'].nil?
            @BasicBilling = BasicBilling.new
            @BasicBilling.deserialize(params['BasicBilling'])
          end
          @BillingType = params['BillingType']
          unless params['ComplexBilling'].nil?
            @ComplexBilling = ComplexBilling.new
            @ComplexBilling.deserialize(params['ComplexBilling'])
          end
          unless params['DuplexBilling'].nil?
            @DuplexBilling = DuplexBilling.new
            @DuplexBilling.deserialize(params['DuplexBilling'])
          end
        end
      end

      # ToolConfig
      class ToolConfig < TencentCloud::Common::AbstractModel
        # @param ApiToolConfig: <p>API工具配置信息</p>
        # @type ApiToolConfig: :class:`Tencentcloud::Adp.v20260520.models.ApiToolConfig`
        # @param AppToolConfig: <p>应用配置信息</p>
        # @type AppToolConfig: :class:`Tencentcloud::Adp.v20260520.models.AppToolConfig`
        # @param CodeToolConfig: <p>代码工具配置信息</p>
        # @type CodeToolConfig: :class:`Tencentcloud::Adp.v20260520.models.CodeToolConfig`
        # @param MCPToolConfig: <p>MCP工具配置信息</p>
        # @type MCPToolConfig: :class:`Tencentcloud::Adp.v20260520.models.MCPToolConfig`

        attr_accessor :ApiToolConfig, :AppToolConfig, :CodeToolConfig, :MCPToolConfig

        def initialize(apitoolconfig=nil, apptoolconfig=nil, codetoolconfig=nil, mcptoolconfig=nil)
          @ApiToolConfig = apitoolconfig
          @AppToolConfig = apptoolconfig
          @CodeToolConfig = codetoolconfig
          @MCPToolConfig = mcptoolconfig
        end

        def deserialize(params)
          unless params['ApiToolConfig'].nil?
            @ApiToolConfig = ApiToolConfig.new
            @ApiToolConfig.deserialize(params['ApiToolConfig'])
          end
          unless params['AppToolConfig'].nil?
            @AppToolConfig = AppToolConfig.new
            @AppToolConfig.deserialize(params['AppToolConfig'])
          end
          unless params['CodeToolConfig'].nil?
            @CodeToolConfig = CodeToolConfig.new
            @CodeToolConfig.deserialize(params['CodeToolConfig'])
          end
          unless params['MCPToolConfig'].nil?
            @MCPToolConfig = MCPToolConfig.new
            @MCPToolConfig.deserialize(params['MCPToolConfig'])
          end
        end
      end

      # ToolExample
      class ToolExample < TencentCloud::Common::AbstractModel
        # @param Request: <p>请求参数</p>
        # @type Request: String
        # @param Response: <p>响应参数</p>
        # @type Response: String

        attr_accessor :Request, :Response

        def initialize(request=nil, response=nil)
          @Request = request
          @Response = response
        end

        def deserialize(params)
          @Request = params['Request']
          @Response = params['Response']
        end
      end

      # 工具信息
      class ToolSummary < TencentCloud::Common::AbstractModel
        # @param ToolId: <p>工具Id</p>
        # @type ToolId: String

        attr_accessor :ToolId

        def initialize(toolid=nil)
          @ToolId = toolid
        end

        def deserialize(params)
          @ToolId = params['ToolId']
        end
      end

      # TriggerConfig
      class TriggerConfig < TencentCloud::Common::AbstractModel
        # @param ScheduledConfig: <p>定时器配置</p>
        # @type ScheduledConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerScheduleConfig`
        # @param WebhookConfig: <p>Webhook配置</p>
        # @type WebhookConfig: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookConfig`

        attr_accessor :ScheduledConfig, :WebhookConfig

        def initialize(scheduledconfig=nil, webhookconfig=nil)
          @ScheduledConfig = scheduledconfig
          @WebhookConfig = webhookconfig
        end

        def deserialize(params)
          unless params['ScheduledConfig'].nil?
            @ScheduledConfig = AppTriggerScheduleConfig.new
            @ScheduledConfig.deserialize(params['ScheduledConfig'])
          end
          unless params['WebhookConfig'].nil?
            @WebhookConfig = AppTriggerWebhookConfig.new
            @WebhookConfig.deserialize(params['WebhookConfig'])
          end
        end
      end

      # TriggerStatus
      class TriggerStatus < TencentCloud::Common::AbstractModel
        # @param ScheduledStatus: <p>定时器状态</p>
        # @type ScheduledStatus: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerScheduleStatus`
        # @param Scope: <table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>APP_TRIGGER_SCOPE_UNSPECIFIED</td><td>0</td><td>未指定</td></tr><tr><td>APP_TRIGGER_SCOPE_APP</td><td>1</td><td>B 端管理员</td></tr><tr><td>APP_TRIGGER_SCOPE_USER</td><td>2</td><td>C 端访客</td></tr></tbody></table>
        # @type Scope: Integer
        # @param UserId: <p>访客id</p>
        # @type UserId: String
        # @param WebhookStatus: <p>Webhook状态</p>
        # @type WebhookStatus: :class:`Tencentcloud::Adp.v20260520.models.AppTriggerWebhookStatus`

        attr_accessor :ScheduledStatus, :Scope, :UserId, :WebhookStatus

        def initialize(scheduledstatus=nil, scope=nil, userid=nil, webhookstatus=nil)
          @ScheduledStatus = scheduledstatus
          @Scope = scope
          @UserId = userid
          @WebhookStatus = webhookstatus
        end

        def deserialize(params)
          unless params['ScheduledStatus'].nil?
            @ScheduledStatus = AppTriggerScheduleStatus.new
            @ScheduledStatus.deserialize(params['ScheduledStatus'])
          end
          @Scope = params['Scope']
          @UserId = params['UserId']
          unless params['WebhookStatus'].nil?
            @WebhookStatus = AppTriggerWebhookStatus.new
            @WebhookStatus.deserialize(params['WebhookStatus'])
          end
        end
      end

      # UnfavoritePlugin请求参数结构体
      class UnfavoritePluginRequest < TencentCloud::Common::AbstractModel
        # @param PluginId: <p>插件id</p>
        # @type PluginId: String
        # @param SpaceId: <p>当前空间id</p>
        # @type SpaceId: String

        attr_accessor :PluginId, :SpaceId

        def initialize(pluginid=nil, spaceid=nil)
          @PluginId = pluginid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @PluginId = params['PluginId']
          @SpaceId = params['SpaceId']
        end
      end

      # UnfavoritePlugin返回参数结构体
      class UnfavoritePluginResponse < TencentCloud::Common::AbstractModel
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

      # UnfavoritePromptTemplate请求参数结构体
      class UnfavoritePromptTemplateRequest < TencentCloud::Common::AbstractModel
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String
        # @param PromptTemplateId: <p>提示词模板ID</p>
        # @type PromptTemplateId: String

        attr_accessor :SpaceId, :PromptTemplateId

        def initialize(spaceid=nil, prompttemplateid=nil)
          @SpaceId = spaceid
          @PromptTemplateId = prompttemplateid
        end

        def deserialize(params)
          @SpaceId = params['SpaceId']
          @PromptTemplateId = params['PromptTemplateId']
        end
      end

      # UnfavoritePromptTemplate返回参数结构体
      class UnfavoritePromptTemplateResponse < TencentCloud::Common::AbstractModel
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

      # UnfavoriteSkill请求参数结构体
      class UnfavoriteSkillRequest < TencentCloud::Common::AbstractModel
        # @param SkillId: <p>SkillId</p>
        # @type SkillId: String
        # @param SpaceId: <p>空间ID</p>
        # @type SpaceId: String

        attr_accessor :SkillId, :SpaceId

        def initialize(skillid=nil, spaceid=nil)
          @SkillId = skillid
          @SpaceId = spaceid
        end

        def deserialize(params)
          @SkillId = params['SkillId']
          @SpaceId = params['SpaceId']
        end
      end

      # UnfavoriteSkill返回参数结构体
      class UnfavoriteSkillResponse < TencentCloud::Common::AbstractModel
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

      # 资源调用时序明细
      class UsageDetail < TencentCloud::Common::AbstractModel
        # @param CallSource: <p>调用来源</p>
        # @type CallSource: :class:`Tencentcloud::Adp.v20260520.models.CallSource`
        # @param DocumentParse: <p>MODEL 类型的文档解析明细</p>
        # @type DocumentParse: :class:`Tencentcloud::Adp.v20260520.models.DocumentParseUsageDetail`
        # @param DosageId: <p>计量 ID，用于对账/回溯</p>
        # @type DosageId: String
        # @param EventTime: <p>调用时间戳（Unix 秒）</p>
        # @type EventTime: String
        # @param Model: <p>MODEL 域专属</p>
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelUsageDetail`
        # @param Plugin: <p>PLUGIN 域专属</p>
        # @type Plugin: :class:`Tencentcloud::Adp.v20260520.models.PluginUsageDetail`
        # @param TraceId: <p>调用链路追踪 ID</p>
        # @type TraceId: String
        # @param UserId: <p>用户 ID</p>
        # @type UserId: String

        attr_accessor :CallSource, :DocumentParse, :DosageId, :EventTime, :Model, :Plugin, :TraceId, :UserId

        def initialize(callsource=nil, documentparse=nil, dosageid=nil, eventtime=nil, model=nil, plugin=nil, traceid=nil, userid=nil)
          @CallSource = callsource
          @DocumentParse = documentparse
          @DosageId = dosageid
          @EventTime = eventtime
          @Model = model
          @Plugin = plugin
          @TraceId = traceid
          @UserId = userid
        end

        def deserialize(params)
          unless params['CallSource'].nil?
            @CallSource = CallSource.new
            @CallSource.deserialize(params['CallSource'])
          end
          unless params['DocumentParse'].nil?
            @DocumentParse = DocumentParseUsageDetail.new
            @DocumentParse.deserialize(params['DocumentParse'])
          end
          @DosageId = params['DosageId']
          @EventTime = params['EventTime']
          unless params['Model'].nil?
            @Model = ModelUsageDetail.new
            @Model.deserialize(params['Model'])
          end
          unless params['Plugin'].nil?
            @Plugin = PluginUsageDetail.new
            @Plugin.deserialize(params['Plugin'])
          end
          @TraceId = params['TraceId']
          @UserId = params['UserId']
        end
      end

      # 资源用量聚合明细
      class UsageSummary < TencentCloud::Common::AbstractModel
        # @param Model: <p>MODEL 域专属</p>
        # @type Model: :class:`Tencentcloud::Adp.v20260520.models.ModelUsageSummary`
        # @param Platform: <p>PLATFORM 域专属</p>
        # @type Platform: :class:`Tencentcloud::Adp.v20260520.models.PlatformUsageSummary`
        # @param Plugin: <p>PLUGIN 域专属</p>
        # @type Plugin: :class:`Tencentcloud::Adp.v20260520.models.PluginUsageSummary`
        # @param SourceId: <p>来源 ID；CORP 视图=space_id（企业视图按 space 分组），SPACE 视图=app_id（uint64 字符串），APP 视图=app_id</p>
        # @type SourceId: String
        # @param SourceName: <p>来源名称；CORP 视图=space_name，SPACE 视图=app_name，APP 视图=app_name</p>
        # @type SourceName: String
        # @param ViewType: <p>视图类型，决定 SourceId/SourceName 的业务含义</p><table><tbody><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>VIEW_TYPE_UNSPECIFIED</td><td>0</td><td>未指定（无效值，请求勿传）</td></tr><tr><td>VIEW_TYPE_CORP</td><td>1</td><td>企业视图</td></tr><tr><td>VIEW_TYPE_SPACE</td><td>2</td><td>空间视图</td></tr><tr><td>VIEW_TYPE_APP</td><td>3</td><td>应用视图</td></tr></tbody></table>
        # @type ViewType: Integer

        attr_accessor :Model, :Platform, :Plugin, :SourceId, :SourceName, :ViewType

        def initialize(model=nil, platform=nil, plugin=nil, sourceid=nil, sourcename=nil, viewtype=nil)
          @Model = model
          @Platform = platform
          @Plugin = plugin
          @SourceId = sourceid
          @SourceName = sourcename
          @ViewType = viewtype
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelUsageSummary.new
            @Model.deserialize(params['Model'])
          end
          unless params['Platform'].nil?
            @Platform = PlatformUsageSummary.new
            @Platform.deserialize(params['Platform'])
          end
          unless params['Plugin'].nil?
            @Plugin = PluginUsageSummary.new
            @Plugin.deserialize(params['Plugin'])
          end
          @SourceId = params['SourceId']
          @SourceName = params['SourceName']
          @ViewType = params['ViewType']
        end
      end

      # 用户访问配置
      class UserAccessConfig < TencentCloud::Common::AbstractModel
        # @param CustomerKnowledgeId: <p>客户自定义知识 ID</p>
        # @type CustomerKnowledgeId: String
        # @param IsPublic: <p>文档是否公开</p>
        # @type IsPublic: Boolean

        attr_accessor :CustomerKnowledgeId, :IsPublic

        def initialize(customerknowledgeid=nil, ispublic=nil)
          @CustomerKnowledgeId = customerknowledgeid
          @IsPublic = ispublic
        end

        def deserialize(params)
          @CustomerKnowledgeId = params['CustomerKnowledgeId']
          @IsPublic = params['IsPublic']
        end
      end

      # 用户+Agent归属引用
      class UserAgentReference < TencentCloud::Common::AbstractModel
        # @param AgentId: <p>claw agent 运行态标识</p>
        # @type AgentId: String
        # @param UserId: <p>归属用户标识</p>
        # @type UserId: String

        attr_accessor :AgentId, :UserId

        def initialize(agentid=nil, userid=nil)
          @AgentId = agentid
          @UserId = userid
        end

        def deserialize(params)
          @AgentId = params['AgentId']
          @UserId = params['UserId']
        end
      end

      # 变量信息
      class Variable < TencentCloud::Common::AbstractModel
        # @param DefaultFileName: <p>默认文件名称</p>
        # @type DefaultFileName: String
        # @param DefaultValue: <p>默认值</p>
        # @type DefaultValue: String
        # @param Description: <p>变量描述</p>
        # @type Description: String
        # @param ModuleType: <p>变量模块类型</p><p>枚举值：</p><ul><li>0： API参数</li><li>1： 环境参数</li><li>2： 应用参数</li><li>3： 系统参数</li></ul>
        # @type ModuleType: Integer
        # @param Name: <p>变量名称</p>
        # @type Name: String
        # @param Type: <p>变量类型</p><p>枚举值：</p><ul><li>0： 字符串</li><li>1： 整数</li><li>2： 浮点数</li><li>3： 布尔值</li><li>4： 对象</li><li>5： 字符串数组</li><li>6： 整数数组</li><li>7： 浮点数数组</li><li>8： 布尔值数组</li><li>9： 对象数组</li><li>10： 文件</li><li>11： 文档</li><li>12： 图片</li><li>13： 音频</li><li>14： 视频</li><li>15： 文件数组</li><li>16： 文档数组</li><li>17： 图片数组</li><li>18： 音频数组</li><li>19： 视频数组</li><li>20： 数组的数组</li><li>21： 密钥</li></ul>
        # @type Type: Integer
        # @param VariableId: <p>变量ID</p>
        # @type VariableId: String
        # @param EnableEndpoints: <p>是否启用网络策略(仅环境变量生效)</p>
        # @type EnableEndpoints: Boolean
        # @param EndpointList: <p>网络策略列表(支持: 精确域名、*.通配子域名、可带协议/端口/路径前缀)</p>
        # @type EndpointList: Array
        # @param IsBuiltin: <p>是否内置变量</p>
        # @type IsBuiltin: Boolean
        # @param EnableSandbox: <p>是否可注入到沙箱环境</p>
        # @type EnableSandbox: Boolean
        # @param ValueScope: <p>值作用域</p><p>枚举值：</p><ul><li>0： 同一用户跨会话(默认): 同一用户的所有会话共用一份变量值</li><li>1： 仅当前会话: 变量值按会话隔离, 各会话互不影响</li></ul>
        # @type ValueScope: Integer

        attr_accessor :DefaultFileName, :DefaultValue, :Description, :ModuleType, :Name, :Type, :VariableId, :EnableEndpoints, :EndpointList, :IsBuiltin, :EnableSandbox, :ValueScope

        def initialize(defaultfilename=nil, defaultvalue=nil, description=nil, moduletype=nil, name=nil, type=nil, variableid=nil, enableendpoints=nil, endpointlist=nil, isbuiltin=nil, enablesandbox=nil, valuescope=nil)
          @DefaultFileName = defaultfilename
          @DefaultValue = defaultvalue
          @Description = description
          @ModuleType = moduletype
          @Name = name
          @Type = type
          @VariableId = variableid
          @EnableEndpoints = enableendpoints
          @EndpointList = endpointlist
          @IsBuiltin = isbuiltin
          @EnableSandbox = enablesandbox
          @ValueScope = valuescope
        end

        def deserialize(params)
          @DefaultFileName = params['DefaultFileName']
          @DefaultValue = params['DefaultValue']
          @Description = params['Description']
          @ModuleType = params['ModuleType']
          @Name = params['Name']
          @Type = params['Type']
          @VariableId = params['VariableId']
          @EnableEndpoints = params['EnableEndpoints']
          @EndpointList = params['EndpointList']
          @IsBuiltin = params['IsBuiltin']
          @EnableSandbox = params['EnableSandbox']
          @ValueScope = params['ValueScope']
        end
      end

      # 视图范围
      class ViewScope < TencentCloud::Common::AbstractModel
        # @param ViewType: <p>视图类型；枚举值：VIEW_TYPE_CORP(1) 企业视图、VIEW_TYPE_SPACE(2) 空间视图、VIEW_TYPE_APP(3) 应用视图</p><table><tr><td>枚举项</td><td>枚举值</td><td>描述</td></tr><tr><td>VIEW_TYPE_UNSPECIFIED</td><td>0</td><td>未指定（无效值，请求勿传）</td></tr><tr><td>VIEW_TYPE_CORP</td><td>1</td><td>企业视图</td></tr><tr><td>VIEW_TYPE_SPACE</td><td>2</td><td>空间视图</td></tr><tr><td>VIEW_TYPE_APP</td><td>3</td><td>应用视图</td></tr></table>
        # @type ViewType: Integer
        # @param ScopeId: <p>视图范围 ID；VIEW_TYPE_CORP 留空；VIEW_TYPE_SPACE 填 space_id；VIEW_TYPE_APP 填 app_id（uint64 雪花 ID 的十进制字符串）</p>
        # @type ScopeId: String

        attr_accessor :ViewType, :ScopeId

        def initialize(viewtype=nil, scopeid=nil)
          @ViewType = viewtype
          @ScopeId = scopeid
        end

        def deserialize(params)
          @ViewType = params['ViewType']
          @ScopeId = params['ScopeId']
        end
      end

      # VoiceConfig
      class VoiceConfig < TencentCloud::Common::AbstractModel
        # @param TimbreKey: 数智人音色key,需要和公有云音色id对齐
        # @type TimbreKey: String
        # @param VoiceName: 音色名称
        # @type VoiceName: String
        # @param VoiceType: 公有云音色id
        # @type VoiceType: Integer

        attr_accessor :TimbreKey, :VoiceName, :VoiceType

        def initialize(timbrekey=nil, voicename=nil, voicetype=nil)
          @TimbreKey = timbrekey
          @VoiceName = voicename
          @VoiceType = voicetype
        end

        def deserialize(params)
          @TimbreKey = params['TimbreKey']
          @VoiceName = params['VoiceName']
          @VoiceType = params['VoiceType']
        end
      end

      # 微信公众号/小程序渠道配置
      class WechatChannelConfig < TencentCloud::Common::AbstractModel
        # @param QrcodeUrl: <p>授权二维码URL（创建后回填）</p>
        # @type QrcodeUrl: String
        # @param WechatAppId: <p>公众号/小程序AppId（授权后回填）</p>
        # @type WechatAppId: String
        # @param WechatRefreshToken: <p>公众号/小程序RefreshToken（授权后回填）</p>
        # @type WechatRefreshToken: String

        attr_accessor :QrcodeUrl, :WechatAppId, :WechatRefreshToken

        def initialize(qrcodeurl=nil, wechatappid=nil, wechatrefreshtoken=nil)
          @QrcodeUrl = qrcodeurl
          @WechatAppId = wechatappid
          @WechatRefreshToken = wechatrefreshtoken
        end

        def deserialize(params)
          @QrcodeUrl = params['QrcodeUrl']
          @WechatAppId = params['WechatAppId']
          @WechatRefreshToken = params['WechatRefreshToken']
        end
      end

      # 微信ClawBot渠道配置
      class WechatClawBotChannelConfig < TencentCloud::Common::AbstractModel
        # @param BotId: <p>ClawBot机器人ID（扫码后回填）</p>
        # @type BotId: String
        # @param BotToken: <p>ClawBot机器人Token（扫码后回填）</p>
        # @type BotToken: String
        # @param QrcodeStatus: <p>二维码状态（wait/confirmed/expired）</p>
        # @type QrcodeStatus: String
        # @param QrcodeUrl: <p>二维码URL（创建后回填）</p>
        # @type QrcodeUrl: String
        # @param WechatUserId: <p>微信用户ID（扫码后回填）</p>
        # @type WechatUserId: String

        attr_accessor :BotId, :BotToken, :QrcodeStatus, :QrcodeUrl, :WechatUserId

        def initialize(botid=nil, bottoken=nil, qrcodestatus=nil, qrcodeurl=nil, wechatuserid=nil)
          @BotId = botid
          @BotToken = bottoken
          @QrcodeStatus = qrcodestatus
          @QrcodeUrl = qrcodeurl
          @WechatUserId = wechatuserid
        end

        def deserialize(params)
          @BotId = params['BotId']
          @BotToken = params['BotToken']
          @QrcodeStatus = params['QrcodeStatus']
          @QrcodeUrl = params['QrcodeUrl']
          @WechatUserId = params['WechatUserId']
        end
      end

      # 微信客服渠道配置
      class WechatCustomerServiceChannelConfig < TencentCloud::Common::AbstractModel
        # @param AgentSecret: <p>企业微信应用Secret</p>
        # @type AgentSecret: String
        # @param Avatar: <p>头像URL</p>
        # @type Avatar: String
        # @param Callback: <p>回调配置</p>
        # @type Callback: :class:`Tencentcloud::Adp.v20260520.models.CallbackConfig`
        # @param CustomerServiceId: <p>客服账号ID</p>
        # @type CustomerServiceId: String
        # @param Name: <p>客服账号名称</p>
        # @type Name: String
        # @param ShareCodeUrl: <p>客服形象二维码URL</p>
        # @type ShareCodeUrl: String
        # @param WecomCorpId: <p>企业微信企业ID</p>
        # @type WecomCorpId: String

        attr_accessor :AgentSecret, :Avatar, :Callback, :CustomerServiceId, :Name, :ShareCodeUrl, :WecomCorpId

        def initialize(agentsecret=nil, avatar=nil, callback=nil, customerserviceid=nil, name=nil, sharecodeurl=nil, wecomcorpid=nil)
          @AgentSecret = agentsecret
          @Avatar = avatar
          @Callback = callback
          @CustomerServiceId = customerserviceid
          @Name = name
          @ShareCodeUrl = sharecodeurl
          @WecomCorpId = wecomcorpid
        end

        def deserialize(params)
          @AgentSecret = params['AgentSecret']
          @Avatar = params['Avatar']
          unless params['Callback'].nil?
            @Callback = CallbackConfig.new
            @Callback.deserialize(params['Callback'])
          end
          @CustomerServiceId = params['CustomerServiceId']
          @Name = params['Name']
          @ShareCodeUrl = params['ShareCodeUrl']
          @WecomCorpId = params['WecomCorpId']
        end
      end

      # 企微应用渠道配置
      class WecomAppChannelConfig < TencentCloud::Common::AbstractModel
        # @param Callback: <p>回调配置</p>
        # @type Callback: :class:`Tencentcloud::Adp.v20260520.models.CallbackConfig`
        # @param ThirdChannelCorpId: <p>第三方企业ID</p>
        # @type ThirdChannelCorpId: String
        # @param ThirdChannelId: <p>第三方渠道ID</p>
        # @type ThirdChannelId: String
        # @param WecomAgentId: <p>企微应用ID</p>
        # @type WecomAgentId: String
        # @param WecomAgentSecret: <p>企微应用Secret</p>
        # @type WecomAgentSecret: String
        # @param WecomCorpId: <p>企业ID</p>
        # @type WecomCorpId: String

        attr_accessor :Callback, :ThirdChannelCorpId, :ThirdChannelId, :WecomAgentId, :WecomAgentSecret, :WecomCorpId

        def initialize(callback=nil, thirdchannelcorpid=nil, thirdchannelid=nil, wecomagentid=nil, wecomagentsecret=nil, wecomcorpid=nil)
          @Callback = callback
          @ThirdChannelCorpId = thirdchannelcorpid
          @ThirdChannelId = thirdchannelid
          @WecomAgentId = wecomagentid
          @WecomAgentSecret = wecomagentsecret
          @WecomCorpId = wecomcorpid
        end

        def deserialize(params)
          unless params['Callback'].nil?
            @Callback = CallbackConfig.new
            @Callback.deserialize(params['Callback'])
          end
          @ThirdChannelCorpId = params['ThirdChannelCorpId']
          @ThirdChannelId = params['ThirdChannelId']
          @WecomAgentId = params['WecomAgentId']
          @WecomAgentSecret = params['WecomAgentSecret']
          @WecomCorpId = params['WecomCorpId']
        end
      end

      # 企微机器人回调接入配置
      class WecomRobotCallbackAccess < TencentCloud::Common::AbstractModel
        # @param Callback: <p>回调配置</p>
        # @type Callback: :class:`Tencentcloud::Adp.v20260520.models.CallbackConfig`
        # @param RobotName: <p>机器人名称</p>
        # @type RobotName: String
        # @param WecomCorpId: <p>企微企业ID</p>
        # @type WecomCorpId: String
        # @param WecomRobotId: <p>企微机器人ID</p>
        # @type WecomRobotId: String

        attr_accessor :Callback, :RobotName, :WecomCorpId, :WecomRobotId

        def initialize(callback=nil, robotname=nil, wecomcorpid=nil, wecomrobotid=nil)
          @Callback = callback
          @RobotName = robotname
          @WecomCorpId = wecomcorpid
          @WecomRobotId = wecomrobotid
        end

        def deserialize(params)
          unless params['Callback'].nil?
            @Callback = CallbackConfig.new
            @Callback.deserialize(params['Callback'])
          end
          @RobotName = params['RobotName']
          @WecomCorpId = params['WecomCorpId']
          @WecomRobotId = params['WecomRobotId']
        end
      end

      # 企微机器人渠道配置
      class WecomRobotChannelConfig < TencentCloud::Common::AbstractModel
        # @param Callback: <p>回调接入配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Callback: :class:`Tencentcloud::Adp.v20260520.models.WecomRobotCallbackAccess`
        # @param Websocket: <p>WebSocket长连接配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Websocket: :class:`Tencentcloud::Adp.v20260520.models.WecomRobotWebsocketAccess`

        attr_accessor :Callback, :Websocket

        def initialize(callback=nil, websocket=nil)
          @Callback = callback
          @Websocket = websocket
        end

        def deserialize(params)
          unless params['Callback'].nil?
            @Callback = WecomRobotCallbackAccess.new
            @Callback.deserialize(params['Callback'])
          end
          unless params['Websocket'].nil?
            @Websocket = WecomRobotWebsocketAccess.new
            @Websocket.deserialize(params['Websocket'])
          end
        end
      end

      # 企微机器人WebSocket接入配置
      class WecomRobotWebsocketAccess < TencentCloud::Common::AbstractModel
        # @param BindType: <p>绑定类型：1-扫码绑定，2-填写表单绑定</p>
        # @type BindType: Integer
        # @param BotId: <p>企微机器人BotId</p>
        # @type BotId: String
        # @param BotSecret: <p>企微机器人BotSecret</p>
        # @type BotSecret: String

        attr_accessor :BindType, :BotId, :BotSecret

        def initialize(bindtype=nil, botid=nil, botsecret=nil)
          @BindType = bindtype
          @BotId = botid
          @BotSecret = botsecret
        end

        def deserialize(params)
          @BindType = params['BindType']
          @BotId = params['BotId']
          @BotSecret = params['BotSecret']
        end
      end

      # WeeklySchedule
      class WeeklySchedule < TencentCloud::Common::AbstractModel
        # @param Times: 定时配置（星期）
        # @type Times: Array

        attr_accessor :Times

        def initialize(times=nil)
          @Times = times
        end

        def deserialize(params)
          unless params['Times'].nil?
            @Times = []
            params['Times'].each do |i|
              weeklytime_tmp = WeeklyTime.new
              weeklytime_tmp.deserialize(i)
              @Times << weeklytime_tmp
            end
          end
        end
      end

      # WeeklyTime
      class WeeklyTime < TencentCloud::Common::AbstractModel
        # @param TimeOfDay: 时间
        # @type TimeOfDay: String
        # @param Weekday: 周几
        # @type Weekday: Integer

        attr_accessor :TimeOfDay, :Weekday

        def initialize(timeofday=nil, weekday=nil)
          @TimeOfDay = timeofday
          @Weekday = weekday
        end

        def deserialize(params)
          @TimeOfDay = params['TimeOfDay']
          @Weekday = params['Weekday']
        end
      end

      # 工作流运行实例信息
      class WorkflowRun < TencentCloud::Common::AbstractModel
        # @param WorkflowRunSummary: 工作流运行实例基本信息
        # @type WorkflowRunSummary: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunSummary`
        # @param WorkflowRunOutput: 工作流运行实例输出信息
        # @type WorkflowRunOutput: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunOutput`
        # @param WorkflowRunMetadata: 工作流运行实例元数据
        # @type WorkflowRunMetadata: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunMetadata`

        attr_accessor :WorkflowRunSummary, :WorkflowRunOutput, :WorkflowRunMetadata

        def initialize(workflowrunsummary=nil, workflowrunoutput=nil, workflowrunmetadata=nil)
          @WorkflowRunSummary = workflowrunsummary
          @WorkflowRunOutput = workflowrunoutput
          @WorkflowRunMetadata = workflowrunmetadata
        end

        def deserialize(params)
          unless params['WorkflowRunSummary'].nil?
            @WorkflowRunSummary = WorkflowRunSummary.new
            @WorkflowRunSummary.deserialize(params['WorkflowRunSummary'])
          end
          unless params['WorkflowRunOutput'].nil?
            @WorkflowRunOutput = WorkflowRunOutput.new
            @WorkflowRunOutput.deserialize(params['WorkflowRunOutput'])
          end
          unless params['WorkflowRunMetadata'].nil?
            @WorkflowRunMetadata = WorkflowRunMetadata.new
            @WorkflowRunMetadata.deserialize(params['WorkflowRunMetadata'])
          end
        end
      end

      # 工作流运行实例元数据
      class WorkflowRunMetadata < TencentCloud::Common::AbstractModel
        # @param Query: 用户的输入
        # @type Query: String
        # @param MainModelName: 主模型名称
        # @type MainModelName: String
        # @param CustomVariableList: API参数配置
        # @type CustomVariableList: Array
        # @param WorkflowGraph: 工作流的流程图
        # @type WorkflowGraph: String

        attr_accessor :Query, :MainModelName, :CustomVariableList, :WorkflowGraph

        def initialize(query=nil, mainmodelname=nil, customvariablelist=nil, workflowgraph=nil)
          @Query = query
          @MainModelName = mainmodelname
          @CustomVariableList = customvariablelist
          @WorkflowGraph = workflowgraph
        end

        def deserialize(params)
          @Query = params['Query']
          @MainModelName = params['MainModelName']
          unless params['CustomVariableList'].nil?
            @CustomVariableList = []
            params['CustomVariableList'].each do |i|
              customvariable_tmp = CustomVariable.new
              customvariable_tmp.deserialize(i)
              @CustomVariableList << customvariable_tmp
            end
          end
          @WorkflowGraph = params['WorkflowGraph']
        end
      end

      # 工作流运行实例输出信息
      class WorkflowRunOutput < TencentCloud::Common::AbstractModel
        # @param Output: 工作流输出
        # @type Output: String
        # @param LatestMessage: 当前的回复消息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LatestMessage: :class:`Tencentcloud::Adp.v20260520.models.ReplyMessage`

        attr_accessor :Output, :LatestMessage

        def initialize(output=nil, latestmessage=nil)
          @Output = output
          @LatestMessage = latestmessage
        end

        def deserialize(params)
          @Output = params['Output']
          unless params['LatestMessage'].nil?
            @LatestMessage = ReplyMessage.new
            @LatestMessage.deserialize(params['LatestMessage'])
          end
        end
      end

      # 工作流运行实例基本信息
      class WorkflowRunProfile < TencentCloud::Common::AbstractModel
        # @param AppId: 应用ID
        # @type AppId: String
        # @param WorkflowRunId: 工作流运行实例的ID
        # @type WorkflowRunId: String
        # @param WorkflowId: 工作流ID
        # @type WorkflowId: String
        # @param Name: 名称
        # @type Name: String

        attr_accessor :AppId, :WorkflowRunId, :WorkflowId, :Name

        def initialize(appid=nil, workflowrunid=nil, workflowid=nil, name=nil)
          @AppId = appid
          @WorkflowRunId = workflowrunid
          @WorkflowId = workflowid
          @Name = name
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkflowRunId = params['WorkflowRunId']
          @WorkflowId = params['WorkflowId']
          @Name = params['Name']
        end
      end

      # 工作流运行实例状态信息
      class WorkflowRunResult < TencentCloud::Common::AbstractModel
        # @param Status: 运行状态。1: 排队中；2: 运行中；3: 运行成功；4: 运行失败； 5: 已取消
        # @type Status: Integer
        # @param FailMessage: 错误信息
        # @type FailMessage: String
        # @param TotalTokens: 消耗的token总数
        # @type TotalTokens: Integer

        attr_accessor :Status, :FailMessage, :TotalTokens

        def initialize(status=nil, failmessage=nil, totaltokens=nil)
          @Status = status
          @FailMessage = failmessage
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @Status = params['Status']
          @FailMessage = params['FailMessage']
          @TotalTokens = params['TotalTokens']
        end
      end

      # 工作流运行实例的基本信息
      class WorkflowRunSummary < TencentCloud::Common::AbstractModel
        # @param Domain: <p>运行环境。1:开发域，2:生产域</p>
        # @type Domain: Integer
        # @param WorkflowRunProfile: <p>工作流运行实例基本信息</p>
        # @type WorkflowRunProfile: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunProfile`
        # @param WorkflowRunResult: <p>工作流运行实例结果</p>
        # @type WorkflowRunResult: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunResult`
        # @param WorkflowRunTime: <p>工作流运行实例时间信息</p>
        # @type WorkflowRunTime: :class:`Tencentcloud::Adp.v20260520.models.WorkflowRunTime`

        attr_accessor :Domain, :WorkflowRunProfile, :WorkflowRunResult, :WorkflowRunTime

        def initialize(domain=nil, workflowrunprofile=nil, workflowrunresult=nil, workflowruntime=nil)
          @Domain = domain
          @WorkflowRunProfile = workflowrunprofile
          @WorkflowRunResult = workflowrunresult
          @WorkflowRunTime = workflowruntime
        end

        def deserialize(params)
          @Domain = params['Domain']
          unless params['WorkflowRunProfile'].nil?
            @WorkflowRunProfile = WorkflowRunProfile.new
            @WorkflowRunProfile.deserialize(params['WorkflowRunProfile'])
          end
          unless params['WorkflowRunResult'].nil?
            @WorkflowRunResult = WorkflowRunResult.new
            @WorkflowRunResult.deserialize(params['WorkflowRunResult'])
          end
          unless params['WorkflowRunTime'].nil?
            @WorkflowRunTime = WorkflowRunTime.new
            @WorkflowRunTime.deserialize(params['WorkflowRunTime'])
          end
        end
      end

      # 工作流运行实例时间信息
      class WorkflowRunTime < TencentCloud::Common::AbstractModel
        # @param CreateTime: 创建时间（毫秒时间戳）
        # @type CreateTime: String
        # @param StartTime: 开始时间（毫秒时间戳）
        # @type StartTime: String
        # @param EndTime: 结束时间（毫秒时间戳）
        # @type EndTime: String

        attr_accessor :CreateTime, :StartTime, :EndTime

        def initialize(createtime=nil, starttime=nil, endtime=nil)
          @CreateTime = createtime
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @CreateTime = params['CreateTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

    end
  end
end

