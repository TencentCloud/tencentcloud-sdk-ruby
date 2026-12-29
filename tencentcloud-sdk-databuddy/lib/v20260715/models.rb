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
  module Databuddy
    module V20260715
      # AddConsoleUsers请求参数结构体
      class AddConsoleUsersRequest < TencentCloud::Common::AbstractModel
        # @param RoleIds: <p>角色 ID 列表，可通过 ListConsoleRoles 接口获取</p><p>枚举值：</p><ul><li>2001： 控制台管理员</li><li>2002： 控制台成员</li></ul>
        # @type RoleIds: Array
        # @param UserUins: <p>用户 UIN 列表，单次最多100个，与 UserNames 二选一必传，同时传入或均不传入将返回错误。仅支持添加 CAM 中已存在的账号。</p>
        # @type UserUins: Array
        # @param UserNames: <p>要创建的角色SSO账号名列表，与 UserUins 二选一必传，同时传入或均不传入将返回错误</p><p>入参限制：字母、数字以及 +=,.@-_ 字符，最长 64 个字符</p>
        # @type UserNames: Array
        # @param CamRoleId: <p>Cam角色ID</p><p>身份提供商类型为SAML，且支持控制台登录的角色ID，您可以调用GetRole接口获取Role id：https://cloud.tencent.com/document/product/598/36221</p>
        # @type CamRoleId: String

        attr_accessor :RoleIds, :UserUins, :UserNames, :CamRoleId

        def initialize(roleids=nil, useruins=nil, usernames=nil, camroleid=nil)
          @RoleIds = roleids
          @UserUins = useruins
          @UserNames = usernames
          @CamRoleId = camroleid
        end

        def deserialize(params)
          @RoleIds = params['RoleIds']
          @UserUins = params['UserUins']
          @UserNames = params['UserNames']
          @CamRoleId = params['CamRoleId']
        end
      end

      # AddConsoleUsers返回参数结构体
      class AddConsoleUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.AddConsoleUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AddConsoleUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 添加控制台用户响应
      class AddConsoleUsersRsp < TencentCloud::Common::AbstractModel
        # @param Status: <p>操作是否成功</p>
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # AddWorkspaceGroups请求参数结构体
      class AddWorkspaceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: <p>用户组ID，可通过 ListConsoleGroups 接口获取</p>
        # @type GroupIds: Array
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param RoleIds: <p>角色ID，可通过 ListWorkspaceRoles 接口获取</p>
        # @type RoleIds: Array

        attr_accessor :GroupIds, :WorkspaceId, :RoleIds

        def initialize(groupids=nil, workspaceid=nil, roleids=nil)
          @GroupIds = groupids
          @WorkspaceId = workspaceid
          @RoleIds = roleids
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
          @WorkspaceId = params['WorkspaceId']
          @RoleIds = params['RoleIds']
        end
      end

      # AddWorkspaceGroups返回参数结构体
      class AddWorkspaceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>添加结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PlatformStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlatformStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # AddWorkspaceUsers请求参数结构体
      class AddWorkspaceUsersRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>用户ID</p>
        # @type UserUins: Array
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param RoleIds: <p>角色ID，可通过 ListWorkspaceRoles 接口获取</p>
        # @type RoleIds: Array

        attr_accessor :UserUins, :WorkspaceId, :RoleIds

        def initialize(useruins=nil, workspaceid=nil, roleids=nil)
          @UserUins = useruins
          @WorkspaceId = workspaceid
          @RoleIds = roleids
        end

        def deserialize(params)
          @UserUins = params['UserUins']
          @WorkspaceId = params['WorkspaceId']
          @RoleIds = params['RoleIds']
        end
      end

      # AddWorkspaceUsers返回参数结构体
      class AddWorkspaceUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PlatformStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlatformStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 高级依赖配置
      class AdvancedDependencyConfig < TencentCloud::Common::AbstractModel
        # @param Operator: 逻辑运算符号OR / AND
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: String
        # @param Conditions: 任务运行条件规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Conditions: Array

        attr_accessor :Operator, :Conditions

        def initialize(operator=nil, conditions=nil)
          @Operator = operator
          @Conditions = conditions
        end

        def deserialize(params)
          @Operator = params['Operator']
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              taskrunconditionrule_tmp = TaskRunConditionRule.new
              taskrunconditionrule_tmp.deserialize(i)
              @Conditions << taskrunconditionrule_tmp
            end
          end
        end
      end

      # 高级运行参数（工作流高级运行时用户填入的参数）
      class AdvancedParameter < TencentCloud::Common::AbstractModel
        # @param ParamKey: 参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamKey: String
        # @param ParamValue: 参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamValue: String

        attr_accessor :ParamKey, :ParamValue

        def initialize(paramkey=nil, paramvalue=nil)
          @ParamKey = paramkey
          @ParamValue = paramvalue
        end

        def deserialize(params)
          @ParamKey = params['ParamKey']
          @ParamValue = params['ParamValue']
        end
      end

      # 告警配置
      class AlarmBrief < TencentCloud::Common::AbstractModel
        # @param AlarmId: 告警 ID，创建时无需传入，由服务端生成
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmId: String
        # @param AlarmMonitorType: 告警的监控对象类型，如工作流、任务等，当前支持 1. WORKFLOW 2. TASK
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmMonitorType: String
        # @param AlarmGroups: 告警组，最多 50 个
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmGroups: Array
        # @param DoNotDisturbWhenSkipped: 被跳过时免打扰，默认值 false
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DoNotDisturbWhenSkipped: Boolean
        # @param DoNotDisturbWhenManuallyTerminated: 被手动终止时免打扰，默认值 false
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DoNotDisturbWhenManuallyTerminated: Boolean
        # @param DoNotDisturbUntilTheLastRetry: 最后一次重试前免打扰，默认值 false
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DoNotDisturbUntilTheLastRetry: Boolean

        attr_accessor :AlarmId, :AlarmMonitorType, :AlarmGroups, :DoNotDisturbWhenSkipped, :DoNotDisturbWhenManuallyTerminated, :DoNotDisturbUntilTheLastRetry

        def initialize(alarmid=nil, alarmmonitortype=nil, alarmgroups=nil, donotdisturbwhenskipped=nil, donotdisturbwhenmanuallyterminated=nil, donotdisturbuntilthelastretry=nil)
          @AlarmId = alarmid
          @AlarmMonitorType = alarmmonitortype
          @AlarmGroups = alarmgroups
          @DoNotDisturbWhenSkipped = donotdisturbwhenskipped
          @DoNotDisturbWhenManuallyTerminated = donotdisturbwhenmanuallyterminated
          @DoNotDisturbUntilTheLastRetry = donotdisturbuntilthelastretry
        end

        def deserialize(params)
          @AlarmId = params['AlarmId']
          @AlarmMonitorType = params['AlarmMonitorType']
          unless params['AlarmGroups'].nil?
            @AlarmGroups = []
            params['AlarmGroups'].each do |i|
              alarmgroup_tmp = AlarmGroup.new
              alarmgroup_tmp.deserialize(i)
              @AlarmGroups << alarmgroup_tmp
            end
          end
          @DoNotDisturbWhenSkipped = params['DoNotDisturbWhenSkipped']
          @DoNotDisturbWhenManuallyTerminated = params['DoNotDisturbWhenManuallyTerminated']
          @DoNotDisturbUntilTheLastRetry = params['DoNotDisturbUntilTheLastRetry']
        end
      end

      # 告警组
      class AlarmGroup < TencentCloud::Common::AbstractModel
        # @param ChannelId: <p>通知渠道ID，可通过基础平台通知渠道相关接口获取</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelId: String
        # @param ChannelName: <p>通知渠道名称，可以是用户组名称或邮箱地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelName: String
        # @param IsEmailChannel: <p>是否启用邮件渠道，默认值：false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsEmailChannel: Boolean
        # @param AlarmConditions: <p>告警条件列表。取值：<br>START：启动<br>SUCCESS：成功<br>FAILURE：失败<br>MONITOR_INDICATOR_ALARM：监控指标告警</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmConditions: Array
        # @param ChannelType: <p>通知渠道类型。取值：0 未指定，1 Email，2 Webhook，3 Teams，4 Slack</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelType: Integer

        attr_accessor :ChannelId, :ChannelName, :IsEmailChannel, :AlarmConditions, :ChannelType

        def initialize(channelid=nil, channelname=nil, isemailchannel=nil, alarmconditions=nil, channeltype=nil)
          @ChannelId = channelid
          @ChannelName = channelname
          @IsEmailChannel = isemailchannel
          @AlarmConditions = alarmconditions
          @ChannelType = channeltype
        end

        def deserialize(params)
          @ChannelId = params['ChannelId']
          @ChannelName = params['ChannelName']
          @IsEmailChannel = params['IsEmailChannel']
          @AlarmConditions = params['AlarmConditions']
          @ChannelType = params['ChannelType']
        end
      end

      # 分析智能体健康度汇总（列表页、详情页、检查页共用）。HealthStatus 由计数推导：Stale 或从未成功检查过返回 UNCHECKED；BlockerCount>0 返回 NEEDS_ACTION；SuggestionCount>0 返回 IMPROVABLE；否则 GOOD。
      class AnalysisAgentHealth < TencentCloud::Common::AbstractModel
        # @param HealthStatus: 健康状态。取值：NEEDS_ACTION / IMPROVABLE / GOOD / UNCHECKED
        # @type HealthStatus: String
        # @param Stale: 检查后智能体配置或绑定资产有变化，结果已过期
        # @type Stale: Boolean
        # @param BlockerCount: BLOCKER 级别结论数
        # @type BlockerCount: Integer
        # @param SuggestionCount: SUGGESTION 级别结论数
        # @type SuggestionCount: Integer
        # @param HintCount: HINT 级别结论数
        # @type HintCount: Integer
        # @param LastCheckTime: 最近一次成功检查的完成时间，毫秒时间戳；从未成功检查过为 0
        # @type LastCheckTime: String
        # @param RunningCheckId: 进行中的检查 ID；空串表示没有进行中的检查
        # @type RunningCheckId: String

        attr_accessor :HealthStatus, :Stale, :BlockerCount, :SuggestionCount, :HintCount, :LastCheckTime, :RunningCheckId

        def initialize(healthstatus=nil, stale=nil, blockercount=nil, suggestioncount=nil, hintcount=nil, lastchecktime=nil, runningcheckid=nil)
          @HealthStatus = healthstatus
          @Stale = stale
          @BlockerCount = blockercount
          @SuggestionCount = suggestioncount
          @HintCount = hintcount
          @LastCheckTime = lastchecktime
          @RunningCheckId = runningcheckid
        end

        def deserialize(params)
          @HealthStatus = params['HealthStatus']
          @Stale = params['Stale']
          @BlockerCount = params['BlockerCount']
          @SuggestionCount = params['SuggestionCount']
          @HintCount = params['HintCount']
          @LastCheckTime = params['LastCheckTime']
          @RunningCheckId = params['RunningCheckId']
        end
      end

      # 分析智能体单个真实模型的变更。ModelId 去掉 custom-local: 前缀后不得重复。
      class AnalysisAgentModelChange < TencentCloud::Common::AbstractModel
        # @param ModelId: 当前编辑者目录中的完整模型 ID，不能是 Auto。
        # @type ModelId: String
        # @param Enabled: 未传保留原状态；允许禁用全部真实模型。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param DefaultEffort: 未传保留原覆盖；空串清除覆盖；非空须为模型支持的强度档位。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultEffort: String

        attr_accessor :ModelId, :Enabled, :DefaultEffort

        def initialize(modelid=nil, enabled=nil, defaulteffort=nil)
          @ModelId = modelid
          @Enabled = enabled
          @DefaultEffort = defaulteffort
        end

        def deserialize(params)
          @ModelId = params['ModelId']
          @Enabled = params['Enabled']
          @DefaultEffort = params['DefaultEffort']
        end
      end

      # 分析智能体模型策略增量，V1 / V2 共用。
      class AnalysisAgentModelPolicyPatch < TencentCloud::Common::AbstractModel
        # @param ExpectedRevision: 必填：ListAgentModels 编辑视图返回的 PolicyRevision，初始为 0。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpectedRevision: String
        # @param DefaultModelId: 未传保留原默认（若本次禁用它则改为 Auto）；空串或 Auto 模型 ID 表示显式选择 Auto。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultModelId: String
        # @param Changes: 只提交有变动的模型；未提交的模型配置不变。
        # @type Changes: Array

        attr_accessor :ExpectedRevision, :DefaultModelId, :Changes

        def initialize(expectedrevision=nil, defaultmodelid=nil, changes=nil)
          @ExpectedRevision = expectedrevision
          @DefaultModelId = defaultmodelid
          @Changes = changes
        end

        def deserialize(params)
          @ExpectedRevision = params['ExpectedRevision']
          @DefaultModelId = params['DefaultModelId']
          unless params['Changes'].nil?
            @Changes = []
            params['Changes'].each do |i|
              analysisagentmodelchange_tmp = AnalysisAgentModelChange.new
              analysisagentmodelchange_tmp.deserialize(i)
              @Changes << analysisagentmodelchange_tmp
            end
          end
        end
      end

      # 分析空间列表项（精简视图；详情请调 GetAnalysisSpace）
      class AnalysisSpaceListItem < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: <p>分析空间唯一标识。由 CreateAnalysisSpace 创建成功后返回；也可从 ListAnalysisSpaces 列表项或 GetAnalysisSpace 返回值获取。</p>
        # @type AnalysisSpaceId: String
        # @param Name: <p>分析空间名称</p>
        # @type Name: String
        # @param Description: <p>分析空间描述</p>
        # @type Description: String
        # @param CreateUserUin: <p>创建人 UIN</p>
        # @type CreateUserUin: String
        # @param CreateTime: <p>创建时间，毫秒级 Unix 时间戳</p>
        # @type CreateTime: String
        # @param SpaceType: <p>分析空间类型，枚举值：1=普通空间（默认），2=临时分析空间（DataBuddy 一次性会话等临时场景）</p>
        # @type SpaceType: Integer
        # @param ComputeResourceId: <p>分析空间绑定计算资源id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ComputeResourceId: String
        # @param ClusterType: <p>分析空间绑定计算资源类型标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterType: String
        # @param OwnerName: <p>负责人名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerName: String
        # @param Avatar: <p>用户头像</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Avatar: String
        # @param UpdateUserUin: <p>最新更新人uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateUserUin: String
        # @param ModifyTime: <p>最新更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifyTime: String
        # @param Health: <p>健康度汇总（2026-11），用于列表页健康状态标签。</p>
        # @type Health: :class:`Tencentcloud::Databuddy.v20260715.models.AnalysisAgentHealth`
        # @param PrepareStatus: <p>数据资产准备状态：READY / PREPARING / FAILED；PREPARING 时前端应禁用对话等入口</p>
        # @type PrepareStatus: String
        # @param PrepareError: <p>最近一次准备失败的原因，仅 FAILED 时有值</p>
        # @type PrepareError: String
        # @param KbId: <p>分析智能体绑定知识库id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KbId: String

        attr_accessor :AnalysisSpaceId, :Name, :Description, :CreateUserUin, :CreateTime, :SpaceType, :ComputeResourceId, :ClusterType, :OwnerName, :Avatar, :UpdateUserUin, :ModifyTime, :Health, :PrepareStatus, :PrepareError, :KbId

        def initialize(analysisspaceid=nil, name=nil, description=nil, createuseruin=nil, createtime=nil, spacetype=nil, computeresourceid=nil, clustertype=nil, ownername=nil, avatar=nil, updateuseruin=nil, modifytime=nil, health=nil, preparestatus=nil, prepareerror=nil, kbid=nil)
          @AnalysisSpaceId = analysisspaceid
          @Name = name
          @Description = description
          @CreateUserUin = createuseruin
          @CreateTime = createtime
          @SpaceType = spacetype
          @ComputeResourceId = computeresourceid
          @ClusterType = clustertype
          @OwnerName = ownername
          @Avatar = avatar
          @UpdateUserUin = updateuseruin
          @ModifyTime = modifytime
          @Health = health
          @PrepareStatus = preparestatus
          @PrepareError = prepareerror
          @KbId = kbid
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @Name = params['Name']
          @Description = params['Description']
          @CreateUserUin = params['CreateUserUin']
          @CreateTime = params['CreateTime']
          @SpaceType = params['SpaceType']
          @ComputeResourceId = params['ComputeResourceId']
          @ClusterType = params['ClusterType']
          @OwnerName = params['OwnerName']
          @Avatar = params['Avatar']
          @UpdateUserUin = params['UpdateUserUin']
          @ModifyTime = params['ModifyTime']
          unless params['Health'].nil?
            @Health = AnalysisAgentHealth.new
            @Health.deserialize(params['Health'])
          end
          @PrepareStatus = params['PrepareStatus']
          @PrepareError = params['PrepareError']
          @KbId = params['KbId']
        end
      end

      # 分析空间权限信息（仅供 UI 展示，非鉴权依据）。由 ACL v2 实时计算并回填；权限服务异常时为 null，前端应按最小权限兜底。
      class AnalysisSpacePermissionInfo < TencentCloud::Common::AbstractModel
        # @param Permission: 粗粒度权限，取值：USE=使用权限，EDIT=编辑权限，MANAGE=管理权限
        # @type Permission: String
        # @param AuthList: 细粒度权限点列表（当前通常为空数组）
        # @type AuthList: Array

        attr_accessor :Permission, :AuthList

        def initialize(permission=nil, authlist=nil)
          @Permission = permission
          @AuthList = authlist
        end

        def deserialize(params)
          @Permission = params['Permission']
          @AuthList = params['AuthList']
        end
      end

      # 资源绑定入参项。仅需传入 ResourceType 和 ResourceId；支持 TABLE、 SEMANTIC_MODEL、ENTITY、LOGICAL_VIEW，后端会按类型校验格式并反查对应上游资源。
      class AnalysisSpaceResourceItem < TencentCloud::Common::AbstractModel
        # @param ResourceType: <p>资源类型枚举：TABLE=数据表；SEMANTIC_MODEL=指标模型；ENTITY=本体实体；LOGICAL_VIEW=逻辑视图。其他值返回 InvalidParameter.InvalidParameter。</p>
        # @type ResourceType: String
        # @param ResourceId: <p>资源稳定唯一标识。TABLE 时为 catalog.schema.table 三段全名；SEMANTIC_MODEL 时为指标模型 ID 字符串；ENTITY 时为实体名称，例如 order_entity；LOGICAL_VIEW 时为逻辑视图 ID 的 int64 字符串形式。</p>
        # @type ResourceId: String
        # @param ConnectionId: <p>直连TABLE类型数据的数据源id，非直连TABLE此字段为空</p>
        # @type ConnectionId: String
        # @param IsExternal: <p>判断是否是外部数据（联邦型/直连型）-表专用</p>
        # @type IsExternal: Boolean
        # @param CatalogSource: <p>数据目录来源。METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）</p>
        # @type CatalogSource: String

        attr_accessor :ResourceType, :ResourceId, :ConnectionId, :IsExternal, :CatalogSource

        def initialize(resourcetype=nil, resourceid=nil, connectionid=nil, isexternal=nil, catalogsource=nil)
          @ResourceType = resourcetype
          @ResourceId = resourceid
          @ConnectionId = connectionid
          @IsExternal = isexternal
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @ResourceId = params['ResourceId']
          @ConnectionId = params['ConnectionId']
          @IsExternal = params['IsExternal']
          @CatalogSource = params['CatalogSource']
        end
      end

      # 字段级标签打标项
      class AssetFieldTagInfo < TencentCloud::Common::AbstractModel
        # @param TagId: 标签ID；特殊值：-1表示清除标记，服务端清除该FieldName下所有字段标签
        # @type TagId: Integer
        # @param TagName: 标签名称
        # @type TagName: String
        # @param Type: 标签类型；枚举值：1-治理标签，2-自定义标签，3-属性标签，4-脱敏标签
        # @type Type: Integer
        # @param FieldName: 字段名称
        # @type FieldName: String
        # @param FieldType: 字段类型，如string、int等
        # @type FieldType: String
        # @param TagValueId: 标签值ID；属性标签可为0
        # @type TagValueId: Integer
        # @param TagValue: 标签值；非脱敏标签必填
        # @type TagValue: String

        attr_accessor :TagId, :TagName, :Type, :FieldName, :FieldType, :TagValueId, :TagValue

        def initialize(tagid=nil, tagname=nil, type=nil, fieldname=nil, fieldtype=nil, tagvalueid=nil, tagvalue=nil)
          @TagId = tagid
          @TagName = tagname
          @Type = type
          @FieldName = fieldname
          @FieldType = fieldtype
          @TagValueId = tagvalueid
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          @Type = params['Type']
          @FieldName = params['FieldName']
          @FieldType = params['FieldType']
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
        end
      end

      # 资产标识项（公共结构，用于标识一个资产）
      class AssetItem < TencentCloud::Common::AbstractModel
        # @param AssetType: <p>资产类型（必填，大小写不敏感，服务端自动转大写处理）；来源：SearchAsset 返回的 Items[].AssetType</p><p>枚举值：</p><ul><li>CATALOG：目录</li><li>SCHEMA：模式</li><li>VOLUME：卷</li><li>TABLE：表</li><li>VIEW：视图</li><li>FUNCTION：函数</li><li>MODEL：模型</li><li>MODEL_VERSION：模型版本</li><li>NOTEBOOK_FILE：笔记本</li><li>DASHBOARD：仪表板</li><li>CHAT_BI：ChatBI空间</li><li>FILE：文件</li><li>FOLDER：文件夹</li><li>GIT_FOLDER：Git文件夹</li><li>SQL_FILE：SQL文件</li><li>WORKFLOW：工作流</li><li>SCIENCE_EXPERIENCE：实验</li><li>SCIENCE_ML_SERVER：模型服务</li><li>JOB：离线数据接入任务</li><li>STREAM_TASK：实时数据接入任务</li><li>AGENT：智能体</li><li>METRIC：指标</li><li>SEMANTIC_MODEL：语义模型</li></ul>
        # @type AssetType: String
        # @param AssetGuid: 资产全局ID（必填）；来源：SearchAsset 返回的 Items[].AssetGuid
        # @type AssetGuid: String

        attr_accessor :AssetType, :AssetGuid

        def initialize(assettype=nil, assetguid=nil)
          @AssetType = assettype
          @AssetGuid = assetguid
        end

        def deserialize(params)
          @AssetType = params['AssetType']
          @AssetGuid = params['AssetGuid']
        end
      end

      # 资产级标签信息
      class AssetTagInfo < TencentCloud::Common::AbstractModel
        # @param TagId: 标签ID
        # @type TagId: String
        # @param TagName: 标签名称
        # @type TagName: String
        # @param TagValueId: 标签值ID，属性标签可为0；TagType=4时非必填
        # @type TagValueId: String
        # @param TagValue: 标签值；TagType=4时非必填
        # @type TagValue: String
        # @param IsDeleted: 标签是否已被删除（true=已删除，前端可据此置灰展示）
        # @type IsDeleted: Boolean
        # @param Type: 标签类型；枚举值：1-治理标签，2-自定义标签，3-属性标签，4-脱敏标签
        # @type Type: Integer

        attr_accessor :TagId, :TagName, :TagValueId, :TagValue, :IsDeleted, :Type

        def initialize(tagid=nil, tagname=nil, tagvalueid=nil, tagvalue=nil, isdeleted=nil, type=nil)
          @TagId = tagid
          @TagName = tagname
          @TagValueId = tagvalueid
          @TagValue = tagvalue
          @IsDeleted = isdeleted
          @Type = type
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
          @IsDeleted = params['IsDeleted']
          @Type = params['Type']
        end
      end

      # 资产标签投票记录
      class AssetTagVote < TencentCloud::Common::AbstractModel
        # @param Id: 主键ID
        # @type Id: String
        # @param PropertyType: 资产类型，取值参考AssetType定义，如CATALOG、SCHEMA、TABLE、VIEW、MODEL、VOLUME、FUNCTION等
        # @type PropertyType: String
        # @param PropertyId: 资产ID
        # @type PropertyId: String
        # @param LabelId: 标签ID
        # @type LabelId: String
        # @param LabelName: 标签名称
        # @type LabelName: String
        # @param LabelValueId: 标签值ID
        # @type LabelValueId: String
        # @param LabelValue: 标签值
        # @type LabelValue: String
        # @param Creator: 创建人
        # @type Creator: String
        # @param Modifier: 修改者
        # @type Modifier: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param ModifiedTime: 修改时间
        # @type ModifiedTime: String
        # @param OwnerAccount: 所有者账号
        # @type OwnerAccount: String
        # @param Type: 标签类型，取值：0=未知，1=治理标签，2=自定义标签，3=属性标签，4=脱敏标签
        # @type Type: Integer
        # @param Deleted: 是否删除
        # @type Deleted: Boolean

        attr_accessor :Id, :PropertyType, :PropertyId, :LabelId, :LabelName, :LabelValueId, :LabelValue, :Creator, :Modifier, :CreateTime, :ModifiedTime, :OwnerAccount, :Type, :Deleted

        def initialize(id=nil, propertytype=nil, propertyid=nil, labelid=nil, labelname=nil, labelvalueid=nil, labelvalue=nil, creator=nil, modifier=nil, createtime=nil, modifiedtime=nil, owneraccount=nil, type=nil, deleted=nil)
          @Id = id
          @PropertyType = propertytype
          @PropertyId = propertyid
          @LabelId = labelid
          @LabelName = labelname
          @LabelValueId = labelvalueid
          @LabelValue = labelvalue
          @Creator = creator
          @Modifier = modifier
          @CreateTime = createtime
          @ModifiedTime = modifiedtime
          @OwnerAccount = owneraccount
          @Type = type
          @Deleted = deleted
        end

        def deserialize(params)
          @Id = params['Id']
          @PropertyType = params['PropertyType']
          @PropertyId = params['PropertyId']
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @LabelValueId = params['LabelValueId']
          @LabelValue = params['LabelValue']
          @Creator = params['Creator']
          @Modifier = params['Modifier']
          @CreateTime = params['CreateTime']
          @ModifiedTime = params['ModifiedTime']
          @OwnerAccount = params['OwnerAccount']
          @Type = params['Type']
          @Deleted = params['Deleted']
        end
      end

      # 资产标签查询结果（GetAssetTags 接口 Items 列表的元素）
      class AssetTagsResult < TencentCloud::Common::AbstractModel
        # @param AssetType: 资产类型；对应 SearchAsset 返回的 Items[].AssetType
        # @type AssetType: String
        # @param AssetGuid: 资产全局ID；对应 SearchAsset 返回的 Items[].AssetGuid
        # @type AssetGuid: String
        # @param Tags: 该资产上挂载的资产级标签列表
        # @type Tags: Array

        attr_accessor :AssetType, :AssetGuid, :Tags

        def initialize(assettype=nil, assetguid=nil, tags=nil)
          @AssetType = assettype
          @AssetGuid = assetguid
          @Tags = tags
        end

        def deserialize(params)
          @AssetType = params['AssetType']
          @AssetGuid = params['AssetGuid']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              assettaginfo_tmp = AssetTagInfo.new
              assettaginfo_tmp.deserialize(i)
              @Tags << assettaginfo_tmp
            end
          end
        end
      end

      # 批量异步操作的逐项结果
      class AsyncActionRsp < TencentCloud::Common::AbstractModel
        # @param ActionResults: 多个操作项的结果列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ActionResults: Array

        attr_accessor :ActionResults

        def initialize(actionresults=nil)
          @ActionResults = actionresults
        end

        def deserialize(params)
          unless params['ActionResults'].nil?
            @ActionResults = []
            params['ActionResults'].each do |i|
              runactionbrief_tmp = RunActionBrief.new
              runactionbrief_tmp.deserialize(i)
              @ActionResults << runactionbrief_tmp
            end
          end
        end
      end

      # OneFlow 透传的 Workspace 异步文件操作信息；作业状态由 Workspace 持久化和维护
      class AsyncOperation < TencentCloud::Common::AbstractModel
        # @param IsAsync: 是否异步执行；ZIP 解压创建时为 true
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsAsync: Boolean
        # @param JobId: Workspace 持久化的异步作业 ID，用于查询作业进度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param OperationId: 调用方生成的提交幂等与链路追踪标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OperationId: String
        # @param Status: 异步作业状态：0-未指定，1-已受理，2-解压中，3-回调处理中，4-成功，5-部分失败，6-失败
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer

        attr_accessor :IsAsync, :JobId, :OperationId, :Status

        def initialize(isasync=nil, jobid=nil, operationid=nil, status=nil)
          @IsAsync = isasync
          @JobId = jobid
          @OperationId = operationid
          @Status = status
        end

        def deserialize(params)
          @IsAsync = params['IsAsync']
          @JobId = params['JobId']
          @OperationId = params['OperationId']
          @Status = params['Status']
        end
      end

      # 单个资产打标项（BatchAttachAssetTag 接口 Items 列表的元素）
      class AttachAssetTagItem < TencentCloud::Common::AbstractModel
        # @param AssetType: 资产类型（必填），如 TABLE、VIEW 等；来源：SearchAsset 返回的 Items[].AssetType
        # @type AssetType: String
        # @param AssetGuid: 资产全局ID（必填）；来源：SearchAsset 返回的 Items[].AssetGuid
        # @type AssetGuid: String
        # @param Tags: 资产级标签列表（可选），单个资产上限50个
        # @type Tags: Array
        # @param FieldTags: 字段级标签列表（可选），TagId=-1时视为清除标记
        # @type FieldTags: Array

        attr_accessor :AssetType, :AssetGuid, :Tags, :FieldTags

        def initialize(assettype=nil, assetguid=nil, tags=nil, fieldtags=nil)
          @AssetType = assettype
          @AssetGuid = assetguid
          @Tags = tags
          @FieldTags = fieldtags
        end

        def deserialize(params)
          @AssetType = params['AssetType']
          @AssetGuid = params['AssetGuid']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              attachtaginfo_tmp = AttachTagInfo.new
              attachtaginfo_tmp.deserialize(i)
              @Tags << attachtaginfo_tmp
            end
          end
          unless params['FieldTags'].nil?
            @FieldTags = []
            params['FieldTags'].each do |i|
              assetfieldtaginfo_tmp = AssetFieldTagInfo.new
              assetfieldtaginfo_tmp.deserialize(i)
              @FieldTags << assetfieldtaginfo_tmp
            end
          end
        end
      end

      # 单个资产打标结果
      class AttachAssetTagResult < TencentCloud::Common::AbstractModel
        # @param Success: 该资产打标是否成功
        # @type Success: Boolean
        # @param Message: 失败时的错误信息，成功时为空
        # @type Message: String

        attr_accessor :Success, :Message

        def initialize(success=nil, message=nil)
          @Success = success
          @Message = message
        end

        def deserialize(params)
          @Success = params['Success']
          @Message = params['Message']
        end
      end

      # 资产级标签打标项（BatchAttachAssetTag 接口 Tags 列表的元素）
      class AttachTagInfo < TencentCloud::Common::AbstractModel
        # @param TagId: <p>标签ID（必填）；来源：ListTags 返回的 Items[].TagId；Type=2（自定义标签）且 CreateCustomTag=true 时可传 0，服务端按 TagName 自动创建</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagId: Integer
        # @param TagName: <p>标签名称；Type=2 且 CreateCustomTag=true 时必填，服务端按名称 findOrCreate；其他类型可选，仅用于日志/展示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagName: String
        # @param TagValueId: <p>标签值ID；来源：ListTags 返回的 Items[].TagValues[].TagValueId；Type=1 必须已存在；Type=2 可传 0（按 TagValue 自动创建，每次只创建一个）；Type=3 可为 0；Type=4 传 0</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagValueId: Integer
        # @param TagValue: <p>标签值内容；Type=1 必须已存在；Type=2 非空时自动创建对应标签值；Type=3 可为空；Type=4 留空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagValue: String
        # @param Type: <p>标签类型（必填）；枚举值：1-治理标签（标签和标签值必须已存在），2-自定义标签（CreateCustomTag=true 时自动创建），3-属性标签（只校验标签存在），4-脱敏标签（只校验标签存在，无标签值）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param CreateCustomTag: <p>是否自动创建自定义标签（仅 Type=2 有效）；true=TagName 不存在时自动创建，TagValue 非空时自动创建标签值；false=不自动创建，TagId 必须已存在</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateCustomTag: Boolean

        attr_accessor :TagId, :TagName, :TagValueId, :TagValue, :Type, :CreateCustomTag

        def initialize(tagid=nil, tagname=nil, tagvalueid=nil, tagvalue=nil, type=nil, createcustomtag=nil)
          @TagId = tagid
          @TagName = tagname
          @TagValueId = tagvalueid
          @TagValue = tagvalue
          @Type = type
          @CreateCustomTag = createcustomtag
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
          @Type = params['Type']
          @CreateCustomTag = params['CreateCustomTag']
        end
      end

      # 审计信息
      class Audit < TencentCloud::Common::AbstractModel
        # @param Creator: 创建者。注意：此字段可能返回null，表示取不到有效值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Creator: String
        # @param CreatedAt: 创建时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatedAt: String
        # @param LastModifier: 最后修改者。注意：此字段可能返回null，表示取不到有效值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastModifier: String
        # @param LastModifiedAt: 最后修改时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastModifiedAt: String
        # @param CreatorName: 创建者名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreatorName: String
        # @param LastModifierName: 最后修改者名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastModifierName: String

        attr_accessor :Creator, :CreatedAt, :LastModifier, :LastModifiedAt, :CreatorName, :LastModifierName

        def initialize(creator=nil, createdat=nil, lastmodifier=nil, lastmodifiedat=nil, creatorname=nil, lastmodifiername=nil)
          @Creator = creator
          @CreatedAt = createdat
          @LastModifier = lastmodifier
          @LastModifiedAt = lastmodifiedat
          @CreatorName = creatorname
          @LastModifierName = lastmodifiername
        end

        def deserialize(params)
          @Creator = params['Creator']
          @CreatedAt = params['CreatedAt']
          @LastModifier = params['LastModifier']
          @LastModifiedAt = params['LastModifiedAt']
          @CreatorName = params['CreatorName']
          @LastModifierName = params['LastModifierName']
        end
      end

      # AutoML配置（仅 Type 为 CLASSIFICATION/REGRESSION/FORECASTING 时需要）。未传时默认值：MaxRuntimeMinutes=60、MaxRunCount=100、MaxConcurrency=1；EvaluationMetric 与 SearchSpace 的默认值见字段说明
      class AutoMlConf < TencentCloud::Common::AbstractModel
        # @param EvaluationMetric: 评估指标（必填）。取值范围随实验类型不同：CLASSIFICATION：auto/f1/log_loss/precision/accuracy/roc_auc/rmse/mae（默认 auto，等价 log_loss）；REGRESSION：auto/deviance/rmse/mae/r2/mse（默认 auto，等价 deviance）；FORECASTING：smape/mse/rmse/mae/mdape（默认 smape）
        # @type EvaluationMetric: String
        # @param SearchSpace: 搜索空间算法框架列表（必填）。取值范围随实验类型不同：CLASSIFICATION、REGRESSION：sklearn/xgboost/lightgbm；FORECASTING：Prophet/ARIMA/Deep-AR。未传或为空时默认使用该实验类型支持的全部算法
        # @type SearchSpace: Array
        # @param MaxRuntimeMinutes: 最大运行时间（分钟），默认60
        # @type MaxRuntimeMinutes: Integer
        # @param MaxRunCount: 最大运行次数，默认100
        # @type MaxRunCount: Integer
        # @param MaxConcurrency: 最大运行并发，默认1，最大100
        # @type MaxConcurrency: Integer

        attr_accessor :EvaluationMetric, :SearchSpace, :MaxRuntimeMinutes, :MaxRunCount, :MaxConcurrency

        def initialize(evaluationmetric=nil, searchspace=nil, maxruntimeminutes=nil, maxruncount=nil, maxconcurrency=nil)
          @EvaluationMetric = evaluationmetric
          @SearchSpace = searchspace
          @MaxRuntimeMinutes = maxruntimeminutes
          @MaxRunCount = maxruncount
          @MaxConcurrency = maxconcurrency
        end

        def deserialize(params)
          @EvaluationMetric = params['EvaluationMetric']
          @SearchSpace = params['SearchSpace']
          @MaxRuntimeMinutes = params['MaxRuntimeMinutes']
          @MaxRunCount = params['MaxRunCount']
          @MaxConcurrency = params['MaxConcurrency']
        end
      end

      # BatchAttachAssetTag请求参数结构体
      class BatchAttachAssetTagRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param Items: <p>批量打标请求列表；每项指定一个资产及其标签信息</p>
        # @type Items: Array

        attr_accessor :WorkspaceId, :Items

        def initialize(workspaceid=nil, items=nil)
          @WorkspaceId = workspaceid
          @Items = items
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              attachassettagitem_tmp = AttachAssetTagItem.new
              attachassettagitem_tmp.deserialize(i)
              @Items << attachassettagitem_tmp
            end
          end
        end
      end

      # BatchAttachAssetTag返回参数结构体
      class BatchAttachAssetTagResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.BatchAttachAssetTagRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = BatchAttachAssetTagRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量资产打标响应（仅出参）
      class BatchAttachAssetTagRsp < TencentCloud::Common::AbstractModel
        # @param SuccessCount: 打标成功的资产数量
        # @type SuccessCount: Integer
        # @param FailureCount: 打标失败的资产数量
        # @type FailureCount: Integer
        # @param Results: 各资产打标详细结果，与入参 Items 顺序一一对应
        # @type Results: Array

        attr_accessor :SuccessCount, :FailureCount, :Results

        def initialize(successcount=nil, failurecount=nil, results=nil)
          @SuccessCount = successcount
          @FailureCount = failurecount
          @Results = results
        end

        def deserialize(params)
          @SuccessCount = params['SuccessCount']
          @FailureCount = params['FailureCount']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              attachassettagresult_tmp = AttachAssetTagResult.new
              attachassettagresult_tmp.deserialize(i)
              @Results << attachassettagresult_tmp
            end
          end
        end
      end

      # 分桶分区策略
      class BucketPartitioning < TencentCloud::Common::AbstractModel
        # @param FiledNames: 分桶字段
        # @type FiledNames: Array
        # @param NumBuckets: 分桶数
        # @type NumBuckets: String

        attr_accessor :FiledNames, :NumBuckets

        def initialize(filednames=nil, numbuckets=nil)
          @FiledNames = filednames
          @NumBuckets = numbuckets
        end

        def deserialize(params)
          @FiledNames = params['FiledNames']
          @NumBuckets = params['NumBuckets']
        end
      end

      # 数据目录实体结构
      class Catalog < TencentCloud::Common::AbstractModel
        # @param Id: <p>数据目录唯一id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: <p>数据目录名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Type: <p>数据目录类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Comment: <p>数据目录描述信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Status: <p>状态信息：注册中0，待测试1，连接成功2，连接失败3，删除中4，已删除5</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param Properties: <p>数据目录属性</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param Operator: <p>操作人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operator: String
        # @param MetaOwner: <p>责任人信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param Audit: <p>审计信息</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param AssetGuid: <p>资产全局唯一ID</p>
        # @type AssetGuid: String
        # @param CurrentWorkspacePermissionLevel: <p>当前workspace权限级别，取值对应PermissionLevel，0-无权限，1-只读，2-读写</p>
        # @type CurrentWorkspacePermissionLevel: Integer
        # @param Identifier: <p>tccatalog属性中的tccatalog.identifier</p>
        # @type Identifier: String
        # @param PermissionDetail: <p>当前用户对该实体的权限信息</p>
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param IsExternal: <p>是否为外部数据目录（基于数据源连接创建的Catalog，如MYSQL、EMR_HIVE、TCHOUSE_D、POSTGRESQL、DLC等）。true:外部目录, false:内置目录（TABLE/MODEL/VOLUME）</p>
        # @type IsExternal: Boolean
        # @param Tags: <p>标签信息列表。注意：仅当请求中 FetchTags=true 时返回，默认不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param CatalogSource: <p>数据目录来源</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogSource: String
        # @param ConnectionCatalogName: <p>连接侧数据目录名或数据库名（仅分析版三段式数据源有值，二段式数据源为空字符串）。Doris/StarRocks/TChouse-D 等 MySQL 内核三段式数据源：external catalog 名称；PostgreSQL/Tencent PG/GaussDB/Hologres 等 PG 内核三段式数据源：databaseName；MySQL 等二段式数据源：空字符串。注意：此字段仅分析版（CatalogSource=CONNECTION）有效，专业版（METALAKE）不填充。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectionCatalogName: String

        attr_accessor :Id, :Name, :Type, :Comment, :Status, :Properties, :Operator, :MetaOwner, :Audit, :AssetGuid, :CurrentWorkspacePermissionLevel, :Identifier, :PermissionDetail, :IsExternal, :Tags, :CatalogSource, :ConnectionCatalogName

        def initialize(id=nil, name=nil, type=nil, comment=nil, status=nil, properties=nil, operator=nil, metaowner=nil, audit=nil, assetguid=nil, currentworkspacepermissionlevel=nil, identifier=nil, permissiondetail=nil, isexternal=nil, tags=nil, catalogsource=nil, connectioncatalogname=nil)
          @Id = id
          @Name = name
          @Type = type
          @Comment = comment
          @Status = status
          @Properties = properties
          @Operator = operator
          @MetaOwner = metaowner
          @Audit = audit
          @AssetGuid = assetguid
          @CurrentWorkspacePermissionLevel = currentworkspacepermissionlevel
          @Identifier = identifier
          @PermissionDetail = permissiondetail
          @IsExternal = isexternal
          @Tags = tags
          @CatalogSource = catalogsource
          @ConnectionCatalogName = connectioncatalogname
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Type = params['Type']
          @Comment = params['Comment']
          @Status = params['Status']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          @Operator = params['Operator']
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          @AssetGuid = params['AssetGuid']
          @CurrentWorkspacePermissionLevel = params['CurrentWorkspacePermissionLevel']
          @Identifier = params['Identifier']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          @IsExternal = params['IsExternal']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
          @CatalogSource = params['CatalogSource']
          @ConnectionCatalogName = params['ConnectionCatalogName']
        end
      end

      # 直连目录创建后的自动元数据采集配置。
      class CatalogAutoCollectConfig < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: 计算资源ID，必填；目录落库后由采集编排校验，资源可用性及网络等由采集流程校验。
        # @type ResourceGroupId: String
        # @param TriggerConfig: 采集调度配置，必填；复用现有 MetaCollectTriggerConfig，目录落库后由既有采集校验。
        # @type TriggerConfig: :class:`Tencentcloud::Databuddy.v20260715.models.MetaCollectTriggerConfig`

        attr_accessor :ResourceGroupId, :TriggerConfig

        def initialize(resourcegroupid=nil, triggerconfig=nil)
          @ResourceGroupId = resourcegroupid
          @TriggerConfig = triggerconfig
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          unless params['TriggerConfig'].nil?
            @TriggerConfig = MetaCollectTriggerConfig.new
            @TriggerConfig.deserialize(params['TriggerConfig'])
          end
        end
      end

      # 字段信息
      class ColVO < TencentCloud::Common::AbstractModel
        # @param ColName: 字段名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColName: String
        # @param ColAttributeType: 字段属性类型: 0-DIMENSION 1-MEASURE
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColAttributeType: Integer
        # @param ColType: 字段类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColType: String
        # @param ColDesc: 字段描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColDesc: String
        # @param PartitionCol: 是否分区字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PartitionCol: Boolean
        # @param DictCodeId: 字典表ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictCodeId: String
        # @param DictCodeName: 字典表中文名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictCodeName: String
        # @param TimePrecision: 时间精度: 1-YEAR 2-MONTH 3-DAY 4-HOUR 5-MINUTE 6-SECOND 7-MILLISECOND 8-WEEK 9-QUARTER -999-UNKNOW
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimePrecision: Integer
        # @param DimensionName: 关联维度标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DimensionName: String
        # @param DimensionLabel: 关联维度名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DimensionLabel: String
        # @param Selected: 是否选中
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Selected: Boolean
        # @param IsExpression: 是否表达式字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsExpression: Boolean
        # @param Expression: 表达式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Expression: String
        # @param ExpressionId: 表达式字段ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpressionId: String

        attr_accessor :ColName, :ColAttributeType, :ColType, :ColDesc, :PartitionCol, :DictCodeId, :DictCodeName, :TimePrecision, :DimensionName, :DimensionLabel, :Selected, :IsExpression, :Expression, :ExpressionId

        def initialize(colname=nil, colattributetype=nil, coltype=nil, coldesc=nil, partitioncol=nil, dictcodeid=nil, dictcodename=nil, timeprecision=nil, dimensionname=nil, dimensionlabel=nil, selected=nil, isexpression=nil, expression=nil, expressionid=nil)
          @ColName = colname
          @ColAttributeType = colattributetype
          @ColType = coltype
          @ColDesc = coldesc
          @PartitionCol = partitioncol
          @DictCodeId = dictcodeid
          @DictCodeName = dictcodename
          @TimePrecision = timeprecision
          @DimensionName = dimensionname
          @DimensionLabel = dimensionlabel
          @Selected = selected
          @IsExpression = isexpression
          @Expression = expression
          @ExpressionId = expressionid
        end

        def deserialize(params)
          @ColName = params['ColName']
          @ColAttributeType = params['ColAttributeType']
          @ColType = params['ColType']
          @ColDesc = params['ColDesc']
          @PartitionCol = params['PartitionCol']
          @DictCodeId = params['DictCodeId']
          @DictCodeName = params['DictCodeName']
          @TimePrecision = params['TimePrecision']
          @DimensionName = params['DimensionName']
          @DimensionLabel = params['DimensionLabel']
          @Selected = params['Selected']
          @IsExpression = params['IsExpression']
          @Expression = params['Expression']
          @ExpressionId = params['ExpressionId']
        end
      end

      # 字段简要信息，用于批量修改表字段描述时传入
      class ColumnBrief < TencentCloud::Common::AbstractModel
        # @param Name: 字段名称
        # @type Name: String
        # @param Type: 字段类型
        # @type Type: String
        # @param Comment: 描述配置
        # @type Comment: String

        attr_accessor :Name, :Type, :Comment

        def initialize(name=nil, type=nil, comment=nil)
          @Name = name
          @Type = type
          @Comment = comment
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Comment = params['Comment']
        end
      end

      # 字段描述更新失败信息
      class ColumnErrorMessages < TencentCloud::Common::AbstractModel
        # @param Name: 字段名称
        # @type Name: String
        # @param ErrorMessage: 错误原因
        # @type ErrorMessage: String

        attr_accessor :Name, :ErrorMessage

        def initialize(name=nil, errormessage=nil)
          @Name = name
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @Name = params['Name']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # 字段信息
      class ColumnInfo < TencentCloud::Common::AbstractModel
        # @param Name: 字段名称
        # @type Name: String
        # @param Type: 字段类型
        # @type Type: String
        # @param Comment: 字段描述
        # @type Comment: String
        # @param FieldSetting: 字段设置
        # @type FieldSetting: String
        # @param IsPrimaryKey: 是否为主键
        # @type IsPrimaryKey: Boolean
        # @param DataMaskStrategyInfo: 字段策略
        # @type DataMaskStrategyInfo: :class:`Tencentcloud::Databuddy.v20260715.models.DataMaskStrategyInfo`
        # @param Tags: 字段级标签列表，仅当请求中FetchOption.FetchTags=true时返回，默认不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param DictDimension: 字段关联的字典维度信息，仅当请求中FetchOption.FetchDictDimensions=true时返回，默认不返回；若该字段未关联任何字典维度则为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictDimension: :class:`Tencentcloud::Databuddy.v20260715.models.DictDimensionInfo`

        attr_accessor :Name, :Type, :Comment, :FieldSetting, :IsPrimaryKey, :DataMaskStrategyInfo, :Tags, :DictDimension

        def initialize(name=nil, type=nil, comment=nil, fieldsetting=nil, isprimarykey=nil, datamaskstrategyinfo=nil, tags=nil, dictdimension=nil)
          @Name = name
          @Type = type
          @Comment = comment
          @FieldSetting = fieldsetting
          @IsPrimaryKey = isprimarykey
          @DataMaskStrategyInfo = datamaskstrategyinfo
          @Tags = tags
          @DictDimension = dictdimension
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Comment = params['Comment']
          @FieldSetting = params['FieldSetting']
          @IsPrimaryKey = params['IsPrimaryKey']
          unless params['DataMaskStrategyInfo'].nil?
            @DataMaskStrategyInfo = DataMaskStrategyInfo.new
            @DataMaskStrategyInfo.deserialize(params['DataMaskStrategyInfo'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
          unless params['DictDimension'].nil?
            @DictDimension = DictDimensionInfo.new
            @DictDimension.deserialize(params['DictDimension'])
          end
        end
      end

      # 通用错误信息
      class CommonFailItem < TencentCloud::Common::AbstractModel
        # @param Item: <p>uin或者groupId</p>
        # @type Item: String
        # @param FailReason: <p>错误信息</p>
        # @type FailReason: String

        attr_accessor :Item, :FailReason

        def initialize(item=nil, failreason=nil)
          @Item = item
          @FailReason = failreason
        end

        def deserialize(params)
          @Item = params['Item']
          @FailReason = params['FailReason']
        end
      end

      # 通用标签信息（用于查询展示场景），适用于表标签、字段标签等各类资产标签的轻量展示，供GetTable等接口返回使用
      class CommonTagInfo < TencentCloud::Common::AbstractModel
        # @param LabelId: 标签ID
        # @type LabelId: String
        # @param LabelName: 标签名称
        # @type LabelName: String
        # @param LabelValueId: 标签值ID，属性标签（LabelType=3）可为0
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValueId: String
        # @param LabelValue: 标签值，脱敏标签（LabelType=4）时可为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValue: String
        # @param Type: 标签类型，取值参考LabelType枚举定义：1-治理标签，2-自定义标签，3-属性标签，4-脱敏标签
        # @type Type: Integer
        # @param Deleted: 标签是否已删除。true表示该LabelId在meta_biz_label中查不到记录，标签已被物理删除；false（默认）表示标签仍存在
        # @type Deleted: Boolean

        attr_accessor :LabelId, :LabelName, :LabelValueId, :LabelValue, :Type, :Deleted

        def initialize(labelid=nil, labelname=nil, labelvalueid=nil, labelvalue=nil, type=nil, deleted=nil)
          @LabelId = labelid
          @LabelName = labelname
          @LabelValueId = labelvalueid
          @LabelValue = labelvalue
          @Type = type
          @Deleted = deleted
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @LabelValueId = params['LabelValueId']
          @LabelValue = params['LabelValue']
          @Type = params['Type']
          @Deleted = params['Deleted']
        end
      end

      # 计算资源接入方式信息
      class ComputeAccessInfo < TencentCloud::Common::AbstractModel
        # @param AccessConnectionDetail: 接入连接详情
        # @type AccessConnectionDetail: String
        # @param AccessType: 接入方式类型。枚举值：0（未指定）、1（引擎 JDBC 连接）、2（引擎 ODBC 连接）
        # @type AccessType: Integer

        attr_accessor :AccessConnectionDetail, :AccessType

        def initialize(accessconnectiondetail=nil, accesstype=nil)
          @AccessConnectionDetail = accessconnectiondetail
          @AccessType = accesstype
        end

        def deserialize(params)
          @AccessConnectionDetail = params['AccessConnectionDetail']
          @AccessType = params['AccessType']
        end
      end

      # 计算资源基本信息
      class ComputeBasicInfo < TencentCloud::Common::AbstractModel
        # @param ClusterType: 集群类型（引擎内核类型）。枚举值：SPARK（Spark 集群）、RAY（Ray 集群）、Flink（实时集群）、DORIS（TCHouse-D 集群）
        # @type ClusterType: String
        # @param EngineId: <p>引擎 ID</p>
        # @type EngineId: String
        # @param ExecAvailableStatus: 根据计算资源状态映射的执行可用状态。枚举值：0 不可用、1 可用
        # @type ExecAvailableStatus: Integer
        # @param ResourceId: <p>[已废弃，请使用 ComputeResourceId]（原描述：资源 ID）</p>
        # @type ResourceId: String
        # @param ResourceName: <p>资源名称</p>
        # @type ResourceName: String
        # @param ResourceStatus: 资源状态。枚举值：1 待创建、2 创建中、3 运行中、4 已停止、5 停止中、6 启动中、7 更新中、8 删除中、9 已删除、10 隔离中、11 已隔离、13 失败、14 续费中、15 待支付（12 未使用）
        # @type ResourceStatus: Integer
        # @param ResourceType: 资源类型。枚举值：1（平台集群，仅 CPU，用于数据接入，不支持集群类型）、2（作业集群，批量作业运行）、3（交互式集群，即席分析，支持 Spark/Doris 等引擎内核，内核由 Config.ClusterType 指定）、4（实时集群，Flink 实时任务）
        # @type ResourceType: Integer
        # @param FlinkSQLStatus: <p>Flink SQL 任务开关状态（仅实时集群 ClusterType=Flink 有意义；值域与 Oceanus ClusterSession.Status 对齐）。0-未指定；1-未开启；2-开启中；3-已开启（可承接 Flink SQL 查询）；4-开启失败；5-关闭中。上游筛选口径：ResourceType=4 且 ClusterType=Flink 且 FlinkSQLStatus=3</p>
        # @type FlinkSQLStatus: Integer
        # @param ComputeResourceId: 计算资源 ID（规范命名，替代已废弃的 ResourceId）；与 ResourceId 双写同值
        # @type ComputeResourceId: String
        # @param BillType: 计费模式。枚举值：postpaid（按量计费）、prepaid（包年包月）
        # @type BillType: String

        attr_accessor :ClusterType, :EngineId, :ExecAvailableStatus, :ResourceId, :ResourceName, :ResourceStatus, :ResourceType, :FlinkSQLStatus, :ComputeResourceId, :BillType

        def initialize(clustertype=nil, engineid=nil, execavailablestatus=nil, resourceid=nil, resourcename=nil, resourcestatus=nil, resourcetype=nil, flinksqlstatus=nil, computeresourceid=nil, billtype=nil)
          @ClusterType = clustertype
          @EngineId = engineid
          @ExecAvailableStatus = execavailablestatus
          @ResourceId = resourceid
          @ResourceName = resourcename
          @ResourceStatus = resourcestatus
          @ResourceType = resourcetype
          @FlinkSQLStatus = flinksqlstatus
          @ComputeResourceId = computeresourceid
          @BillType = billtype
        end

        def deserialize(params)
          @ClusterType = params['ClusterType']
          @EngineId = params['EngineId']
          @ExecAvailableStatus = params['ExecAvailableStatus']
          @ResourceId = params['ResourceId']
          @ResourceName = params['ResourceName']
          @ResourceStatus = params['ResourceStatus']
          @ResourceType = params['ResourceType']
          @FlinkSQLStatus = params['FlinkSQLStatus']
          @ComputeResourceId = params['ComputeResourceId']
          @BillType = params['BillType']
        end
      end

      # 计算资源配置信息
      class ComputeConfig < TencentCloud::Common::AbstractModel
        # @param AutoStartStop: <p>是否开启自动启停（默认 true）</p>
        # @type AutoStartStop: Boolean
        # @param AutoStopSeconds: <p>自动停止时间（秒），开启 AutoStartStop 后生效，集群空闲超过该时长自动挂起，传引擎时按分钟换算</p>
        # @type AutoStopSeconds: Integer
        # @param ClusterType: <p>集群类型（引擎内核类型），仅 ResourceType=3（交互式集群）等支持集群类型的场景生效。枚举值：SPARK（Spark 集群，默认）、RAY（Ray 集群，DLC Serverless Ray）、Flink（Flink 实时集群）、DORIS（Doris 集群，TCHouse-D）。不传默认 SPARK；平台集群（ResourceType=1）不支持此参数，列表集群类型显示为空</p>
        # @type ClusterType: String
        # @param ComputeType: <p>计算类型：枚举值 1-CPU（默认）、2-GPU；取值 2 时需同时传 InstanceType 和 InstanceCount</p>
        # @type ComputeType: Integer
        # @param Ext: <p>扩展信息（JSON 字符串）</p>
        # @type Ext: String
        # @param InstanceCount: <p>GPU 机器数量，范围 [1, 50]</p>
        # @type InstanceCount: Integer
        # @param InstanceType: <p>GPU 机器规格，如 GN10X.2XLARGE40</p>
        # @type InstanceType: String
        # @param MLEnabled: <p>是否支持机器学习：true-支持，false-不支持（默认 false）</p>
        # @type MLEnabled: Boolean
        # @param MaxCU: <p>最大 CU 数（仅数据接入/数据计算型可选，最小 1，最大 256，步长 1，且 max_cu &gt;= min_cu）</p>
        # @type MaxCU: Integer
        # @param MaxConcurrency: <p>数据分析型：单实例最大并发数（可选，最小 1，最大 512，步长 1，默认 32）</p>
        # @type MaxConcurrency: Integer
        # @param MaxInstances: <p>数据分析型: 实例个数，可选，最小 1，最大 200，步长 1</p>
        # @type MaxInstances: Integer
        # @param MinCU: <p>最小 CU 数（仅数据接入/数据计算型可选，最小 1，最大 256，步长 1）</p>
        # @type MinCU: Integer
        # @param MinInstances: <p>交互式集群：最小实例数</p>
        # @type MinInstances: Integer
        # @param SingleInstanceQuota: <p>数据分析型：单实例配额（CU，可选，最小 1，最大 256，步长 1）</p>
        # @type SingleInstanceQuota: Integer
        # @param Spec: <p>规格标识</p>
        # @type Spec: String
        # @param SpecSnapshot: <p>规格快照（JSON 字符串）</p>
        # @type SpecSnapshot: String
        # @param SubnetId: <p>子网 ID</p>
        # @type SubnetId: String
        # @param VpcId: <p>VPC ID</p>
        # @type VpcId: String
        # @param BoundResourceId: <p>计算资源id</p>
        # @type BoundResourceId: String
        # @param BoundComputeResourceId: <p>已绑定的计算资源 ID（规范命名，替代已废弃的 BoundResourceId）；空表示未绑定；与 BoundResourceId 双写同值</p>
        # @type BoundComputeResourceId: String
        # @param Zone: <p>可用区</p>
        # @type Zone: String

        attr_accessor :AutoStartStop, :AutoStopSeconds, :ClusterType, :ComputeType, :Ext, :InstanceCount, :InstanceType, :MLEnabled, :MaxCU, :MaxConcurrency, :MaxInstances, :MinCU, :MinInstances, :SingleInstanceQuota, :Spec, :SpecSnapshot, :SubnetId, :VpcId, :BoundResourceId, :BoundComputeResourceId, :Zone

        def initialize(autostartstop=nil, autostopseconds=nil, clustertype=nil, computetype=nil, ext=nil, instancecount=nil, instancetype=nil, mlenabled=nil, maxcu=nil, maxconcurrency=nil, maxinstances=nil, mincu=nil, mininstances=nil, singleinstancequota=nil, spec=nil, specsnapshot=nil, subnetid=nil, vpcid=nil, boundresourceid=nil, boundcomputeresourceid=nil, zone=nil)
          @AutoStartStop = autostartstop
          @AutoStopSeconds = autostopseconds
          @ClusterType = clustertype
          @ComputeType = computetype
          @Ext = ext
          @InstanceCount = instancecount
          @InstanceType = instancetype
          @MLEnabled = mlenabled
          @MaxCU = maxcu
          @MaxConcurrency = maxconcurrency
          @MaxInstances = maxinstances
          @MinCU = mincu
          @MinInstances = mininstances
          @SingleInstanceQuota = singleinstancequota
          @Spec = spec
          @SpecSnapshot = specsnapshot
          @SubnetId = subnetid
          @VpcId = vpcid
          @BoundResourceId = boundresourceid
          @BoundComputeResourceId = boundcomputeresourceid
          @Zone = zone
        end

        def deserialize(params)
          @AutoStartStop = params['AutoStartStop']
          @AutoStopSeconds = params['AutoStopSeconds']
          @ClusterType = params['ClusterType']
          @ComputeType = params['ComputeType']
          @Ext = params['Ext']
          @InstanceCount = params['InstanceCount']
          @InstanceType = params['InstanceType']
          @MLEnabled = params['MLEnabled']
          @MaxCU = params['MaxCU']
          @MaxConcurrency = params['MaxConcurrency']
          @MaxInstances = params['MaxInstances']
          @MinCU = params['MinCU']
          @MinInstances = params['MinInstances']
          @SingleInstanceQuota = params['SingleInstanceQuota']
          @Spec = params['Spec']
          @SpecSnapshot = params['SpecSnapshot']
          @SubnetId = params['SubnetId']
          @VpcId = params['VpcId']
          @BoundResourceId = params['BoundResourceId']
          @BoundComputeResourceId = params['BoundComputeResourceId']
          @Zone = params['Zone']
        end
      end

      # 控制台用户组信息（对外标准版，与内部 UserGroupRoleInfo 解耦）
      class ConsoleGroupInfo < TencentCloud::Common::AbstractModel
        # @param GroupId: 用户组 ID
        # @type GroupId: String
        # @param GroupName: 用户组名称
        # @type GroupName: String
        # @param Roles: 角色列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Roles: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String
        # @param UserCount: 用户组下用户数量
        # @type UserCount: Integer
        # @param GroupType: 用户组类型。取值为枚举数值的字符串形式："0"=控制台系统类型（包含全部user）、"1"=控制台自定义类型、"2"=工作空间系统类型、"3"=工作空间自定义类型
        # @type GroupType: String

        attr_accessor :GroupId, :GroupName, :Roles, :CreateTime, :UpdateTime, :UserCount, :GroupType

        def initialize(groupid=nil, groupname=nil, roles=nil, createtime=nil, updatetime=nil, usercount=nil, grouptype=nil)
          @GroupId = groupid
          @GroupName = groupname
          @Roles = roles
          @CreateTime = createtime
          @UpdateTime = updatetime
          @UserCount = usercount
          @GroupType = grouptype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              rolebasicinfo_tmp = RoleBasicInfo.new
              rolebasicinfo_tmp.deserialize(i)
              @Roles << rolebasicinfo_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @UserCount = params['UserCount']
          @GroupType = params['GroupType']
        end
      end

      # 控制台用户组成员信息（对外标准版，与内部 GroupUserInfo 解耦）
      class ConsoleGroupUserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: 用户 UIN
        # @type UserUin: String
        # @param UserName: 用户名
        # @type UserName: String
        # @param Nickname: 昵称
        # @type Nickname: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :UserUin, :UserName, :Nickname, :CreateTime, :UpdateTime

        def initialize(useruin=nil, username=nil, nickname=nil, createtime=nil, updatetime=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 控制台角色信息（对外标准版，与内部 Role 解耦）
      class ConsoleRoleInfo < TencentCloud::Common::AbstractModel
        # @param BasicInfo: 角色基本信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BasicInfo: :class:`Tencentcloud::Databuddy.v20260715.models.RoleBasicInfo`
        # @param MetaData: 角色元信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaData: :class:`Tencentcloud::Databuddy.v20260715.models.RoleMetaData`
        # @param Permissions: 角色权限
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permissions: Array

        attr_accessor :BasicInfo, :MetaData, :Permissions

        def initialize(basicinfo=nil, metadata=nil, permissions=nil)
          @BasicInfo = basicinfo
          @MetaData = metadata
          @Permissions = permissions
        end

        def deserialize(params)
          unless params['BasicInfo'].nil?
            @BasicInfo = RoleBasicInfo.new
            @BasicInfo.deserialize(params['BasicInfo'])
          end
          unless params['MetaData'].nil?
            @MetaData = RoleMetaData.new
            @MetaData.deserialize(params['MetaData'])
          end
          unless params['Permissions'].nil?
            @Permissions = []
            params['Permissions'].each do |i|
              rolepermission_tmp = RolePermission.new
              rolepermission_tmp.deserialize(i)
              @Permissions << rolepermission_tmp
            end
          end
        end
      end

      # 控制台用户信息（规范化，与内部 UserDetailInfo 解耦）
      class ConsoleUserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: 用户 UIN
        # @type UserUin: String
        # @param UserName: 用户名
        # @type UserName: String
        # @param Nickname: 昵称
        # @type Nickname: String
        # @param Roles: 角色列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Roles: Array
        # @param UserSource: 用户来源，group：用户组、user:用户
        # @type UserSource: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String
        # @param IsOwner: 是否主账号
        # @type IsOwner: Boolean
        # @param UserTag: 0: 普通用户 1: entraId用户
        # @type UserTag: Integer
        # @param IsAdmin: 是否具有 admin 权限的子账号
        # @type IsAdmin: Boolean

        attr_accessor :UserUin, :UserName, :Nickname, :Roles, :UserSource, :CreateTime, :UpdateTime, :IsOwner, :UserTag, :IsAdmin

        def initialize(useruin=nil, username=nil, nickname=nil, roles=nil, usersource=nil, createtime=nil, updatetime=nil, isowner=nil, usertag=nil, isadmin=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @Roles = roles
          @UserSource = usersource
          @CreateTime = createtime
          @UpdateTime = updatetime
          @IsOwner = isowner
          @UserTag = usertag
          @IsAdmin = isadmin
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              rolebasicinfo_tmp = RoleBasicInfo.new
              rolebasicinfo_tmp.deserialize(i)
              @Roles << rolebasicinfo_tmp
            end
          end
          @UserSource = params['UserSource']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @IsOwner = params['IsOwner']
          @UserTag = params['UserTag']
          @IsAdmin = params['IsAdmin']
        end
      end

      # COS 文件事件订阅配置（Location 与 COS 桶事件投递 CKafka 的联动）
      class CosEventSubscription < TencentCloud::Common::AbstractModel
        # @param InstanceId: CKafka 实例 ID，例如 ckafka-xxxxxxxx（订阅时必填）
        # @type InstanceId: String
        # @param TopicName: CKafka 主题名称（订阅时必填）
        # @type TopicName: String
        # @param RoleArn: 服务角色名称，例如 COSNotifyRole（订阅时必填；服务端按当前租户拼接完整 ARN）
        # @type RoleArn: String
        # @param Region: COS 存储桶所在地域，例如 ap-guangzhou（订阅时必填；过渡方案，后续可能改为服务端自动解析并移除）
        # @type Region: String

        attr_accessor :InstanceId, :TopicName, :RoleArn, :Region

        def initialize(instanceid=nil, topicname=nil, rolearn=nil, region=nil)
          @InstanceId = instanceid
          @TopicName = topicname
          @RoleArn = rolearn
          @Region = region
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @TopicName = params['TopicName']
          @RoleArn = params['RoleArn']
          @Region = params['Region']
        end
      end

      # CreateAnalysisSpace请求参数结构体
      class CreateAnalysisSpaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。可从当前 DataBuddy 工作空间上下文获取。</p>
        # @type WorkspaceId: String
        # @param Name: <p>分析空间名称（必填；同企业同 workspace 下唯一；1.UTF-8 不超过255字节（大约85个汉字。2.不含含/或\。3.ASCII 控制字符范围（0-31和 127）。4.去掉首尾空格后不能是.或..）</p>
        # @type Name: String
        # @param Description: <p>分析空间描述（可选）</p>
        # @type Description: String
        # @param Resources: <p>创建时同时绑定的资源列表，可选且不超过 30 条。支持 TABLE=数据表、SEMANTIC_MODEL=指标模型、ENTITY=本体实体、LOGICAL_VIEW=逻辑视图；每项传 ResourceType 和 ResourceId。</p>
        # @type Resources: Array
        # @param ExampleQuestions: <p>示例问题列表（可选；最多 20 条，单条长度不超过 500 字符）</p>
        # @type ExampleQuestions: Array
        # @param SpaceType: <p>分析空间类型，枚举值：1=普通空间（默认），2=临时分析空间（DataBuddy 一次性会话等临时场景）</p>
        # @type SpaceType: Integer
        # @param ComputeResourceId: <p>TC资源选择计算资源id（通过listComputeResources接口获取）</p>
        # @type ComputeResourceId: String
        # @param ClusterType: <p>计算资源类型标签（通过listComputeResources接口获取）</p>
        # @type ClusterType: String
        # @param HomepageImage: <p>嵌出页首页图片 URL（可选；华莱士嵌出界面优化需求）。展示位置：嵌出页首页中部品牌图区。前端上传图片后拿到 URL 再传给后端，后端仅做持久化，不校验图片内容。空串=未设置首页图片。</p>
        # @type HomepageImage: String
        # @param WelcomeMessage: <p>嵌出页首页欢迎语（可选；华莱士嵌出界面优化需求）。展示位置：嵌出页首页顶部标题下方。建议 ≤ 30 字，空串=首页不展示欢迎语。</p>
        # @type WelcomeMessage: String
        # @param Avatar: <p>用户头像（只接受cos白名单cos.wedata3.hos以及随机头像CDN：cloudcache.tencent-cloud.com/qcloud/ui/static/We_Data/*.png）</p>
        # @type Avatar: String
        # @param AsyncPrepare: <p>是否在后台准备数据资产（可选，默认 false）：true 时请求内只做参数校验，智能体置为 PREPARING 后立即返回，资源校验、写入和知识库同步在后台完成，前端轮询 GetAnalysisSpace 的 PrepareStatus；不传保持同步行为</p>
        # @type AsyncPrepare: Boolean
        # @param ReportStyle: <p>分析报告偏好：TRACEABLE=分析溯源，PRESENTATION=汇报与分享。不传时按当前租户默认规则处理。</p>
        # @type ReportStyle: String

        attr_accessor :WorkspaceId, :Name, :Description, :Resources, :ExampleQuestions, :SpaceType, :ComputeResourceId, :ClusterType, :HomepageImage, :WelcomeMessage, :Avatar, :AsyncPrepare, :ReportStyle

        def initialize(workspaceid=nil, name=nil, description=nil, resources=nil, examplequestions=nil, spacetype=nil, computeresourceid=nil, clustertype=nil, homepageimage=nil, welcomemessage=nil, avatar=nil, asyncprepare=nil, reportstyle=nil)
          @WorkspaceId = workspaceid
          @Name = name
          @Description = description
          @Resources = resources
          @ExampleQuestions = examplequestions
          @SpaceType = spacetype
          @ComputeResourceId = computeresourceid
          @ClusterType = clustertype
          @HomepageImage = homepageimage
          @WelcomeMessage = welcomemessage
          @Avatar = avatar
          @AsyncPrepare = asyncprepare
          @ReportStyle = reportstyle
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @Name = params['Name']
          @Description = params['Description']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              analysisspaceresourceitem_tmp = AnalysisSpaceResourceItem.new
              analysisspaceresourceitem_tmp.deserialize(i)
              @Resources << analysisspaceresourceitem_tmp
            end
          end
          @ExampleQuestions = params['ExampleQuestions']
          @SpaceType = params['SpaceType']
          @ComputeResourceId = params['ComputeResourceId']
          @ClusterType = params['ClusterType']
          @HomepageImage = params['HomepageImage']
          @WelcomeMessage = params['WelcomeMessage']
          @Avatar = params['Avatar']
          @AsyncPrepare = params['AsyncPrepare']
          @ReportStyle = params['ReportStyle']
        end
      end

      # CreateAnalysisSpace返回参数结构体
      class CreateAnalysisSpaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateAnalysisSpaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateAnalysisSpaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建分析空间响应（仅返回 Key，详情请调 GetAnalysisSpace）
      class CreateAnalysisSpaceRsp < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: 新建分析空间唯一标识。请保存该值，用于后续 GetAnalysisSpace、UpdateAnalysisSpace、DeleteAnalysisSpace 及资源绑定相关接口。
        # @type AnalysisSpaceId: String
        # @param PrepareStatus: <p>数据资产准备状态：同步执行时为 READY，后台准备时为 PREPARING</p>
        # @type PrepareStatus: String

        attr_accessor :AnalysisSpaceId, :PrepareStatus

        def initialize(analysisspaceid=nil, preparestatus=nil)
          @AnalysisSpaceId = analysisspaceid
          @PrepareStatus = preparestatus
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @PrepareStatus = params['PrepareStatus']
        end
      end

      # CreateCatalog请求参数结构体
      class CreateCatalogRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>catalog名称</p>
        # @type Name: String
        # @param Type: <p>catalog类型, 可选值TABLE、MODEL、VOLUME</p>
        # @type Type: String
        # @param WorkspaceId: <p>工作空间唯一id</p>
        # @type WorkspaceId: String
        # @param Comment: <p>描述</p>
        # @type Comment: String
        # @param ConnectionId: <p>connection 的 ID，通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（融合版新增字段），取值参考 CatalogSourceEnum：METALAKE（专业版）/ CONNECTION（分析版），不传时默认按 METALAKE 处理</p>
        # @type CatalogSource: String
        # @param ConnectionCatalogName: <p>连接侧数据目录名或数据库名，三段式数据源必填，二段式数据源（如 MySQL）不填。Doris/StarRocks/TChouse-D 等 MySQL 内核三段式数据源填写 external catalog 名称；PostgreSQL/Tencent PG/GaussDB/Hologres 等 PG 内核三段式数据源填写 databaseName；MySQL 等二段式数据源不填。</p>
        # @type ConnectionCatalogName: String
        # @param AutoCollectConfig: 自动元数据采集配置，可选；仅适用于原接口创建 CONNECTION 直连目录，不参与目录创建逻辑。按外层 message presence 区分行为：未传时保持旧行为，仅创建目录，不创建采集任务；已传且配置合法时，目录创建成功后创建采集任务，并固定立即运行一次；显式传 {} 属于非法配置，但不阻塞目录创建、不回滚目录，目录保留且不创建采集任务。自动采集结果不扩展 CreateCatalogRsp；响应仍只返回 CatalogId。
        # @type AutoCollectConfig: :class:`Tencentcloud::Databuddy.v20260715.models.CatalogAutoCollectConfig`

        attr_accessor :Name, :Type, :WorkspaceId, :Comment, :ConnectionId, :CatalogSource, :ConnectionCatalogName, :AutoCollectConfig

        def initialize(name=nil, type=nil, workspaceid=nil, comment=nil, connectionid=nil, catalogsource=nil, connectioncatalogname=nil, autocollectconfig=nil)
          @Name = name
          @Type = type
          @WorkspaceId = workspaceid
          @Comment = comment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
          @ConnectionCatalogName = connectioncatalogname
          @AutoCollectConfig = autocollectconfig
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @WorkspaceId = params['WorkspaceId']
          @Comment = params['Comment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
          @ConnectionCatalogName = params['ConnectionCatalogName']
          unless params['AutoCollectConfig'].nil?
            @AutoCollectConfig = CatalogAutoCollectConfig.new
            @AutoCollectConfig.deserialize(params['AutoCollectConfig'])
          end
        end
      end

      # CreateCatalog返回参数结构体
      class CreateCatalogResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建catalog响应</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateCatalogRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateCatalogRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建数据目录的响应
      class CreateCatalogRsp < TencentCloud::Common::AbstractModel
        # @param CatalogId: 新创建的数据目录的id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogId: String
        # @param MetaCollectTaskConfigured: 采集任务是否正常配置：仅确认任务已持久化时为 true；未开启、创建失败或无法确认时为 false。不包含首次执行结果，目录创建结果不受该字段影响。
        # @type MetaCollectTaskConfigured: Boolean

        attr_accessor :CatalogId, :MetaCollectTaskConfigured

        def initialize(catalogid=nil, metacollecttaskconfigured=nil)
          @CatalogId = catalogid
          @MetaCollectTaskConfigured = metacollecttaskconfigured
        end

        def deserialize(params)
          @CatalogId = params['CatalogId']
          @MetaCollectTaskConfigured = params['MetaCollectTaskConfigured']
        end
      end

      # CreateCompute请求参数结构体
      class CreateComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param ResourceName: <p>计算资源名称，字母、数字、下划线，最大 128 字符</p>
        # @type ResourceName: String
        # @param ResourceType: 计算资源类型，必填，无默认值，需显式指定下列取值之一。枚举值：1（平台集群，仅 CPU，用于数据接入，不支持集群类型）、2（作业集群，批量作业运行）、3（交互式集群，即席分析，支持 Spark/Doris 等引擎内核，内核由 Config.ClusterType 指定）、4（实时集群，Flink 实时任务）。需创建带引擎内核的集群（如 Spark）请传 3，并配合 Config.ClusterType 字段
        # @type ResourceType: Integer
        # @param BillType: 计费模式。枚举值：postpaid（按量计费，默认值）、prepaid（包年包月）。规则：取值 prepaid 时必须同时传 PayInfo（TimeSpan 取 1~120）；取值 postpaid 时不应传 PayInfo；不传默认 postpaid
        # @type BillType: String
        # @param Config: <p>资源配置信息</p>
        # @type Config: :class:`Tencentcloud::Databuddy.v20260715.models.ComputeConfig`
        # @param CreateType: 资源创建方式，可选，不传默认为 0。枚举值：0（未指定）、1（仅创建，集群创建后不自动启动）、2（创建并启动，集群创建后自动拉起）。0 与 1 行为一致，均为仅创建；ResourceType=2（作业集群）时后端强制按 2 处理，此参数不生效
        # @type CreateType: Integer
        # @param Description: <p>描述信息，最大 300 字符，可选</p>
        # @type Description: String
        # @param EngineId: 引擎 ID，仅包年包月（BillType=prepaid）场景需要传入：Ray 集群传在 DLC 购买页预创建的引擎 ID，TCHouse-D（ClusterType=DORIS）集群传在 TCHouse-D 购买页预生成的集群 ID；按量计费（postpaid）场景无需传入，由平台自动创建引擎
        # @type EngineId: String
        # @param EngineVersion: 引擎镜像版本，可选。对应引擎镜像 ID，如 "Standard-S 1.1"、"Ai-Universal"。不传默认使用最新版本；传入时需在配置的镜像列表中存在，否则报错
        # @type EngineVersion: String
        # @param PayInfo: 付费信息，仅 BillType=prepaid（包年包月）时必填，postpaid 时不应传。TimeSpan：购买时长，必填，1~120；TimeUnit：时长单位，m-月（默认）、y-年；AutoRenew：续费方式，0-手动续费（默认）、1-自动续费、2-明确不续费
        # @type PayInfo: :class:`Tencentcloud::Databuddy.v20260715.models.PayInfoOpenAPI`

        attr_accessor :WorkspaceId, :ResourceName, :ResourceType, :BillType, :Config, :CreateType, :Description, :EngineId, :EngineVersion, :PayInfo

        def initialize(workspaceid=nil, resourcename=nil, resourcetype=nil, billtype=nil, config=nil, createtype=nil, description=nil, engineid=nil, engineversion=nil, payinfo=nil)
          @WorkspaceId = workspaceid
          @ResourceName = resourcename
          @ResourceType = resourcetype
          @BillType = billtype
          @Config = config
          @CreateType = createtype
          @Description = description
          @EngineId = engineid
          @EngineVersion = engineversion
          @PayInfo = payinfo
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ResourceName = params['ResourceName']
          @ResourceType = params['ResourceType']
          @BillType = params['BillType']
          unless params['Config'].nil?
            @Config = ComputeConfig.new
            @Config.deserialize(params['Config'])
          end
          @CreateType = params['CreateType']
          @Description = params['Description']
          @EngineId = params['EngineId']
          @EngineVersion = params['EngineVersion']
          unless params['PayInfo'].nil?
            @PayInfo = PayInfoOpenAPI.new
            @PayInfo.deserialize(params['PayInfo'])
          end
        end
      end

      # CreateCompute返回参数结构体
      class CreateComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建计算资源返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建计算资源返回结果
      class CreateComputeRsp < TencentCloud::Common::AbstractModel
        # @param ResourceId: [已废弃，请使用 ComputeResourceId] 创建成功返回的计算资源 ID；与 ComputeResourceId 双写同值
        # @type ResourceId: String
        # @param ComputeResourceId: 创建成功返回的计算资源 ID（规范命名，替代已废弃的 ResourceId）；与 ResourceId 双写同值
        # @type ComputeResourceId: String

        attr_accessor :ResourceId, :ComputeResourceId

        def initialize(resourceid=nil, computeresourceid=nil)
          @ResourceId = resourceid
          @ComputeResourceId = computeresourceid
        end

        def deserialize(params)
          @ResourceId = params['ResourceId']
          @ComputeResourceId = params['ComputeResourceId']
        end
      end

      # CreateConsoleGroup请求参数结构体
      class CreateConsoleGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupName: <p>用户组名称</p>
        # @type GroupName: String
        # @param GroupNickname: <p>用户组别名</p>
        # @type GroupNickname: String
        # @param Description: <p>用户组描述</p>
        # @type Description: String

        attr_accessor :GroupName, :GroupNickname, :Description

        def initialize(groupname=nil, groupnickname=nil, description=nil)
          @GroupName = groupname
          @GroupNickname = groupnickname
          @Description = description
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          @GroupNickname = params['GroupNickname']
          @Description = params['Description']
        end
      end

      # CreateConsoleGroup返回参数结构体
      class CreateConsoleGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateConsoleGroupRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateConsoleGroupRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建控制台用户组响应
      class CreateConsoleGroupRsp < TencentCloud::Common::AbstractModel
        # @param GroupId: 创建成功的用户组 ID
        # @type GroupId: String

        attr_accessor :GroupId

        def initialize(groupid=nil)
          @GroupId = groupid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
        end
      end

      # CreateExperiment请求参数结构体
      class CreateExperimentRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填），可通过 ListWorkspaces 接口获取（返回 Items[].WorkspaceId）</p>
        # @type WorkspaceId: String
        # @param Name: <p>实验名称（必填），同一工作空间内唯一</p>
        # @type Name: String
        # @param Type: <p>实验类型（必填），取值：MACHINE_LEARNING（机器学习）/ CLASSIFICATION（分类）/ REGRESSION（回归）/ FORECASTING（时间序列预测）/ AGENT（智能体）。传入其他值将返回 InvalidParameter.ExperimentTypeInvalid</p>
        # @type Type: String
        # @param Description: <p>实验描述（可选），建议长度不超过 1024 字符</p>
        # @type Description: String
        # @param StudioId: <p>Studio目录树文件夹节点ID（可选），即实验所在的目录节点，可通过 ListFiles 接口获取（返回 Items[].Node.FileId）</p>
        # @type StudioId: String
        # @param Tags: <p>实验标签列表（可选），由调用方自定义的 key/value 键值对（key、value 均为字符串），无需从其他接口获取；系统保留标签 key 会被忽略</p>
        # @type Tags: Array
        # @param AutoMlConf: <p>AutoML配置（可选，仅 Type 为 CLASSIFICATION/REGRESSION/FORECASTING 时需要），包含评估指标、搜索空间、最大运行时间/次数/并发等。未传时默认值：MaxRuntimeMinutes=60、MaxRunCount=100、MaxConcurrency=1；EvaluationMetric 与 SearchSpace 默认值见字段说明</p>
        # @type AutoMlConf: :class:`Tencentcloud::Databuddy.v20260715.models.AutoMlConf`
        # @param TrainingData: <p>训练数据配置（可选，仅 AutoML 类型实验需要），指定训练数据表（Catalog.Schema.Table 三段式，可通过 ListCatalogs/ListSchemas/ListTables 接口获取）与目标标签列</p>
        # @type TrainingData: :class:`Tencentcloud::Databuddy.v20260715.models.TrainingData`
        # @param ResourceGroupId: <p>计算资源组ID（Type 为 CLASSIFICATION/REGRESSION/FORECASTING 时必填，其他类型可选），指定实验运行所使用的计算资源，可通过 ListComputeResourceOptions 接口获取（返回 Resources[].BasicInfo.ResourceId）</p>
        # @type ResourceGroupId: String

        attr_accessor :WorkspaceId, :Name, :Type, :Description, :StudioId, :Tags, :AutoMlConf, :TrainingData, :ResourceGroupId

        def initialize(workspaceid=nil, name=nil, type=nil, description=nil, studioid=nil, tags=nil, automlconf=nil, trainingdata=nil, resourcegroupid=nil)
          @WorkspaceId = workspaceid
          @Name = name
          @Type = type
          @Description = description
          @StudioId = studioid
          @Tags = tags
          @AutoMlConf = automlconf
          @TrainingData = trainingdata
          @ResourceGroupId = resourcegroupid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @Name = params['Name']
          @Type = params['Type']
          @Description = params['Description']
          @StudioId = params['StudioId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              experimenttag_tmp = ExperimentTag.new
              experimenttag_tmp.deserialize(i)
              @Tags << experimenttag_tmp
            end
          end
          unless params['AutoMlConf'].nil?
            @AutoMlConf = AutoMlConf.new
            @AutoMlConf.deserialize(params['AutoMlConf'])
          end
          unless params['TrainingData'].nil?
            @TrainingData = TrainingData.new
            @TrainingData.deserialize(params['TrainingData'])
          end
          @ResourceGroupId = params['ResourceGroupId']
        end
      end

      # CreateExperiment返回参数结构体
      class CreateExperimentResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateExperimentRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateExperimentRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建实验响应
      class CreateExperimentRsp < TencentCloud::Common::AbstractModel
        # @param ExperimentId: 创建的实验ID
        # @type ExperimentId: String

        attr_accessor :ExperimentId

        def initialize(experimentid=nil)
          @ExperimentId = experimentid
        end

        def deserialize(params)
          @ExperimentId = params['ExperimentId']
        end
      end

      # CreateFile请求参数结构体
      class CreateFileRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。来源：ListWorkspaces 接口返回的 WorkspaceId</p>
        # @type WorkspaceId: String
        # @param FileName: <p>文件名，含后缀，最长 255 字节。不能以 . 或 .. 开头/结尾，不能含空格与控制字符</p>
        # @type FileName: String
        # @param ParentFolderPath: <p>父文件夹路径，以 / 开头、末尾不带 /，根目录传 /。来源：ListFiles 接口返回的 Path</p>
        # @type ParentFolderPath: String
        # @param FileType: <p>文件类型。取值：FILE（普通文件/脚本）、NOTEBOOK_FILE（Notebook）、SQL_FILE（SQL文件）。对应 common/domain/entity.proto EntityType</p>
        # @type FileType: String
        # @param FileConfig: <p>文件运行配置</p>
        # @type FileConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileConfig`
        # @param BundleId: <p>绑定的 BundleId。来源：ListBundles 接口返回的 BundleId</p>
        # @type BundleId: String
        # @param BundleInfo: <p>绑定的 BundleInfo，JSON 字符串</p>
        # @type BundleInfo: String
        # @param Storage: <p>文件初始内容。不传则按FileType 生成默认内容</p>
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.FileStorage`
        # @param ExtractArchive: 是否将 Storage 中的 ZIP 文件异步解压创建，默认 false。true 时异步作业由 Workspace 负责全生命周期，响应仅通过 AsyncOperation 返回作业信息（FileId 为空）；作业进度查询由基础平台 WS 接口实现，不在本协议中定义。
        # @type ExtractArchive: Boolean

        attr_accessor :WorkspaceId, :FileName, :ParentFolderPath, :FileType, :FileConfig, :BundleId, :BundleInfo, :Storage, :ExtractArchive

        def initialize(workspaceid=nil, filename=nil, parentfolderpath=nil, filetype=nil, fileconfig=nil, bundleid=nil, bundleinfo=nil, storage=nil, extractarchive=nil)
          @WorkspaceId = workspaceid
          @FileName = filename
          @ParentFolderPath = parentfolderpath
          @FileType = filetype
          @FileConfig = fileconfig
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @Storage = storage
          @ExtractArchive = extractarchive
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FileName = params['FileName']
          @ParentFolderPath = params['ParentFolderPath']
          @FileType = params['FileType']
          unless params['FileConfig'].nil?
            @FileConfig = FileConfig.new
            @FileConfig.deserialize(params['FileConfig'])
          end
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          unless params['Storage'].nil?
            @Storage = FileStorage.new
            @Storage.deserialize(params['Storage'])
          end
          @ExtractArchive = params['ExtractArchive']
        end
      end

      # CreateFile返回参数结构体
      class CreateFileResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.FileInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = FileInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateFolder请求参数结构体
      class CreateFolderRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间名称</p>
        # @type WorkspaceId: String
        # @param FolderName: <p>文件夹名称</p>
        # @type FolderName: String
        # @param FolderType: <p>文件夹类型</p><p>枚举值：</p><ul><li>FOLDER： 文件夹</li><li>GIT_FOLDER： git文件夹</li></ul>
        # @type FolderType: String
        # @param ParentFolder: <p>父节点</p>
        # @type ParentFolder: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`
        # @param GitConfig: <p>git配置，FolderType=GIT_FOLDER 时必填</p>
        # @type GitConfig: :class:`Tencentcloud::Databuddy.v20260715.models.GitRepoConfig`

        attr_accessor :WorkspaceId, :FolderName, :FolderType, :ParentFolder, :GitConfig

        def initialize(workspaceid=nil, foldername=nil, foldertype=nil, parentfolder=nil, gitconfig=nil)
          @WorkspaceId = workspaceid
          @FolderName = foldername
          @FolderType = foldertype
          @ParentFolder = parentfolder
          @GitConfig = gitconfig
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FolderName = params['FolderName']
          @FolderType = params['FolderType']
          unless params['ParentFolder'].nil?
            @ParentFolder = FolderLocator.new
            @ParentFolder.deserialize(params['ParentFolder'])
          end
          unless params['GitConfig'].nil?
            @GitConfig = GitRepoConfig.new
            @GitConfig.deserialize(params['GitConfig'])
          end
        end
      end

      # CreateFolder返回参数结构体
      class CreateFolderResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建文件夹结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateFolderRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateFolderRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建文件夹回包
      class CreateFolderRsp < TencentCloud::Common::AbstractModel
        # @param FolderId: <p>文件夹 ID</p>
        # @type FolderId: String

        attr_accessor :FolderId

        def initialize(folderid=nil)
          @FolderId = folderid
        end

        def deserialize(params)
          @FolderId = params['FolderId']
        end
      end

      # CreateLocation请求参数结构体
      class CreateLocationRequest < TencentCloud::Common::AbstractModel
        # @param FileEventSubscription: COS 文件事件订阅配置，可选；不设置时不订阅（仅 COS 类型 Location 生效）。设置时先订阅 COS 桶事件投递到 CKafka 再创建 Location，创建失败自动回滚退订
        # @type FileEventSubscription: :class:`Tencentcloud::Databuddy.v20260715.models.CosEventSubscription`

        attr_accessor :FileEventSubscription

        def initialize(fileeventsubscription=nil)
          @FileEventSubscription = fileeventsubscription
        end

        def deserialize(params)
          unless params['FileEventSubscription'].nil?
            @FileEventSubscription = CosEventSubscription.new
            @FileEventSubscription.deserialize(params['FileEventSubscription'])
          end
        end
      end

      # CreateLocation返回参数结构体
      class CreateLocationResponse < TencentCloud::Common::AbstractModel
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

      # CreateModel请求参数结构体
      class CreateModelRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: catalog 信息
        # @type CatalogName: String
        # @param SchemaName: schema 信息
        # @type SchemaName: String
        # @param ModelName: 模型名称
        # @type ModelName: String
        # @param WorkspaceId: 调用时所在workspace唯一id
        # @type WorkspaceId: String
        # @param Comment: 描述信息
        # @type Comment: String
        # @param Properties: 扩展参数
        # @type Properties: Array

        attr_accessor :CatalogName, :SchemaName, :ModelName, :WorkspaceId, :Comment, :Properties

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, workspaceid=nil, comment=nil, properties=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @WorkspaceId = workspaceid
          @Comment = comment
          @Properties = properties
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @WorkspaceId = params['WorkspaceId']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
        end
      end

      # CreateModel返回参数结构体
      class CreateModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: 创建返回模型信息
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateModelRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateModelRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建模型返回数据
      class CreateModelRsp < TencentCloud::Common::AbstractModel
        # @param Model: 模型信息
        # @type Model: :class:`Tencentcloud::Databuddy.v20260715.models.ModelInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # CreateModelVersion请求参数结构体
      class CreateModelVersionRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param Uri: <p>地址</p>
        # @type Uri: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param Aliases: <p>别名列表</p>
        # @type Aliases: Array
        # @param Comment: <p>描述</p>
        # @type Comment: String
        # @param Properties: <p>扩展信息</p>
        # @type Properties: Array

        attr_accessor :CatalogName, :SchemaName, :ModelName, :Uri, :WorkspaceId, :Aliases, :Comment, :Properties

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, uri=nil, workspaceid=nil, aliases=nil, comment=nil, properties=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @Uri = uri
          @WorkspaceId = workspaceid
          @Aliases = aliases
          @Comment = comment
          @Properties = properties
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @Uri = params['Uri']
          @WorkspaceId = params['WorkspaceId']
          @Aliases = params['Aliases']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
        end
      end

      # CreateModelVersion返回参数结构体
      class CreateModelVersionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateModelVersionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateModelVersionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建模型版本返回
      class CreateModelVersionRsp < TencentCloud::Common::AbstractModel
        # @param Created: 创建成功
        # @type Created: Boolean

        attr_accessor :Created

        def initialize(created=nil)
          @Created = created
        end

        def deserialize(params)
          @Created = params['Created']
        end
      end

      # CreateQuery请求参数结构体
      class CreateQueryRequest < TencentCloud::Common::AbstractModel
        # @param QueryName: <p>SQL脚本名称，必填</p>
        # @type QueryName: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param ParentFolderId: <p>父文件夹ID，根目录为空字符串。来源：ListFiles 接口返回的 FileId</p>
        # @type ParentFolderId: String

        attr_accessor :QueryName, :WorkspaceId, :ParentFolderId

        def initialize(queryname=nil, workspaceid=nil, parentfolderid=nil)
          @QueryName = queryname
          @WorkspaceId = workspaceid
          @ParentFolderId = parentfolderid
        end

        def deserialize(params)
          @QueryName = params['QueryName']
          @WorkspaceId = params['WorkspaceId']
          @ParentFolderId = params['ParentFolderId']
        end
      end

      # CreateQuery返回参数结构体
      class CreateQueryResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>SQL脚本详情返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.QueryRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = QueryRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateScheduledTask请求参数结构体
      class CreateScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID（通过listWorkSpaces接口获取）</p>
        # @type WorkspaceId: String
        # @param Name: <p>任务名称，最大 256 字符</p>
        # @type Name: String
        # @param Schedule: <p>六段 cron 表达式</p>
        # @type Schedule: String
        # @param SessionType: <p>会话类型：1=数据分析，2=数据工程</p>
        # @type SessionType: Integer
        # @param ScheduleType: <p>调度类型：1=每天，2=间隔，3=单次</p>
        # @type ScheduleType: Integer
        # @param Prompt: <p>任务提示词（与 Prompts 二选一——结构化块模式下可不传本字段）</p><p>任务提示词</p>
        # @type Prompt: String
        # @param AnalysisSpaceId: <p>分析空间 ID（可选，含数据分析任务；通过 listAnalysisSpaces 接口获取）。不传时，执行前由后端默认创建隐藏智能体；传了则必须是当前工作空间下存在的分析空间</p>
        # @type AnalysisSpaceId: String
        # @param SkillIds: <p>技能 ID 列表（通过listCustomSkills接口获取）</p>
        # @type SkillIds: String
        # @param ModelId: <p>模型 ID（通过listAIModels接口获取）</p>
        # @type ModelId: String
        # @param StartTime: <p>上海时区本地零点的毫秒时间戳字符串；0 表示不传</p>
        # @type StartTime: String
        # @param EndTime: <p>上海时区本地零点的毫秒时间戳字符串；0 表示不传</p>
        # @type EndTime: String
        # @param MCPIds: <p>mcpid列表（mcpconnectionid），通过listMcpConnectors接口获取</p>
        # @type MCPIds: String
        # @param Files: <p>本次新上传的文件列表，在 Prompt 中通过占位符 [file:FileId/Name] 引用；创建时一次性写入任务沙箱 /root/uploads/{FileId}/{Name}，不落库。</p>
        # @type Files: Array
        # @param Timezone: <p>标准时区，如 <code>Asia/Shanghai</code></p>
        # @type Timezone: String
        # @param AlarmEnabled: <p>是否开启失败告警</p>
        # @type AlarmEnabled: Boolean
        # @param AlarmChannels: <p>告警渠道</p><p>参数格式：<code>AlarmEnabled=true</code> 时必填且必须是合法 JSON 数组（元素含 <code>notificationId</code>），≤512 字符</p>
        # @type AlarmChannels: String
        # @param Prompts: <p>结构化提示词块（与 ChatDataClaw prompt[] 对齐；与 Prompt 互斥，同传报错；文件类块的临时 URL 不可持久化，按 Name 与 Files 匹配转稳定引用）</p>
        # @type Prompts: Array
        # @param Tags: <p>模板 Tags，英文逗号分隔，整体最多 256 字符；不传表示无标签。</p>
        # @type Tags: String
        # @param TimeZone: <p>调度时区（IANA，如 Asia/Shanghai）。不传时使用部署地域默认时区；与 Timezone 同传时必须同值。</p>
        # @type TimeZone: String

        attr_accessor :WorkspaceId, :Name, :Schedule, :SessionType, :ScheduleType, :Prompt, :AnalysisSpaceId, :SkillIds, :ModelId, :StartTime, :EndTime, :MCPIds, :Files, :Timezone, :AlarmEnabled, :AlarmChannels, :Prompts, :Tags, :TimeZone
        extend Gem::Deprecate
        deprecate :Timezone, :none, 2026, 12
        deprecate :Timezone=, :none, 2026, 12

        def initialize(workspaceid=nil, name=nil, schedule=nil, sessiontype=nil, scheduletype=nil, prompt=nil, analysisspaceid=nil, skillids=nil, modelid=nil, starttime=nil, endtime=nil, mcpids=nil, files=nil, alarmenabled=nil, alarmchannels=nil, prompts=nil, tags=nil, timezone=nil)
          @WorkspaceId = workspaceid
          @Name = name
          @Schedule = schedule
          @SessionType = sessiontype
          @ScheduleType = scheduletype
          @Prompt = prompt
          @AnalysisSpaceId = analysisspaceid
          @SkillIds = skillids
          @ModelId = modelid
          @StartTime = starttime
          @EndTime = endtime
          @MCPIds = mcpids
          @Files = files
          @AlarmEnabled = alarmenabled
          @AlarmChannels = alarmchannels
          @Prompts = prompts
          @Tags = tags
          @TimeZone = timezone
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @Name = params['Name']
          @Schedule = params['Schedule']
          @SessionType = params['SessionType']
          @ScheduleType = params['ScheduleType']
          @Prompt = params['Prompt']
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @SkillIds = params['SkillIds']
          @ModelId = params['ModelId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MCPIds = params['MCPIds']
          unless params['Files'].nil?
            @Files = []
            params['Files'].each do |i|
              scheduledtaskfile_tmp = ScheduledTaskFile.new
              scheduledtaskfile_tmp.deserialize(i)
              @Files << scheduledtaskfile_tmp
            end
          end
          @AlarmEnabled = params['AlarmEnabled']
          @AlarmChannels = params['AlarmChannels']
          unless params['Prompts'].nil?
            @Prompts = []
            params['Prompts'].each do |i|
              scheduledtaskpromptblock_tmp = ScheduledTaskPromptBlock.new
              scheduledtaskpromptblock_tmp.deserialize(i)
              @Prompts << scheduledtaskpromptblock_tmp
            end
          end
          @Tags = params['Tags']
          @TimeZone = params['TimeZone']
        end
      end

      # CreateScheduledTask返回参数结构体
      class CreateScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateScheduledTaskRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateScheduledTaskRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建定时任务响应
      class CreateScheduledTaskRsp < TencentCloud::Common::AbstractModel
        # @param Task: 创建的任务详情
        # @type Task: :class:`Tencentcloud::Databuddy.v20260715.models.ScheduledTaskDetail`

        attr_accessor :Task

        def initialize(task=nil)
          @Task = task
        end

        def deserialize(params)
          unless params['Task'].nil?
            @Task = ScheduledTaskDetail.new
            @Task.deserialize(params['Task'])
          end
        end
      end

      # CreateSchema请求参数结构体
      class CreateSchemaRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>catalog名称</p>
        # @type CatalogName: String
        # @param Name: <p>schema名称</p>
        # @type Name: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param Comment: <p>描述</p>
        # @type Comment: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。分析版catalog不支持创建schema，传入非空时服务端返回ANA_CATALOG_NOT_SUPPORTED错误。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :Name, :WorkspaceId, :Comment, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, name=nil, workspaceid=nil, comment=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @Name = name
          @WorkspaceId = workspaceid
          @Comment = comment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @Name = params['Name']
          @WorkspaceId = params['WorkspaceId']
          @Comment = params['Comment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # CreateSchema返回参数结构体
      class CreateSchemaResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>schema信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateSchemaRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateSchemaRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建schema的响应
      class CreateSchemaRsp < TencentCloud::Common::AbstractModel
        # @param Schema: schema信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Schema: :class:`Tencentcloud::Databuddy.v20260715.models.Schema`

        attr_accessor :Schema

        def initialize(schema=nil)
          @Schema = schema
        end

        def deserialize(params)
          unless params['Schema'].nil?
            @Schema = Schema.new
            @Schema.deserialize(params['Schema'])
          end
        end
      end

      # CreateSemanticModel请求参数结构体
      class CreateSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Async: <p>异步开关,缺省false保持同步;true时始终返回TaskId+TaskStatus=RUNNING</p>
        # @type Async: Boolean

        attr_accessor :YamlContent, :WorkspaceId, :Async

        def initialize(yamlcontent=nil, workspaceid=nil, async=nil)
          @YamlContent = yamlcontent
          @WorkspaceId = workspaceid
          @Async = async
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @WorkspaceId = params['WorkspaceId']
          @Async = params['Async']
        end
      end

      # CreateSemanticModel返回参数结构体
      class CreateSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.YamlOpRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = YamlOpRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建标签入参（CreateTags 接口 Tags 列表的元素）
      class CreateTagInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>标签名称（必填，最大长度255）</p>
        # @type Name: String
        # @param Description: <p>标签描述（可选，最大长度1000）</p>
        # @type Description: String
        # @param Control: <p>管控状态（可选，默认为 1 未管控）</p><p>枚举值：</p><ul><li>1：UNCONTROLLED：未管控</li><li>2：SYSTEM_CONTROLLED：系统定义已管控</li><li>3：CUSTOMER_CONTROLLED：用户自定义已管控</li></ul>
        # @type Control: Integer
        # @param TagValues: <p>标签值列表（可选）；Type=4（脱敏标签）时非必填</p>
        # @type TagValues: Array
        # @param Type: <p>标签类型</p><p>枚举值：</p><ul><li>1：治理标签</li><li>2：自定义标签</li><li>3：属性标签</li><li>4：脱敏标签</li></ul>
        # @type Type: Integer
        # @param SourceType: <p>标签来源类型</p><p>枚举值：</p><ul><li>1：系统标签</li><li>2：自定义标签</li></ul>
        # @type SourceType: Integer
        # @param SecurityTypes: <p>安全规范类型列表，仅对脱敏标签（Type=4）有效</p><p>枚举值：PII / GDPR / HIPAA / PCI-DSS / CCPA / PDPA</p>
        # @type SecurityTypes: Array
        # @param PolicyId: <p>关联的脱敏策略ID（仅当 Type=4 脱敏标签时有效，可空）。空字符串=不关联策略，仅创建标签</p>
        # @type PolicyId: String
        # @param PolicyBindingWorkspaceId: <p>关联调用方的工作空间ID（仅当 PolicyId 非空时有效）</p>
        # @type PolicyBindingWorkspaceId: String

        attr_accessor :Name, :Description, :Control, :TagValues, :Type, :SourceType, :SecurityTypes, :PolicyId, :PolicyBindingWorkspaceId

        def initialize(name=nil, description=nil, control=nil, tagvalues=nil, type=nil, sourcetype=nil, securitytypes=nil, policyid=nil, policybindingworkspaceid=nil)
          @Name = name
          @Description = description
          @Control = control
          @TagValues = tagvalues
          @Type = type
          @SourceType = sourcetype
          @SecurityTypes = securitytypes
          @PolicyId = policyid
          @PolicyBindingWorkspaceId = policybindingworkspaceid
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          @Control = params['Control']
          unless params['TagValues'].nil?
            @TagValues = []
            params['TagValues'].each do |i|
              createtagvalueinfo_tmp = CreateTagValueInfo.new
              createtagvalueinfo_tmp.deserialize(i)
              @TagValues << createtagvalueinfo_tmp
            end
          end
          @Type = params['Type']
          @SourceType = params['SourceType']
          @SecurityTypes = params['SecurityTypes']
          @PolicyId = params['PolicyId']
          @PolicyBindingWorkspaceId = params['PolicyBindingWorkspaceId']
        end
      end

      # 创建标签单条结果
      class CreateTagResultItem < TencentCloud::Common::AbstractModel
        # @param TagName: 标签名称（回填请求入参 Tags[].Name）
        # @type TagName: String
        # @param TagId: 标签 ID；Result=1 时非 0，Result=2 时为 0
        # @type TagId: String
        # @param Result: 处理结果状态码；1-成功（含同名复用），2-失败
        # @type Result: Integer
        # @param IsNewAdd: 是否本次新增；true-本次新建，false-同名已存在复用
        # @type IsNewAdd: Boolean
        # @param ErrorCode: 失败错误码（Result=2 时非空）
        # @type ErrorCode: String
        # @param ErrorMessage: 失败错误文案（Result=2 时非空）
        # @type ErrorMessage: String
        # @param TagValues: 该标签下的标签值创建结果（顺序与请求 Tags[i].TagValues[] 对应）
        # @type TagValues: Array

        attr_accessor :TagName, :TagId, :Result, :IsNewAdd, :ErrorCode, :ErrorMessage, :TagValues

        def initialize(tagname=nil, tagid=nil, result=nil, isnewadd=nil, errorcode=nil, errormessage=nil, tagvalues=nil)
          @TagName = tagname
          @TagId = tagid
          @Result = result
          @IsNewAdd = isnewadd
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
          @TagValues = tagvalues
        end

        def deserialize(params)
          @TagName = params['TagName']
          @TagId = params['TagId']
          @Result = params['Result']
          @IsNewAdd = params['IsNewAdd']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
          unless params['TagValues'].nil?
            @TagValues = []
            params['TagValues'].each do |i|
              createtagvalueresultitem_tmp = CreateTagValueResultItem.new
              createtagvalueresultitem_tmp.deserialize(i)
              @TagValues << createtagvalueresultitem_tmp
            end
          end
        end
      end

      # 创建标签值入参（CreateTagValues 接口 TagValues 列表的元素）
      class CreateTagValueInfo < TencentCloud::Common::AbstractModel
        # @param TagValue: 标签值内容（必填）
        # @type TagValue: String
        # @param Weight: 标签值权重（可选，正整数，默认为 1）；值越小排序越靠前；不传或传入小于等于 0 的值时自动取默认值 1
        # @type Weight: Integer

        attr_accessor :TagValue, :Weight

        def initialize(tagvalue=nil, weight=nil)
          @TagValue = tagvalue
          @Weight = weight
        end

        def deserialize(params)
          @TagValue = params['TagValue']
          @Weight = params['Weight']
        end
      end

      # 创建标签值单条结果
      class CreateTagValueResultItem < TencentCloud::Common::AbstractModel
        # @param TagValue: 标签值内容（回填请求入参 TagValues[].TagValue）
        # @type TagValue: String
        # @param TagValueId: 标签值 ID；Result=1 时非 0，Result=2 时为 0
        # @type TagValueId: String
        # @param Result: 处理结果状态码；1-成功，2-失败
        # @type Result: Integer
        # @param IsNewAdd: 是否本次新增；true-本次新建，false-已存在复用
        # @type IsNewAdd: Boolean
        # @param ErrorCode: 失败错误码（Result=2 时非空）
        # @type ErrorCode: String
        # @param ErrorMessage: 失败错误文案（Result=2 时非空）
        # @type ErrorMessage: String

        attr_accessor :TagValue, :TagValueId, :Result, :IsNewAdd, :ErrorCode, :ErrorMessage

        def initialize(tagvalue=nil, tagvalueid=nil, result=nil, isnewadd=nil, errorcode=nil, errormessage=nil)
          @TagValue = tagvalue
          @TagValueId = tagvalueid
          @Result = result
          @IsNewAdd = isnewadd
          @ErrorCode = errorcode
          @ErrorMessage = errormessage
        end

        def deserialize(params)
          @TagValue = params['TagValue']
          @TagValueId = params['TagValueId']
          @Result = params['Result']
          @IsNewAdd = params['IsNewAdd']
          @ErrorCode = params['ErrorCode']
          @ErrorMessage = params['ErrorMessage']
        end
      end

      # CreateTags请求参数结构体
      class CreateTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param Tags: <p>要创建的标签列表（必填）</p>
        # @type Tags: Array
        # @param Source: <p>请求来源（可选，内部标识，外部调用无需填写）</p>
        # @type Source: String
        # @param Shared: <p>是否为租户共享标签（可选，默认false）；true=跨工作空间共享，false=当前工作空间私有</p>
        # @type Shared: Boolean

        attr_accessor :WorkspaceId, :Tags, :Source, :Shared

        def initialize(workspaceid=nil, tags=nil, source=nil, shared=nil)
          @WorkspaceId = workspaceid
          @Tags = tags
          @Source = source
          @Shared = shared
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              createtaginfo_tmp = CreateTagInfo.new
              createtaginfo_tmp.deserialize(i)
              @Tags << createtaginfo_tmp
            end
          end
          @Source = params['Source']
          @Shared = params['Shared']
        end
      end

      # CreateTags返回参数结构体
      class CreateTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建标签响应
      class CreateTagsRsp < TencentCloud::Common::AbstractModel
        # @param Message: 响应消息
        # @type Message: String
        # @param TagIds: 创建成功的标签ID列表
        # @type TagIds: Array
        # @param Tags: 标签与标签值的关联关系列表
        # @type Tags: Array
        # @param Items: 每个标签的创建结果（顺序与请求 Tags[] 一一对应）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Message, :TagIds, :Tags, :Items

        def initialize(message=nil, tagids=nil, tags=nil, items=nil)
          @Message = message
          @TagIds = tagids
          @Tags = tags
          @Items = items
        end

        def deserialize(params)
          @Message = params['Message']
          @TagIds = params['TagIds']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tagidrelation_tmp = TagIdRelation.new
              tagidrelation_tmp.deserialize(i)
              @Tags << tagidrelation_tmp
            end
          end
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              createtagresultitem_tmp = CreateTagResultItem.new
              createtagresultitem_tmp.deserialize(i)
              @Items << createtagresultitem_tmp
            end
          end
        end
      end

      # CreateVolume请求参数结构体
      class CreateVolumeRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: catalog 信息
        # @type CatalogName: String
        # @param SchemaName: schema 信息
        # @type SchemaName: String
        # @param VolumeName: 数据卷名称
        # @type VolumeName: String
        # @param WorkspaceId: 调用时所在workspace唯一id
        # @type WorkspaceId: String
        # @param Comment: 描述信息
        # @type Comment: String
        # @param Properties: 扩展参数
        # @type Properties: Array
        # @param StorageLocation: 存储位置
        # @type StorageLocation: String
        # @param Type: 数据卷类型
        # @type Type: String

        attr_accessor :CatalogName, :SchemaName, :VolumeName, :WorkspaceId, :Comment, :Properties, :StorageLocation, :Type

        def initialize(catalogname=nil, schemaname=nil, volumename=nil, workspaceid=nil, comment=nil, properties=nil, storagelocation=nil, type=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @VolumeName = volumename
          @WorkspaceId = workspaceid
          @Comment = comment
          @Properties = properties
          @StorageLocation = storagelocation
          @Type = type
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @VolumeName = params['VolumeName']
          @WorkspaceId = params['WorkspaceId']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          @StorageLocation = params['StorageLocation']
          @Type = params['Type']
        end
      end

      # CreateVolume返回参数结构体
      class CreateVolumeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 创建返回数据卷信息
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateVolumeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateVolumeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建模型返回数据
      class CreateVolumeRsp < TencentCloud::Common::AbstractModel
        # @param Volume: 数据卷信息
        # @type Volume: :class:`Tencentcloud::Databuddy.v20260715.models.Volume`

        attr_accessor :Volume

        def initialize(volume=nil)
          @Volume = volume
        end

        def deserialize(params)
          unless params['Volume'].nil?
            @Volume = Volume.new
            @Volume.deserialize(params['Volume'])
          end
        end
      end

      # CreateWorkflow请求参数结构体
      class CreateWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param BaseInfo: <p>工作流基本信息。必填，其中 WorkflowName 必填且工作空间内唯一</p>
        # @type BaseInfo: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowBaseInfo`
        # @param Trigger: <p>工作流调度配置</p>
        # @type Trigger: Array
        # @param ParamList: <p>工作流参数列表</p>
        # @type ParamList: Array
        # @param LabelList: <p>标签列表</p>
        # @type LabelList: Array
        # @param Alarm: <p>工作流告警配置</p>
        # @type Alarm: :class:`Tencentcloud::Databuddy.v20260715.models.AlarmBrief`
        # @param MonitorMetric: <p>监控指标配置。若告警条件中选择了监控告警，则本字段必填</p>
        # @type MonitorMetric: :class:`Tencentcloud::Databuddy.v20260715.models.MonitorMetricBrief`
        # @param AdvanceConfig: <p>工作流高级设置</p>
        # @type AdvanceConfig: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowAdvanceConfig`
        # @param TaskList: <p>工作流任务列表</p>
        # @type TaskList: Array
        # @param BundleId: <p>BundleId，可通过 Bundle 相关接口获取</p>
        # @type BundleId: String
        # @param BundleInfo: <p>Bundle信息</p>
        # @type BundleInfo: String
        # @param GitConfigId: <p>Git配置ID，可通过 Git 配置相关接口获取</p>
        # @type GitConfigId: String
        # @param GitBranch: <p>Git分支信息</p>
        # @type GitBranch: String

        attr_accessor :WorkspaceId, :BaseInfo, :Trigger, :ParamList, :LabelList, :Alarm, :MonitorMetric, :AdvanceConfig, :TaskList, :BundleId, :BundleInfo, :GitConfigId, :GitBranch

        def initialize(workspaceid=nil, baseinfo=nil, trigger=nil, paramlist=nil, labellist=nil, alarm=nil, monitormetric=nil, advanceconfig=nil, tasklist=nil, bundleid=nil, bundleinfo=nil, gitconfigid=nil, gitbranch=nil)
          @WorkspaceId = workspaceid
          @BaseInfo = baseinfo
          @Trigger = trigger
          @ParamList = paramlist
          @LabelList = labellist
          @Alarm = alarm
          @MonitorMetric = monitormetric
          @AdvanceConfig = advanceconfig
          @TaskList = tasklist
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @GitConfigId = gitconfigid
          @GitBranch = gitbranch
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['BaseInfo'].nil?
            @BaseInfo = WorkflowBaseInfo.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          unless params['Trigger'].nil?
            @Trigger = []
            params['Trigger'].each do |i|
              workflowtriggerconfiguration_tmp = WorkflowTriggerConfiguration.new
              workflowtriggerconfiguration_tmp.deserialize(i)
              @Trigger << workflowtriggerconfiguration_tmp
            end
          end
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paraminfo_tmp = ParamInfo.new
              paraminfo_tmp.deserialize(i)
              @ParamList << paraminfo_tmp
            end
          end
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelbrief_tmp = LabelBrief.new
              labelbrief_tmp.deserialize(i)
              @LabelList << labelbrief_tmp
            end
          end
          unless params['Alarm'].nil?
            @Alarm = AlarmBrief.new
            @Alarm.deserialize(params['Alarm'])
          end
          unless params['MonitorMetric'].nil?
            @MonitorMetric = MonitorMetricBrief.new
            @MonitorMetric.deserialize(params['MonitorMetric'])
          end
          unless params['AdvanceConfig'].nil?
            @AdvanceConfig = WorkflowAdvanceConfig.new
            @AdvanceConfig.deserialize(params['AdvanceConfig'])
          end
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              workflowtask_tmp = WorkflowTask.new
              workflowtask_tmp.deserialize(i)
              @TaskList << workflowtask_tmp
            end
          end
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          @GitConfigId = params['GitConfigId']
          @GitBranch = params['GitBranch']
        end
      end

      # CreateWorkflow返回参数结构体
      class CreateWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建工作流响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateWorkflowRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateWorkflowRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateWorkflowRsp
      class CreateWorkflowRsp < TencentCloud::Common::AbstractModel
        # @param WorkflowId: 工作流ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String

        attr_accessor :WorkflowId

        def initialize(workflowid=nil)
          @WorkflowId = workflowid
        end

        def deserialize(params)
          @WorkflowId = params['WorkflowId']
        end
      end

      # CreateWorkspace请求参数结构体
      class CreateWorkspaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceName: <p>工作空间名称，max_len=128</p>
        # @type WorkspaceName: String
        # @param WorkspaceRegion: <p>工作空间地域（如 ap-guangzhou），max_len=64</p>
        # @type WorkspaceRegion: String
        # @param Description: <p>工作空间描述，max_len=300</p>
        # @type Description: String

        attr_accessor :WorkspaceName, :WorkspaceRegion, :Description

        def initialize(workspacename=nil, workspaceregion=nil, description=nil)
          @WorkspaceName = workspacename
          @WorkspaceRegion = workspaceregion
          @Description = description
        end

        def deserialize(params)
          @WorkspaceName = params['WorkspaceName']
          @WorkspaceRegion = params['WorkspaceRegion']
          @Description = params['Description']
        end
      end

      # CreateWorkspace返回参数结构体
      class CreateWorkspaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建成功的工作空间ID</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateWorkspaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateWorkspaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateWorkspaceRole请求参数结构体
      class CreateWorkspaceRoleRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间id</p>
        # @type WorkspaceId: String
        # @param BasicInfo: <p>角色基础信息</p>
        # @type BasicInfo: :class:`Tencentcloud::Databuddy.v20260715.models.RoleBasicInfo`
        # @param Permissions: <p>角色权限</p>
        # @type Permissions: Array

        attr_accessor :WorkspaceId, :BasicInfo, :Permissions

        def initialize(workspaceid=nil, basicinfo=nil, permissions=nil)
          @WorkspaceId = workspaceid
          @BasicInfo = basicinfo
          @Permissions = permissions
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['BasicInfo'].nil?
            @BasicInfo = RoleBasicInfo.new
            @BasicInfo.deserialize(params['BasicInfo'])
          end
          unless params['Permissions'].nil?
            @Permissions = []
            params['Permissions'].each do |i|
              rolepermission_tmp = RolePermission.new
              rolepermission_tmp.deserialize(i)
              @Permissions << rolepermission_tmp
            end
          end
        end
      end

      # CreateWorkspaceRole返回参数结构体
      class CreateWorkspaceRoleResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>创建工作空间角色返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.CreateWorkspaceRoleResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = CreateWorkspaceRoleResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 创建工作空间角色结果
      class CreateWorkspaceRoleResult < TencentCloud::Common::AbstractModel
        # @param RoleId: 角色id
        # @type RoleId: String
        # @param Status: 创建工作空间角色是否成功
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :RoleId, :Status

        def initialize(roleid=nil, status=nil)
          @RoleId = roleid
          @Status = status
        end

        def deserialize(params)
          @RoleId = params['RoleId']
          @Status = params['Status']
        end
      end

      # 创建工作空间响应
      class CreateWorkspaceRsp < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 创建成功的工作空间ID
        # @type WorkspaceId: String

        attr_accessor :WorkspaceId

        def initialize(workspaceid=nil)
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # 用户组脱敏规则，描述某个用户组对应的脱敏方法
      class DataMaskGroup < TencentCloud::Common::AbstractModel
        # @param GroupId: 工作组 ID，对应 WeData 用户组 ID，必填，字符串类型。示例值："17738042827013749"
        # @type GroupId: String
        # @param StrategyType: 脱敏方法（策略类型），必填，直接透传给 DLC。合法值：MASK_SHOW_FIRST_4（保留前四个字符）、MASK_SHOW_LAST_4（保留后四个字符）、MASK_HASH（哈希脱敏）、MASK_DATE_SHOW_YEAR（日期脱敏保留年份）、MASK_NULL（置为 NULL）、MASK_DEFAULT（默认值脱敏）
        # @type StrategyType: String
        # @param GroupName: 用户组名称
        # @type GroupName: String

        attr_accessor :GroupId, :StrategyType, :GroupName

        def initialize(groupid=nil, strategytype=nil, groupname=nil)
          @GroupId = groupid
          @StrategyType = strategytype
          @GroupName = groupname
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @StrategyType = params['StrategyType']
          @GroupName = params['GroupName']
        end
      end

      # 脱敏策略绑定的敏感标签（精简视图）。相比通用 CommonTagInfo，仅保留策略视角下必要的三字段，避免序列化冗余。Type 固定为 4（DESENSITIZATION_LABEL 脱敏标签）
      class DataMaskLabelInfo < TencentCloud::Common::AbstractModel
        # @param LabelId: 敏感标签 ID，对应 catalog-manager meta_biz_label.id
        # @type LabelId: String
        # @param LabelName: 敏感标签名称，对应 catalog-manager meta_biz_label.name
        # @type LabelName: String
        # @param Type: 标签类型，固定值 4（DESENSITIZATION_LABEL 脱敏标签）。参考 enum LabelType：1=业务标签、2=技术标签、3=分类标签、4=脱敏标签
        # @type Type: Integer

        attr_accessor :LabelId, :LabelName, :Type

        def initialize(labelid=nil, labelname=nil, type=nil)
          @LabelId = labelid
          @LabelName = labelname
          @Type = type
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @Type = params['Type']
        end
      end

      # 创建脱敏策略时的策略信息
      class DataMaskStrategyInfo < TencentCloud::Common::AbstractModel
        # @param StrategyName: 策略名称，必填，长度 1~128 字符，同一项目下唯一
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyName: String
        # @param Groups: 用户组脱敏规则列表，必填，至少包含一条规则。每条规则描述某个用户组对应的脱敏方法
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Groups: Array
        # @param StrategyType: 策略类型，必填，直接透传给 DLC。合法值：MASK_SHOW_FIRST_4（保留前四个字符）、MASK_SHOW_LAST_4（保留后四个字符）、MASK_HASH（哈希脱敏）、MASK_DATE_SHOW_YEAR（日期脱敏保留年份）、MASK_NULL（置为 NULL）、MASK_DEFAULT（默认值脱敏）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyType: String
        # @param StrategyDesc: 策略描述，可选，最大 512 字符
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StrategyDesc: String
        # @param StrategyId: 策略ID
        # @type StrategyId: String
        # @param Labels: 该脱敏策略当前绑定的敏感标签列表。使用场景：表详情弹窗回显“此策略关联了哪些敏感标签”，前端可 hover 展示。数据源：catalog-manager 域 meta_label_mask_policy_rel JOIN meta_biz_label，按 policy_id 反查。未关联任何敏感标签时为空数组。前置条件：仅当所在 ColumnInfo.DataMaskStrategyInfo 非空时才有查询意义。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Labels: Array

        attr_accessor :StrategyName, :Groups, :StrategyType, :StrategyDesc, :StrategyId, :Labels

        def initialize(strategyname=nil, groups=nil, strategytype=nil, strategydesc=nil, strategyid=nil, labels=nil)
          @StrategyName = strategyname
          @Groups = groups
          @StrategyType = strategytype
          @StrategyDesc = strategydesc
          @StrategyId = strategyid
          @Labels = labels
        end

        def deserialize(params)
          @StrategyName = params['StrategyName']
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              datamaskgroup_tmp = DataMaskGroup.new
              datamaskgroup_tmp.deserialize(i)
              @Groups << datamaskgroup_tmp
            end
          end
          @StrategyType = params['StrategyType']
          @StrategyDesc = params['StrategyDesc']
          @StrategyId = params['StrategyId']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              datamasklabelinfo_tmp = DataMaskLabelInfo.new
              datamasklabelinfo_tmp.deserialize(i)
              @Labels << datamasklabelinfo_tmp
            end
          end
        end
      end

      # DeleteAnalysisSpace请求参数结构体
      class DeleteAnalysisSpaceRequest < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: <p>分析空间唯一标识。可通过 CreateAnalysisSpace 的返回值、ListAnalysisSpaces 列表项或 GetAnalysisSpace 返回值获取。</p>
        # @type AnalysisSpaceId: String
        # @param WorkspaceId: <p>工作空间 ID。可从当前 DataBuddy 工作空间上下文获取。</p>
        # @type WorkspaceId: String

        attr_accessor :AnalysisSpaceId, :WorkspaceId

        def initialize(analysisspaceid=nil, workspaceid=nil)
          @AnalysisSpaceId = analysisspaceid
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteAnalysisSpace返回参数结构体
      class DeleteAnalysisSpaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteAnalysisSpaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteAnalysisSpaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除分析空间响应
      class DeleteAnalysisSpaceRsp < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: 已删除的分析空间唯一标识，与请求中的 AnalysisSpaceId 一致。
        # @type AnalysisSpaceId: String
        # @param Status: 是否删除成功
        # @type Status: Boolean

        attr_accessor :AnalysisSpaceId, :Status

        def initialize(analysisspaceid=nil, status=nil)
          @AnalysisSpaceId = analysisspaceid
          @Status = status
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @Status = params['Status']
        end
      end

      # DeleteCatalog请求参数结构体
      class DeleteCatalogRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :WorkspaceId, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, workspaceid=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @WorkspaceId = workspaceid
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @WorkspaceId = params['WorkspaceId']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # DeleteCatalog返回参数结构体
      class DeleteCatalogResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteCatalogRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteCatalogRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除数据目录描述的响应
      class DeleteCatalogRsp < TencentCloud::Common::AbstractModel
        # @param Result: 操作结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteCompute请求参数结构体
      class DeleteComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间 ID
        # @type WorkspaceId: String
        # @param ComputeResourceId: 计算资源 ID，可通过 ListComputes 接口获取（返回字段 Items[].BasicInfo.ResourceId）。替代已废弃的 ResourceId；过渡期 ComputeResourceId 与 ResourceId 至少传一个，同时传时必须一致
        # @type ComputeResourceId: String
        # @param ForceDelete: 是否强制删除
        # @type ForceDelete: Boolean

        attr_accessor :WorkspaceId, :ComputeResourceId, :ForceDelete

        def initialize(workspaceid=nil, computeresourceid=nil, forcedelete=nil)
          @WorkspaceId = workspaceid
          @ComputeResourceId = computeresourceid
          @ForceDelete = forcedelete
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ComputeResourceId = params['ComputeResourceId']
          @ForceDelete = params['ForceDelete']
        end
      end

      # DeleteCompute返回参数结构体
      class DeleteComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 删除计算资源返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除计算资源返回结果
      class DeleteComputeRsp < TencentCloud::Common::AbstractModel
        # @param HasRunningTasks: 是否存在运行中的任务（强制删除场景下返回）
        # @type HasRunningTasks: Boolean
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :HasRunningTasks, :Status

        def initialize(hasrunningtasks=nil, status=nil)
          @HasRunningTasks = hasrunningtasks
          @Status = status
        end

        def deserialize(params)
          @HasRunningTasks = params['HasRunningTasks']
          @Status = params['Status']
        end
      end

      # DeleteConsoleGroups请求参数结构体
      class DeleteConsoleGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: 要删除的用户组 ID 列表，单次最多100个；可通过 ListConsoleGroups 接口获取
        # @type GroupIds: Array

        attr_accessor :GroupIds

        def initialize(groupids=nil)
          @GroupIds = groupids
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
        end
      end

      # DeleteConsoleGroups返回参数结构体
      class DeleteConsoleGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteConsoleGroupsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteConsoleGroupsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除控制台用户组响应
      class DeleteConsoleGroupsRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # DeleteFile请求参数结构体
      class DeleteFileRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。来源：ListWorkspaces 接口返回的 WorkspaceId</p>
        # @type WorkspaceId: String
        # @param FileId: <p>文件 ID。来源：CreateFile / ListFiles / GetFile 接口返回的 FileId</p>
        # @type FileId: String
        # @param FileType: <p>文件类型。取值：FILE（普通文件/脚本）、NOTEBOOK_FILE（Notebook）、SQL_FILE（SQL文件）。对应 common/domain/entity.proto EntityType</p>
        # @type FileType: String

        attr_accessor :WorkspaceId, :FileId, :FileType

        def initialize(workspaceid=nil, fileid=nil, filetype=nil)
          @WorkspaceId = workspaceid
          @FileId = fileid
          @FileType = filetype
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FileId = params['FileId']
          @FileType = params['FileType']
        end
      end

      # DeleteFile返回参数结构体
      class DeleteFileResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteFileResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteFileResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 文件删除结果
      class DeleteFileResult < TencentCloud::Common::AbstractModel
        # @param FileId: <p>被删除的文件 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileId: String
        # @param Status: <p>删除是否成功</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :FileId, :Status

        def initialize(fileid=nil, status=nil)
          @FileId = fileid
          @Status = status
        end

        def deserialize(params)
          @FileId = params['FileId']
          @Status = params['Status']
        end
      end

      # DeleteFolder请求参数结构体
      class DeleteFolderRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间id</p>
        # @type WorkspaceId: String
        # @param Folder: <p>待删除的文件夹</p>
        # @type Folder: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`
        # @param ForceDelete: <p>软删除还是从回收站硬删除</p><p>枚举值：</p><ul><li>false： 软删除到回收站</li><li>true： 从回收站硬删除</li></ul>
        # @type ForceDelete: Boolean

        attr_accessor :WorkspaceId, :Folder, :ForceDelete

        def initialize(workspaceid=nil, folder=nil, forcedelete=nil)
          @WorkspaceId = workspaceid
          @Folder = folder
          @ForceDelete = forcedelete
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Folder'].nil?
            @Folder = FolderLocator.new
            @Folder.deserialize(params['Folder'])
          end
          @ForceDelete = params['ForceDelete']
        end
      end

      # DeleteFolder返回参数结构体
      class DeleteFolderResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>删除文件夹结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteFolderRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteFolderRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除文件夹回包
      class DeleteFolderRsp < TencentCloud::Common::AbstractModel
        # @param Status: <p>删除文件夹状态</p>
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # DeleteLocation请求参数结构体
      class DeleteLocationRequest < TencentCloud::Common::AbstractModel
        # @param LocationName: 存储位置名，必填
        # @type LocationName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String

        attr_accessor :LocationName, :WorkspaceId

        def initialize(locationname=nil, workspaceid=nil)
          @LocationName = locationname
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @LocationName = params['LocationName']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteLocation返回参数结构体
      class DeleteLocationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteLocationRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteLocationRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除存储位置响应
      class DeleteLocationRsp < TencentCloud::Common::AbstractModel
        # @param Deleted: 是否成功删除
        # @type Deleted: Boolean

        attr_accessor :Deleted

        def initialize(deleted=nil)
          @Deleted = deleted
        end

        def deserialize(params)
          @Deleted = params['Deleted']
        end
      end

      # DeleteModel请求参数结构体
      class DeleteModelRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String

        attr_accessor :CatalogName, :SchemaName, :ModelName, :WorkspaceId

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, workspaceid=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteModel返回参数结构体
      class DeleteModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>删除结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteModelRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteModelRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除模型结果
      class DeleteModelRsp < TencentCloud::Common::AbstractModel
        # @param Result: 是否删除成功
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteQuery请求参数结构体
      class DeleteQueryRequest < TencentCloud::Common::AbstractModel
        # @param QueryId: <p>SQL脚本ID，必填 来源CreateQuery / ListQueryRuns 接口返回的 QueryId</p>
        # @type QueryId: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String

        attr_accessor :QueryId, :WorkspaceId

        def initialize(queryid=nil, workspaceid=nil)
          @QueryId = queryid
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteQuery返回参数结构体
      class DeleteQueryResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>删除SQL脚本响应</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteQueryRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteQueryRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除SQL脚本响应
      class DeleteQueryRsp < TencentCloud::Common::AbstractModel
        # @param QueryId: SQL脚本ID
        # @type QueryId: String
        # @param Status: 操作状态：true(成功) 或 false(失败)
        # @type Status: Boolean

        attr_accessor :QueryId, :Status

        def initialize(queryid=nil, status=nil)
          @QueryId = queryid
          @Status = status
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @Status = params['Status']
        end
      end

      # DeleteScheduledTask请求参数结构体
      class DeleteScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param ScheduledTaskId: <p>定时任务唯一标识；由创建接口返回的 Task.ScheduledTaskId 获取</p>
        # @type ScheduledTaskId: String

        attr_accessor :WorkspaceId, :ScheduledTaskId

        def initialize(workspaceid=nil, scheduledtaskid=nil)
          @WorkspaceId = workspaceid
          @ScheduledTaskId = scheduledtaskid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ScheduledTaskId = params['ScheduledTaskId']
        end
      end

      # DeleteScheduledTask返回参数结构体
      class DeleteScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteScheduledTaskRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteScheduledTaskRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除定时任务响应
      class DeleteScheduledTaskRsp < TencentCloud::Common::AbstractModel
        # @param Status: 删除是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # DeleteSchema请求参数结构体
      class DeleteSchemaRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。分析版catalog不支持删除schema，传入非空时服务端返回ANA_CATALOG_NOT_SUPPORTED错误。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # DeleteSchema返回参数结构体
      class DeleteSchemaResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteSchemaRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteSchemaRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除Schema的响应
      class DeleteSchemaRsp < TencentCloud::Common::AbstractModel
        # @param Result: 操作结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteSemanticModel请求参数结构体
      class DeleteSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :YamlContent, :WorkspaceId

        def initialize(yamlcontent=nil, workspaceid=nil)
          @YamlContent = yamlcontent
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteSemanticModel返回参数结构体
      class DeleteSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.YamlOpRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = YamlOpRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteTable请求参数结构体
      class DeleteTableRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。分析版catalog不支持删除表，传入非空时服务端返回ANA_CATALOG_NOT_SUPPORTED错误。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :TableName, :WorkspaceId, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, tablename=nil, workspaceid=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @TableName = tablename
          @WorkspaceId = workspaceid
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @TableName = params['TableName']
          @WorkspaceId = params['WorkspaceId']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # DeleteTable返回参数结构体
      class DeleteTableResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteTableRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteTableRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除table的响应
      class DeleteTableRsp < TencentCloud::Common::AbstractModel
        # @param Result: 操作结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteTags请求参数结构体
      class DeleteTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间ID（必填）
        # @type WorkspaceId: String
        # @param TagIds: 要删除的标签ID列表（必填）；来源：ListTags 返回的 Items[].TagId
        # @type TagIds: Array

        attr_accessor :WorkspaceId, :TagIds

        def initialize(workspaceid=nil, tagids=nil)
          @WorkspaceId = workspaceid
          @TagIds = tagids
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @TagIds = params['TagIds']
        end
      end

      # DeleteTags返回参数结构体
      class DeleteTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除标签响应
      class DeleteTagsRsp < TencentCloud::Common::AbstractModel
        # @param Message: 响应消息
        # @type Message: String
        # @param TagIds: 物理删除成功的标签ID列表（治理标签转换为自定义标签，不在此列表中）
        # @type TagIds: Array

        attr_accessor :Message, :TagIds

        def initialize(message=nil, tagids=nil)
          @Message = message
          @TagIds = tagids
        end

        def deserialize(params)
          @Message = params['Message']
          @TagIds = params['TagIds']
        end
      end

      # DeleteView请求参数结构体
      class DeleteViewRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: 数据目录名
        # @type CatalogName: String
        # @param SchemaName: 数据库名
        # @type SchemaName: String
        # @param ViewName: View名称
        # @type ViewName: String
        # @param WorkspaceId: 调用时所在workspace唯一id
        # @type WorkspaceId: String
        # @param ConnectionId: 数据源连接ID，可选（融合版新增字段）；分析版 catalog 不支持删除视图，传入非空（或 CatalogSource=CONNECTION）时返回 CATALOG_SOURCE_NOT_SUPPORTED。
        # @type ConnectionId: String
        # @param CatalogSource: 数据目录来源，可选（Setats 融合新增字段）；取值参考 CatalogSourceEnum；仅 METALAKE 支持删除视图，其它取值一律返回不支持错误。
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :ViewName, :WorkspaceId, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, viewname=nil, workspaceid=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ViewName = viewname
          @WorkspaceId = workspaceid
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ViewName = params['ViewName']
          @WorkspaceId = params['WorkspaceId']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # DeleteView返回参数结构体
      class DeleteViewResponse < TencentCloud::Common::AbstractModel
        # @param Data: 操作结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteViewRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteViewRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除view的响应
      class DeleteViewRsp < TencentCloud::Common::AbstractModel
        # @param Result: 操作结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteVolume请求参数结构体
      class DeleteVolumeRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param VolumeName: <p>数据卷名称</p>
        # @type VolumeName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String

        attr_accessor :CatalogName, :SchemaName, :VolumeName, :WorkspaceId

        def initialize(catalogname=nil, schemaname=nil, volumename=nil, workspaceid=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @VolumeName = volumename
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @VolumeName = params['VolumeName']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteVolume返回参数结构体
      class DeleteVolumeResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>删除结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteVolumeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteVolumeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除模型结果
      class DeleteVolumeRsp < TencentCloud::Common::AbstractModel
        # @param Result: 是否删除成功
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # DeleteWorkflow请求参数结构体
      class DeleteWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>待删除的工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String

        attr_accessor :WorkspaceId, :WorkflowId

        def initialize(workspaceid=nil, workflowid=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
        end
      end

      # DeleteWorkflow返回参数结构体
      class DeleteWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>删除工作流响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteWorkflowRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteWorkflowRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteWorkflowRsp
      class DeleteWorkflowRsp < TencentCloud::Common::AbstractModel
        # @param Status: 删除状态，true 表示成功
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # DeleteWorkspace请求参数结构体
      class DeleteWorkspaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :WorkspaceId

        def initialize(workspaceid=nil)
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DeleteWorkspace返回参数结构体
      class DeleteWorkspaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteWorkspaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteWorkspaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteWorkspaceRole请求参数结构体
      class DeleteWorkspaceRoleRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间ID
        # @type WorkspaceId: String
        # @param RoleId: 角色ID，可通过 ListWorkspaceRoles 接口获取
        # @type RoleId: String

        attr_accessor :WorkspaceId, :RoleId

        def initialize(workspaceid=nil, roleid=nil)
          @WorkspaceId = workspaceid
          @RoleId = roleid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @RoleId = params['RoleId']
        end
      end

      # DeleteWorkspaceRole返回参数结构体
      class DeleteWorkspaceRoleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 删除工作空间角色结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.DeleteWorkspaceRoleResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = DeleteWorkspaceRoleResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 删除工作空间角色结果
      class DeleteWorkspaceRoleResult < TencentCloud::Common::AbstractModel
        # @param Status: 删除工作空间角色是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 删除工作空间响应
      class DeleteWorkspaceRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 任务依赖简要信息
      class DependOnBrief < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可通过 ListWorkflowTasks 获取
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: 任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String

        attr_accessor :TaskId, :TaskName

        def initialize(taskid=nil, taskname=nil)
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # 字段关联的字典维度信息，仅返回类型为DICT（字典维度）的维度关联
      class DictDimensionInfo < TencentCloud::Common::AbstractModel
        # @param DictCodeId: 关联的标准字典代码ID
        # @type DictCodeId: String
        # @param DictItems: 字典项列表（key-value映射）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictItems: Array

        attr_accessor :DictCodeId, :DictItems

        def initialize(dictcodeid=nil, dictitems=nil)
          @DictCodeId = dictcodeid
          @DictItems = dictitems
        end

        def deserialize(params)
          @DictCodeId = params['DictCodeId']
          unless params['DictItems'].nil?
            @DictItems = []
            params['DictItems'].each do |i|
              dictitem_tmp = DictItem.new
              dictitem_tmp.deserialize(i)
              @DictItems << dictitem_tmp
            end
          end
        end
      end

      # 字典项（key-value映射）
      class DictItem < TencentCloud::Common::AbstractModel
        # @param Key: 字典键
        # @type Key: String
        # @param Value: 字典值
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

      # 字典项
      class DictItemVO < TencentCloud::Common::AbstractModel
        # @param Key: 字典键
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 字典值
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

      # 维度来源绑定。一个维度可关联多个表/逻辑视图字段，每条绑定描述该来源下的字段信息；物理表和逻辑视图均支持多个、可混合。多来源必须在同一个目录（catalog）下，数据源与目录来源统一取顶层 DimensionVO 对应字段
      class DimensionSourceVO < TencentCloud::Common::AbstractModel
        # @param Id: 绑定记录 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param SourceCategory: 来源类型：0-数据表 1-逻辑视图
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceCategory: Integer
        # @param Source: 来源表信息（SourceCategory=0 时有值），含库名/表名/catalog
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: :class:`Tencentcloud::Databuddy.v20260715.models.SourceVO`
        # @param LogicalViewId: 逻辑视图 ID（SourceCategory=1 时有值）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewId: String
        # @param LogicalViewName: 逻辑视图名称（SourceCategory=1 时有值）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewName: String
        # @param ColName: 该来源下的维度字段名（各来源的列名可以不同）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColName: String
        # @param ColType: 该来源下的字段类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColType: String
        # @param ColDesc: 该来源下的字段描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColDesc: String
        # @param Expression: 该来源下的虚拟字段表达式；非空即虚拟字段；多来源限定同一目录，数据源/目录来源见顶层 DimensionVO 对应字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Expression: String
        # @param PartitionCol: 该来源下是否分区字段
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PartitionCol: Boolean
        # @param PrimaryBinding: 是否主绑定：字典取值来源、旧协议单值字段（ColName、Source）的取值来源；SourceList 中恰有一条为 true
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PrimaryBinding: Boolean

        attr_accessor :Id, :SourceCategory, :Source, :LogicalViewId, :LogicalViewName, :ColName, :ColType, :ColDesc, :Expression, :PartitionCol, :PrimaryBinding

        def initialize(id=nil, sourcecategory=nil, source=nil, logicalviewid=nil, logicalviewname=nil, colname=nil, coltype=nil, coldesc=nil, expression=nil, partitioncol=nil, primarybinding=nil)
          @Id = id
          @SourceCategory = sourcecategory
          @Source = source
          @LogicalViewId = logicalviewid
          @LogicalViewName = logicalviewname
          @ColName = colname
          @ColType = coltype
          @ColDesc = coldesc
          @Expression = expression
          @PartitionCol = partitioncol
          @PrimaryBinding = primarybinding
        end

        def deserialize(params)
          @Id = params['Id']
          @SourceCategory = params['SourceCategory']
          unless params['Source'].nil?
            @Source = SourceVO.new
            @Source.deserialize(params['Source'])
          end
          @LogicalViewId = params['LogicalViewId']
          @LogicalViewName = params['LogicalViewName']
          @ColName = params['ColName']
          @ColType = params['ColType']
          @ColDesc = params['ColDesc']
          @Expression = params['Expression']
          @PartitionCol = params['PartitionCol']
          @PrimaryBinding = params['PrimaryBinding']
        end
      end

      # 维度类型参数
      class DimensionTypeParamVO < TencentCloud::Common::AbstractModel
        # @param WindowUnit: 时间单位: 1-NANOSECOND 2-MICROSECOND 3-MILLISECOND 4-SECOND 5-MINUTE 6-HOUR 7-DAY 8-WEEK 9-MONTH 10-QUARTER 11-YEAR -999-UNKNOW
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WindowUnit: Integer
        # @param TimeFormat: 时间格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeFormat: String
        # @param TimePrecision: 时间精度: 1-YEAR 2-MONTH 3-DAY 4-HOUR 5-MINUTE 6-SECOND 7-MILLISECOND 8-WEEK 9-QUARTER -999-UNKNOW
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimePrecision: Integer
        # @param DictCodeId: 字典表ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictCodeId: String
        # @param IsStart: 是否开始时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsStart: Boolean
        # @param IsEnd: 是否结束时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsEnd: Boolean
        # @param DictItems: 字典项列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictItems: Array

        attr_accessor :WindowUnit, :TimeFormat, :TimePrecision, :DictCodeId, :IsStart, :IsEnd, :DictItems

        def initialize(windowunit=nil, timeformat=nil, timeprecision=nil, dictcodeid=nil, isstart=nil, isend=nil, dictitems=nil)
          @WindowUnit = windowunit
          @TimeFormat = timeformat
          @TimePrecision = timeprecision
          @DictCodeId = dictcodeid
          @IsStart = isstart
          @IsEnd = isend
          @DictItems = dictitems
        end

        def deserialize(params)
          @WindowUnit = params['WindowUnit']
          @TimeFormat = params['TimeFormat']
          @TimePrecision = params['TimePrecision']
          @DictCodeId = params['DictCodeId']
          @IsStart = params['IsStart']
          @IsEnd = params['IsEnd']
          unless params['DictItems'].nil?
            @DictItems = []
            params['DictItems'].each do |i|
              dictitemvo_tmp = DictItemVO.new
              dictitemvo_tmp.deserialize(i)
              @DictItems << dictitemvo_tmp
            end
          end
        end
      end

      # DisableSemanticModel请求参数结构体
      class DisableSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :YamlContent, :WorkspaceId

        def initialize(yamlcontent=nil, workspaceid=nil)
          @YamlContent = yamlcontent
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # DisableSemanticModel返回参数结构体
      class DisableSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.YamlOpRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = YamlOpRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 节点关系
      class EdgeRelationVO < TencentCloud::Common::AbstractModel
        # @param SourceNodeColName: 来源字段名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceNodeColName: String
        # @param TargetNodeColName: 目标字段名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetNodeColName: String
        # @param RelationType: 关系类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelationType: String

        attr_accessor :SourceNodeColName, :TargetNodeColName, :RelationType

        def initialize(sourcenodecolname=nil, targetnodecolname=nil, relationtype=nil)
          @SourceNodeColName = sourcenodecolname
          @TargetNodeColName = targetnodecolname
          @RelationType = relationtype
        end

        def deserialize(params)
          @SourceNodeColName = params['SourceNodeColName']
          @TargetNodeColName = params['TargetNodeColName']
          @RelationType = params['RelationType']
        end
      end

      # 节点连接
      class EdgeVO < TencentCloud::Common::AbstractModel
        # @param EdgeId: 连接ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeId: String
        # @param SourceNodeId: 来源节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceNodeId: String
        # @param SourceHandle: 来源handle
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceHandle: String
        # @param TargetNodeId: 目标节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetNodeId: String
        # @param TargetHandle: 目标handle
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetHandle: String
        # @param EdgeRelationList: 关系列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeRelationList: Array
        # @param EdgeType: 连接类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeType: String
        # @param JoinName: join别名（YAML模型中joins[].name物化到edge的值；本体关系join_ref.name按此引用。非YAML创建或未命名时为空串）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JoinName: String
        # @param JoinDescription: join描述（YAML模型中joins[].description物化到edge的值，可为空串）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JoinDescription: String

        attr_accessor :EdgeId, :SourceNodeId, :SourceHandle, :TargetNodeId, :TargetHandle, :EdgeRelationList, :EdgeType, :JoinName, :JoinDescription

        def initialize(edgeid=nil, sourcenodeid=nil, sourcehandle=nil, targetnodeid=nil, targethandle=nil, edgerelationlist=nil, edgetype=nil, joinname=nil, joindescription=nil)
          @EdgeId = edgeid
          @SourceNodeId = sourcenodeid
          @SourceHandle = sourcehandle
          @TargetNodeId = targetnodeid
          @TargetHandle = targethandle
          @EdgeRelationList = edgerelationlist
          @EdgeType = edgetype
          @JoinName = joinname
          @JoinDescription = joindescription
        end

        def deserialize(params)
          @EdgeId = params['EdgeId']
          @SourceNodeId = params['SourceNodeId']
          @SourceHandle = params['SourceHandle']
          @TargetNodeId = params['TargetNodeId']
          @TargetHandle = params['TargetHandle']
          unless params['EdgeRelationList'].nil?
            @EdgeRelationList = []
            params['EdgeRelationList'].each do |i|
              edgerelationvo_tmp = EdgeRelationVO.new
              edgerelationvo_tmp.deserialize(i)
              @EdgeRelationList << edgerelationvo_tmp
            end
          end
          @EdgeType = params['EdgeType']
          @JoinName = params['JoinName']
          @JoinDescription = params['JoinDescription']
        end
      end

      # EnableSemanticModel请求参数结构体
      class EnableSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :YamlContent, :WorkspaceId

        def initialize(yamlcontent=nil, workspaceid=nil)
          @YamlContent = yamlcontent
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # EnableSemanticModel返回参数结构体
      class EnableSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.YamlOpRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = YamlOpRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 实体类型元数据
      class EntityTypeMeta < TencentCloud::Common::AbstractModel
        # @param EntityType: 实体类型，参考 ListEntityTypeMetas 返回值为准
        # @type EntityType: String
        # @param DisplayName: 显示名称
        # @type DisplayName: String

        attr_accessor :EntityType, :DisplayName

        def initialize(entitytype=nil, displayname=nil)
          @EntityType = entitytype
          @DisplayName = displayname
        end

        def deserialize(params)
          @EntityType = params['EntityType']
          @DisplayName = params['DisplayName']
        end
      end

      # 实验标签（调用方自定义的 key/value 键值对，非数据资产标签）
      class ExperimentTag < TencentCloud::Common::AbstractModel
        # @param Key: 标签键（调用方自定义，系统保留 key 会被忽略）
        # @type Key: String
        # @param Value: 标签值（调用方自定义）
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

      # ExportSemanticModel请求参数结构体
      class ExportSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param SemanticModelId: <p>语义模型 ID，可通过 ListSemanticModels 接口获取</p>
        # @type SemanticModelId: String
        # @param MetricId: <p>指标 ID，可通过 ListMetrics 接口获取</p>
        # @type MetricId: String
        # @param DimensionId: <p>维度 ID，可通过 ListDimensions 接口获取</p>
        # @type DimensionId: String
        # @param SemanticModelName: <p>语义模型名称</p>
        # @type SemanticModelName: String
        # @param MetricName: <p>指标名称</p>
        # @type MetricName: String
        # @param DimensionName: <p>维度名称</p>
        # @type DimensionName: String
        # @param EntityId: <p>实体 ID，可通过 wedata 云 API 的 ListEntities 接口获取，也可改传 EntityName（实体英文名称）</p>
        # @type EntityId: String
        # @param EntityName: <p>实体名称</p>
        # @type EntityName: String

        attr_accessor :WorkspaceId, :SemanticModelId, :MetricId, :DimensionId, :SemanticModelName, :MetricName, :DimensionName, :EntityId, :EntityName

        def initialize(workspaceid=nil, semanticmodelid=nil, metricid=nil, dimensionid=nil, semanticmodelname=nil, metricname=nil, dimensionname=nil, entityid=nil, entityname=nil)
          @WorkspaceId = workspaceid
          @SemanticModelId = semanticmodelid
          @MetricId = metricid
          @DimensionId = dimensionid
          @SemanticModelName = semanticmodelname
          @MetricName = metricname
          @DimensionName = dimensionname
          @EntityId = entityid
          @EntityName = entityname
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @SemanticModelId = params['SemanticModelId']
          @MetricId = params['MetricId']
          @DimensionId = params['DimensionId']
          @SemanticModelName = params['SemanticModelName']
          @MetricName = params['MetricName']
          @DimensionName = params['DimensionName']
          @EntityId = params['EntityId']
          @EntityName = params['EntityName']
        end
      end

      # ExportSemanticModel返回参数结构体
      class ExportSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ExportYamlRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ExportYamlRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ExportYaml响应
      class ExportYamlRsp < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param AssetType: <p>类型</p>
        # @type AssetType: String
        # @param AssetName: <p>名称</p>
        # @type AssetName: String

        attr_accessor :YamlContent, :AssetType, :AssetName

        def initialize(yamlcontent=nil, assettype=nil, assetname=nil)
          @YamlContent = yamlcontent
          @AssetType = assettype
          @AssetName = assetname
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @AssetType = params['AssetType']
          @AssetName = params['AssetName']
        end
      end

      # 表达式字段
      class ExpressionVO < TencentCloud::Common::AbstractModel
        # @param ColName: 字段名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColName: String
        # @param ColType: 字段类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColType: String
        # @param Expression: 表达式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Expression: String

        attr_accessor :ColName, :ColType, :Expression

        def initialize(colname=nil, coltype=nil, expression=nil)
          @ColName = colname
          @ColType = coltype
          @Expression = expression
        end

        def deserialize(params)
          @ColName = params['ColName']
          @ColType = params['ColType']
          @Expression = params['Expression']
        end
      end

      # FeatureLookup
      class FeatureLookup < TencentCloud::Common::AbstractModel
        # @param TableName: 特征表全名（必填，三段式：catalog.schema.table_name），可通过 ListCatalogs、ListSchemas、ListTables 接口获取
        # @type TableName: String
        # @param LookupKey: 关联键（必填），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）；事实表中用于 join 特征表 primary key 的列名；事实表与特征表 PK 列名一致时填一个，不一致时数量需与特征表 PK 一致
        # @type LookupKey: Array
        # @param TimestampLookupKey: 时间戳关联键（可选，TimeSeries 特征表 / point-in-time join 时必填），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）；时序预测场景下若不指定，运行时默认使用事实表的 TimestampColumn
        # @type TimestampLookupKey: String
        # @param FeatureNames: 特征列名列表，列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）
        # @type FeatureNames: Array

        attr_accessor :TableName, :LookupKey, :TimestampLookupKey, :FeatureNames

        def initialize(tablename=nil, lookupkey=nil, timestamplookupkey=nil, featurenames=nil)
          @TableName = tablename
          @LookupKey = lookupkey
          @TimestampLookupKey = timestamplookupkey
          @FeatureNames = featurenames
        end

        def deserialize(params)
          @TableName = params['TableName']
          @LookupKey = params['LookupKey']
          @TimestampLookupKey = params['TimestampLookupKey']
          @FeatureNames = params['FeatureNames']
        end
      end

      # 特征表定义
      class FeatureTable < TencentCloud::Common::AbstractModel
        # @param Name: 表名称
        # @type Name: String
        # @param FullName: 全称
        # @type FullName: String
        # @param Comment: 资产描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param DatabaseName: 数据库名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseName: String
        # @param ModifiedTime: 修改时间，iso8601格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String
        # @param CreateTime: 创建时间，iso8601格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param Tags: 标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param Owner: 责任人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: :class:`Tencentcloud::Databuddy.v20260715.models.Owner`
        # @param WorkspaceId: 工作空间ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param AssetGuid: 资产ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetGuid: String

        attr_accessor :Name, :FullName, :Comment, :DatabaseName, :ModifiedTime, :CreateTime, :Tags, :Owner, :WorkspaceId, :AssetGuid

        def initialize(name=nil, fullname=nil, comment=nil, databasename=nil, modifiedtime=nil, createtime=nil, tags=nil, owner=nil, workspaceid=nil, assetguid=nil)
          @Name = name
          @FullName = fullname
          @Comment = comment
          @DatabaseName = databasename
          @ModifiedTime = modifiedtime
          @CreateTime = createtime
          @Tags = tags
          @Owner = owner
          @WorkspaceId = workspaceid
          @AssetGuid = assetguid
        end

        def deserialize(params)
          @Name = params['Name']
          @FullName = params['FullName']
          @Comment = params['Comment']
          @DatabaseName = params['DatabaseName']
          @ModifiedTime = params['ModifiedTime']
          @CreateTime = params['CreateTime']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['Owner'].nil?
            @Owner = Owner.new
            @Owner.deserialize(params['Owner'])
          end
          @WorkspaceId = params['WorkspaceId']
          @AssetGuid = params['AssetGuid']
        end
      end

      # catalog特征表详情
      class FeatureTableDetail < TencentCloud::Common::AbstractModel
        # @param PrimaryKeys: <p>特征表主键字段列表</p>
        # @type PrimaryKeys: Array
        # @param TimestampField: <p>特征表时间戳字段名称</p>
        # @type TimestampField: String
        # @param SourceTableName: <p>在线特征表对应的来源表名称（离线表）</p>
        # @type SourceTableName: String
        # @param WorkflowId: <p>在线特征表关联的工作流ID</p>
        # @type WorkflowId: String
        # @param OnlineTableName: <p>离线特征表对应生成的在线特征表名称</p>
        # @type OnlineTableName: String
        # @param OnlineTableType: <p>离线特征表对应生成的在线特征表类型，取值：TENCENT_POSTGRESQL | REDIS），缺省 TENCENT_POSTGRESQL</p>
        # @type OnlineTableType: String
        # @param ConnectionId: <p>离线特征表对应生成的在线特征表ConnectionId</p>
        # @type ConnectionId: String

        attr_accessor :PrimaryKeys, :TimestampField, :SourceTableName, :WorkflowId, :OnlineTableName, :OnlineTableType, :ConnectionId

        def initialize(primarykeys=nil, timestampfield=nil, sourcetablename=nil, workflowid=nil, onlinetablename=nil, onlinetabletype=nil, connectionid=nil)
          @PrimaryKeys = primarykeys
          @TimestampField = timestampfield
          @SourceTableName = sourcetablename
          @WorkflowId = workflowid
          @OnlineTableName = onlinetablename
          @OnlineTableType = onlinetabletype
          @ConnectionId = connectionid
        end

        def deserialize(params)
          @PrimaryKeys = params['PrimaryKeys']
          @TimestampField = params['TimestampField']
          @SourceTableName = params['SourceTableName']
          @WorkflowId = params['WorkflowId']
          @OnlineTableName = params['OnlineTableName']
          @OnlineTableType = params['OnlineTableType']
          @ConnectionId = params['ConnectionId']
        end
      end

      # 数据获取选项，用于get/list请求中控制响应返回哪些额外内容
      class FetchOption < TencentCloud::Common::AbstractModel
        # @param FetchPermissions: <p>是否在响应中返回权限列表，默认false</p>
        # @type FetchPermissions: Boolean
        # @param FetchFeatureTableDetail: <p>是否获取特征表详情，当AssetType为TABLE时有效</p>
        # @type FetchFeatureTableDetail: Boolean
        # @param FilterPermissions: <p>按权限过滤，传入权限列表，仅返回当前用户拥有指定权限的实体。例如传入[&quot;SELECT_TABLE&quot;]则仅返回当前用户有SELECT_TABLE权限的实体。只对list接口生效，为空时不进行权限过滤</p>
        # @type FilterPermissions: Array
        # @param FetchOwners: <p>是否在响应中返回负责人信息。不传或为true时返回负责人信息（默认返回），显式传false时不返回</p>
        # @type FetchOwners: Boolean
        # @param FetchUserInfo: <p>是否将用户Uin转换为用户名(userName)。影响范围：Audit中的CreatorName/LastModifierName、MetaOwner中的OwnerName。不传或为true时执行转换（默认转换），显式传false时不转换</p>
        # @type FetchUserInfo: Boolean
        # @param FetchMask: <p>是否返回字段脱敏策略信息，默认不返回，传true则会查询表字段对应的字段脱敏策略信息</p>
        # @type FetchMask: Boolean
        # @param FetchTags: <p>是否返回标签信息，默认不返回。传true时，GetTable/ListTables/GetCatalog/ListCatalogs/GetSchema/ListSchemas/GetView/ListViews/GetFunction/ListFunctions/GetVolume/ListVolumes/GetModel/ListModels等接口会在对应实体中返回标签（Tags）字段</p>
        # @type FetchTags: Boolean
        # @param FetchDimensions: <p>是否返回字段关联的字典维度信息，默认不传，不返回</p>
        # @type FetchDimensions: Boolean
        # @param FetchTableFilesInfo: <p>是否获取tclake表的snapshots文件信息（文件大小、文件数量、最后修改时间）<br>各接口默认行为不同：</p><ul><li>GetTable：不传或未设置时默认获取（true），显式传 false 时跳过</li><li>GetTables：不传或未设置时默认不获取（false），显式传 true 时获取；获取会显著增加接口耗时</li></ul>
        # @type FetchTableFilesInfo: Boolean

        attr_accessor :FetchPermissions, :FetchFeatureTableDetail, :FilterPermissions, :FetchOwners, :FetchUserInfo, :FetchMask, :FetchTags, :FetchDimensions, :FetchTableFilesInfo

        def initialize(fetchpermissions=nil, fetchfeaturetabledetail=nil, filterpermissions=nil, fetchowners=nil, fetchuserinfo=nil, fetchmask=nil, fetchtags=nil, fetchdimensions=nil, fetchtablefilesinfo=nil)
          @FetchPermissions = fetchpermissions
          @FetchFeatureTableDetail = fetchfeaturetabledetail
          @FilterPermissions = filterpermissions
          @FetchOwners = fetchowners
          @FetchUserInfo = fetchuserinfo
          @FetchMask = fetchmask
          @FetchTags = fetchtags
          @FetchDimensions = fetchdimensions
          @FetchTableFilesInfo = fetchtablefilesinfo
        end

        def deserialize(params)
          @FetchPermissions = params['FetchPermissions']
          @FetchFeatureTableDetail = params['FetchFeatureTableDetail']
          @FilterPermissions = params['FilterPermissions']
          @FetchOwners = params['FetchOwners']
          @FetchUserInfo = params['FetchUserInfo']
          @FetchMask = params['FetchMask']
          @FetchTags = params['FetchTags']
          @FetchDimensions = params['FetchDimensions']
          @FetchTableFilesInfo = params['FetchTableFilesInfo']
        end
      end

      # 统一搜索字段信息
      class FieldInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>字段名称</p>
        # @type Name: String
        # @param Comment: <p>字段描述</p>
        # @type Comment: String
        # @param Type: <p>字段类型</p>
        # @type Type: String
        # @param Lang: <p>语言类型</p>
        # @type Lang: String
        # @param Content: <p>字段内容或代码片段</p>
        # @type Content: String
        # @param SampleValues: <p>字段采样值</p>
        # @type SampleValues: Array

        attr_accessor :Name, :Comment, :Type, :Lang, :Content, :SampleValues

        def initialize(name=nil, comment=nil, type=nil, lang=nil, content=nil, samplevalues=nil)
          @Name = name
          @Comment = comment
          @Type = type
          @Lang = lang
          @Content = content
          @SampleValues = samplevalues
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          @Type = params['Type']
          @Lang = params['Lang']
          @Content = params['Content']
          @SampleValues = params['SampleValues']
        end
      end

      # 字段级标签信息，用于资产打标时指定字段维度的标签（入参+出参共用）
      class FieldTagInfo < TencentCloud::Common::AbstractModel
        # @param FieldName: 字段名称（必填）；清除标记场景（LabelId=-1）下为待清除字段名
        # @type FieldName: String
        # @param LabelId: <p>标签ID</p><p>特殊值：-1 表示「清除标记」，仅在 BatchAttachAssetTag 接口中生效：服务端会清除该 FieldName 下所有已有字段标签。使用 -1 时 FieldName 必填，其余字段可留空。</p>
        # @type LabelId: String
        # @param LabelName: 标签名称（可选）
        # @type LabelName: String
        # @param LabelType: <p>标签类型</p><p>枚举值：</p><ul><li>1：GOVERNANCE_LABEL：治理标签</li><li>2：CUSTOM_LABEL：自定义标签</li><li>3：PROPERTY_LABEL：属性标签</li><li>4：DESENSITIZATION_LABEL：脱敏标签</li></ul><p>字段打标规则：非脱敏标签（1/2/3）时 LabelValue 必填；脱敏标签（4）时 LabelValue 可为空</p>
        # @type LabelType: Integer
        # @param FieldType: 字段类型（可选），如 string、int、bigint 等
        # @type FieldType: String
        # @param LabelValueId: 标签值ID（可选）；非脱敏标签（LabelType!=4）建议填充；属性标签（LabelType=3）可为0；脱敏标签（LabelType=4）及清除标记（LabelId=-1）场景可留空
        # @type LabelValueId: String
        # @param LabelValue: 标签值；非脱敏标签（LabelType!=4）必填，例如治理/自定义/属性标签均需携带业务语义值；脱敏标签（LabelType=4）及清除标记（LabelId=-1）场景可为空
        # @type LabelValue: String

        attr_accessor :FieldName, :LabelId, :LabelName, :LabelType, :FieldType, :LabelValueId, :LabelValue

        def initialize(fieldname=nil, labelid=nil, labelname=nil, labeltype=nil, fieldtype=nil, labelvalueid=nil, labelvalue=nil)
          @FieldName = fieldname
          @LabelId = labelid
          @LabelName = labelname
          @LabelType = labeltype
          @FieldType = fieldtype
          @LabelValueId = labelvalueid
          @LabelValue = labelvalue
        end

        def deserialize(params)
          @FieldName = params['FieldName']
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @LabelType = params['LabelType']
          @FieldType = params['FieldType']
          @LabelValueId = params['LabelValueId']
          @LabelValue = params['LabelValue']
        end
      end

      # 文件到达触发信息
      class FileArrivalConfig < TencentCloud::Common::AbstractModel
        # @param CosBucket: <p>运行命中的文件所在COS桶名</p><p>举例：dlc-sh-store-139153****</p><p>入参不填，如果填写则忽略；</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosBucket: String
        # @param CosRegion: <p>运行命中的文件所在COS地域</p><p>举例：ap-shanghai</p><p>入参不填，如果填写则忽略；</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CosRegion: String
        # @param FileStoragePath: <p>文件存储路径</p><p>举例：cosn://dlc-sh-store-139153****/test/</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileStoragePath: String
        # @param FileNamePattern: <p>文件名匹配规则</p><p>举例：</p><ul><li>空: 当前监听范围内的全部文件</li><li><code>*.csv: 任意以 .csv 结尾的文件名</code></li><li><code>orders_*.csv: orders_ 开头且以 .csv 结尾的文件名</code></li><li>orders.csv: 精确匹配 orders.csv</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileNamePattern: String
        # @param Recursive: <p>是否包含子目录</p><p>默认值：false</p><p>是否递归匹配子目录，默认 false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Recursive: Boolean
        # @param MinTriggerIntervalTime: <p>最小触发间隔时间</p><p>参数格式：数字</p><p>默认值：300</p><p>单位：秒；默认 300秒（5 分钟）；60-86400 秒（1–1440 分钟）；两次触发之间的最小间隔。期间内到达的文件，需等待该时间结束后才会触发运行。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinTriggerIntervalTime: String
        # @param BatchWaitTime: <p>批次等待时间</p><p>参数格式：数字</p><p>默认值：120</p><p>单位：秒；默认 120秒（2 分钟）；60-3600 秒（1–60 分钟）；文件到达后等待该时长才触发运行。若等待期间再次有新文件到达，则重新开始计时。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BatchWaitTime: String

        attr_accessor :CosBucket, :CosRegion, :FileStoragePath, :FileNamePattern, :Recursive, :MinTriggerIntervalTime, :BatchWaitTime

        def initialize(cosbucket=nil, cosregion=nil, filestoragepath=nil, filenamepattern=nil, recursive=nil, mintriggerintervaltime=nil, batchwaittime=nil)
          @CosBucket = cosbucket
          @CosRegion = cosregion
          @FileStoragePath = filestoragepath
          @FileNamePattern = filenamepattern
          @Recursive = recursive
          @MinTriggerIntervalTime = mintriggerintervaltime
          @BatchWaitTime = batchwaittime
        end

        def deserialize(params)
          @CosBucket = params['CosBucket']
          @CosRegion = params['CosRegion']
          @FileStoragePath = params['FileStoragePath']
          @FileNamePattern = params['FileNamePattern']
          @Recursive = params['Recursive']
          @MinTriggerIntervalTime = params['MinTriggerIntervalTime']
          @BatchWaitTime = params['BatchWaitTime']
        end
      end

      # 文件运行配置
      class FileConfig < TencentCloud::Common::AbstractModel
        # @param Params: <p>高级运行参数，变量替换用，map-json String,String</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Params: String
        # @param ResourceId: <p>执行资源 ID。来源：ListComputeResources 接口返回的 ResourceId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param DefaultCatalog: <p>默认 catalog</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCatalog: String
        # @param DefaultSchema: <p>默认 schema</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultSchema: String
        # @param AdvanceConfig: <p>高级配置，JSON 字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvanceConfig: String
        # @param ExtraParams: <p>扩展参数，JSON 字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraParams: String
        # @param Widgets: <p>Notebook 交互控件定义，JSON 字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Widgets: String
        # @param OutputConf: <p>各单元格输出配置。仅 Get 出参返回，入参忽略</p>
        # @type OutputConf: Array
        # @param SqlSyntax: <p>SQL脚本语法标记</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlSyntax: String
        # @param ClusterId: <p>平台集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param DefaultCatalogSource: <p>默认 Catalog 的来源类型，用于区分默认 Catalog 属于哪一套 Catalog 体系，可选。长度上限 32。取值：METALAKE - TC Catalog（元数据湖 Catalog）；SETATS - Setats Catalog。空值/非法值时后端读取兜底为 METALAKE。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCatalogSource: String

        attr_accessor :Params, :ResourceId, :DefaultCatalog, :DefaultSchema, :AdvanceConfig, :ExtraParams, :Widgets, :OutputConf, :SqlSyntax, :ClusterId, :DefaultCatalogSource

        def initialize(params=nil, resourceid=nil, defaultcatalog=nil, defaultschema=nil, advanceconfig=nil, extraparams=nil, widgets=nil, outputconf=nil, sqlsyntax=nil, clusterid=nil, defaultcatalogsource=nil)
          @Params = params
          @ResourceId = resourceid
          @DefaultCatalog = defaultcatalog
          @DefaultSchema = defaultschema
          @AdvanceConfig = advanceconfig
          @ExtraParams = extraparams
          @Widgets = widgets
          @OutputConf = outputconf
          @SqlSyntax = sqlsyntax
          @ClusterId = clusterid
          @DefaultCatalogSource = defaultcatalogsource
        end

        def deserialize(params)
          @Params = params['Params']
          @ResourceId = params['ResourceId']
          @DefaultCatalog = params['DefaultCatalog']
          @DefaultSchema = params['DefaultSchema']
          @AdvanceConfig = params['AdvanceConfig']
          @ExtraParams = params['ExtraParams']
          @Widgets = params['Widgets']
          unless params['OutputConf'].nil?
            @OutputConf = []
            params['OutputConf'].each do |i|
              fileoutputconf_tmp = FileOutputConf.new
              fileoutputconf_tmp.deserialize(i)
              @OutputConf << fileoutputconf_tmp
            end
          end
          @SqlSyntax = params['SqlSyntax']
          @ClusterId = params['ClusterId']
          @DefaultCatalogSource = params['DefaultCatalogSource']
        end
      end

      # 文件详情
      class FileInfo < TencentCloud::Common::AbstractModel
        # @param AppId: <p>主账号 AppId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param WorkspaceId: <p>工作空间 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param FileId: <p>文件 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileId: String
        # @param FileName: <p>文件名，含后缀</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileName: String
        # @param FileType: <p>文件类型。取值：FILE（普通文件/脚本）、NOTEBOOK_FILE（Notebook）、SQL_FILE（SQL文件）。对应 common/domain/entity.proto EntityType</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileType: String
        # @param Path: <p>文件在工作空间中的完整路径，以 / 开头，如 /etl/daily/demo.ipynb</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param FileConfig: <p>文件运行配置</p>
        # @type FileConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileConfig`
        # @param BundleId: <p>绑定的 BundleId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleId: String
        # @param BundleInfo: <p>绑定的 BundleInfo，JSON 字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleInfo: String
        # @param Status: <p>文件状态。active=正常，deleted=已删除</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: String
        # @param OwnerUserName: <p>文件负责人用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserName: String
        # @param CreateUserUin: <p>创建人子账号 Uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String
        # @param UpdateUserUin: <p>最近更新人子账号 Uin</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateUserUin: String
        # @param CreateTime: <p>创建时间，毫秒级时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>最近更新时间，毫秒级时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param Storage: <p>文件存储信息。仅当请求 IncludeContent=true 时返回内容</p>
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.FileStorage`
        # @param Permissions: <p>当前调用方对该文件的权限点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permissions: String
        # @param ReleaseStatus: <p>是否已发布</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReleaseStatus: Boolean
        # @param ResourceMode: <p>资源模式。1=分布式，2=单节点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceMode: Integer
        # @param AsyncOperation: <p>ZIP 异步创建时透传 Workspace 作业信息；普通同步创建或其他复用该返回结构的接口不设置该字段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AsyncOperation: :class:`Tencentcloud::Databuddy.v20260715.models.AsyncOperation`
        # @param VersionId: <p>脚本版本ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VersionId: String

        attr_accessor :AppId, :WorkspaceId, :FileId, :FileName, :FileType, :Path, :FileConfig, :BundleId, :BundleInfo, :Status, :OwnerUserName, :CreateUserUin, :UpdateUserUin, :CreateTime, :UpdateTime, :Storage, :Permissions, :ReleaseStatus, :ResourceMode, :AsyncOperation, :VersionId

        def initialize(appid=nil, workspaceid=nil, fileid=nil, filename=nil, filetype=nil, path=nil, fileconfig=nil, bundleid=nil, bundleinfo=nil, status=nil, ownerusername=nil, createuseruin=nil, updateuseruin=nil, createtime=nil, updatetime=nil, storage=nil, permissions=nil, releasestatus=nil, resourcemode=nil, asyncoperation=nil, versionid=nil)
          @AppId = appid
          @WorkspaceId = workspaceid
          @FileId = fileid
          @FileName = filename
          @FileType = filetype
          @Path = path
          @FileConfig = fileconfig
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @Status = status
          @OwnerUserName = ownerusername
          @CreateUserUin = createuseruin
          @UpdateUserUin = updateuseruin
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Storage = storage
          @Permissions = permissions
          @ReleaseStatus = releasestatus
          @ResourceMode = resourcemode
          @AsyncOperation = asyncoperation
          @VersionId = versionid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkspaceId = params['WorkspaceId']
          @FileId = params['FileId']
          @FileName = params['FileName']
          @FileType = params['FileType']
          @Path = params['Path']
          unless params['FileConfig'].nil?
            @FileConfig = FileConfig.new
            @FileConfig.deserialize(params['FileConfig'])
          end
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          @Status = params['Status']
          @OwnerUserName = params['OwnerUserName']
          @CreateUserUin = params['CreateUserUin']
          @UpdateUserUin = params['UpdateUserUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['Storage'].nil?
            @Storage = FileStorage.new
            @Storage.deserialize(params['Storage'])
          end
          @Permissions = params['Permissions']
          @ReleaseStatus = params['ReleaseStatus']
          @ResourceMode = params['ResourceMode']
          unless params['AsyncOperation'].nil?
            @AsyncOperation = AsyncOperation.new
            @AsyncOperation.deserialize(params['AsyncOperation'])
          end
          @VersionId = params['VersionId']
        end
      end

      # 文件元数据
      class FileMeta < TencentCloud::Common::AbstractModel
        # @param FileId: <p>文件id</p>
        # @type FileId: String
        # @param FileName: <p>文件/文件夹名称</p>
        # @type FileName: String
        # @param FileType: <p>文件类型</p>
        # @type FileType: String
        # @param CreateTime: <p>创建时间，毫秒秒级时间戳</p><p>参数格式：时间戳</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p><p>参数格式：时间戳字符串</p>
        # @type UpdateTime: String
        # @param AllowActions: <p>acl权限类型</p>
        # @type AllowActions: Array
        # @param IsFavorite: <p>是否收藏</p>
        # @type IsFavorite: Boolean
        # @param PathName: <p>文件path</p>
        # @type PathName: String
        # @param IsSystemGenerated: <p>是否系统创建</p>
        # @type IsSystemGenerated: Boolean

        attr_accessor :FileId, :FileName, :FileType, :CreateTime, :UpdateTime, :AllowActions, :IsFavorite, :PathName, :IsSystemGenerated

        def initialize(fileid=nil, filename=nil, filetype=nil, createtime=nil, updatetime=nil, allowactions=nil, isfavorite=nil, pathname=nil, issystemgenerated=nil)
          @FileId = fileid
          @FileName = filename
          @FileType = filetype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AllowActions = allowactions
          @IsFavorite = isfavorite
          @PathName = pathname
          @IsSystemGenerated = issystemgenerated
        end

        def deserialize(params)
          @FileId = params['FileId']
          @FileName = params['FileName']
          @FileType = params['FileType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AllowActions = params['AllowActions']
          @IsFavorite = params['IsFavorite']
          @PathName = params['PathName']
          @IsSystemGenerated = params['IsSystemGenerated']
        end
      end

      # 文件节点
      class FileNode < TencentCloud::Common::AbstractModel
        # @param Node: <p>当前节点</p>
        # @type Node: :class:`Tencentcloud::Databuddy.v20260715.models.FileMeta`
        # @param Parent: <p>父节点</p>
        # @type Parent: :class:`Tencentcloud::Databuddy.v20260715.models.FileMeta`
        # @param Creator: <p>创建人</p>
        # @type Creator: :class:`Tencentcloud::Databuddy.v20260715.models.UserInfo`
        # @param Owner: <p>拥有者</p>
        # @type Owner: :class:`Tencentcloud::Databuddy.v20260715.models.UserInfo`
        # @param NodeType: <p>节点类型</p>
        # @type NodeType: String
        # @param OriginPath: <p>原始路径</p>
        # @type OriginPath: String
        # @param DeleteTime: <p>回收时间</p>
        # @type DeleteTime: String
        # @param GitConfig: <p>文件git配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitConfig: :class:`Tencentcloud::Databuddy.v20260715.models.GitRepoConfig`

        attr_accessor :Node, :Parent, :Creator, :Owner, :NodeType, :OriginPath, :DeleteTime, :GitConfig

        def initialize(node=nil, parent=nil, creator=nil, owner=nil, nodetype=nil, originpath=nil, deletetime=nil, gitconfig=nil)
          @Node = node
          @Parent = parent
          @Creator = creator
          @Owner = owner
          @NodeType = nodetype
          @OriginPath = originpath
          @DeleteTime = deletetime
          @GitConfig = gitconfig
        end

        def deserialize(params)
          unless params['Node'].nil?
            @Node = FileMeta.new
            @Node.deserialize(params['Node'])
          end
          unless params['Parent'].nil?
            @Parent = FileMeta.new
            @Parent.deserialize(params['Parent'])
          end
          unless params['Creator'].nil?
            @Creator = UserInfo.new
            @Creator.deserialize(params['Creator'])
          end
          unless params['Owner'].nil?
            @Owner = UserInfo.new
            @Owner.deserialize(params['Owner'])
          end
          @NodeType = params['NodeType']
          @OriginPath = params['OriginPath']
          @DeleteTime = params['DeleteTime']
          unless params['GitConfig'].nil?
            @GitConfig = GitRepoConfig.new
            @GitConfig.deserialize(params['GitConfig'])
          end
        end
      end

      # Notebook/Python单元格输出配置
      class FileOutputConf < TencentCloud::Common::AbstractModel
        # @param CellId: 单元格 ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CellId: String
        # @param DashboardConf: Dashboard 图表配置，JSON 字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DashboardConf: String
        # @param OutputPath: 执行结果文件的预签名下载链接
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputPath: String

        attr_accessor :CellId, :DashboardConf, :OutputPath

        def initialize(cellid=nil, dashboardconf=nil, outputpath=nil)
          @CellId = cellid
          @DashboardConf = dashboardconf
          @OutputPath = outputpath
        end

        def deserialize(params)
          @CellId = params['CellId']
          @DashboardConf = params['DashboardConf']
          @OutputPath = params['OutputPath']
        end
      end

      # 文件存储
      class FileStorage < TencentCloud::Common::AbstractModel
        # @param StorageType: 存储类型
        # @type StorageType: Integer
        # @param StoragePath: 存储路径
        # @type StoragePath: String
        # @param Content: 文件内容
        # @type Content: String

        attr_accessor :StorageType, :StoragePath, :Content

        def initialize(storagetype=nil, storagepath=nil, content=nil)
          @StorageType = storagetype
          @StoragePath = storagepath
          @Content = content
        end

        def deserialize(params)
          @StorageType = params['StorageType']
          @StoragePath = params['StoragePath']
          @Content = params['Content']
        end
      end

      # 文件夹定位器
      class FolderLocator < TencentCloud::Common::AbstractModel
        # @param FolderId: <p>节点id</p>
        # @type FolderId: String
        # @param PathName: <p>节点path</p>
        # @type PathName: String

        attr_accessor :FolderId, :PathName

        def initialize(folderid=nil, pathname=nil)
          @FolderId = folderid
          @PathName = pathname
        end

        def deserialize(params)
          @FolderId = params['FolderId']
          @PathName = params['PathName']
        end
      end

      # 代码片段
      class Fragment < TencentCloud::Common::AbstractModel
        # @param Name: 字段名称
        # @type Name: String
        # @param Type: 字段类型
        # @type Type: String
        # @param Comment: 表字段描述
        # @type Comment: String
        # @param Content: 片段内容
        # @type Content: String
        # @param Lang: 片段语言
        # @type Lang: String

        attr_accessor :Name, :Type, :Comment, :Content, :Lang

        def initialize(name=nil, type=nil, comment=nil, content=nil, lang=nil)
          @Name = name
          @Type = type
          @Comment = comment
          @Content = content
          @Lang = lang
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Comment = params['Comment']
          @Content = params['Content']
          @Lang = params['Lang']
        end
      end

      # 函数详情
      class FunctionInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>函数名</p>
        # @type Name: String
        # @param FunctionType: 函数类型，取值如JAVA、SCALA、PYTHON、SQL等
        # @type FunctionType: String
        # @param EngineType: 引擎类型，取值如SPARK、HIVE、PRESTO等
        # @type EngineType: String
        # @param ClassName: <p>类名</p>
        # @type ClassName: String
        # @param Resources: <p>函数依赖的资源</p>
        # @type Resources: Array
        # @param Comment: <p>描述</p>
        # @type Comment: String
        # @param Properties: <p>属性</p>
        # @type Properties: Array
        # @param Audit: <p>审计信息</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param MetaOwner: <p>owner信息</p>
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param AssetGuid: <p>资产全局唯一ID</p>
        # @type AssetGuid: String
        # @param PermissionDetail: <p>当前用户对该实体的权限信息</p>
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: <p>标签信息列表。注意：仅当请求中 FetchTags=true 时返回，默认不返回</p>
        # @type Tags: Array

        attr_accessor :Name, :FunctionType, :EngineType, :ClassName, :Resources, :Comment, :Properties, :Audit, :MetaOwner, :AssetGuid, :PermissionDetail, :Tags

        def initialize(name=nil, functiontype=nil, enginetype=nil, classname=nil, resources=nil, comment=nil, properties=nil, audit=nil, metaowner=nil, assetguid=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @FunctionType = functiontype
          @EngineType = enginetype
          @ClassName = classname
          @Resources = resources
          @Comment = comment
          @Properties = properties
          @Audit = audit
          @MetaOwner = metaowner
          @AssetGuid = assetguid
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @FunctionType = params['FunctionType']
          @EngineType = params['EngineType']
          @ClassName = params['ClassName']
          unless params['Resources'].nil?
            @Resources = []
            params['Resources'].each do |i|
              functionresource_tmp = FunctionResource.new
              functionresource_tmp.deserialize(i)
              @Resources << functionresource_tmp
            end
          end
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @AssetGuid = params['AssetGuid']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # 函数资源
      class FunctionResource < TencentCloud::Common::AbstractModel
        # @param ResourceType: 资源类型，取值如file(文件)、jar(jar包)、archive(归档文件)等
        # @type ResourceType: String
        # @param Uri: 资源路径
        # @type Uri: String

        attr_accessor :ResourceType, :Uri

        def initialize(resourcetype=nil, uri=nil)
          @ResourceType = resourcetype
          @Uri = uri
        end

        def deserialize(params)
          @ResourceType = params['ResourceType']
          @Uri = params['Uri']
        end
      end

      # GetAnalysisSpace请求参数结构体
      class GetAnalysisSpaceRequest < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: <p>分析空间唯一标识。可通过 CreateAnalysisSpace 的返回值、ListAnalysisSpaces 列表项或 GetAnalysisSpace 返回值获取。</p>
        # @type AnalysisSpaceId: String
        # @param WorkspaceId: <p>工作空间 ID。可从当前 DataBuddy 工作空间上下文获取。</p>
        # @type WorkspaceId: String

        attr_accessor :AnalysisSpaceId, :WorkspaceId

        def initialize(analysisspaceid=nil, workspaceid=nil)
          @AnalysisSpaceId = analysisspaceid
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # GetAnalysisSpace返回参数结构体
      class GetAnalysisSpaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetAnalysisSpaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetAnalysisSpaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取分析空间详情响应（仅基础信息，不含资源列表）。资源列表请调 ListAnalysisSpaceResources。
      class GetAnalysisSpaceRsp < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: <p>分析空间唯一标识。由 CreateAnalysisSpace 创建成功后返回；也可从 ListAnalysisSpaces 列表项或 GetAnalysisSpace 返回值获取。</p>
        # @type AnalysisSpaceId: String
        # @param Name: <p>分析空间名称</p>
        # @type Name: String
        # @param Description: <p>分析空间描述（可能为空串）</p>
        # @type Description: String
        # @param CreateUserUin: <p>创建人 UIN</p>
        # @type CreateUserUin: String
        # @param CreateTime: <p>创建时间，毫秒级 Unix 时间戳（如 1784616382163）</p>
        # @type CreateTime: String
        # @param UpdateUserUin: <p>最近修改人 UIN</p>
        # @type UpdateUserUin: String
        # @param ModifyTime: <p>最近修改时间，毫秒级 Unix 时间戳（如 1784616382163）</p>
        # @type ModifyTime: String
        # @param ExampleQuestions: <p>示例问题列表（无示例问题时为空数组 []）</p>
        # @type ExampleQuestions: Array
        # @param PermissionInfo: <p>当前用户对该分析空间的权限信息（仅供 UI 展示，非鉴权依据）。权限服务异常时为 null，前端应按最小权限兜底</p>
        # @type PermissionInfo: :class:`Tencentcloud::Databuddy.v20260715.models.AnalysisSpacePermissionInfo`
        # @param KbId: <p>绑定的私有知识库 ID（只要分析空间存在，此字段一定非空）</p>
        # @type KbId: String
        # @param SpaceType: <p>分析空间类型，枚举值：1=普通空间（默认），2=临时分析空间（DataBuddy 一次性会话等临时场景）</p>
        # @type SpaceType: Integer
        # @param ComputeResourceId: <p>计算资源id</p>
        # @type ComputeResourceId: String
        # @param ClusterType: <p>计算资源id类型（SPARK/DORIS）</p>
        # @type ClusterType: String
        # @param HomepageImage: <p>嵌出页首页图片 URL（华莱士嵌出界面优化需求）；空串表示未设置。DB 直读，展示在嵌出页首页中部品牌图区。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HomepageImage: String
        # @param WelcomeMessage: <p>嵌出页首页欢迎语（华莱士嵌出界面优化需求）；空串表示未设置（首页不展示）。DB 直读，展示在嵌出页首页顶部标题下方；建议 ≤ 30 字。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WelcomeMessage: String
        # @param ShowSql: <p>sql是否展示（1-展示，0-不展示），默认1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ShowSql: Integer
        # @param OwnerName: <p>负责人名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerName: String
        # @param Avatar: <p>用户头像</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Avatar: String
        # @param Health: 健康度汇总（2026-11）；HealthStatus=UNCHECKED 表示从未成功检查过或结果已过期。
        # @type Health: :class:`Tencentcloud::Databuddy.v20260715.models.AnalysisAgentHealth`
        # @param PrepareStatus: <p>数据资产准备状态：READY（就绪）/ PREPARING（准备中，不能对话、不能再次编辑资源）/ FAILED（准备失败，资源已回滚到提交前）</p>
        # @type PrepareStatus: String
        # @param PrepareError: <p>最近一次准备失败的原因，仅 FAILED 时有值</p>
        # @type PrepareError: String
        # @param ReportStyle: <p>分析报告偏好：TRACEABLE=分析溯源，PRESENTATION=汇报与分享。</p>
        # @type ReportStyle: String

        attr_accessor :AnalysisSpaceId, :Name, :Description, :CreateUserUin, :CreateTime, :UpdateUserUin, :ModifyTime, :ExampleQuestions, :PermissionInfo, :KbId, :SpaceType, :ComputeResourceId, :ClusterType, :HomepageImage, :WelcomeMessage, :ShowSql, :OwnerName, :Avatar, :Health, :PrepareStatus, :PrepareError, :ReportStyle

        def initialize(analysisspaceid=nil, name=nil, description=nil, createuseruin=nil, createtime=nil, updateuseruin=nil, modifytime=nil, examplequestions=nil, permissioninfo=nil, kbid=nil, spacetype=nil, computeresourceid=nil, clustertype=nil, homepageimage=nil, welcomemessage=nil, showsql=nil, ownername=nil, avatar=nil, health=nil, preparestatus=nil, prepareerror=nil, reportstyle=nil)
          @AnalysisSpaceId = analysisspaceid
          @Name = name
          @Description = description
          @CreateUserUin = createuseruin
          @CreateTime = createtime
          @UpdateUserUin = updateuseruin
          @ModifyTime = modifytime
          @ExampleQuestions = examplequestions
          @PermissionInfo = permissioninfo
          @KbId = kbid
          @SpaceType = spacetype
          @ComputeResourceId = computeresourceid
          @ClusterType = clustertype
          @HomepageImage = homepageimage
          @WelcomeMessage = welcomemessage
          @ShowSql = showsql
          @OwnerName = ownername
          @Avatar = avatar
          @Health = health
          @PrepareStatus = preparestatus
          @PrepareError = prepareerror
          @ReportStyle = reportstyle
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @Name = params['Name']
          @Description = params['Description']
          @CreateUserUin = params['CreateUserUin']
          @CreateTime = params['CreateTime']
          @UpdateUserUin = params['UpdateUserUin']
          @ModifyTime = params['ModifyTime']
          @ExampleQuestions = params['ExampleQuestions']
          unless params['PermissionInfo'].nil?
            @PermissionInfo = AnalysisSpacePermissionInfo.new
            @PermissionInfo.deserialize(params['PermissionInfo'])
          end
          @KbId = params['KbId']
          @SpaceType = params['SpaceType']
          @ComputeResourceId = params['ComputeResourceId']
          @ClusterType = params['ClusterType']
          @HomepageImage = params['HomepageImage']
          @WelcomeMessage = params['WelcomeMessage']
          @ShowSql = params['ShowSql']
          @OwnerName = params['OwnerName']
          @Avatar = params['Avatar']
          unless params['Health'].nil?
            @Health = AnalysisAgentHealth.new
            @Health.deserialize(params['Health'])
          end
          @PrepareStatus = params['PrepareStatus']
          @PrepareError = params['PrepareError']
          @ReportStyle = params['ReportStyle']
        end
      end

      # GetAssetTags请求参数结构体
      class GetAssetTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param QueryItems: <p>批量查询项列表（必填），每项指定资产类型和资产ID</p>
        # @type QueryItems: Array

        attr_accessor :WorkspaceId, :QueryItems

        def initialize(workspaceid=nil, queryitems=nil)
          @WorkspaceId = workspaceid
          @QueryItems = queryitems
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['QueryItems'].nil?
            @QueryItems = []
            params['QueryItems'].each do |i|
              assetitem_tmp = AssetItem.new
              assetitem_tmp.deserialize(i)
              @QueryItems << assetitem_tmp
            end
          end
        end
      end

      # GetAssetTags返回参数结构体
      class GetAssetTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetAssetTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetAssetTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 根据资产查询标签响应
      class GetAssetTagsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 资产标签查询结果列表
        # @type Items: Array
        # @param TotalCount: 总数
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
              assettagsresult_tmp = AssetTagsResult.new
              assettagsresult_tmp.deserialize(i)
              @Items << assettagsresult_tmp
            end
          end
          @TotalCount = params['TotalCount']
        end
      end

      # GetCatalog请求参数结构体
      class GetCatalogRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param CatalogId: <p>数据目录id，通过ListCatalogs接口获取</p>
        # @type CatalogId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :WorkspaceId, :CatalogId, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, workspaceid=nil, catalogid=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @WorkspaceId = workspaceid
          @CatalogId = catalogid
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @WorkspaceId = params['WorkspaceId']
          @CatalogId = params['CatalogId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # GetCatalog返回参数结构体
      class GetCatalogResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>catalog详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetCatalogRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetCatalogRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取数据目录详情的响应
      class GetCatalogRsp < TencentCloud::Common::AbstractModel
        # @param Catalog: catalog详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Catalog: :class:`Tencentcloud::Databuddy.v20260715.models.Catalog`

        attr_accessor :Catalog

        def initialize(catalog=nil)
          @Catalog = catalog
        end

        def deserialize(params)
          unless params['Catalog'].nil?
            @Catalog = Catalog.new
            @Catalog.deserialize(params['Catalog'])
          end
        end
      end

      # GetCompute请求参数结构体
      class GetComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间 ID
        # @type WorkspaceId: String
        # @param ComputeResourceId: 计算资源 ID，可通过 ListComputes 接口获取（返回字段 Items[].BasicInfo.ResourceId）。替代已废弃的 ResourceId；过渡期 ComputeResourceId 与 ResourceId 至少传一个，同时传时必须一致
        # @type ComputeResourceId: String

        attr_accessor :WorkspaceId, :ComputeResourceId

        def initialize(workspaceid=nil, computeresourceid=nil)
          @WorkspaceId = workspaceid
          @ComputeResourceId = computeresourceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ComputeResourceId = params['ComputeResourceId']
        end
      end

      # GetCompute返回参数结构体
      class GetComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 查询计算资源详情返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询计算资源详情返回结果
      class GetComputeRsp < TencentCloud::Common::AbstractModel
        # @param AccessInfos: 接入信息列表
        # @type AccessInfos: Array
        # @param BasicInfo: 基本信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BasicInfo: :class:`Tencentcloud::Databuddy.v20260715.models.ComputeBasicInfo`
        # @param BillType: 计费模式。枚举值：postpaid（按量计费）、prepaid（包年包月）
        # @type BillType: String
        # @param Capabilities: 资源能力列表：当前调用者对该计算资源拥有的操作能力，由平台 ACL 权限按最高档位收敛后返回。取值：read（查看资源）、read1（备用查看标识，历史兼容字段，始终与 read 成对返回、语义相同且无独立业务含义，调用方按 read 判断即可）、edit（编辑资源配置）、delete（删除资源）、manage（管理资源，含授权、变配与绑定）、run（启动资源）、stop（停止资源）、use（使用资源提交任务）。返回规则：MANAGE 档返回 read/read1/delete/edit/manage/run/stop/use 共 8 项；EDIT 档返回 read/read1/edit/run/stop/use；USE 档返回 read/read1/use；VIEW 档返回 read/read1；无查看权限时 GetCompute 直接返回权限错误，不返回空列表
        # @type Capabilities: Array
        # @param CreateTime: 创建时间，Unix 时间戳（毫秒）
        # @type CreateTime: String
        # @param Creator: 创建者
        # @type Creator: String
        # @param Description: 描述信息
        # @type Description: String
        # @param EngineId: 引擎 ID
        # @type EngineId: String
        # @param EngineRegion: 引擎地域
        # @type EngineRegion: String
        # @param ExpirationTime: 到期时间，Unix 时间戳（毫秒）
        # @type ExpirationTime: String
        # @param PayInfo: 付费信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PayInfo: :class:`Tencentcloud::Databuddy.v20260715.models.PayInfoOpenAPI`
        # @param ResourceConfig: 资源配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceConfig: :class:`Tencentcloud::Databuddy.v20260715.models.ComputeConfig`
        # @param UpdateTime: 更新时间，Unix 时间戳（毫秒）
        # @type UpdateTime: String

        attr_accessor :AccessInfos, :BasicInfo, :BillType, :Capabilities, :CreateTime, :Creator, :Description, :EngineId, :EngineRegion, :ExpirationTime, :PayInfo, :ResourceConfig, :UpdateTime

        def initialize(accessinfos=nil, basicinfo=nil, billtype=nil, capabilities=nil, createtime=nil, creator=nil, description=nil, engineid=nil, engineregion=nil, expirationtime=nil, payinfo=nil, resourceconfig=nil, updatetime=nil)
          @AccessInfos = accessinfos
          @BasicInfo = basicinfo
          @BillType = billtype
          @Capabilities = capabilities
          @CreateTime = createtime
          @Creator = creator
          @Description = description
          @EngineId = engineid
          @EngineRegion = engineregion
          @ExpirationTime = expirationtime
          @PayInfo = payinfo
          @ResourceConfig = resourceconfig
          @UpdateTime = updatetime
        end

        def deserialize(params)
          unless params['AccessInfos'].nil?
            @AccessInfos = []
            params['AccessInfos'].each do |i|
              computeaccessinfo_tmp = ComputeAccessInfo.new
              computeaccessinfo_tmp.deserialize(i)
              @AccessInfos << computeaccessinfo_tmp
            end
          end
          unless params['BasicInfo'].nil?
            @BasicInfo = ComputeBasicInfo.new
            @BasicInfo.deserialize(params['BasicInfo'])
          end
          @BillType = params['BillType']
          @Capabilities = params['Capabilities']
          @CreateTime = params['CreateTime']
          @Creator = params['Creator']
          @Description = params['Description']
          @EngineId = params['EngineId']
          @EngineRegion = params['EngineRegion']
          @ExpirationTime = params['ExpirationTime']
          unless params['PayInfo'].nil?
            @PayInfo = PayInfoOpenAPI.new
            @PayInfo.deserialize(params['PayInfo'])
          end
          unless params['ResourceConfig'].nil?
            @ResourceConfig = ComputeConfig.new
            @ResourceConfig.deserialize(params['ResourceConfig'])
          end
          @UpdateTime = params['UpdateTime']
        end
      end

      # GetFileContent请求参数结构体
      class GetFileContentRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，必填，最大长度64</p>
        # @type WorkspaceId: String
        # @param FileId: <p>文件ID，FileId/FilePath 二选一，最大长度128；非空时优先生效</p>
        # @type FileId: String

        attr_accessor :WorkspaceId, :FileId

        def initialize(workspaceid=nil, fileid=nil)
          @WorkspaceId = workspaceid
          @FileId = fileid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FileId = params['FileId']
        end
      end

      # GetFileContent返回参数结构体
      class GetFileContentResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>文件内容查询结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetFileContentRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetFileContentRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取文件内容响应
      class GetFileContentRsp < TencentCloud::Common::AbstractModel
        # @param FileId: 文件ID；按 FilePath 查询时回显解析结果，便于调用方缓存
        # @type FileId: String
        # @param FileName: 文件名，不含路径
        # @type FileName: String
        # @param FilePath: 文件全路径
        # @type FilePath: String
        # @param FileType: 文件类型，参考 ListEntityTypeMetas 返回值为准
        # @type FileType: String
        # @param FileSize: 文件大小，字节
        # @type FileSize: String
        # @param Content: 文件内容，base64 编码
        # @type Content: String
        # @param ContentEncoding: 内容编码方式，当前固定 base64
        # @type ContentEncoding: String

        attr_accessor :FileId, :FileName, :FilePath, :FileType, :FileSize, :Content, :ContentEncoding

        def initialize(fileid=nil, filename=nil, filepath=nil, filetype=nil, filesize=nil, content=nil, contentencoding=nil)
          @FileId = fileid
          @FileName = filename
          @FilePath = filepath
          @FileType = filetype
          @FileSize = filesize
          @Content = content
          @ContentEncoding = contentencoding
        end

        def deserialize(params)
          @FileId = params['FileId']
          @FileName = params['FileName']
          @FilePath = params['FilePath']
          @FileType = params['FileType']
          @FileSize = params['FileSize']
          @Content = params['Content']
          @ContentEncoding = params['ContentEncoding']
        end
      end

      # GetFile请求参数结构体
      class GetFileRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。来源：ListWorkspaces 接口返回的 WorkspaceId</p>
        # @type WorkspaceId: String
        # @param FileId: <p>文件 ID。来源：CreateFile / ListFiles 接口返回的 FileId。与 FilePath 二选一</p>
        # @type FileId: String
        # @param FileType: <p>文件类型。取值：FILE（普通文件/脚本）、NOTEBOOK_FILE（Notebook）、SQL_FILE（SQL文件）。对应 common/domain/entity.proto EntityType</p>
        # @type FileType: String
        # @param IncludeContent: <p>是否返回文件内容。true 时 Storage.Content 返回 base64 内容，默认 false</p>
        # @type IncludeContent: Boolean
        # @param VersionId: <p>文件版本 ID。来源：ListCodeFileVersions 接口返回的 VersionId。不传则读取最新版本</p>
        # @type VersionId: String
        # @param FilePath: <p>文件完整路径，以 / 开头，如 /etl/daily/demo.ipynb。与 FileId 二选一</p>
        # @type FilePath: String

        attr_accessor :WorkspaceId, :FileId, :FileType, :IncludeContent, :VersionId, :FilePath

        def initialize(workspaceid=nil, fileid=nil, filetype=nil, includecontent=nil, versionid=nil, filepath=nil)
          @WorkspaceId = workspaceid
          @FileId = fileid
          @FileType = filetype
          @IncludeContent = includecontent
          @VersionId = versionid
          @FilePath = filepath
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FileId = params['FileId']
          @FileType = params['FileType']
          @IncludeContent = params['IncludeContent']
          @VersionId = params['VersionId']
          @FilePath = params['FilePath']
        end
      end

      # GetFile返回参数结构体
      class GetFileResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.FileInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = FileInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetFolder请求参数结构体
      class GetFolderRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间id</p>
        # @type WorkspaceId: String
        # @param Folder: <p>文件夹定位</p>
        # @type Folder: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`

        attr_accessor :WorkspaceId, :Folder

        def initialize(workspaceid=nil, folder=nil)
          @WorkspaceId = workspaceid
          @Folder = folder
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Folder'].nil?
            @Folder = FolderLocator.new
            @Folder.deserialize(params['Folder'])
          end
        end
      end

      # GetFolder返回参数结构体
      class GetFolderResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>文件夹详情结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetFolderRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetFolderRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取文件夹回包
      class GetFolderRsp < TencentCloud::Common::AbstractModel
        # @param Folder: <p>文件夹信息</p>
        # @type Folder: :class:`Tencentcloud::Databuddy.v20260715.models.FileNode`

        attr_accessor :Folder

        def initialize(folder=nil)
          @Folder = folder
        end

        def deserialize(params)
          unless params['Folder'].nil?
            @Folder = FileNode.new
            @Folder.deserialize(params['Folder'])
          end
        end
      end

      # GetLocation请求参数结构体
      class GetLocationRequest < TencentCloud::Common::AbstractModel
        # @param LocationName: 存储位置名，必填
        # @type LocationName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String

        attr_accessor :LocationName, :WorkspaceId

        def initialize(locationname=nil, workspaceid=nil)
          @LocationName = locationname
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @LocationName = params['LocationName']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # GetLocation返回参数结构体
      class GetLocationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetLocationRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetLocationRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询存储位置详情响应
      class GetLocationRsp < TencentCloud::Common::AbstractModel
        # @param Location: 存储位置详情
        # @type Location: :class:`Tencentcloud::Databuddy.v20260715.models.LocationInfo`
        # @param FileEventSubscription: COS 文件事件订阅明细（未订阅时为空）
        # @type FileEventSubscription: :class:`Tencentcloud::Databuddy.v20260715.models.CosEventSubscription`

        attr_accessor :Location, :FileEventSubscription

        def initialize(location=nil, fileeventsubscription=nil)
          @Location = location
          @FileEventSubscription = fileeventsubscription
        end

        def deserialize(params)
          unless params['Location'].nil?
            @Location = LocationInfo.new
            @Location.deserialize(params['Location'])
          end
          unless params['FileEventSubscription'].nil?
            @FileEventSubscription = CosEventSubscription.new
            @FileEventSubscription.deserialize(params['FileEventSubscription'])
          end
        end
      end

      # GetModel请求参数结构体
      class GetModelRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`

        attr_accessor :CatalogName, :SchemaName, :ModelName, :WorkspaceId, :FetchOption

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, workspaceid=nil, fetchoption=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @WorkspaceId = workspaceid
          @FetchOption = fetchoption
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @WorkspaceId = params['WorkspaceId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
        end
      end

      # GetModel返回参数结构体
      class GetModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取模型结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetModelRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetModelRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取模型结果
      class GetModelRsp < TencentCloud::Common::AbstractModel
        # @param Model: 模型详情
        # @type Model: :class:`Tencentcloud::Databuddy.v20260715.models.ModelInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # GetModelVersion请求参数结构体
      class GetModelVersionRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名称</p>
        # @type ModelName: String
        # @param ModelVersion: <p>模型版本号</p>
        # @type ModelVersion: Integer
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String

        attr_accessor :CatalogName, :SchemaName, :ModelName, :ModelVersion, :WorkspaceId

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, modelversion=nil, workspaceid=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @ModelVersion = modelversion
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @ModelVersion = params['ModelVersion']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # GetModelVersion返回参数结构体
      class GetModelVersionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取模型结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetModelVersionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetModelVersionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取模型版本结果
      class GetModelVersionRsp < TencentCloud::Common::AbstractModel
        # @param ModelVersion: 模型详情
        # @type ModelVersion: :class:`Tencentcloud::Databuddy.v20260715.models.ModelVersionInfo`

        attr_accessor :ModelVersion

        def initialize(modelversion=nil)
          @ModelVersion = modelversion
        end

        def deserialize(params)
          unless params['ModelVersion'].nil?
            @ModelVersion = ModelVersionInfo.new
            @ModelVersion.deserialize(params['ModelVersion'])
          end
        end
      end

      # GetQuery请求参数结构体
      class GetQueryRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param IncludeContent: <p>是否返回SQL脚本内容，true：返回，false：不返回，默认false</p>
        # @type IncludeContent: Boolean
        # @param QueryId: <p>SQL脚本ID，与QueryPath二选一。来源CreateQuery / ListQueryRuns 接口返回的 QueryId</p>
        # @type QueryId: String
        # @param QueryPath: <p>SQL脚本路径，与QueryId入参二选一</p>
        # @type QueryPath: String
        # @param VersionId: <p>版本id（不带就读当前版本）来源：ListCodeFileVersions 接口返回的 VersionId。不传则读取最新版本</p>
        # @type VersionId: String

        attr_accessor :WorkspaceId, :IncludeContent, :QueryId, :QueryPath, :VersionId

        def initialize(workspaceid=nil, includecontent=nil, queryid=nil, querypath=nil, versionid=nil)
          @WorkspaceId = workspaceid
          @IncludeContent = includecontent
          @QueryId = queryid
          @QueryPath = querypath
          @VersionId = versionid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @IncludeContent = params['IncludeContent']
          @QueryId = params['QueryId']
          @QueryPath = params['QueryPath']
          @VersionId = params['VersionId']
        end
      end

      # GetQuery返回参数结构体
      class GetQueryResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>SQL脚本详情返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.QueryRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = QueryRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetQueryRun请求参数结构体
      class GetQueryRunRequest < TencentCloud::Common::AbstractModel
        # @param ExecutionId: <p>子查询执行ID（对应底层 JobExecutionId），必填。来源：ListQueryRuns 接口返回的 ExecutionId</p>
        # @type ExecutionId: String
        # @param RunId: <p>运行记录ID（对应底层 JobId），必填。来源：ListQueryRuns 接口返回的 RunId</p>
        # @type RunId: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String

        attr_accessor :ExecutionId, :RunId, :WorkspaceId

        def initialize(executionid=nil, runid=nil, workspaceid=nil)
          @ExecutionId = executionid
          @RunId = runid
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @ExecutionId = params['ExecutionId']
          @RunId = params['RunId']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # GetQueryRun返回参数结构体
      class GetQueryRunResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取SQL脚本运行记录结果返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetQueryRunRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetQueryRunRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取SQL脚本运行记录结果返回
      class GetQueryRunRsp < TencentCloud::Common::AbstractModel
        # @param Content: <p>执行内容</p>
        # @type Content: String
        # @param CostTime: <p>执行耗时(毫秒)</p>
        # @type CostTime: String
        # @param CreateTime: <p>执行开始时间</p>
        # @type CreateTime: String
        # @param Data: <p>结果数据</p>
        # @type Data: String
        # @param ResultFilePath: <p>结果文件路径</p>
        # @type ResultFilePath: String
        # @param ResultSchema: <p>结果字段列表</p>
        # @type ResultSchema: Array
        # @param TotalCount: <p>结果总行数</p>
        # @type TotalCount: String
        # @param DashboardConf: <p>Dashboard 配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DashboardConf: String

        attr_accessor :Content, :CostTime, :CreateTime, :Data, :ResultFilePath, :ResultSchema, :TotalCount, :DashboardConf

        def initialize(content=nil, costtime=nil, createtime=nil, data=nil, resultfilepath=nil, resultschema=nil, totalcount=nil, dashboardconf=nil)
          @Content = content
          @CostTime = costtime
          @CreateTime = createtime
          @Data = data
          @ResultFilePath = resultfilepath
          @ResultSchema = resultschema
          @TotalCount = totalcount
          @DashboardConf = dashboardconf
        end

        def deserialize(params)
          @Content = params['Content']
          @CostTime = params['CostTime']
          @CreateTime = params['CreateTime']
          @Data = params['Data']
          @ResultFilePath = params['ResultFilePath']
          unless params['ResultSchema'].nil?
            @ResultSchema = []
            params['ResultSchema'].each do |i|
              queryresultcolumn_tmp = QueryResultColumn.new
              queryresultcolumn_tmp.deserialize(i)
              @ResultSchema << queryresultcolumn_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @DashboardConf = params['DashboardConf']
        end
      end

      # GetSchema请求参数结构体
      class GetSchemaRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # GetSchema返回参数结构体
      class GetSchemaResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>schema详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetSchemaRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetSchemaRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取schema详情的响应
      class GetSchemaRsp < TencentCloud::Common::AbstractModel
        # @param Schema: schema详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Schema: :class:`Tencentcloud::Databuddy.v20260715.models.Schema`

        attr_accessor :Schema

        def initialize(schema=nil)
          @Schema = schema
        end

        def deserialize(params)
          unless params['Schema'].nil?
            @Schema = Schema.new
            @Schema.deserialize(params['Schema'])
          end
        end
      end

      # GetSemanticModel请求参数结构体
      class GetSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Id: <p>模型ID，可通过ListSemanticModel接口获取</p>
        # @type Id: String
        # @param Name: <p>模型名称</p>
        # @type Name: String

        attr_accessor :WorkspaceId, :Id, :Name

        def initialize(workspaceid=nil, id=nil, name=nil)
          @WorkspaceId = workspaceid
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # GetSemanticModel返回参数结构体
      class GetSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetSemanticModelRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetSemanticModelRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetSemanticModel响应V4
      class GetSemanticModelRsp < TencentCloud::Common::AbstractModel
        # @param Model: 语义模型详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Model: :class:`Tencentcloud::Databuddy.v20260715.models.SemanticModelVO`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = SemanticModelVO.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # GetSessionStatus请求参数结构体
      class GetSessionStatusRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param Items: <p>待查询的会话列表（支持传多个，传一条即单条查询）</p>
        # @type Items: Array

        attr_accessor :WorkspaceId, :Items

        def initialize(workspaceid=nil, items=nil)
          @WorkspaceId = workspaceid
          @Items = items
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionstatusqueryitem_tmp = SessionStatusQueryItem.new
              sessionstatusqueryitem_tmp.deserialize(i)
              @Items << sessionstatusqueryitem_tmp
            end
          end
        end
      end

      # GetSessionStatus返回参数结构体
      class GetSessionStatusResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetSessionStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetSessionStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询会话任务状态响应
      class GetSessionStatusRsp < TencentCloud::Common::AbstractModel
        # @param Items: 结果列表，与请求 Items 顺序一致
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              sessionstatusitem_tmp = SessionStatusItem.new
              sessionstatusitem_tmp.deserialize(i)
              @Items << sessionstatusitem_tmp
            end
          end
        end
      end

      # GetTable请求参数结构体
      class GetTableRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :TableName, :WorkspaceId, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, tablename=nil, workspaceid=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @TableName = tablename
          @WorkspaceId = workspaceid
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @TableName = params['TableName']
          @WorkspaceId = params['WorkspaceId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # GetTable返回参数结构体
      class GetTableResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetTableRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetTableRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取table详情的响应
      class GetTableRsp < TencentCloud::Common::AbstractModel
        # @param Table: table详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Table: :class:`Tencentcloud::Databuddy.v20260715.models.TableInfo`

        attr_accessor :Table

        def initialize(table=nil)
          @Table = table
        end

        def deserialize(params)
          unless params['Table'].nil?
            @Table = TableInfo.new
            @Table.deserialize(params['Table'])
          end
        end
      end

      # GetTables请求参数结构体
      class GetTablesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param FullNames: <p>表的全名列表，格式为 catalogName.schemaName.tableName，必填，至少1条，最大20条</p>
        # @type FullNames: Array
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，要求所有FullNames属于同一catalog（分析版额外约束）；空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :WorkspaceId, :FullNames, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(workspaceid=nil, fullnames=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @WorkspaceId = workspaceid
          @FullNames = fullnames
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FullNames = params['FullNames']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # GetTables返回参数结构体
      class GetTablesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetTablesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetTablesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量获取表元数据响应
      class GetTablesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 表信息列表。注意：仅返回当前workspace有权限的catalog下的表，无权限的表会被静默跳过
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              tableinfo_tmp = TableInfo.new
              tableinfo_tmp.deserialize(i)
              @Items << tableinfo_tmp
            end
          end
        end
      end

      # GetTags请求参数结构体
      class GetTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param QueryItems: <p>查询项列表（必填），每项指定 TagId 和 TagValueIds 的对应关系；来源：ListTags 返回的 Items[].TagId 和 Items[].TagValues[].TagValueId</p>
        # @type QueryItems: Array

        attr_accessor :WorkspaceId, :QueryItems

        def initialize(workspaceid=nil, queryitems=nil)
          @WorkspaceId = workspaceid
          @QueryItems = queryitems
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['QueryItems'].nil?
            @QueryItems = []
            params['QueryItems'].each do |i|
              tagvaluequeryitem_tmp = TagValueQueryItem.new
              tagvaluequeryitem_tmp.deserialize(i)
              @QueryItems << tagvaluequeryitem_tmp
            end
          end
        end
      end

      # GetTags返回参数结构体
      class GetTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量查询标签名称和值响应
      class GetTagsRsp < TencentCloud::Common::AbstractModel
        # @param Message: 响应消息
        # @type Message: String
        # @param Items: 标签信息结果列表，与请求 QueryItems 保持顺序对应
        # @type Items: Array

        attr_accessor :Message, :Items

        def initialize(message=nil, items=nil)
          @Message = message
          @Items = items
        end

        def deserialize(params)
          @Message = params['Message']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              taginforesult_tmp = TagInfoResult.new
              taginforesult_tmp.deserialize(i)
              @Items << taginforesult_tmp
            end
          end
        end
      end

      # GetView请求参数结构体
      class GetViewRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param ViewName: <p>View名称</p>
        # @type ViewName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: 数据源连接ID，可选（融合版新增字段）；非空 → 走分析版路径（CONNECTION），从直连数据源实时查询 view 详情；空 / 缺省 → 由 CatalogSource 决定路由，未传 CatalogSource 时默认走专业版 TCLake（METALAKE）路径
        # @type ConnectionId: String
        # @param CatalogSource: 数据目录来源，可选（Setats 融合新增字段）；取值参考 CatalogSourceEnum：METALAKE / CONNECTION / SETATS；路由优先级：显式非空 CatalogSource > 非空 ConnectionId（视为 CONNECTION）> 默认 METALAKE；说明：CatalogSource 非空时，ConnectionId 将被忽略，仅当 CatalogSource 为空且 ConnectionId 非空时才按 CONNECTION 兜底路由。
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :ViewName, :WorkspaceId, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, viewname=nil, workspaceid=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ViewName = viewname
          @WorkspaceId = workspaceid
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ViewName = params['ViewName']
          @WorkspaceId = params['WorkspaceId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # GetView返回参数结构体
      class GetViewResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>view详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetViewRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetViewRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取view详情的响应
      class GetViewRsp < TencentCloud::Common::AbstractModel
        # @param View: view详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type View: :class:`Tencentcloud::Databuddy.v20260715.models.ViewInfo`

        attr_accessor :View

        def initialize(view=nil)
          @View = view
        end

        def deserialize(params)
          unless params['View'].nil?
            @View = ViewInfo.new
            @View.deserialize(params['View'])
          end
        end
      end

      # GetVolume请求参数结构体
      class GetVolumeRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param VolumeName: <p>数据卷名称</p>
        # @type VolumeName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`

        attr_accessor :CatalogName, :SchemaName, :VolumeName, :WorkspaceId, :FetchOption

        def initialize(catalogname=nil, schemaname=nil, volumename=nil, workspaceid=nil, fetchoption=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @VolumeName = volumename
          @WorkspaceId = workspaceid
          @FetchOption = fetchoption
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @VolumeName = params['VolumeName']
          @WorkspaceId = params['WorkspaceId']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
        end
      end

      # GetVolume返回参数结构体
      class GetVolumeResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取volume详情</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetVolumeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetVolumeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # volume返回详情
      class GetVolumeRsp < TencentCloud::Common::AbstractModel
        # @param Volume: volume详情
        # @type Volume: :class:`Tencentcloud::Databuddy.v20260715.models.Volume`

        attr_accessor :Volume

        def initialize(volume=nil)
          @Volume = volume
        end

        def deserialize(params)
          unless params['Volume'].nil?
            @Volume = Volume.new
            @Volume.deserialize(params['Volume'])
          end
        end
      end

      # GetWorkflow请求参数结构体
      class GetWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String

        attr_accessor :WorkspaceId, :WorkflowId

        def initialize(workspaceid=nil, workflowid=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
        end
      end

      # GetWorkflow返回参数结构体
      class GetWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取工作流详细信息响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetWorkflowRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetWorkflowRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetWorkflowRsp
      class GetWorkflowRsp < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param BaseInfo: <p>工作流基本信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BaseInfo: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowBaseInfoDetail`
        # @param Trigger: <p>工作流调度配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Trigger: Array
        # @param ParamList: <p>工作流参数列表 参数名必填且只能包含数字、大小写字母、空格、.$@#!%^&amp;*()-_+=&gt;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamList: Array
        # @param LabelList: <p>标签 标签名必填且只能包含数字、大小写字母、空格、.$@#!%^&amp;*()-_+=&gt;</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelList: Array
        # @param Alarm: <p>工作流告警配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alarm: :class:`Tencentcloud::Databuddy.v20260715.models.AlarmBrief`
        # @param MonitorMetric: <p>监控指标配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorMetric: :class:`Tencentcloud::Databuddy.v20260715.models.MonitorMetricBrief`
        # @param AdvanceConfig: <p>工作流高级设置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvanceConfig: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowAdvanceConfig`
        # @param TaskList: <p>工作流任务列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskList: Array
        # @param BundleId: <p>工作流绑定的 Bundle唯一标识，未绑定时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleId: String
        # @param BundleInfo: <p>Bundle信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleInfo: String
        # @param GitConfigId: <p>Git配置ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitConfigId: String
        # @param GitBranch: <p>Git分支信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitBranch: String

        attr_accessor :WorkspaceId, :BaseInfo, :Trigger, :ParamList, :LabelList, :Alarm, :MonitorMetric, :AdvanceConfig, :TaskList, :BundleId, :BundleInfo, :GitConfigId, :GitBranch

        def initialize(workspaceid=nil, baseinfo=nil, trigger=nil, paramlist=nil, labellist=nil, alarm=nil, monitormetric=nil, advanceconfig=nil, tasklist=nil, bundleid=nil, bundleinfo=nil, gitconfigid=nil, gitbranch=nil)
          @WorkspaceId = workspaceid
          @BaseInfo = baseinfo
          @Trigger = trigger
          @ParamList = paramlist
          @LabelList = labellist
          @Alarm = alarm
          @MonitorMetric = monitormetric
          @AdvanceConfig = advanceconfig
          @TaskList = tasklist
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @GitConfigId = gitconfigid
          @GitBranch = gitbranch
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['BaseInfo'].nil?
            @BaseInfo = WorkflowBaseInfoDetail.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          unless params['Trigger'].nil?
            @Trigger = []
            params['Trigger'].each do |i|
              workflowtriggerconfiguration_tmp = WorkflowTriggerConfiguration.new
              workflowtriggerconfiguration_tmp.deserialize(i)
              @Trigger << workflowtriggerconfiguration_tmp
            end
          end
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paraminfo_tmp = ParamInfo.new
              paraminfo_tmp.deserialize(i)
              @ParamList << paraminfo_tmp
            end
          end
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelbrief_tmp = LabelBrief.new
              labelbrief_tmp.deserialize(i)
              @LabelList << labelbrief_tmp
            end
          end
          unless params['Alarm'].nil?
            @Alarm = AlarmBrief.new
            @Alarm.deserialize(params['Alarm'])
          end
          unless params['MonitorMetric'].nil?
            @MonitorMetric = MonitorMetricBrief.new
            @MonitorMetric.deserialize(params['MonitorMetric'])
          end
          unless params['AdvanceConfig'].nil?
            @AdvanceConfig = WorkflowAdvanceConfig.new
            @AdvanceConfig.deserialize(params['AdvanceConfig'])
          end
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              workflowtask_tmp = WorkflowTask.new
              workflowtask_tmp.deserialize(i)
              @TaskList << workflowtask_tmp
            end
          end
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          @GitConfigId = params['GitConfigId']
          @GitBranch = params['GitBranch']
        end
      end

      # GetWorkflowRun请求参数结构体
      class GetWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowRunId: <p>工作流运行ID，可通过 ListWorkflowRuns 获取。必填</p>
        # @type WorkflowRunId: String

        attr_accessor :WorkspaceId, :WorkflowRunId

        def initialize(workspaceid=nil, workflowrunid=nil)
          @WorkspaceId = workspaceid
          @WorkflowRunId = workflowrunid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowRunId = params['WorkflowRunId']
        end
      end

      # GetWorkflowRun返回参数结构体
      class GetWorkflowRunResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询工作流运行详情响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetWorkflowRunRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetWorkflowRunRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作流运行详情响应。
      class GetWorkflowRunRsp < TencentCloud::Common::AbstractModel
        # @param WorkflowRun: 工作流运行信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRun: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowRun`

        attr_accessor :WorkflowRun

        def initialize(workflowrun=nil)
          @WorkflowRun = workflowrun
        end

        def deserialize(params)
          unless params['WorkflowRun'].nil?
            @WorkflowRun = WorkflowRun.new
            @WorkflowRun.deserialize(params['WorkflowRun'])
          end
        end
      end

      # GetWorkflowTaskRun请求参数结构体
      class GetWorkflowTaskRunRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowTaskRunId: <p>任务运行ID，可通过 ListWorkflowTaskRuns 获取。必填</p>
        # @type WorkflowTaskRunId: String
        # @param InnerWorkflowTaskRunListOption: <p>内嵌工作流任务运行列表选项（仅限 FOR_EACH 任务使用）。非必填</p>
        # @type InnerWorkflowTaskRunListOption: :class:`Tencentcloud::Databuddy.v20260715.models.InnerWorkflowTaskRunListOption`

        attr_accessor :WorkspaceId, :WorkflowTaskRunId, :InnerWorkflowTaskRunListOption

        def initialize(workspaceid=nil, workflowtaskrunid=nil, innerworkflowtaskrunlistoption=nil)
          @WorkspaceId = workspaceid
          @WorkflowTaskRunId = workflowtaskrunid
          @InnerWorkflowTaskRunListOption = innerworkflowtaskrunlistoption
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowTaskRunId = params['WorkflowTaskRunId']
          unless params['InnerWorkflowTaskRunListOption'].nil?
            @InnerWorkflowTaskRunListOption = InnerWorkflowTaskRunListOption.new
            @InnerWorkflowTaskRunListOption.deserialize(params['InnerWorkflowTaskRunListOption'])
          end
        end
      end

      # GetWorkflowTaskRun返回参数结构体
      class GetWorkflowTaskRunResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询任务运行详情响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetWorkflowTaskRunRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetWorkflowTaskRunRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # GetWorkflowTaskRunRsp
      class GetWorkflowTaskRunRsp < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param WorkflowTaskRunId: <p>任务运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowTaskRunId: String
        # @param RunState: <p>运行状态。取值参考工作流任务运行状态枚举，如 Pending / Running / Succeeded / Failed / Killed</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param WorkflowRunId: <p>工作流运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String
        # @param TaskId: <p>任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskTypeName: <p>任务类型名称，请参考数据结构TaskType中TaskTypeName字段描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeName: String
        # @param TaskVersionId: <p>任务版本ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskVersionId: String
        # @param TriggerType: <p>触发类型</p><p>枚举值：</p><ul><li>Scheduler： 调度触发</li><li>Manual： 手动触发</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerType: String
        # @param ResourceGroupId: <p>所属资源组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ErrorCodeString: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String
        # @param RunUserUin: <p>运行用户UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param RunUserName: <p>运行用户名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserName: String
        # @param CreateUserUin: <p>创建人UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String
        # @param JobId: <p>执行平台执行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param CreateTime: <p>创建时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param DependenceFinishedTime: <p>依赖任务完成时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependenceFinishedTime: String
        # @param RunStartTime: <p>运行开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param RunEndTime: <p>运行结束时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunEndTime: String
        # @param RunCostTime: <p>运行时长，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunCostTime: String
        # @param WaitTime: <p>等待时长（依赖就绪到开始运行的等待耗时），单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WaitTime: String
        # @param IssueTime: <p>下发执行平台时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssueTime: String
        # @param TimeZone: <p>时区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeZone: String
        # @param DependOnList: <p>依赖上游任务ID列表。保留字段，暂时返回为[]</p><p>保留字段，暂时返回为[]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnList: Array
        # @param RunParams: <p>运行参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunParams: String
        # @param TaskTypeExtensions: <p>任务扩展信息，包含脚本路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeExtensions: String
        # @param LeftCoordinate: <p>任务X坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LeftCoordinate: Float
        # @param TopCoordinate: <p>任务Y坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopCoordinate: Float
        # @param RetryTimes: <p>重试次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetryTimes: Integer
        # @param WorkflowName: <p>工作流名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param RerunTimes: <p>重跑次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RerunTimes: Integer
        # @param IsLatestRun: <p>是否最新一次运行</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsLatestRun: Boolean
        # @param ResourceGroupInfoList: <p>资源组信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupInfoList: Array
        # @param ErrorMessage: <p>错误消息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param RunResult: <p>运行结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunResult: String
        # @param InnerWorkflowTaskRun: <p>内嵌工作流任务运行详情（仅限 FOR_EACH 任务，其他任务类型不返回该字段）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerWorkflowTaskRun: :class:`Tencentcloud::Databuddy.v20260715.models.InnerWorkflowTaskRun`
        # @param ScheduledTime: <p>计划调度时间</p><p>参数格式：毫秒时间戳（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduledTime: String
        # @param FileArrivalConfig: <p>工作流调度文件到达方式配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileArrivalConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileArrivalConfig`
        # @param OutputParams: <p>任务输出参数（JSON 字符串）。物理任务来自执行平台 BatchDescribeJobMetaData 的 ParamJson，质量任务取 RunResult。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputParams: String

        attr_accessor :TaskName, :WorkflowTaskRunId, :RunState, :WorkspaceId, :WorkflowId, :WorkflowRunId, :TaskId, :TaskTypeName, :TaskVersionId, :TriggerType, :ResourceGroupId, :ErrorCodeString, :RunUserUin, :RunUserName, :CreateUserUin, :JobId, :CreateTime, :UpdateTime, :DependenceFinishedTime, :RunStartTime, :RunEndTime, :RunCostTime, :WaitTime, :IssueTime, :TimeZone, :DependOnList, :RunParams, :TaskTypeExtensions, :LeftCoordinate, :TopCoordinate, :RetryTimes, :WorkflowName, :RerunTimes, :IsLatestRun, :ResourceGroupInfoList, :ErrorMessage, :RunResult, :InnerWorkflowTaskRun, :ScheduledTime, :FileArrivalConfig, :OutputParams

        def initialize(taskname=nil, workflowtaskrunid=nil, runstate=nil, workspaceid=nil, workflowid=nil, workflowrunid=nil, taskid=nil, tasktypename=nil, taskversionid=nil, triggertype=nil, resourcegroupid=nil, errorcodestring=nil, runuseruin=nil, runusername=nil, createuseruin=nil, jobid=nil, createtime=nil, updatetime=nil, dependencefinishedtime=nil, runstarttime=nil, runendtime=nil, runcosttime=nil, waittime=nil, issuetime=nil, timezone=nil, dependonlist=nil, runparams=nil, tasktypeextensions=nil, leftcoordinate=nil, topcoordinate=nil, retrytimes=nil, workflowname=nil, reruntimes=nil, islatestrun=nil, resourcegroupinfolist=nil, errormessage=nil, runresult=nil, innerworkflowtaskrun=nil, scheduledtime=nil, filearrivalconfig=nil, outputparams=nil)
          @TaskName = taskname
          @WorkflowTaskRunId = workflowtaskrunid
          @RunState = runstate
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @WorkflowRunId = workflowrunid
          @TaskId = taskid
          @TaskTypeName = tasktypename
          @TaskVersionId = taskversionid
          @TriggerType = triggertype
          @ResourceGroupId = resourcegroupid
          @ErrorCodeString = errorcodestring
          @RunUserUin = runuseruin
          @RunUserName = runusername
          @CreateUserUin = createuseruin
          @JobId = jobid
          @CreateTime = createtime
          @UpdateTime = updatetime
          @DependenceFinishedTime = dependencefinishedtime
          @RunStartTime = runstarttime
          @RunEndTime = runendtime
          @RunCostTime = runcosttime
          @WaitTime = waittime
          @IssueTime = issuetime
          @TimeZone = timezone
          @DependOnList = dependonlist
          @RunParams = runparams
          @TaskTypeExtensions = tasktypeextensions
          @LeftCoordinate = leftcoordinate
          @TopCoordinate = topcoordinate
          @RetryTimes = retrytimes
          @WorkflowName = workflowname
          @RerunTimes = reruntimes
          @IsLatestRun = islatestrun
          @ResourceGroupInfoList = resourcegroupinfolist
          @ErrorMessage = errormessage
          @RunResult = runresult
          @InnerWorkflowTaskRun = innerworkflowtaskrun
          @ScheduledTime = scheduledtime
          @FileArrivalConfig = filearrivalconfig
          @OutputParams = outputparams
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @WorkflowTaskRunId = params['WorkflowTaskRunId']
          @RunState = params['RunState']
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @WorkflowRunId = params['WorkflowRunId']
          @TaskId = params['TaskId']
          @TaskTypeName = params['TaskTypeName']
          @TaskVersionId = params['TaskVersionId']
          @TriggerType = params['TriggerType']
          @ResourceGroupId = params['ResourceGroupId']
          @ErrorCodeString = params['ErrorCodeString']
          @RunUserUin = params['RunUserUin']
          @RunUserName = params['RunUserName']
          @CreateUserUin = params['CreateUserUin']
          @JobId = params['JobId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @DependenceFinishedTime = params['DependenceFinishedTime']
          @RunStartTime = params['RunStartTime']
          @RunEndTime = params['RunEndTime']
          @RunCostTime = params['RunCostTime']
          @WaitTime = params['WaitTime']
          @IssueTime = params['IssueTime']
          @TimeZone = params['TimeZone']
          @DependOnList = params['DependOnList']
          @RunParams = params['RunParams']
          @TaskTypeExtensions = params['TaskTypeExtensions']
          @LeftCoordinate = params['LeftCoordinate']
          @TopCoordinate = params['TopCoordinate']
          @RetryTimes = params['RetryTimes']
          @WorkflowName = params['WorkflowName']
          @RerunTimes = params['RerunTimes']
          @IsLatestRun = params['IsLatestRun']
          unless params['ResourceGroupInfoList'].nil?
            @ResourceGroupInfoList = []
            params['ResourceGroupInfoList'].each do |i|
              resourcegroupinfo_tmp = ResourceGroupInfo.new
              resourcegroupinfo_tmp.deserialize(i)
              @ResourceGroupInfoList << resourcegroupinfo_tmp
            end
          end
          @ErrorMessage = params['ErrorMessage']
          @RunResult = params['RunResult']
          unless params['InnerWorkflowTaskRun'].nil?
            @InnerWorkflowTaskRun = InnerWorkflowTaskRun.new
            @InnerWorkflowTaskRun.deserialize(params['InnerWorkflowTaskRun'])
          end
          @ScheduledTime = params['ScheduledTime']
          unless params['FileArrivalConfig'].nil?
            @FileArrivalConfig = FileArrivalConfig.new
            @FileArrivalConfig.deserialize(params['FileArrivalConfig'])
          end
          @OutputParams = params['OutputParams']
        end
      end

      # GetWorkspace请求参数结构体
      class GetWorkspaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :WorkspaceId

        def initialize(workspaceid=nil)
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # GetWorkspace返回参数结构体
      class GetWorkspaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>工作空间详情</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GetWorkspaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GetWorkspaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间详情响应
      class GetWorkspaceRsp < TencentCloud::Common::AbstractModel
        # @param WorkspaceInfo: 工作空间详情
        # @type WorkspaceInfo: :class:`Tencentcloud::Databuddy.v20260715.models.WorkspaceInfo`

        attr_accessor :WorkspaceInfo

        def initialize(workspaceinfo=nil)
          @WorkspaceInfo = workspaceinfo
        end

        def deserialize(params)
          unless params['WorkspaceInfo'].nil?
            @WorkspaceInfo = WorkspaceInfo.new
            @WorkspaceInfo.deserialize(params['WorkspaceInfo'])
          end
        end
      end

      # git配置
      class GitRepoConfig < TencentCloud::Common::AbstractModel
        # @param SparseCheckout: <p>检出规则</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SparseCheckout: :class:`Tencentcloud::Databuddy.v20260715.models.SparseCheckoutConfig`
        # @param RepoUrl: <p>Git 仓库地址</p>
        # @type RepoUrl: String
        # @param Branch: <p>分支名</p>
        # @type Branch: String
        # @param AuthConfigName: <p>关联的 gitAuth 配置名称</p>
        # @type AuthConfigName: String

        attr_accessor :SparseCheckout, :RepoUrl, :Branch, :AuthConfigName

        def initialize(sparsecheckout=nil, repourl=nil, branch=nil, authconfigname=nil)
          @SparseCheckout = sparsecheckout
          @RepoUrl = repourl
          @Branch = branch
          @AuthConfigName = authconfigname
        end

        def deserialize(params)
          unless params['SparseCheckout'].nil?
            @SparseCheckout = SparseCheckoutConfig.new
            @SparseCheckout.deserialize(params['SparseCheckout'])
          end
          @RepoUrl = params['RepoUrl']
          @Branch = params['Branch']
          @AuthConfigName = params['AuthConfigName']
        end
      end

      # GrantEntityPermission请求参数结构体
      class GrantEntityPermissionRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Grants: <p>授权列表，最多100条</p>
        # @type Grants: Array

        attr_accessor :WorkspaceId, :Grants

        def initialize(workspaceid=nil, grants=nil)
          @WorkspaceId = workspaceid
          @Grants = grants
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Grants'].nil?
            @Grants = []
            params['Grants'].each do |i|
              permissiongrantitem_tmp = PermissionGrantItem.new
              permissiongrantitem_tmp.deserialize(i)
              @Grants << permissiongrantitem_tmp
            end
          end
        end
      end

      # GrantEntityPermission返回参数结构体
      class GrantEntityPermissionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>响应数据</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.GrantEntityPermissionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = GrantEntityPermissionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 授权实体权限响应
      class GrantEntityPermissionRsp < TencentCloud::Common::AbstractModel
        # @param AllSuccess: 授权是否全部成功
        # @type AllSuccess: Boolean
        # @param FailedItems: 授权失败的项
        # @type FailedItems: Array

        attr_accessor :AllSuccess, :FailedItems

        def initialize(allsuccess=nil, faileditems=nil)
          @AllSuccess = allsuccess
          @FailedItems = faileditems
        end

        def deserialize(params)
          @AllSuccess = params['AllSuccess']
          unless params['FailedItems'].nil?
            @FailedItems = []
            params['FailedItems'].each do |i|
              permissionfailitem_tmp = PermissionFailItem.new
              permissionfailitem_tmp.deserialize(i)
              @FailedItems << permissionfailitem_tmp
            end
          end
        end
      end

      # 用户组用户信息
      class GroupUserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: <p>用户UIN</p>
        # @type UserUin: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param Nickname: <p>昵称</p>
        # @type Nickname: String
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: String

        attr_accessor :UserUin, :UserName, :Nickname, :CreateTime, :UpdateTime

        def initialize(useruin=nil, username=nil, nickname=nil, createtime=nil, updatetime=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 搜索命中的高亮
      class Highlighting < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param Comment: 描述
        # @type Comment: String
        # @param TextFragments: 片段
        # @type TextFragments: Array

        attr_accessor :Name, :Comment, :TextFragments

        def initialize(name=nil, comment=nil, textfragments=nil)
          @Name = name
          @Comment = comment
          @TextFragments = textfragments
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          unless params['TextFragments'].nil?
            @TextFragments = []
            params['TextFragments'].each do |i|
              fragment_tmp = Fragment.new
              fragment_tmp.deserialize(i)
              @TextFragments << fragment_tmp
            end
          end
        end
      end

      # 高亮信息
      class HighlightingInfo < TencentCloud::Common::AbstractModel
        # @param AssetName: <p>资产名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetName: String
        # @param FullName: <p>资产全名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullName: String
        # @param Comment: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param CodeFragments: <p>代码片段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CodeFragments: Array
        # @param TextFragments: <p>文本片段</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TextFragments: Array
        # @param Tags: <p>标签(废弃)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param TagFragments: <p>标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagFragments: Array
        # @param AliasFragments: <p>别名高亮片段列表。使用场景：资产别名命中关键词时，返回带 <em></em> 标签的高亮片段供前端渲染</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AliasFragments: Array

        attr_accessor :AssetName, :FullName, :Comment, :CodeFragments, :TextFragments, :Tags, :TagFragments, :AliasFragments

        def initialize(assetname=nil, fullname=nil, comment=nil, codefragments=nil, textfragments=nil, tags=nil, tagfragments=nil, aliasfragments=nil)
          @AssetName = assetname
          @FullName = fullname
          @Comment = comment
          @CodeFragments = codefragments
          @TextFragments = textfragments
          @Tags = tags
          @TagFragments = tagfragments
          @AliasFragments = aliasfragments
        end

        def deserialize(params)
          @AssetName = params['AssetName']
          @FullName = params['FullName']
          @Comment = params['Comment']
          unless params['CodeFragments'].nil?
            @CodeFragments = []
            params['CodeFragments'].each do |i|
              fragment_tmp = Fragment.new
              fragment_tmp.deserialize(i)
              @CodeFragments << fragment_tmp
            end
          end
          unless params['TextFragments'].nil?
            @TextFragments = []
            params['TextFragments'].each do |i|
              fragment_tmp = Fragment.new
              fragment_tmp.deserialize(i)
              @TextFragments << fragment_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
          unless params['TagFragments'].nil?
            @TagFragments = []
            params['TagFragments'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @TagFragments << taginfo_tmp
            end
          end
          @AliasFragments = params['AliasFragments']
        end
      end

      # 索引结构
      class Index < TencentCloud::Common::AbstractModel
        # @param Type: 字段键值类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param FieldNames: 字段名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FieldNames: Array
        # @param IndexType: 字段键值类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IndexType: String

        attr_accessor :Type, :Name, :FieldNames, :IndexType

        def initialize(type=nil, name=nil, fieldnames=nil, indextype=nil)
          @Type = type
          @Name = name
          @FieldNames = fieldnames
          @IndexType = indextype
        end

        def deserialize(params)
          @Type = params['Type']
          @Name = params['Name']
          @FieldNames = params['FieldNames']
          @IndexType = params['IndexType']
        end
      end

      # 内嵌工作流任务简要信息（目前只有 FOR_EACH 工作流任务该字段才有值）
      class InnerWorkflowTaskBrief < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: 任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param TaskTypeName: 任务类型名称，请参考数据结构TaskType中TaskTypeName字段描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeName: String

        attr_accessor :TaskId, :TaskName, :TaskTypeName

        def initialize(taskid=nil, taskname=nil, tasktypename=nil)
          @TaskId = taskid
          @TaskName = taskname
          @TaskTypeName = tasktypename
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @TaskTypeName = params['TaskTypeName']
        end
      end

      # 内嵌工作流任务运行详情（仅限 FOR_EACH 任务）
      class InnerWorkflowTaskRun < TencentCloud::Common::AbstractModel
        # @param PageNumber: 当前页码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPageNumber: Integer
        # @param Items: 迭代运行列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param IterationCount: 迭代次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IterationCount: Integer
        # @param FailureCount: 失败次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailureCount: Integer
        # @param SuccessCount: 成功次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SuccessCount: Integer
        # @param InnerWorkflowId: 内嵌工作流ID，可通过 ListWorkflows 获取
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerWorkflowId: String
        # @param InnerTaskId: 内嵌任务ID，可通过 ListWorkflowTasks 获取
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTaskId: String
        # @param InnerTaskRunBizEnumInfos: 内嵌任务运行状态数量统计（实例业务枚举键值对列表）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTaskRunBizEnumInfos: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :Items, :IterationCount, :FailureCount, :SuccessCount, :InnerWorkflowId, :InnerTaskId, :InnerTaskRunBizEnumInfos

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, items=nil, iterationcount=nil, failurecount=nil, successcount=nil, innerworkflowid=nil, innertaskid=nil, innertaskrunbizenuminfos=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
          @IterationCount = iterationcount
          @FailureCount = failurecount
          @SuccessCount = successcount
          @InnerWorkflowId = innerworkflowid
          @InnerTaskId = innertaskid
          @InnerTaskRunBizEnumInfos = innertaskrunbizenuminfos
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              innerworkflowtaskruniteration_tmp = InnerWorkflowTaskRunIteration.new
              innerworkflowtaskruniteration_tmp.deserialize(i)
              @Items << innerworkflowtaskruniteration_tmp
            end
          end
          @IterationCount = params['IterationCount']
          @FailureCount = params['FailureCount']
          @SuccessCount = params['SuccessCount']
          @InnerWorkflowId = params['InnerWorkflowId']
          @InnerTaskId = params['InnerTaskId']
          unless params['InnerTaskRunBizEnumInfos'].nil?
            @InnerTaskRunBizEnumInfos = []
            params['InnerTaskRunBizEnumInfos'].each do |i|
              schedulebizenumbrief_tmp = ScheduleBizEnumBrief.new
              schedulebizenumbrief_tmp.deserialize(i)
              @InnerTaskRunBizEnumInfos << schedulebizenumbrief_tmp
            end
          end
        end
      end

      # 内嵌工作流单次迭代运行信息
      class InnerWorkflowTaskRunIteration < TencentCloud::Common::AbstractModel
        # @param WorkflowRunId: <p>内嵌工作流运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String
        # @param IterationIndex: <p>迭代序号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IterationIndex: String
        # @param RunStartTime: <p>运行开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param RunEndTime: <p>运行结束时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunEndTime: String
        # @param RunState: <p>运行状态（参考工作流运行状态枚举）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param RunCostTime: <p>运行时长，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunCostTime: String
        # @param WorkflowParams: <p>运行参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowParams: String
        # @param ErrorCodeString: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String
        # @param InnerTaskRun: <p>内嵌工作流内部的任务运行</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTaskRun: :class:`Tencentcloud::Databuddy.v20260715.models.InnerWorkflowTaskRunIterationBrief`

        attr_accessor :WorkflowRunId, :IterationIndex, :RunStartTime, :RunEndTime, :RunState, :RunCostTime, :WorkflowParams, :ErrorCodeString, :InnerTaskRun

        def initialize(workflowrunid=nil, iterationindex=nil, runstarttime=nil, runendtime=nil, runstate=nil, runcosttime=nil, workflowparams=nil, errorcodestring=nil, innertaskrun=nil)
          @WorkflowRunId = workflowrunid
          @IterationIndex = iterationindex
          @RunStartTime = runstarttime
          @RunEndTime = runendtime
          @RunState = runstate
          @RunCostTime = runcosttime
          @WorkflowParams = workflowparams
          @ErrorCodeString = errorcodestring
          @InnerTaskRun = innertaskrun
        end

        def deserialize(params)
          @WorkflowRunId = params['WorkflowRunId']
          @IterationIndex = params['IterationIndex']
          @RunStartTime = params['RunStartTime']
          @RunEndTime = params['RunEndTime']
          @RunState = params['RunState']
          @RunCostTime = params['RunCostTime']
          @WorkflowParams = params['WorkflowParams']
          @ErrorCodeString = params['ErrorCodeString']
          unless params['InnerTaskRun'].nil?
            @InnerTaskRun = InnerWorkflowTaskRunIterationBrief.new
            @InnerTaskRun.deserialize(params['InnerTaskRun'])
          end
        end
      end

      # 内嵌工作流迭代中的任务运行简要信息
      class InnerWorkflowTaskRunIterationBrief < TencentCloud::Common::AbstractModel
        # @param WorkflowTaskRunId: <p>任务运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowTaskRunId: String
        # @param IterationIndex: <p>迭代序号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IterationIndex: String
        # @param RunStartTime: <p>运行开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param RunEndTime: <p>运行结束时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunEndTime: String
        # @param RunState: <p>运行状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param RunCostTime: <p>运行时长，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunCostTime: String
        # @param TaskParams: <p>运行参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskParams: String
        # @param ErrorCodeString: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String

        attr_accessor :WorkflowTaskRunId, :IterationIndex, :RunStartTime, :RunEndTime, :RunState, :RunCostTime, :TaskParams, :ErrorCodeString

        def initialize(workflowtaskrunid=nil, iterationindex=nil, runstarttime=nil, runendtime=nil, runstate=nil, runcosttime=nil, taskparams=nil, errorcodestring=nil)
          @WorkflowTaskRunId = workflowtaskrunid
          @IterationIndex = iterationindex
          @RunStartTime = runstarttime
          @RunEndTime = runendtime
          @RunState = runstate
          @RunCostTime = runcosttime
          @TaskParams = taskparams
          @ErrorCodeString = errorcodestring
        end

        def deserialize(params)
          @WorkflowTaskRunId = params['WorkflowTaskRunId']
          @IterationIndex = params['IterationIndex']
          @RunStartTime = params['RunStartTime']
          @RunEndTime = params['RunEndTime']
          @RunState = params['RunState']
          @RunCostTime = params['RunCostTime']
          @TaskParams = params['TaskParams']
          @ErrorCodeString = params['ErrorCodeString']
        end
      end

      # <p>嵌套工作流任务运行的查询选项。<br>PageNumber：页码，从 1 开始<br>PageSize：每页数量，最大 200<br>RunStates：按运行状态过滤，如 ["SUCCESS"]</p>
      class InnerWorkflowTaskRunListOption < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>分页页码，从 1 开始。非必填，默认 1</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小。非必填，默认 10，取值范围 [10, 200]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param RunStates: <p>迭代运行状态，精确匹配。非必填，多选（多个值之间为 OR 关系）。</p><p>可填 SUCCESS / FAILED 等，具体参考本接口出参 InnerWorkflowTaskRunIteration.RunState 字段返回值。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStates: Array

        attr_accessor :PageNumber, :PageSize, :RunStates

        def initialize(pagenumber=nil, pagesize=nil, runstates=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @RunStates = runstates
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @RunStates = params['RunStates']
        end
      end

      # 扩展信息键值对
      class KVPair < TencentCloud::Common::AbstractModel
        # @param Key: 键
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 值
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

      # KillWorkflowRun请求参数结构体
      class KillWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String
        # @param WorkflowRunIds: <p>待终止的工作流运行ID列表，可通过 ListWorkflowRuns 获取</p>
        # @type WorkflowRunIds: Array
        # @param KillAllRuns: <p>是否终止该工作流下所有未进入终态的运行。非必填，默认 false</p>
        # @type KillAllRuns: Boolean
        # @param OnlyKillPendingRuns: <p>是否只终止处于准备中（Pending）状态的运行，即已获得并发、任务尚未开始下发的运行；不包含排队等待并发中的运行。非必填，默认 false。仅在未指定 WorkflowRunIds 且 KillAllRuns未指定 或为 false 时生效</p>
        # @type OnlyKillPendingRuns: Boolean

        attr_accessor :WorkspaceId, :WorkflowId, :WorkflowRunIds, :KillAllRuns, :OnlyKillPendingRuns

        def initialize(workspaceid=nil, workflowid=nil, workflowrunids=nil, killallruns=nil, onlykillpendingruns=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @WorkflowRunIds = workflowrunids
          @KillAllRuns = killallruns
          @OnlyKillPendingRuns = onlykillpendingruns
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @WorkflowRunIds = params['WorkflowRunIds']
          @KillAllRuns = params['KillAllRuns']
          @OnlyKillPendingRuns = params['OnlyKillPendingRuns']
        end
      end

      # KillWorkflowRun返回参数结构体
      class KillWorkflowRunResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>终止工作流的运行响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.AsyncActionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AsyncActionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 标签列信息
      class Label < TencentCloud::Common::AbstractModel
        # @param ColumnName: 列名，可通过 GetTable 接口获取（返回 Table.Columns[].Name）
        # @type ColumnName: String
        # @param MissingValueImputation: 缺失值填充
        # @type MissingValueImputation: String
        # @param Format: 数据格式
        # @type Format: String

        attr_accessor :ColumnName, :MissingValueImputation, :Format

        def initialize(columnname=nil, missingvalueimputation=nil, format=nil)
          @ColumnName = columnname
          @MissingValueImputation = missingvalueimputation
          @Format = format
        end

        def deserialize(params)
          @ColumnName = params['ColumnName']
          @MissingValueImputation = params['MissingValueImputation']
          @Format = params['Format']
        end
      end

      # 标签信息
      class LabelBrief < TencentCloud::Common::AbstractModel
        # @param LabelKey: 标签名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelKey: String
        # @param LabelValue: 标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValue: String
        # @param LabelKeyId: 标签名称ID，可通过标签相关接口获取
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelKeyId: String
        # @param LabelValueId: 标签值ID，可通过标签相关接口获取
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValueId: String

        attr_accessor :LabelKey, :LabelValue, :LabelKeyId, :LabelValueId

        def initialize(labelkey=nil, labelvalue=nil, labelkeyid=nil, labelvalueid=nil)
          @LabelKey = labelkey
          @LabelValue = labelvalue
          @LabelKeyId = labelkeyid
          @LabelValueId = labelvalueid
        end

        def deserialize(params)
          @LabelKey = params['LabelKey']
          @LabelValue = params['LabelValue']
          @LabelKeyId = params['LabelKeyId']
          @LabelValueId = params['LabelValueId']
        end
      end

      # ListAnalysisSpaces请求参数结构体
      class ListAnalysisSpacesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。可从当前 DataBuddy 工作空间上下文获取。</p>
        # @type WorkspaceId: String
        # @param SpaceType: <p>分析空间类型过滤，枚举值：1=普通空间（默认），2=临时分析空间；null/0 视为 1</p>
        # @type SpaceType: Integer
        # @param PageNumber: <p>页码，从 1 开始；未传默认 1，显式传入必须大于等于 1。</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量；未传默认 10，显式传入必须在 10 到 200 之间。</p>
        # @type PageSize: Integer
        # @param Keyword: <p>名称关键字</p>
        # @type Keyword: String
        # @param AnalysisSpaceIds: <p>分析空间id列表（通过listAnalysisSpace接口获取）</p>
        # @type AnalysisSpaceIds: Array
        # @param StartUpdateTime: <p>起始更新时间，毫秒时间戳</p>
        # @type StartUpdateTime: Integer

        attr_accessor :WorkspaceId, :SpaceType, :PageNumber, :PageSize, :Keyword, :AnalysisSpaceIds, :StartUpdateTime

        def initialize(workspaceid=nil, spacetype=nil, pagenumber=nil, pagesize=nil, keyword=nil, analysisspaceids=nil, startupdatetime=nil)
          @WorkspaceId = workspaceid
          @SpaceType = spacetype
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Keyword = keyword
          @AnalysisSpaceIds = analysisspaceids
          @StartUpdateTime = startupdatetime
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @SpaceType = params['SpaceType']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Keyword = params['Keyword']
          @AnalysisSpaceIds = params['AnalysisSpaceIds']
          @StartUpdateTime = params['StartUpdateTime']
        end
      end

      # ListAnalysisSpaces返回参数结构体
      class ListAnalysisSpacesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListAnalysisSpacesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListAnalysisSpacesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询分析空间列表响应。分页元数据在前。
      class ListAnalysisSpacesRsp < TencentCloud::Common::AbstractModel
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 当前页大小
        # @type PageSize: Integer
        # @param TotalCount: 满足条件的总条数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer
        # @param Items: 分析空间列表
        # @type Items: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :Items

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, items=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              analysisspacelistitem_tmp = AnalysisSpaceListItem.new
              analysisspacelistitem_tmp.deserialize(i)
              @Items << analysisspacelistitem_tmp
            end
          end
        end
      end

      # ListCatalogNames请求参数结构体
      class ListCatalogNamesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，可选，默认10</p>
        # @type MaxResults: String
        # @param PageToken: <p>分页token信息(base64编码，包含offset、snapshotId等)</p>
        # @type PageToken: String
        # @param Types: <p>catalog类型，参考CatalogType(当前支持：TABLE、MODEL、VOLUME)，可选，不填默认查询所有类型</p>
        # @type Types: Array
        # @param CatalogSources: <p>数据目录来源筛选，取值参考CatalogSourceEnum(METALAKE/CONNECTION/SETATS)</p>
        # @type CatalogSources: Array
        # @param ConnectionId: 数据源连接ID，可选。传入后仅返回该数据源下的 catalog/database；不传则不做过滤，返回全部数据。
        # @type ConnectionId: String

        attr_accessor :WorkspaceId, :MaxResults, :PageToken, :Types, :CatalogSources, :ConnectionId

        def initialize(workspaceid=nil, maxresults=nil, pagetoken=nil, types=nil, catalogsources=nil, connectionid=nil)
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @Types = types
          @CatalogSources = catalogsources
          @ConnectionId = connectionid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          @Types = params['Types']
          @CatalogSources = params['CatalogSources']
          @ConnectionId = params['ConnectionId']
        end
      end

      # ListCatalogNames返回参数结构体
      class ListCatalogNamesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListCatalogNamesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListCatalogNamesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取数据目录名称列表响应
      class ListCatalogNamesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 数据目录名列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token信息(base64编码，包含offset、snapshotId等)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              nameidentifier_tmp = NameIdentifier.new
              nameidentifier_tmp.deserialize(i)
              @Items << nameidentifier_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListCatalogs请求参数结构体
      class ListCatalogsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间唯一id</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数</p>
        # @type MaxResults: Integer
        # @param PageToken: <p>分页token</p>
        # @type PageToken: String
        # @param Types: <p>catalog类型，可填：TABLE、MODEL、VOLUME</p>
        # @type Types: Array
        # @param CurrentWorkspaceOnly: <p>是否只返回当前工作空间有权限的，false时会额外返回当前用户有权限管理的catalog</p>
        # @type CurrentWorkspaceOnly: Boolean
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param CatalogSources: 数据目录来源筛选（融合版新增字段），取值参考 CatalogSourceEnum。空数组或不传→只查tclake；["METALAKE"]→只查tclake；["CONNECTION"]→只查分析版ana_catalog；["METALAKE","CONNECTION"]→合并返回
        # @type CatalogSources: Array
        # @param ConnectionId: 数据源连接ID，可选。传入后仅返回该数据源下的 catalog/database；不传则不做过滤，返回全部数据。
        # @type ConnectionId: String

        attr_accessor :WorkspaceId, :MaxResults, :PageToken, :Types, :CurrentWorkspaceOnly, :FetchOption, :CatalogSources, :ConnectionId

        def initialize(workspaceid=nil, maxresults=nil, pagetoken=nil, types=nil, currentworkspaceonly=nil, fetchoption=nil, catalogsources=nil, connectionid=nil)
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @Types = types
          @CurrentWorkspaceOnly = currentworkspaceonly
          @FetchOption = fetchoption
          @CatalogSources = catalogsources
          @ConnectionId = connectionid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          @Types = params['Types']
          @CurrentWorkspaceOnly = params['CurrentWorkspaceOnly']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @CatalogSources = params['CatalogSources']
          @ConnectionId = params['ConnectionId']
        end
      end

      # ListCatalogs返回参数结构体
      class ListCatalogsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListCatalogsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListCatalogsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取数据目录列表响应
      class ListCatalogsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 数据目录列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              catalog_tmp = Catalog.new
              catalog_tmp.deserialize(i)
              @Items << catalog_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListConsoleGroupUsers请求参数结构体
      class ListConsoleGroupUsersRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: <p>用户组 ID，可通过 ListConsoleGroups 接口获取</p>
        # @type GroupId: String
        # @param UserKeyword: <p>用户名称或 UIN 模糊匹配</p>
        # @type UserKeyword: String
        # @param UserUins: <p>通过 UIN 批量查询用户信息</p>
        # @type UserUins: Array
        # @param OrderBys: <p>多字段排序，如 [{Name: &#39;CreateTime&#39;, Direction: &#39;Desc&#39;}, {Name: &#39;UserName&#39;, Direction: &#39;Asc&#39;}]，默认按创建时间降序</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，最小10，最大100</p>
        # @type PageSize: Integer

        attr_accessor :GroupId, :UserKeyword, :UserUins, :OrderBys, :PageNumber, :PageSize

        def initialize(groupid=nil, userkeyword=nil, useruins=nil, orderbys=nil, pagenumber=nil, pagesize=nil)
          @GroupId = groupid
          @UserKeyword = userkeyword
          @UserUins = useruins
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @UserKeyword = params['UserKeyword']
          @UserUins = params['UserUins']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListConsoleGroupUsers返回参数结构体
      class ListConsoleGroupUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListConsoleGroupUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListConsoleGroupUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询控制台用户组成员列表响应
      class ListConsoleGroupUsersRsp < TencentCloud::Common::AbstractModel
        # @param Items: 用户组成员列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              consolegroupuserinfo_tmp = ConsoleGroupUserInfo.new
              consolegroupuserinfo_tmp.deserialize(i)
              @Items << consolegroupuserinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListConsoleGroups请求参数结构体
      class ListConsoleGroupsRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，最小10，最大100</p>
        # @type PageSize: Integer
        # @param GroupIds: <p>通过用户组ID批量查询；用户组ID可通过 ListConsoleGroups 接口获取</p>
        # @type GroupIds: Array
        # @param GroupKeyword: <p>用户组名称模糊匹配</p>
        # @type GroupKeyword: String
        # @param OrderBys: <p>多字段排序，如 [{Name: &#39;CreateTime&#39;, Direction: &#39;Desc&#39;}, {Name: &#39;UserName&#39;, Direction: &#39;Asc&#39;}]，默认按创建时间降序</p>
        # @type OrderBys: Array

        attr_accessor :PageNumber, :PageSize, :GroupIds, :GroupKeyword, :OrderBys

        def initialize(pagenumber=nil, pagesize=nil, groupids=nil, groupkeyword=nil, orderbys=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @GroupIds = groupids
          @GroupKeyword = groupkeyword
          @OrderBys = orderbys
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @GroupIds = params['GroupIds']
          @GroupKeyword = params['GroupKeyword']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListConsoleGroups返回参数结构体
      class ListConsoleGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListConsoleGroupsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListConsoleGroupsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询控制台用户组列表响应
      class ListConsoleGroupsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 用户组列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              consolegroupinfo_tmp = ConsoleGroupInfo.new
              consolegroupinfo_tmp.deserialize(i)
              @Items << consolegroupinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListConsoleRoles请求参数结构体
      class ListConsoleRolesRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，最小10，最大100</p>
        # @type PageSize: Integer
        # @param RoleKeyword: <p>角色名称或描述模糊匹配</p>
        # @type RoleKeyword: String

        attr_accessor :PageNumber, :PageSize, :RoleKeyword

        def initialize(pagenumber=nil, pagesize=nil, rolekeyword=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @RoleKeyword = rolekeyword
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @RoleKeyword = params['RoleKeyword']
        end
      end

      # ListConsoleRoles返回参数结构体
      class ListConsoleRolesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListConsoleRolesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListConsoleRolesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询控制台角色列表响应
      class ListConsoleRolesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 角色列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              consoleroleinfo_tmp = ConsoleRoleInfo.new
              consoleroleinfo_tmp.deserialize(i)
              @Items << consoleroleinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListConsoleUsers请求参数结构体
      class ListConsoleUsersRequest < TencentCloud::Common::AbstractModel
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，最小10，最大100</p>
        # @type PageSize: Integer
        # @param UserKeyword: <p>用户名称与 UIN 模糊匹配</p>
        # @type UserKeyword: String
        # @param RoleIds: <p>用于过滤角色关联的用户</p><p>枚举值：</p><ul><li>2001： 控制台管理员</li><li>2002： 控制台成员</li></ul><p>可通过 ListConsoleRoles 接口获取</p>
        # @type RoleIds: Array
        # @param OrderBys: <p>多字段排序，如 [{Name: &#39;CreateTime&#39;, Direction: &#39;Desc&#39;}, {Name: &#39;UserName&#39;, Direction: &#39;Asc&#39;}]，默认按创建时间降序</p>
        # @type OrderBys: Array

        attr_accessor :PageNumber, :PageSize, :UserKeyword, :RoleIds, :OrderBys

        def initialize(pagenumber=nil, pagesize=nil, userkeyword=nil, roleids=nil, orderbys=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @UserKeyword = userkeyword
          @RoleIds = roleids
          @OrderBys = orderbys
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @UserKeyword = params['UserKeyword']
          @RoleIds = params['RoleIds']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListConsoleUsers返回参数结构体
      class ListConsoleUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>控制台用户列表</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListConsoleUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListConsoleUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询控制台用户列表响应
      class ListConsoleUsersRsp < TencentCloud::Common::AbstractModel
        # @param Items: 用户列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              consoleuserinfo_tmp = ConsoleUserInfo.new
              consoleuserinfo_tmp.deserialize(i)
              @Items << consoleuserinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListEntityPermissionScopes请求参数结构体
      class ListEntityPermissionScopesRequest < TencentCloud::Common::AbstractModel
        # @param EntityType: <p>实体类型</p><p>枚举值：</p><ul><li>WORKFLOW： 工作流</li><li>FOLDER： 文件夹</li><li>FILE： 文件</li><li>DASHBOARD： 仪表盘</li><li>COMPUTE_RESOURCE： 计算资源</li><li>NOTEBOOK_FILE： Notebook</li><li>SQL_FILE： SQL</li><li>JOB： 离线接入</li><li>CONNECTION： 数据连接</li><li>SCIENCE_EXPERIENCE： 模型实验</li><li>SCIENCE_ML_SERVER： 模型服务</li><li>CHAT_BI： 智能分析空间</li><li>STREAM_TASK： 实时接入</li><li>METRIC： 指标</li><li>AGENT： 智能体</li><li>DATABUDDY_BUSINESS_SPACE： Databuddy业务空间</li><li>SEMANTIC_MODEL： 语义模型</li><li>KNOWLEDGE_BASE： 知识库</li></ul>
        # @type EntityType: String
        # @param WorkspaceId: <p>工作空间ID(建议传)</p>
        # @type WorkspaceId: String

        attr_accessor :EntityType, :WorkspaceId

        def initialize(entitytype=nil, workspaceid=nil)
          @EntityType = entitytype
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @EntityType = params['EntityType']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # ListEntityPermissionScopes返回参数结构体
      class ListEntityPermissionScopesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListEntityPermissionScopesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListEntityPermissionScopesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询实体可授权权限范围响应
      class ListEntityPermissionScopesRsp < TencentCloud::Common::AbstractModel
        # @param Permissions: 可授权的权限类型列表
        # @type Permissions: Array

        attr_accessor :Permissions

        def initialize(permissions=nil)
          @Permissions = permissions
        end

        def deserialize(params)
          @Permissions = params['Permissions']
        end
      end

      # ListEntityPermissions请求参数结构体
      class ListEntityPermissionsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param EntityId: <p>实体ID，目标资源的唯一标识，与 EntityType 对应；可通过对应资源类型的列表接口获取，如工作流可通过 ListWorkflows、文件/文件夹可通过 ListFiles、数据连接可通过 ListConnections、仪表盘可通过 ListDashboards、计算资源可通过 ListComputes、离线接入任务可通过 ListBatchIngestionTasks 获取。</p>
        # @type EntityId: String
        # @param EntityType: <p>实体类型。取值范围可通过 ListEntityTypeMetas 接口查询（返回当前工作空间支持的全部实体类型），常见取值如 WORKFLOW（工作流）、FOLDER（文件夹）、FILE（文件）、DASHBOARD（仪表盘）等。</p><p>传入取值范围外的类型时，接口返回空列表而非报错。</p>
        # @type EntityType: String
        # @param PageNumber: <p>页码，默认1，小于1时按1处理</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页数量，默认10，取值范围为 [10,200]，越界时自动收敛到边界值</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :EntityId, :EntityType, :PageNumber, :PageSize

        def initialize(workspaceid=nil, entityid=nil, entitytype=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @EntityId = entityid
          @EntityType = entitytype
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @EntityId = params['EntityId']
          @EntityType = params['EntityType']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListEntityPermissions返回参数结构体
      class ListEntityPermissionsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询实体已授权列表返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListEntityPermissionsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListEntityPermissionsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询实体已授权列表响应
      class ListEntityPermissionsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 权限授予列表
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页条数
        # @type PageSize: Integer
        # @param TotalCount: 总条数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              permissiongrant_tmp = PermissionGrant.new
              permissiongrant_tmp.deserialize(i)
              @Items << permissiongrant_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListEntityTypeMetas请求参数结构体
      class ListEntityTypeMetasRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param SceneType: <p>场景类型</p><p>枚举值：</p><ul><li>0： 未指定（默认，返回空）</li><li>1： 文件系统场景</li><li>2： 最近使用场景</li><li>3： 搜索场景</li><li>4： 收藏场景</li></ul>
        # @type SceneType: Integer

        attr_accessor :WorkspaceId, :SceneType

        def initialize(workspaceid=nil, scenetype=nil)
          @WorkspaceId = workspaceid
          @SceneType = scenetype
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @SceneType = params['SceneType']
        end
      end

      # ListEntityTypeMetas返回参数结构体
      class ListEntityTypeMetasResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询实体类型元数据返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListEntityTypeMetasRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListEntityTypeMetasRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询实体类型元数据列表响应
      class ListEntityTypeMetasRsp < TencentCloud::Common::AbstractModel
        # @param Items: 实体类型元数据列表
        # @type Items: Array

        attr_accessor :Items

        def initialize(items=nil)
          @Items = items
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              entitytypemeta_tmp = EntityTypeMeta.new
              entitytypemeta_tmp.deserialize(i)
              @Items << entitytypemeta_tmp
            end
          end
        end
      end

      # ListFeatureTableResp返回
      class ListFeatureTableResp < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: String
        # @param Items: 返回列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下一页token，为空表示没有更多数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :TotalCount, :Items, :NextPageToken

        def initialize(totalcount=nil, items=nil, nextpagetoken=nil)
          @TotalCount = totalcount
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              featuretable_tmp = FeatureTable.new
              featuretable_tmp.deserialize(i)
              @Items << featuretable_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListFeatureTables请求参数结构体
      class ListFeatureTablesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Keyword: <p>关键字</p>
        # @type Keyword: String
        # @param CatalogNames: <p>Catalog目录列表</p>
        # @type CatalogNames: Array
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param OwnerMe: <p>我负责的</p>
        # @type OwnerMe: Boolean
        # @param MaxResults: <p>最大结果条数，可选，取值1～50</p>
        # @type MaxResults: Integer
        # @param PageToken: <p>分页token信息(base64编码)，可选</p>
        # @type PageToken: String
        # @param OrderBys: <p>排序，Name(CreateTime/ModifiedTime), Direction(Desc/Asc)</p>
        # @type OrderBys: Array

        attr_accessor :WorkspaceId, :Keyword, :CatalogNames, :Tags, :OwnerMe, :MaxResults, :PageToken, :OrderBys

        def initialize(workspaceid=nil, keyword=nil, catalognames=nil, tags=nil, ownerme=nil, maxresults=nil, pagetoken=nil, orderbys=nil)
          @WorkspaceId = workspaceid
          @Keyword = keyword
          @CatalogNames = catalognames
          @Tags = tags
          @OwnerMe = ownerme
          @MaxResults = maxresults
          @PageToken = pagetoken
          @OrderBys = orderbys
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @Keyword = params['Keyword']
          @CatalogNames = params['CatalogNames']
          @Tags = params['Tags']
          @OwnerMe = params['OwnerMe']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListFeatureTables返回参数结构体
      class ListFeatureTablesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListFeatureTableResp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListFeatureTableResp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListFiles请求参数结构体
      class ListFilesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间id</p>
        # @type WorkspaceId: String
        # @param Parent: <p>父目录，不填默认查询根节点</p>
        # @type Parent: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`
        # @param FileTypes: <p>按文件类型过滤</p>
        # @type FileTypes: Array
        # @param NameKeyword: <p>文件名模糊匹配</p>
        # @type NameKeyword: String
        # @param OwnerUserUins: <p>按所有者UIN过滤，多值为或关系</p>
        # @type OwnerUserUins: Array
        # @param OnlyFolder: <p>是否只列出文件夹，默认 false</p>
        # @type OnlyFolder: Boolean
        # @param OrderBys: <p>排序字段列表，如创建时间 [{Name: &#39;CreateTime&#39;, Direction: &#39;DESC&#39;}]，文件名称 [{Name: &#39;Name&#39;, Direction: &#39;ASC&#39;}]</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，默认1，最小值1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数，默认10，最小值10，最大值100</p><p>取值范围：[10, 100]</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :Parent, :FileTypes, :NameKeyword, :OwnerUserUins, :OnlyFolder, :OrderBys, :PageNumber, :PageSize

        def initialize(workspaceid=nil, parent=nil, filetypes=nil, namekeyword=nil, owneruseruins=nil, onlyfolder=nil, orderbys=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @Parent = parent
          @FileTypes = filetypes
          @NameKeyword = namekeyword
          @OwnerUserUins = owneruseruins
          @OnlyFolder = onlyfolder
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Parent'].nil?
            @Parent = FolderLocator.new
            @Parent.deserialize(params['Parent'])
          end
          @FileTypes = params['FileTypes']
          @NameKeyword = params['NameKeyword']
          @OwnerUserUins = params['OwnerUserUins']
          @OnlyFolder = params['OnlyFolder']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListFiles返回参数结构体
      class ListFilesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>文件列表结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListFilesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListFilesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询文件信息结果
      class ListFilesRsp < TencentCloud::Common::AbstractModel
        # @param Items: <p>文件/文件夹节点列表</p>
        # @type Items: Array
        # @param PageNumber: <p>当前页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数</p>
        # @type PageSize: Integer
        # @param TotalCount: <p>总条数</p>
        # @type TotalCount: Integer
        # @param TotalPageNumber: <p>总页数</p>
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              filenode_tmp = FileNode.new
              filenode_tmp.deserialize(i)
              @Items << filenode_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # 列表条目：存储位置与其 COS 文件事件订阅平铺（前端无需二次取值/匹配）
      class ListLocationItem < TencentCloud::Common::AbstractModel
        # @param Location: 存储位置详情
        # @type Location: :class:`Tencentcloud::Databuddy.v20260715.models.LocationInfo`
        # @param FileEventSubscription: COS 文件事件订阅明细（未订阅时为空，非空即已订阅）
        # @type FileEventSubscription: :class:`Tencentcloud::Databuddy.v20260715.models.CosEventSubscription`

        attr_accessor :Location, :FileEventSubscription

        def initialize(location=nil, fileeventsubscription=nil)
          @Location = location
          @FileEventSubscription = fileeventsubscription
        end

        def deserialize(params)
          unless params['Location'].nil?
            @Location = LocationInfo.new
            @Location.deserialize(params['Location'])
          end
          unless params['FileEventSubscription'].nil?
            @FileEventSubscription = CosEventSubscription.new
            @FileEventSubscription.deserialize(params['FileEventSubscription'])
          end
        end
      end

      # ListLocations请求参数结构体
      class ListLocationsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param LocationNamePattern: <p>存储位置名匹配模式，支持SQL LIKE语法</p>
        # @type LocationNamePattern: String
        # @param SnapshotBased: <p>是否基于快照分页</p>
        # @type SnapshotBased: Boolean
        # @param SnapshotId: <p>快照ID，首次查询时不传，后续传入上一次 ListLocations 响应返回的 SnapshotId</p>
        # @type SnapshotId: String
        # @param PageNumber: <p>页码，从1开始，可选，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，取值范围 1~500</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :LocationNamePattern, :SnapshotBased, :SnapshotId, :PageNumber, :PageSize

        def initialize(workspaceid=nil, locationnamepattern=nil, snapshotbased=nil, snapshotid=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @LocationNamePattern = locationnamepattern
          @SnapshotBased = snapshotbased
          @SnapshotId = snapshotid
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @LocationNamePattern = params['LocationNamePattern']
          @SnapshotBased = params['SnapshotBased']
          @SnapshotId = params['SnapshotId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListLocations返回参数结构体
      class ListLocationsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListLocationsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListLocationsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 分页查询存储位置列表响应
      class ListLocationsRsp < TencentCloud::Common::AbstractModel
        # @param Locations: 存储位置详情列表（Deprecated: 请使用 Items，平铺含订阅状态；前端切换完成后移除）
        # @type Locations: Array
        # @param TotalCount: 结果总条数
        # @type TotalCount: Integer
        # @param SnapshotId: 快照ID
        # @type SnapshotId: String
        # @param Items: 存储位置 + 订阅平铺列表（与 Locations 同序同长，前端优先使用本字段）；订阅状态判断：FileEventSubscription 非空即已开启
        # @type Items: Array
        # @param PageNumber: 当前页码，与请求 PageNumber 一致，从1开始；请求未设置时回填默认值1
        # @type PageNumber: Integer
        # @param PageSize: 当前页大小，与请求 PageSize 一致；请求未设置时回填默认值10
        # @type PageSize: Integer

        attr_accessor :Locations, :TotalCount, :SnapshotId, :Items, :PageNumber, :PageSize

        def initialize(locations=nil, totalcount=nil, snapshotid=nil, items=nil, pagenumber=nil, pagesize=nil)
          @Locations = locations
          @TotalCount = totalcount
          @SnapshotId = snapshotid
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          unless params['Locations'].nil?
            @Locations = []
            params['Locations'].each do |i|
              locationinfo_tmp = LocationInfo.new
              locationinfo_tmp.deserialize(i)
              @Locations << locationinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @SnapshotId = params['SnapshotId']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              listlocationitem_tmp = ListLocationItem.new
              listlocationitem_tmp.deserialize(i)
              @Items << listlocationitem_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListModels请求参数结构体
      class ListModelsRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param MaxResults: <p>最大结果条数，默认10，取值1~10000</p>
        # @type MaxResults: Integer
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param PageToken: <p>分页信息</p>
        # @type PageToken: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`

        attr_accessor :CatalogName, :SchemaName, :MaxResults, :WorkspaceId, :PageToken, :FetchOption

        def initialize(catalogname=nil, schemaname=nil, maxresults=nil, workspaceid=nil, pagetoken=nil, fetchoption=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @MaxResults = maxresults
          @WorkspaceId = workspaceid
          @PageToken = pagetoken
          @FetchOption = fetchoption
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @MaxResults = params['MaxResults']
          @WorkspaceId = params['WorkspaceId']
          @PageToken = params['PageToken']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
        end
      end

      # ListModels返回参数结构体
      class ListModelsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回信息</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListModelsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListModelsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 模型列表返回
      class ListModelsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 模型列表
        # @type Items: Array
        # @param TotalCount: 总数量
        # @type TotalCount: String
        # @param NextPageToken: 分页令牌
        # @type NextPageToken: String

        attr_accessor :Items, :TotalCount, :NextPageToken

        def initialize(items=nil, totalcount=nil, nextpagetoken=nil)
          @Items = items
          @TotalCount = totalcount
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              modelinfo_tmp = ModelInfo.new
              modelinfo_tmp.deserialize(i)
              @Items << modelinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @NextPageToken = params['NextPageToken']
        end
      end

      # 列表分区
      class ListPartition < TencentCloud::Common::AbstractModel
        # @param Name: 分区名
        # @type Name: String
        # @param List: 分区列表
        # @type List: Array
        # @param Properties: 属性
        # @type Properties: Array

        attr_accessor :Name, :List, :Properties

        def initialize(name=nil, list=nil, properties=nil)
          @Name = name
          @List = list
          @Properties = properties
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['List'].nil?
            @List = []
            params['List'].each do |i|
              literal_tmp = Literal.new
              literal_tmp.deserialize(i)
              @List << literal_tmp
            end
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
        end
      end

      # 列表分区策略
      class ListPartitioning < TencentCloud::Common::AbstractModel
        # @param FiledNames: 分区字段
        # @type FiledNames: Array
        # @param Assignments: 分区
        # @type Assignments: Array

        attr_accessor :FiledNames, :Assignments

        def initialize(filednames=nil, assignments=nil)
          @FiledNames = filednames
          @Assignments = assignments
        end

        def deserialize(params)
          @FiledNames = params['FiledNames']
          unless params['Assignments'].nil?
            @Assignments = []
            params['Assignments'].each do |i|
              listpartition_tmp = ListPartition.new
              listpartition_tmp.deserialize(i)
              @Assignments << listpartition_tmp
            end
          end
        end
      end

      # ListQueries请求参数结构体
      class ListQueriesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param PageNumber: <p>请求的数据页数，默认值为1，取值大于等于1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页显示的数据条数，默认值为10，最小值为10，最大值为200</p>
        # @type PageSize: Integer
        # @param StartUpdateTime: <p>要查询的起始更新时间戳(毫秒)，可选</p>
        # @type StartUpdateTime: Integer

        attr_accessor :WorkspaceId, :PageNumber, :PageSize, :StartUpdateTime

        def initialize(workspaceid=nil, pagenumber=nil, pagesize=nil, startupdatetime=nil)
          @WorkspaceId = workspaceid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @StartUpdateTime = startupdatetime
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @StartUpdateTime = params['StartUpdateTime']
        end
      end

      # ListQueries返回参数结构体
      class ListQueriesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取SQL脚本列表返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListQueriesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListQueriesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取SQL脚本列表返回结果
      class ListQueriesRsp < TencentCloud::Common::AbstractModel
        # @param Items: SQL脚本列表
        # @type Items: Array
        # @param PageNumber: 分页页码
        # @type PageNumber: Integer
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param TotalCount: 总个数
        # @type TotalCount: String
        # @param TotalPageNumber: 总分页页码
        # @type TotalPageNumber: String

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              querybrief_tmp = QueryBrief.new
              querybrief_tmp.deserialize(i)
              @Items << querybrief_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListQueryRuns请求参数结构体
      class ListQueryRunsRequest < TencentCloud::Common::AbstractModel
        # @param QueryId: <p>SQL脚本ID，必填。来源：CreateQuery / ListQueries 接口返回的 QueryId</p>
        # @type QueryId: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param EndTime: <p>结束时间戳(毫秒)，可选</p>
        # @type EndTime: Integer
        # @param PageNumber: <p>请求的数据页数，默认值为1，取值大于等于1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页显示的数据条数，默认值为10，最小值为10，最大值为200</p>
        # @type PageSize: Integer
        # @param RunIds: <p>运行记录ID列表，可选（不传返回全部）来源：ListQueryRuns 接口返回的 RunId</p>
        # @type RunIds: Array
        # @param StartTime: <p>起始时间戳(毫秒)，可选，默认查询近30天</p>
        # @type StartTime: Integer
        # @param VersionId: <p>SQL脚本版本ID，获取指定版本下的运行记录，可选。来源：ListCodeFileVersions 接口返回的 VersionId。不传则读取最新版本</p>
        # @type VersionId: String

        attr_accessor :QueryId, :WorkspaceId, :EndTime, :PageNumber, :PageSize, :RunIds, :StartTime, :VersionId

        def initialize(queryid=nil, workspaceid=nil, endtime=nil, pagenumber=nil, pagesize=nil, runids=nil, starttime=nil, versionid=nil)
          @QueryId = queryid
          @WorkspaceId = workspaceid
          @EndTime = endtime
          @PageNumber = pagenumber
          @PageSize = pagesize
          @RunIds = runids
          @StartTime = starttime
          @VersionId = versionid
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @WorkspaceId = params['WorkspaceId']
          @EndTime = params['EndTime']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @RunIds = params['RunIds']
          @StartTime = params['StartTime']
          @VersionId = params['VersionId']
        end
      end

      # ListQueryRuns返回参数结构体
      class ListQueryRunsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取SQL脚本运行记录列表返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListQueryRunsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListQueryRunsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取SQL脚本运行记录列表返回结果
      class ListQueryRunsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 运行记录列表
        # @type Items: Array
        # @param PageNumber: 分页页码
        # @type PageNumber: Integer
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param TotalCount: 总个数
        # @type TotalCount: String
        # @param TotalPageNumber: 总分页页码
        # @type TotalPageNumber: String

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              queryrun_tmp = QueryRun.new
              queryrun_tmp.deserialize(i)
              @Items << queryrun_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListReleasedQueries请求参数结构体
      class ListReleasedQueriesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param PageNumber: <p>请求的数据页数，默认值为1，取值大于等于1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页显示的数据条数，默认值为10，最小值为10，最大值为200</p>
        # @type PageSize: Integer
        # @param QueryName: <p>SQL脚本名称，模糊搜索，可选</p>
        # @type QueryName: String

        attr_accessor :WorkspaceId, :PageNumber, :PageSize, :QueryName

        def initialize(workspaceid=nil, pagenumber=nil, pagesize=nil, queryname=nil)
          @WorkspaceId = workspaceid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @QueryName = queryname
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @QueryName = params['QueryName']
        end
      end

      # ListReleasedQueries返回参数结构体
      class ListReleasedQueriesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>获取已发布SQL脚本列表返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListReleasedQueriesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListReleasedQueriesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取已发布SQL脚本列表返回结果
      class ListReleasedQueriesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 已发布SQL脚本列表
        # @type Items: Array
        # @param PageNumber: 分页页码
        # @type PageNumber: Integer
        # @param PageSize: 分页大小
        # @type PageSize: Integer
        # @param TotalCount: 总个数
        # @type TotalCount: String
        # @param TotalPageNumber: 总分页页码
        # @type TotalPageNumber: String

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              releasedquery_tmp = ReleasedQuery.new
              releasedquery_tmp.deserialize(i)
              @Items << releasedquery_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListScheduledTaskLogs请求参数结构体
      class ListScheduledTaskLogsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ListScheduledTaskLogs返回参数结构体
      class ListScheduledTaskLogsResponse < TencentCloud::Common::AbstractModel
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

      # ListScheduledTasks请求参数结构体
      class ListScheduledTasksRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String

        attr_accessor :WorkspaceId

        def initialize(workspaceid=nil)
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # ListScheduledTasks返回参数结构体
      class ListScheduledTasksResponse < TencentCloud::Common::AbstractModel
        # @param Data: 定时任务列表分页结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListScheduledTasksRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListScheduledTasksRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 定时任务列表分页结果
      class ListScheduledTasksRsp < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>当前页任务列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tasks: Array
        # @param Total: <p>符合筛选条件的任务总数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Total: Integer
        # @param Page: <p>当前页码（从 1 开始）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Page: Integer
        # @param PageSize: <p>实际生效的每页数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer

        attr_accessor :Tasks, :Total, :Page, :PageSize

        def initialize(tasks=nil, total=nil, page=nil, pagesize=nil)
          @Tasks = tasks
          @Total = total
          @Page = page
          @PageSize = pagesize
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              scheduledtaskdetail_tmp = ScheduledTaskDetail.new
              scheduledtaskdetail_tmp.deserialize(i)
              @Tasks << scheduledtaskdetail_tmp
            end
          end
          @Total = params['Total']
          @Page = params['Page']
          @PageSize = params['PageSize']
        end
      end

      # ListSchemaNames请求参数结构体
      class ListSchemaNamesRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名，必填</p>
        # @type CatalogName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，可选，默认10</p>
        # @type MaxResults: String
        # @param PageToken: <p>分页token信息(base64编码，包含offset、snapshotId等)</p>
        # @type PageToken: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，取值参考CatalogSourceEnum：METALAKE/CONNECTION/SETATS</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :WorkspaceId, :MaxResults, :PageToken, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListSchemaNames返回参数结构体
      class ListSchemaNamesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListSchemaNamesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListSchemaNamesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取数据库名称列表响应
      class ListSchemaNamesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 数据库名列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token信息(base64编码，包含offset、snapshotId等)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              nameidentifier_tmp = NameIdentifier.new
              nameidentifier_tmp.deserialize(i)
              @Items << nameidentifier_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListSchemas请求参数结构体
      class ListSchemasRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数</p>
        # @type MaxResults: Integer
        # @param PageToken: <p>分页token</p>
        # @type PageToken: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: 数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径
        # @type ConnectionId: String
        # @param CatalogSource: 数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource > 非空ConnectionId（视为CONNECTION）> 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。
        # @type CatalogSource: String

        attr_accessor :CatalogName, :WorkspaceId, :MaxResults, :PageToken, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListSchemas返回参数结构体
      class ListSchemasResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListSchemasRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListSchemasRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取schema列表响应
      class ListSchemasRsp < TencentCloud::Common::AbstractModel
        # @param Items: schema列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              schema_tmp = Schema.new
              schema_tmp.deserialize(i)
              @Items << schema_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListSemanticModels请求参数结构体
      class ListSemanticModelsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param IdList: <p>模型ID列表，通过ListSemanticModels接口获取</p>
        # @type IdList: Array
        # @param KeyWord: <p>【已废弃，请改用 Keyword】为兼容存量调用方保留，与 Keyword 同时传时以 Keyword 为准</p><p>关键词</p>
        # @type KeyWord: String
        # @param Keyword: <p>关键词</p><p>规范拼写，替代 KeyWord；与 KeyWord 同时传时以本字段为准</p>
        # @type Keyword: String
        # @param OwnerList: <p>负责人列表</p>
        # @type OwnerList: Array
        # @param UpdateUserList: <p>更新人列表</p>
        # @type UpdateUserList: Array
        # @param StartUpdateTime: <p>开始更新时间</p>
        # @type StartUpdateTime: String
        # @param EndUpdateTime: <p>结束更新时间</p>
        # @type EndUpdateTime: String
        # @param MetadataStatusList: <p>元数据状态列表</p>
        # @type MetadataStatusList: Array
        # @param OrderByUpdateTime: <p>排序方式</p>
        # @type OrderByUpdateTime: String
        # @param PageNumber: <p>页码</p><p>页码，从 1 开始</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p><p>每页返回条数，取值范围 [10, 200]，默认 10</p>
        # @type PageSize: Integer
        # @param DatasourceId: <p>数据源 ID 筛选，关联 t_source.datasource_id（不传=不参与筛选），可通过ListConnections接口获取</p>
        # @type DatasourceId: String
        # @param FilterNullDatasource: <p>筛选未关联任何数据源的语义模型（DatasourceId 为空且 FilterNullDatasource=true 时生效）</p>
        # @type FilterNullDatasource: Boolean
        # @param CatalogSource: <p>目录来源筛选，可选，取值: METALAKE / SETATS（非法取值报 InvalidParameterValue）。按语义模型主表（main_source_id 对应 t_source 行）的 table_type 过滤，与 SemanticModelVO.CatalogSource 归一规则一致：SETATS 仅匹配主表非直连且 table_type = 'SETATS' 的模型；METALAKE 匹配主表非直连且 table_type 非 'SETATS'（含存量空/脏 table_type 兜底）的模型；直连主表 / 无主表（含主表为逻辑视图）的模型不匹配任何 CatalogSource 筛选值。不传或空串表示不参与筛选</p>
        # @type CatalogSource: String
        # @param OrphanOnly: <p>仅筛选未关联任何业务域的语义模型，默认 false。模型标签未命中任何存活业务域标签。true 时忽略 DomainIdList（两者互斥）</p>
        # @type OrphanOnly: Boolean
        # @param DomainIdList: <p>业务域 ID 列表，按业务域筛选。传入后通过业务域关联的标签反查命中的语义模型 ID 集合，与入参的 IdList 取并集进行查询。业务域 ID 可通过 wedata 云 API 的 ListOntologyDomains 接口获取</p>
        # @type DomainIdList: Array
        # @param OrderBys: <p>多字段排序参数列表，数组顺序即排序优先级，同一个 Name 不得重复。Name 当前仅支持 UpdateTime-按更新时间排序；Direction 取值：Asc-升序，Desc-降序。与 OrderByUpdateTime 同时传入时以 OrderBys 为准</p>
        # @type OrderBys: Array

        attr_accessor :WorkspaceId, :IdList, :KeyWord, :Keyword, :OwnerList, :UpdateUserList, :StartUpdateTime, :EndUpdateTime, :MetadataStatusList, :OrderByUpdateTime, :PageNumber, :PageSize, :DatasourceId, :FilterNullDatasource, :CatalogSource, :OrphanOnly, :DomainIdList, :OrderBys
        extend Gem::Deprecate
        deprecate :KeyWord, :none, 2026, 12
        deprecate :KeyWord=, :none, 2026, 12

        def initialize(workspaceid=nil, idlist=nil, keyword=nil, ownerlist=nil, updateuserlist=nil, startupdatetime=nil, endupdatetime=nil, metadatastatuslist=nil, orderbyupdatetime=nil, pagenumber=nil, pagesize=nil, datasourceid=nil, filternulldatasource=nil, catalogsource=nil, orphanonly=nil, domainidlist=nil, orderbys=nil)
          @WorkspaceId = workspaceid
          @IdList = idlist
          @Keyword = keyword
          @OwnerList = ownerlist
          @UpdateUserList = updateuserlist
          @StartUpdateTime = startupdatetime
          @EndUpdateTime = endupdatetime
          @MetadataStatusList = metadatastatuslist
          @OrderByUpdateTime = orderbyupdatetime
          @PageNumber = pagenumber
          @PageSize = pagesize
          @DatasourceId = datasourceid
          @FilterNullDatasource = filternulldatasource
          @CatalogSource = catalogsource
          @OrphanOnly = orphanonly
          @DomainIdList = domainidlist
          @OrderBys = orderbys
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @IdList = params['IdList']
          @Keyword = params['Keyword']
          @OwnerList = params['OwnerList']
          @UpdateUserList = params['UpdateUserList']
          @StartUpdateTime = params['StartUpdateTime']
          @EndUpdateTime = params['EndUpdateTime']
          @MetadataStatusList = params['MetadataStatusList']
          @OrderByUpdateTime = params['OrderByUpdateTime']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @DatasourceId = params['DatasourceId']
          @FilterNullDatasource = params['FilterNullDatasource']
          @CatalogSource = params['CatalogSource']
          @OrphanOnly = params['OrphanOnly']
          @DomainIdList = params['DomainIdList']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListSemanticModels返回参数结构体
      class ListSemanticModelsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListSemanticModelsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListSemanticModelsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListSemanticModels响应
      class ListSemanticModelsRsp < TencentCloud::Common::AbstractModel
        # @param Models: 模型列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Models: Array
        # @param TotalCount: 总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param PageNumber: 页码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param PublishTotalCount: 已发布总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishTotalCount: Integer
        # @param DisableTotalCount: 已下线总数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisableTotalCount: Integer
        # @param TotalPageNumber: 满足查询条件的数据总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPageNumber: Integer
        # @param Items: 模型列表，与 Models 字段内容相同
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :Models, :TotalCount, :PageNumber, :PageSize, :PublishTotalCount, :DisableTotalCount, :TotalPageNumber, :Items

        def initialize(models=nil, totalcount=nil, pagenumber=nil, pagesize=nil, publishtotalcount=nil, disabletotalcount=nil, totalpagenumber=nil, items=nil)
          @Models = models
          @TotalCount = totalcount
          @PageNumber = pagenumber
          @PageSize = pagesize
          @PublishTotalCount = publishtotalcount
          @DisableTotalCount = disabletotalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
        end

        def deserialize(params)
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              semanticmodelvo_tmp = SemanticModelVO.new
              semanticmodelvo_tmp.deserialize(i)
              @Models << semanticmodelvo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @PublishTotalCount = params['PublishTotalCount']
          @DisableTotalCount = params['DisableTotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              semanticmodelvo_tmp = SemanticModelVO.new
              semanticmodelvo_tmp.deserialize(i)
              @Items << semanticmodelvo_tmp
            end
          end
        end
      end

      # ListTableNames请求参数结构体
      class ListTableNamesRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名，必填</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，可选，默认10</p>
        # @type MaxResults: String
        # @param PageToken: <p>分页token信息(base64编码，包含offset、snapshotId等)</p>
        # @type PageToken: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，取值参考CatalogSourceEnum：METALAKE/CONNECTION/SETATS</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :MaxResults, :PageToken, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListTableNames返回参数结构体
      class ListTableNamesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListTableNamesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListTableNamesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取数据表名称列表响应
      class ListTableNamesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 数据表名数组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token信息(base64编码，包含offset、snapshotId等)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              nameidentifier_tmp = NameIdentifier.new
              nameidentifier_tmp.deserialize(i)
              @Items << nameidentifier_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListTables请求参数结构体
      class ListTablesRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数</p>
        # @type MaxResults: Integer
        # @param PageToken: <p>分页token</p>
        # @type PageToken: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。通过ListConnections接口获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :MaxResults, :PageToken, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListTables返回参数结构体
      class ListTablesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListTablesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListTablesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取table列表响应
      class ListTablesRsp < TencentCloud::Common::AbstractModel
        # @param Items: tabl列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              tableinfo_tmp = TableInfo.new
              tableinfo_tmp.deserialize(i)
              @Items << tableinfo_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListTags请求参数结构体
      class ListTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param TagIds: <p>标签ID列表（可选，精确过滤，多个ID用数组传入）<br>来源：ListTags 返回的 Items[].TagId 或 CreateTags 返回的 TagIds[]</p>
        # @type TagIds: Array
        # @param TagNames: <p>标签名称列表（可选，精确查询，多个名称用数组传入；KeyWord 优先级更高）</p>
        # @type TagNames: Array
        # @param Control: <p>管控状态过滤（可选，不传则不过滤）</p><p>枚举值：</p><ul><li>1：UNCONTROLLED：未管控</li><li>2：SYSTEM_CONTROLLED：系统定义已管控</li><li>3：CUSTOMER_CONTROLLED：用户自定义已管控</li></ul>
        # @type Control: Integer
        # @param Types: <p>标签类型列表（可选，多选，不传默认查询类型1和2）</p><p>枚举值：</p><ul><li>1：GOVERNANCE_LABEL：治理标签</li><li>2：CUSTOM_LABEL：自定义标签</li><li>3：PROPERTY_LABEL：属性标签</li><li>4：DESENSITIZATION_LABEL：脱敏标签</li></ul>
        # @type Types: Array
        # @param OrderBy: <p>排序方式列表（可选），不传默认按 ID 降序；每项格式为 "字段名 方向"</p><p>支持字段：</p><ul><li>CreateTime：创建时间</li><li>Id：标签ID</li></ul><p>支持方向：asc（升序）、desc（降序），不区分大小写</p><p>⚠️ 字段名或方向非法时返回参数错误</p>
        # @type OrderBy: Array
        # @param SourceTypes: <p>来源类型筛选（可选，不传不过滤）</p><p>枚举值：</p><ul><li>1：系统标签（由系统初始化注入）</li><li>2：自定义标签（用户创建）</li></ul>
        # @type SourceTypes: Array
        # @param SecurityTypes: <p>安全规范筛选（可选，仅对 Type=4 脱敏标签有效，不传不过滤，大小写敏感）</p><p>枚举值：</p><ul><li>PII：个人身份信息</li><li>GDPR：欧盟通用数据保护条例</li><li>HIPAA：美国健康保险可携性和责任法案</li><li>PCI-DSS：支付卡行业数据安全标准</li><li>CCPA：加州消费者隐私法案</li><li>PDPA：个人数据保护法</li></ul>
        # @type SecurityTypes: Array
        # @param PolicyBindStatus: <p>策略关联状态筛选（可选，仅对 Type=4 脱敏标签有效）</p><p>枚举值：</p><ul><li>0：不过滤（默认）</li><li>1：已关联脱敏策略</li><li>2：未关联脱敏策略</li></ul>
        # @type PolicyBindStatus: Integer
        # @param Shared: <p>是否查询租户共享标签（可选）：true-跨工作空间共享标签，false-当前工作空间标签</p>
        # @type Shared: Boolean
        # @param PageNumber: <p>页码（可选），从1开始，默认为1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页返回数量（可选），默认10，最小10，最大200</p>
        # @type PageSize: Integer
        # @param Keyword: <p>关键词（可选，模糊查询标签名称，优先级高于TagNames）</p>
        # @type Keyword: String

        attr_accessor :WorkspaceId, :TagIds, :TagNames, :Control, :Types, :OrderBy, :SourceTypes, :SecurityTypes, :PolicyBindStatus, :Shared, :PageNumber, :PageSize, :Keyword

        def initialize(workspaceid=nil, tagids=nil, tagnames=nil, control=nil, types=nil, orderby=nil, sourcetypes=nil, securitytypes=nil, policybindstatus=nil, shared=nil, pagenumber=nil, pagesize=nil, keyword=nil)
          @WorkspaceId = workspaceid
          @TagIds = tagids
          @TagNames = tagnames
          @Control = control
          @Types = types
          @OrderBy = orderby
          @SourceTypes = sourcetypes
          @SecurityTypes = securitytypes
          @PolicyBindStatus = policybindstatus
          @Shared = shared
          @PageNumber = pagenumber
          @PageSize = pagesize
          @Keyword = keyword
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @TagIds = params['TagIds']
          @TagNames = params['TagNames']
          @Control = params['Control']
          @Types = params['Types']
          @OrderBy = params['OrderBy']
          @SourceTypes = params['SourceTypes']
          @SecurityTypes = params['SecurityTypes']
          @PolicyBindStatus = params['PolicyBindStatus']
          @Shared = params['Shared']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @Keyword = params['Keyword']
        end
      end

      # ListTags返回参数结构体
      class ListTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询标签列表响应
      class ListTagsRsp < TencentCloud::Common::AbstractModel
        # @param Message: 响应消息
        # @type Message: String
        # @param Items: 标签列表
        # @type Items: Array
        # @param TotalCount: 满足查询条件的数据总条数
        # @type TotalCount: Integer
        # @param PageNumber: 当前请求的数据页数
        # @type PageNumber: Integer
        # @param PageSize: 当前请求的数据页条数
        # @type PageSize: Integer
        # @param TotalPageNumber: 满足查询条件的数据总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Message, :Items, :TotalCount, :PageNumber, :PageSize, :TotalPageNumber

        def initialize(message=nil, items=nil, totalcount=nil, pagenumber=nil, pagesize=nil, totalpagenumber=nil)
          @Message = message
          @Items = items
          @TotalCount = totalcount
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          @Message = params['Message']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              tagitem_tmp = TagItem.new
              tagitem_tmp.deserialize(i)
              @Items << tagitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListViewNames请求参数结构体
      class ListViewNamesRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名，必填</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，可选，默认10</p>
        # @type MaxResults: String
        # @param PageToken: <p>分页token信息(base64编码，包含offset、snapshotId等)</p>
        # @type PageToken: String
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，取值参考CatalogSourceEnum：METALAKE/CONNECTION/SETATS</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :MaxResults, :PageToken, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListViewNames返回参数结构体
      class ListViewNamesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListViewNamesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListViewNamesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取视图名称列表响应
      class ListViewNamesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 视图名数组
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token信息(base64编码，包含offset、snapshotId等)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              nameidentifier_tmp = NameIdentifier.new
              nameidentifier_tmp.deserialize(i)
              @Items << nameidentifier_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListViews请求参数结构体
      class ListViewsRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，默认10</p>
        # @type MaxResults: Integer
        # @param PageToken: <p>分页token</p>
        # @type PageToken: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`
        # @param ConnectionId: <p>数据源连接ID，可选（融合版新增字段）。非空→走分析版路径，空/缺省→走专业版TcLake路径。可通过 ListConnections 获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :MaxResults, :PageToken, :FetchOption, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, maxresults=nil, pagetoken=nil, fetchoption=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @PageToken = pagetoken
          @FetchOption = fetchoption
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @PageToken = params['PageToken']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # ListViews返回参数结构体
      class ListViewsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListViewsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListViewsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 获取view列表响应
      class ListViewsRsp < TencentCloud::Common::AbstractModel
        # @param Items: view列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 下页分页token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              viewinfo_tmp = ViewInfo.new
              viewinfo_tmp.deserialize(i)
              @Items << viewinfo_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListVolumes请求参数结构体
      class ListVolumesRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称</p>
        # @type SchemaName: String
        # @param MaxResults: <p>获取数量</p>
        # @type MaxResults: Integer
        # @param WorkspaceId: <p>调用时所在workspace唯一id</p>
        # @type WorkspaceId: String
        # @param PageToken: <p>分页信息</p>
        # @type PageToken: String
        # @param FetchOption: <p>数据获取选项，可选，控制是否返回权限信息及按权限过滤</p>
        # @type FetchOption: :class:`Tencentcloud::Databuddy.v20260715.models.FetchOption`

        attr_accessor :CatalogName, :SchemaName, :MaxResults, :WorkspaceId, :PageToken, :FetchOption

        def initialize(catalogname=nil, schemaname=nil, maxresults=nil, workspaceid=nil, pagetoken=nil, fetchoption=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @MaxResults = maxresults
          @WorkspaceId = workspaceid
          @PageToken = pagetoken
          @FetchOption = fetchoption
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @MaxResults = params['MaxResults']
          @WorkspaceId = params['WorkspaceId']
          @PageToken = params['PageToken']
          unless params['FetchOption'].nil?
            @FetchOption = FetchOption.new
            @FetchOption.deserialize(params['FetchOption'])
          end
        end
      end

      # ListVolumes返回参数结构体
      class ListVolumesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>接口返回信息</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListVolumesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListVolumesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 数据卷返回信息
      class ListVolumesRsp < TencentCloud::Common::AbstractModel
        # @param Items: 数据卷信息
        # @type Items: Array
        # @param TotalCount: 总数据卷数量
        # @type TotalCount: String
        # @param NextPageToken: 分页信息
        # @type NextPageToken: String

        attr_accessor :Items, :TotalCount, :NextPageToken

        def initialize(items=nil, totalcount=nil, nextpagetoken=nil)
          @Items = items
          @TotalCount = totalcount
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              volume_tmp = Volume.new
              volume_tmp.deserialize(i)
              @Items << volume_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @NextPageToken = params['NextPageToken']
        end
      end

      # ListWorkflowRuns请求参数结构体
      class ListWorkflowRunsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param PageNumber: <p>分页页码，从 1 开始。非必填，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小。非必填，默认 10，取值范围 [10, 200]</p>
        # @type PageSize: Integer
        # @param WorkflowId: <p>工作流ID，精确匹配。非必填，单值</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/1835/138002">ListWorkflows</a> 返回值 <code>Data</code></p>
        # @type WorkflowId: String
        # @param WorkflowNameKeyword: <p>工作流名称关键字，对 WorkflowName 做模糊匹配。非必填，单值</p>
        # @type WorkflowNameKeyword: String
        # @param CreateStartTime: <p>运行创建时间下界，范围匹配（CreateTime &gt;= 本值），单位：毫秒时间戳。<br>非必填，单值，对应出参 WorkflowRun.CreateTime</p>
        # @type CreateStartTime: String
        # @param CreateEndTime: <p>运行创建时间上界，范围匹配（CreateTime &lt;= 本值），单位：毫秒时间戳。<br>非必填，单值，对应出参 WorkflowRun.CreateTime</p>
        # @type CreateEndTime: String
        # @param RunStates: <p>运行状态，精确匹配。非必填，多选（多个值之间为 OR 关系）。运行状态。CREATE(&quot;初始化&quot;), QUEUED(&quot;等待中&quot;), PENDING(&quot;准备中&quot;), RUNNING(&quot;运行中&quot;), SKIPPED(&quot;跳过运行&quot;), SUCCESS(&quot;成功&quot;), FAILED(&quot;失败&quot;), TERMINATING(&quot;终止中&quot;), TERMINATED(&quot;终止&quot;), CANCELLED(&quot;被手动终止&quot;)等</p>
        # @type RunStates: Array
        # @param ErrorCodeStrings: <p>错误码，精确匹配。非必填，多选（多个值之间为 OR 关系）</p>
        # @type ErrorCodeStrings: Array
        # @param RunUserUins: <p>运行人UIN，精确匹配。非必填，多选（多个值之间为 OR 关系）</p>
        # @type RunUserUins: Array
        # @param LabelKeyIds: <p>标签名称ID，精确匹配，可通过标签相关接口获取。非必填，多选（多个值之间为 OR 关系）</p>
        # @type LabelKeyIds: Array
        # @param LabelValueIds: <p>标签值ID，精确匹配，可通过标签相关接口获取。非必填，多选（多个值之间为 OR 关系）</p>
        # @type LabelValueIds: Array
        # @param OrderBys: <p>排序条件，多个之间按数组顺序表示优先级。非必填，默认按 CreateTime Desc。<br>可排序字段白名单：CreateTime、EndTime、RunCostTime</p>
        # @type OrderBys: Array

        attr_accessor :WorkspaceId, :PageNumber, :PageSize, :WorkflowId, :WorkflowNameKeyword, :CreateStartTime, :CreateEndTime, :RunStates, :ErrorCodeStrings, :RunUserUins, :LabelKeyIds, :LabelValueIds, :OrderBys

        def initialize(workspaceid=nil, pagenumber=nil, pagesize=nil, workflowid=nil, workflownamekeyword=nil, createstarttime=nil, createendtime=nil, runstates=nil, errorcodestrings=nil, runuseruins=nil, labelkeyids=nil, labelvalueids=nil, orderbys=nil)
          @WorkspaceId = workspaceid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @WorkflowId = workflowid
          @WorkflowNameKeyword = workflownamekeyword
          @CreateStartTime = createstarttime
          @CreateEndTime = createendtime
          @RunStates = runstates
          @ErrorCodeStrings = errorcodestrings
          @RunUserUins = runuseruins
          @LabelKeyIds = labelkeyids
          @LabelValueIds = labelvalueids
          @OrderBys = orderbys
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @WorkflowId = params['WorkflowId']
          @WorkflowNameKeyword = params['WorkflowNameKeyword']
          @CreateStartTime = params['CreateStartTime']
          @CreateEndTime = params['CreateEndTime']
          @RunStates = params['RunStates']
          @ErrorCodeStrings = params['ErrorCodeStrings']
          @RunUserUins = params['RunUserUins']
          @LabelKeyIds = params['LabelKeyIds']
          @LabelValueIds = params['LabelValueIds']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListWorkflowRuns返回参数结构体
      class ListWorkflowRunsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>工作流运行列表响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkflowRunsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkflowRunsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListWorkflowRunsRsp
      class ListWorkflowRunsRsp < TencentCloud::Common::AbstractModel
        # @param PageNumber: 当前页码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPageNumber: Integer
        # @param Items: 工作流运行列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param BizStateEnumInfos: 工作流运行状态数量统计。
        # 统计口径为当前筛选条件下的全量数据，不受 PageNumber / PageSize 影响
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BizStateEnumInfos: Array
        # @param BizErrorCodeEnumInfos: 工作流运行错误码数量统计。
        # 统计口径为当前筛选条件下的全量数据，不受 PageNumber / PageSize 影响
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BizErrorCodeEnumInfos: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :Items, :BizStateEnumInfos, :BizErrorCodeEnumInfos

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, items=nil, bizstateenuminfos=nil, bizerrorcodeenuminfos=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
          @BizStateEnumInfos = bizstateenuminfos
          @BizErrorCodeEnumInfos = bizerrorcodeenuminfos
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workflowrun_tmp = WorkflowRun.new
              workflowrun_tmp.deserialize(i)
              @Items << workflowrun_tmp
            end
          end
          unless params['BizStateEnumInfos'].nil?
            @BizStateEnumInfos = []
            params['BizStateEnumInfos'].each do |i|
              schedulebizenumbrief_tmp = ScheduleBizEnumBrief.new
              schedulebizenumbrief_tmp.deserialize(i)
              @BizStateEnumInfos << schedulebizenumbrief_tmp
            end
          end
          unless params['BizErrorCodeEnumInfos'].nil?
            @BizErrorCodeEnumInfos = []
            params['BizErrorCodeEnumInfos'].each do |i|
              schedulebizenumbrief_tmp = ScheduleBizEnumBrief.new
              schedulebizenumbrief_tmp.deserialize(i)
              @BizErrorCodeEnumInfos << schedulebizenumbrief_tmp
            end
          end
        end
      end

      # ListWorkflowTaskRuns请求参数结构体
      class ListWorkflowTaskRunsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param TaskId: <p>任务ID，可通过 ListWorkflowTasks 获取。非必填，精确匹配。与 WorkflowRunId 至少传一个：仅传 TaskId 时查询该任务的全部运行历史。</p>
        # @type TaskId: String
        # @param WorkflowRunId: <p>工作流运行ID，可通过 ListWorkflowRuns 获取。非必填，精确匹配。与 TaskId 至少传一个：仅传 WorkflowRunId 时查询该次工作流运行下的全部任务运行。</p>
        # @type WorkflowRunId: String
        # @param PageNumber: <p>分页页码，从 1 开始。非必填，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小。非必填，默认 10，取值范围 [10, 200]</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :TaskId, :WorkflowRunId, :PageNumber, :PageSize

        def initialize(workspaceid=nil, taskid=nil, workflowrunid=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @TaskId = taskid
          @WorkflowRunId = workflowrunid
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @TaskId = params['TaskId']
          @WorkflowRunId = params['WorkflowRunId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListWorkflowTaskRuns返回参数结构体
      class ListWorkflowTaskRunsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询工作流任务历史运行列表响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkflowTaskRunsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkflowTaskRunsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作流任务运行列表响应。
      class ListWorkflowTaskRunsRsp < TencentCloud::Common::AbstractModel
        # @param PageNumber: 当前页码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPageNumber: Integer
        # @param Items: 任务运行历史列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :Items

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, items=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workflowtaskrun_tmp = WorkflowTaskRun.new
              workflowtaskrun_tmp.deserialize(i)
              @Items << workflowtaskrun_tmp
            end
          end
        end
      end

      # ListWorkflows请求参数结构体
      class ListWorkflowsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param PageNumber: <p>分页页码，从 1 开始。非必填，默认 1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小。非必填，默认 10，取值范围 [10, 200]</p>
        # @type PageSize: Integer
        # @param WorkflowNameKeyword: <p>工作流名称关键字，对 WorkflowName 做模糊匹配。非必填，单值</p>
        # @type WorkflowNameKeyword: String
        # @param WorkflowNames: <p>工作流名称，精确匹配。非必填，多选（多个值之间为 OR 关系）</p>
        # @type WorkflowNames: Array
        # @param WorkflowIds: <p>工作流ID，精确匹配。非必填，多选（多个值之间为 OR 关系）</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/1835/138002">ListWorkflows</a> 返回值 <code>Data</code></p>
        # @type WorkflowIds: Array
        # @param RunUserUins: <p>工作流运行人UIN，精确匹配。非必填，多选（多个值之间为 OR 关系）</p>
        # @type RunUserUins: Array
        # @param LabelKeyIds: <p>标签名称ID，精确匹配，可通过标签相关接口获取。非必填，多选（多个值之间为 OR 关系）</p>
        # @type LabelKeyIds: Array
        # @param LabelValueIds: <p>标签值ID，精确匹配，可通过标签相关接口获取。非必填，多选（多个值之间为 OR 关系）</p>
        # @type LabelValueIds: Array
        # @param QuickSelectionType: <p>快速筛选类型。非必填，单值，当前仅支持 MY_FAVORITE（我收藏的）</p>
        # @type QuickSelectionType: String
        # @param OrderBys: <p>排序条件，多个之间按数组顺序表示优先级。非必填。可排序字段白名单：CreateTime</p>
        # @type OrderBys: Array

        attr_accessor :WorkspaceId, :PageNumber, :PageSize, :WorkflowNameKeyword, :WorkflowNames, :WorkflowIds, :RunUserUins, :LabelKeyIds, :LabelValueIds, :QuickSelectionType, :OrderBys

        def initialize(workspaceid=nil, pagenumber=nil, pagesize=nil, workflownamekeyword=nil, workflownames=nil, workflowids=nil, runuseruins=nil, labelkeyids=nil, labelvalueids=nil, quickselectiontype=nil, orderbys=nil)
          @WorkspaceId = workspaceid
          @PageNumber = pagenumber
          @PageSize = pagesize
          @WorkflowNameKeyword = workflownamekeyword
          @WorkflowNames = workflownames
          @WorkflowIds = workflowids
          @RunUserUins = runuseruins
          @LabelKeyIds = labelkeyids
          @LabelValueIds = labelvalueids
          @QuickSelectionType = quickselectiontype
          @OrderBys = orderbys
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @WorkflowNameKeyword = params['WorkflowNameKeyword']
          @WorkflowNames = params['WorkflowNames']
          @WorkflowIds = params['WorkflowIds']
          @RunUserUins = params['RunUserUins']
          @LabelKeyIds = params['LabelKeyIds']
          @LabelValueIds = params['LabelValueIds']
          @QuickSelectionType = params['QuickSelectionType']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # ListWorkflows返回参数结构体
      class ListWorkflowsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询工作流列表响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkflowsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkflowsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # ListWorkflowsRsp
      class ListWorkflowsRsp < TencentCloud::Common::AbstractModel
        # @param PageNumber: 当前页码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalPageNumber: Integer
        # @param Items: 工作流列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array

        attr_accessor :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :Items

        def initialize(pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, items=nil)
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @Items = items
        end

        def deserialize(params)
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workflowbrief_tmp = WorkflowBrief.new
              workflowbrief_tmp.deserialize(i)
              @Items << workflowbrief_tmp
            end
          end
        end
      end

      # ListWorkspaceGroupUsers请求参数结构体
      class ListWorkspaceGroupUsersRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间id</p>
        # @type WorkspaceId: String
        # @param GroupId: <p>用户组ID，可通过 ListWorkspaceGroups 接口获取</p>
        # @type GroupId: String
        # @param NameKeywords: <p>关键字，支持按用户名模糊搜索</p>
        # @type NameKeywords: String
        # @param UserUins: <p>用户UIN列表，按UIN精确筛选</p>
        # @type UserUins: Array
        # @param OrderBys: <p>&quot;OrderBys&quot;: [{&quot;Name&quot;: &quot;CreateTime&quot;, &quot;Direction&quot;: &quot;DESC&quot; }]</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p><p>取值范围：[1, 100]</p><p>默认值：10</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :GroupId, :NameKeywords, :UserUins, :OrderBys, :PageNumber, :PageSize

        def initialize(workspaceid=nil, groupid=nil, namekeywords=nil, useruins=nil, orderbys=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @GroupId = groupid
          @NameKeywords = namekeywords
          @UserUins = useruins
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @GroupId = params['GroupId']
          @NameKeywords = params['NameKeywords']
          @UserUins = params['UserUins']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListWorkspaceGroupUsers返回参数结构体
      class ListWorkspaceGroupUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkspaceGroupUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkspaceGroupUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间用户组用户列表响应
      class ListWorkspaceGroupUsersRsp < TencentCloud::Common::AbstractModel
        # @param Items: <p>用户列表</p>
        # @type Items: Array
        # @param PageNumber: <p>当前页码</p><p>默认值：1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p><p>默认值：10</p>
        # @type PageSize: Integer
        # @param TotalCount: <p>总记录数</p>
        # @type TotalCount: Integer
        # @param TotalPageNumber: <p>总页数</p>
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              groupuserinfo_tmp = GroupUserInfo.new
              groupuserinfo_tmp.deserialize(i)
              @Items << groupuserinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListWorkspaceGroups请求参数结构体
      class ListWorkspaceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param GroupIds: <p>通过用户组ID批量查询；用户组ID可通过 ListWorkspaceGroups 接口获取</p>
        # @type GroupIds: Array
        # @param GroupKeyword: <p>用户组名称模糊匹配</p>
        # @type GroupKeyword: String
        # @param RoleIds: <p>用于过滤角色关联的用户组；可通过 ListWorkspaceRoles 接口获取</p>
        # @type RoleIds: Array
        # @param OrderBys: <p>多字段排序，如 [{Name: 'CreateTime', Direction: 'Desc'}]；传入单个即单字段排序，默认按创建时间降序</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，从1开始，默认1；小于1时按1处理</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，取值范围为 [1,100]，越界时自动收敛到边界值</p>
        # @type PageSize: Integer
        # @param GroupType: <p>用户组类型筛选。取值为枚举数值的字符串形式："0"=控制台系统类型（包含全部user）、"1"=控制台自定义类型、"2"=工作空间系统类型（包含工作空间全部user）、"3"=工作空间自定义类型</p>
        # @type GroupType: String

        attr_accessor :WorkspaceId, :GroupIds, :GroupKeyword, :RoleIds, :OrderBys, :PageNumber, :PageSize, :GroupType

        def initialize(workspaceid=nil, groupids=nil, groupkeyword=nil, roleids=nil, orderbys=nil, pagenumber=nil, pagesize=nil, grouptype=nil)
          @WorkspaceId = workspaceid
          @GroupIds = groupids
          @GroupKeyword = groupkeyword
          @RoleIds = roleids
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
          @GroupType = grouptype
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @GroupIds = params['GroupIds']
          @GroupKeyword = params['GroupKeyword']
          @RoleIds = params['RoleIds']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @GroupType = params['GroupType']
        end
      end

      # ListWorkspaceGroups返回参数结构体
      class ListWorkspaceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>工作空间用户组列表</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkspaceGroupsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkspaceGroupsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间用户组列表响应
      class ListWorkspaceGroupsRsp < TencentCloud::Common::AbstractModel
        # @param Items: 用户组列表
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workspacegroupinfo_tmp = WorkspaceGroupInfo.new
              workspacegroupinfo_tmp.deserialize(i)
              @Items << workspacegroupinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListWorkspaceRoles请求参数结构体
      class ListWorkspaceRolesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param NameKeyword: <p>关键字，支持按角色名称模糊搜索</p>
        # @type NameKeyword: String
        # @param PageNumber: <p>页码，从1开始，默认1</p><p>默认值：1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，取值范围为 [1,100]，越界时自动收敛到边界值</p><p>默认值：10</p>
        # @type PageSize: Integer

        attr_accessor :WorkspaceId, :NameKeyword, :PageNumber, :PageSize

        def initialize(workspaceid=nil, namekeyword=nil, pagenumber=nil, pagesize=nil)
          @WorkspaceId = workspaceid
          @NameKeyword = namekeyword
          @PageNumber = pagenumber
          @PageSize = pagesize
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @NameKeyword = params['NameKeyword']
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
        end
      end

      # ListWorkspaceRoles返回参数结构体
      class ListWorkspaceRolesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>工作空间角色结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkspaceRolesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkspaceRolesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间角色列表
      class ListWorkspaceRolesRsp < TencentCloud::Common::AbstractModel
        # @param Items: <p>角色列表</p>
        # @type Items: Array
        # @param PageNumber: <p>当前页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p>
        # @type PageSize: Integer
        # @param TotalCount: <p>总记录数</p>
        # @type TotalCount: Integer
        # @param TotalPageNumber: <p>总页数</p>
        # @type TotalPageNumber: Integer

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              role_tmp = Role.new
              role_tmp.deserialize(i)
              @Items << role_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
        end
      end

      # ListWorkspaceUsers请求参数结构体
      class ListWorkspaceUsersRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param UserKeyword: <p>用户名称或 UIN 模糊匹配</p>
        # @type UserKeyword: String
        # @param RoleIds: <p>角色ID列表，过滤角色关联的用户；可通过 ListWorkspaceRoles 接口获取</p>
        # @type RoleIds: Array
        # @param UserUins: <p>用户UIN列表，按UIN精确筛选</p>
        # @type UserUins: Array
        # @param OrderBys: <p>排序字段列表，如 [{Name: CreateTime, Direction: DESC}]；传入单个即单字段排序，默认按创建时间降序</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，默认1，从1开始；小于1时按1处理</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页条数，默认10，取值范围为 [1,100]，越界时自动收敛到边界值</p>
        # @type PageSize: Integer
        # @param ExtendInfo: <p>扩展信息（首次请求为空，翻页请求带响应中的ExtendInfo。连续翻页且item涉及权限过滤等场景，用于定位下次offset）</p>
        # @type ExtendInfo: String

        attr_accessor :WorkspaceId, :UserKeyword, :RoleIds, :UserUins, :OrderBys, :PageNumber, :PageSize, :ExtendInfo

        def initialize(workspaceid=nil, userkeyword=nil, roleids=nil, useruins=nil, orderbys=nil, pagenumber=nil, pagesize=nil, extendinfo=nil)
          @WorkspaceId = workspaceid
          @UserKeyword = userkeyword
          @RoleIds = roleids
          @UserUins = useruins
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
          @ExtendInfo = extendinfo
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @UserKeyword = params['UserKeyword']
          @RoleIds = params['RoleIds']
          @UserUins = params['UserUins']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @ExtendInfo = params['ExtendInfo']
        end
      end

      # ListWorkspaceUsers返回参数结构体
      class ListWorkspaceUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>查询工作空间用户列表响应</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkspaceUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkspaceUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间用户列表响应
      class ListWorkspaceUsersRsp < TencentCloud::Common::AbstractModel
        # @param Items: 用户列表
        # @type Items: Array
        # @param PageNumber: 当前页码
        # @type PageNumber: Integer
        # @param PageSize: 每页大小
        # @type PageSize: Integer
        # @param TotalCount: 总记录数
        # @type TotalCount: Integer
        # @param TotalPageNumber: 总页数
        # @type TotalPageNumber: Integer
        # @param ExtendInfo: 扩展信息（连续翻页场景由服务端返回，下次翻页请求原样带上）
        # @type ExtendInfo: String

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :ExtendInfo

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, extendinfo=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @ExtendInfo = extendinfo
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workspaceuserinfo_tmp = WorkspaceUserInfo.new
              workspaceuserinfo_tmp.deserialize(i)
              @Items << workspaceuserinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          @ExtendInfo = params['ExtendInfo']
        end
      end

      # ListWorkspaces请求参数结构体
      class ListWorkspacesRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID精确匹配</p>
        # @type WorkspaceId: String
        # @param WorkspaceKeyword: <p>工作空间名称模糊匹配</p>
        # @type WorkspaceKeyword: String
        # @param StatusList: <p>工作空间状态过滤（多选）：0=未指定 1=创建中 2=创建失败 3=正常运行中 4=已删除</p>
        # @type StatusList: Array
        # @param OrderBys: <p>多字段排序，如 [{Name: 'CreateTime', Direction: 'Desc'}]；传入单个即单字段排序，默认按创建时间降序</p>
        # @type OrderBys: Array
        # @param PageNumber: <p>页码，从1开始，默认1</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小，默认10，最小10，最大100</p>
        # @type PageSize: Integer
        # @param WorkspaceRegion: <p>工作空间地域过滤（多选），如 ap-guangzhou</p>
        # @type WorkspaceRegion: Array
        # @param Creator: <p>创建者UIN过滤（多选）</p>
        # @type Creator: Array

        attr_accessor :WorkspaceId, :WorkspaceKeyword, :StatusList, :OrderBys, :PageNumber, :PageSize, :WorkspaceRegion, :Creator

        def initialize(workspaceid=nil, workspacekeyword=nil, statuslist=nil, orderbys=nil, pagenumber=nil, pagesize=nil, workspaceregion=nil, creator=nil)
          @WorkspaceId = workspaceid
          @WorkspaceKeyword = workspacekeyword
          @StatusList = statuslist
          @OrderBys = orderbys
          @PageNumber = pagenumber
          @PageSize = pagesize
          @WorkspaceRegion = workspaceregion
          @Creator = creator
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkspaceKeyword = params['WorkspaceKeyword']
          @StatusList = params['StatusList']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @WorkspaceRegion = params['WorkspaceRegion']
          @Creator = params['Creator']
        end
      end

      # ListWorkspaces返回参数结构体
      class ListWorkspacesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>工作空间列表</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ListWorkspacesRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ListWorkspacesRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 查询工作空间列表响应
      class ListWorkspacesRsp < TencentCloud::Common::AbstractModel
        # @param Items: <p>工作空间列表</p>
        # @type Items: Array
        # @param PageNumber: <p>当前页码</p>
        # @type PageNumber: Integer
        # @param PageSize: <p>每页大小</p>
        # @type PageSize: Integer
        # @param TotalCount: <p>总记录数</p>
        # @type TotalCount: Integer
        # @param TotalPageNumber: <p>总页数</p>
        # @type TotalPageNumber: Integer
        # @param IsConsoleAdmin: <p>是否控制台管理员</p>
        # @type IsConsoleAdmin: Boolean

        attr_accessor :Items, :PageNumber, :PageSize, :TotalCount, :TotalPageNumber, :IsConsoleAdmin

        def initialize(items=nil, pagenumber=nil, pagesize=nil, totalcount=nil, totalpagenumber=nil, isconsoleadmin=nil)
          @Items = items
          @PageNumber = pagenumber
          @PageSize = pagesize
          @TotalCount = totalcount
          @TotalPageNumber = totalpagenumber
          @IsConsoleAdmin = isconsoleadmin
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              workspaceinfo_tmp = WorkspaceInfo.new
              workspaceinfo_tmp.deserialize(i)
              @Items << workspaceinfo_tmp
            end
          end
          @PageNumber = params['PageNumber']
          @PageSize = params['PageSize']
          @TotalCount = params['TotalCount']
          @TotalPageNumber = params['TotalPageNumber']
          @IsConsoleAdmin = params['IsConsoleAdmin']
        end
      end

      # 数值
      class Literal < TencentCloud::Common::AbstractModel
        # @param Value: 数值
        # @type Value: String
        # @param DataType: 类型
        # @type DataType: String

        attr_accessor :Value, :DataType

        def initialize(value=nil, datatype=nil)
          @Value = value
          @DataType = datatype
        end

        def deserialize(params)
          @Value = params['Value']
          @DataType = params['DataType']
        end
      end

      # 存储位置详情
      class LocationInfo < TencentCloud::Common::AbstractModel
        # @param LocationName: 存储位置名
        # @type LocationName: String
        # @param LocationUri: 存储位置URI
        # @type LocationUri: String
        # @param Comment: 存储位置描述
        # @type Comment: String
        # @param Properties: 存储位置属性
        # @type Properties: Array
        # @param Audit: 审计信息
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`

        attr_accessor :LocationName, :LocationUri, :Comment, :Properties, :Audit

        def initialize(locationname=nil, locationuri=nil, comment=nil, properties=nil, audit=nil)
          @LocationName = locationname
          @LocationUri = locationuri
          @Comment = comment
          @Properties = properties
          @Audit = audit
        end

        def deserialize(params)
          @LocationName = params['LocationName']
          @LocationUri = params['LocationUri']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
        end
      end

      # 更新location的操作单元，通过 UpdateType 指定操作类型
      class LocationUpdate < TencentCloud::Common::AbstractModel
        # @param UpdateType: 更新类型，取值：modify_location_name、modify_location_comment、modify_location_properties、modify_file_event_subscription（操作COS文件事件订阅，WeData侧联动不透传TCLake；配合请求顶层FileEventSubscription字段：有值=开启/编辑订阅，未设置=关闭订阅）
        # @type UpdateType: String
        # @param NewComment: 新的备注，可选，UpdateType 为 modify_location_comment 时使用
        # @type NewComment: String
        # @param SetProperties: 新增/修改的属性键值对列表，可选，UpdateType 为 modify_location_properties 时使用
        # @type SetProperties: Array
        # @param RemoveProperties: 要移除的属性key列表，可选，UpdateType 为 modify_location_properties 时使用
        # @type RemoveProperties: Array
        # @param NewName: 新的名称，可选，UpdateType 为 modify_location_name 时使用
        # @type NewName: String

        attr_accessor :UpdateType, :NewComment, :SetProperties, :RemoveProperties, :NewName

        def initialize(updatetype=nil, newcomment=nil, setproperties=nil, removeproperties=nil, newname=nil)
          @UpdateType = updatetype
          @NewComment = newcomment
          @SetProperties = setproperties
          @RemoveProperties = removeproperties
          @NewName = newname
        end

        def deserialize(params)
          @UpdateType = params['UpdateType']
          @NewComment = params['NewComment']
          unless params['SetProperties'].nil?
            @SetProperties = []
            params['SetProperties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @SetProperties << kvpair_tmp
            end
          end
          @RemoveProperties = params['RemoveProperties']
          @NewName = params['NewName']
        end
      end

      # 元数据采集调度配置
      class MetaCollectTriggerConfig < TencentCloud::Common::AbstractModel
        # @param CycleType: <p>周期类型，必填。取值：</p><ul><li>ONE_TIME_CYCLE：一次性（不周期触发，创建时立即运行一次，CrontabExpression 不填）</li><li>HOUR_CYCLE：每小时，CrontabExpression 形如 0 30 * * * ?</li><li>DAY_CYCLE：每天，CrontabExpression 形如 0 0 2 * * ?</li><li>WEEK_CYCLE：每周，CrontabExpression 形如 0 0 2 ? * MON,THU</li><li>MONTH_CYCLE：每月，CrontabExpression 形如 0 0 2 1,15,L * ?</li></ul><p>不支持分钟级、年级周期；最小触发间隔 1 小时</p>
        # @type CycleType: String
        # @param ConfigMode: <p>配置方式，选填。仅支持 COMMON（常规，按 CycleType 配置周期），不填默认 COMMON</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigMode: String
        # @param CrontabExpression: <p>Cron 表达式（Quartz 6 段：秒 分 时 日 月 周），CycleType 非 ONE_TIME_CYCLE 时必填；须与 CycleType 及 Minute / Hour / WeekDays / MonthDays 明细一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CrontabExpression: String
        # @param SchedulerTimeZone: <p>调度时区（IANA 时区名），选填，如 Asia/Shanghai、UTC；不填默认 Asia/Shanghai</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SchedulerTimeZone: String
        # @param StartTime: <p>调度生效起始时间（毫秒时间戳），选填，0 表示不限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>调度生效截止时间（毫秒时间戳），选填，0 表示不限；非 0 时必须大于 StartTime</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param Minute: <p>周期明细-分钟（0~59），选填；HOUR_CYCLE 时用于前端回显，须与 CrontabExpression 分钟位一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Minute: Integer
        # @param Hour: <p>周期明细-小时（0~23），选填；DAY_CYCLE / WEEK_CYCLE / MONTH_CYCLE 时用于前端回显，须与 CrontabExpression 小时位一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Hour: Integer
        # @param WeekDays: <p>周期明细-星期，选填；WEEK_CYCLE 时用于前端回显。取值 1~7（1=周一 … 7=周日），须与 CrontabExpression 星期位一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WeekDays: Array
        # @param MonthDays: <p>周期明细-日期，选填；MONTH_CYCLE 时用于前端回显。取值 1~31，-1 表示月末（Cron 中的 L），须与 CrontabExpression 日期位一致</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonthDays: Array

        attr_accessor :CycleType, :ConfigMode, :CrontabExpression, :SchedulerTimeZone, :StartTime, :EndTime, :Minute, :Hour, :WeekDays, :MonthDays

        def initialize(cycletype=nil, configmode=nil, crontabexpression=nil, schedulertimezone=nil, starttime=nil, endtime=nil, minute=nil, hour=nil, weekdays=nil, monthdays=nil)
          @CycleType = cycletype
          @ConfigMode = configmode
          @CrontabExpression = crontabexpression
          @SchedulerTimeZone = schedulertimezone
          @StartTime = starttime
          @EndTime = endtime
          @Minute = minute
          @Hour = hour
          @WeekDays = weekdays
          @MonthDays = monthdays
        end

        def deserialize(params)
          @CycleType = params['CycleType']
          @ConfigMode = params['ConfigMode']
          @CrontabExpression = params['CrontabExpression']
          @SchedulerTimeZone = params['SchedulerTimeZone']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Minute = params['Minute']
          @Hour = params['Hour']
          @WeekDays = params['WeekDays']
          @MonthDays = params['MonthDays']
        end
      end

      # 元数据责任人信息数据结构
      class MetaOwner < TencentCloud::Common::AbstractModel
        # @param FullName: 元数据名称（全名）:catalog.schema.table
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullName: String
        # @param OwnerType: 所有者类型:User
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerType: String
        # @param Owner: 所有者:唯一标识(uin)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: String
        # @param OwnerName: 所有者名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerName: String
        # @param CatalogSource: 数据目录来源，取值参考 CatalogSourceEnum：METALAKE / CONNECTION / SETATS。ListMetaOwners 走新参数 Catalogs 查询时，按入参回填；走旧参数 FullNames 查询时，按请求顶层 CatalogSource 回填（默认 METALAKE）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogSource: String
        # @param ConnectionId: 数据源连接ID，与入参 Catalogs[].ConnectionId 对应。CatalogSource=CONNECTION 时返回该连接ID，用于区分同名目录的归属；METALAKE / SETATS 来源为空。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectionId: String

        attr_accessor :FullName, :OwnerType, :Owner, :OwnerName, :CatalogSource, :ConnectionId

        def initialize(fullname=nil, ownertype=nil, owner=nil, ownername=nil, catalogsource=nil, connectionid=nil)
          @FullName = fullname
          @OwnerType = ownertype
          @Owner = owner
          @OwnerName = ownername
          @CatalogSource = catalogsource
          @ConnectionId = connectionid
        end

        def deserialize(params)
          @FullName = params['FullName']
          @OwnerType = params['OwnerType']
          @Owner = params['Owner']
          @OwnerName = params['OwnerName']
          @CatalogSource = params['CatalogSource']
          @ConnectionId = params['ConnectionId']
        end
      end

      # 模型信息
      class ModelInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>模型名称</p>
        # @type Name: String
        # @param CatalogName: <p>catalog信息</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema 信息</p>
        # @type SchemaName: String
        # @param Comment: <p>模型描述</p>
        # @type Comment: String
        # @param LatestVersion: <p>最新版本号</p>
        # @type LatestVersion: String
        # @param Properties: <p>扩展数据</p>
        # @type Properties: Array
        # @param Audit: <p>审计数据</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param MetaOwner: <p>责任人信息</p>
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param Id: <p>id</p>
        # @type Id: String
        # @param AssetGuid: <p>资产全局唯一ID</p>
        # @type AssetGuid: String
        # @param PermissionDetail: <p>当前用户对该实体的权限信息</p>
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: <p>标签信息列表。注意：仅当请求中 FetchTags=true 时返回，默认不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :Name, :CatalogName, :SchemaName, :Comment, :LatestVersion, :Properties, :Audit, :MetaOwner, :Id, :AssetGuid, :PermissionDetail, :Tags

        def initialize(name=nil, catalogname=nil, schemaname=nil, comment=nil, latestversion=nil, properties=nil, audit=nil, metaowner=nil, id=nil, assetguid=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @CatalogName = catalogname
          @SchemaName = schemaname
          @Comment = comment
          @LatestVersion = latestversion
          @Properties = properties
          @Audit = audit
          @MetaOwner = metaowner
          @Id = id
          @AssetGuid = assetguid
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @Comment = params['Comment']
          @LatestVersion = params['LatestVersion']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @Id = params['Id']
          @AssetGuid = params['AssetGuid']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # 模型版本信息
      class ModelVersionInfo < TencentCloud::Common::AbstractModel
        # @param Version: <p>版本号</p>
        # @type Version: String
        # @param Uri: <p>模型版本uri</p>
        # @type Uri: String
        # @param Comment: <p>描述信息</p>
        # @type Comment: String
        # @param Properties: <p>扩展参数</p>
        # @type Properties: Array
        # @param Aliases: <p>别名</p>
        # @type Aliases: Array
        # @param Audit: <p>审计信息</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param CatalogName: <p>数据目录名</p>
        # @type CatalogName: String
        # @param SchemaName: <p>Schema名</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名字</p>
        # @type ModelName: String
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param AssetGuid: <p>资产全局唯一ID</p>
        # @type AssetGuid: String

        attr_accessor :Version, :Uri, :Comment, :Properties, :Aliases, :Audit, :CatalogName, :SchemaName, :ModelName, :Tags, :AssetGuid

        def initialize(version=nil, uri=nil, comment=nil, properties=nil, aliases=nil, audit=nil, catalogname=nil, schemaname=nil, modelname=nil, tags=nil, assetguid=nil)
          @Version = version
          @Uri = uri
          @Comment = comment
          @Properties = properties
          @Aliases = aliases
          @Audit = audit
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @Tags = tags
          @AssetGuid = assetguid
        end

        def deserialize(params)
          @Version = params['Version']
          @Uri = params['Uri']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          @Aliases = params['Aliases']
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              assettagvote_tmp = AssetTagVote.new
              assettagvote_tmp.deserialize(i)
              @Tags << assettagvote_tmp
            end
          end
          @AssetGuid = params['AssetGuid']
        end
      end

      # 监控指标配置
      class MonitorMetricBrief < TencentCloud::Common::AbstractModel
        # @param MonitorMetricId: 监控指标 ID，创建时无需传入，由服务端生成
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorMetricId: String
        # @param AlarmMonitorType: 告警的监控对象类型，如工作流、任务等，当前支持 1. WORKFLOW 2. TASK
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmMonitorType: String
        # @param Metrics: 监控指标列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metrics: Array

        attr_accessor :MonitorMetricId, :AlarmMonitorType, :Metrics

        def initialize(monitormetricid=nil, alarmmonitortype=nil, metrics=nil)
          @MonitorMetricId = monitormetricid
          @AlarmMonitorType = alarmmonitortype
          @Metrics = metrics
        end

        def deserialize(params)
          @MonitorMetricId = params['MonitorMetricId']
          @AlarmMonitorType = params['AlarmMonitorType']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              monitormetricitem_tmp = MonitorMetricItem.new
              monitormetricitem_tmp.deserialize(i)
              @Metrics << monitormetricitem_tmp
            end
          end
        end
      end

      # 单个监控指标
      class MonitorMetricItem < TencentCloud::Common::AbstractModel
        # @param MetricType: 监控指标类型,有三种类型：1. RUN_DURATION（运行时长）2. WAIT_DURATION（等待时长）3. COMPLETION_TIME（完成时间）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricType: String
        # @param WarningThreshold: 警告阈值，单位为毫秒级别，对于COMPLETION_TIME:从当日时间点00:00起算
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WarningThreshold: String
        # @param TimeoutThreshold: 超时阈值，单位为毫秒级别，对于COMPLETION_TIME:从当日时间点00:00起算
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeoutThreshold: String

        attr_accessor :MetricType, :WarningThreshold, :TimeoutThreshold

        def initialize(metrictype=nil, warningthreshold=nil, timeoutthreshold=nil)
          @MetricType = metrictype
          @WarningThreshold = warningthreshold
          @TimeoutThreshold = timeoutthreshold
        end

        def deserialize(params)
          @MetricType = params['MetricType']
          @WarningThreshold = params['WarningThreshold']
          @TimeoutThreshold = params['TimeoutThreshold']
        end
      end

      # 名称标识符，用于各层级（catalog/schema/table/view等）名称列表接口的返回条目
      class NameIdentifier < TencentCloud::Common::AbstractModel
        # @param Name: <p>名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Namespace: <p>命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: Array
        # @param CatalogSource: <p>元数据来源，取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。响应体始终返回具体来源值，不会返回CATALOG_SOURCE_ALL。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogSource: String
        # @param Status: <p>TCLAKE Catalog取值：（注册中0，待测试1，连接成功2，连接失败3，删除中4，已删除5）<br>SETATS Catalog取值：（Creating=30, Available=31, Deleted=32, Scaling=33, Isolated=34, Failed=35，未知=0）</p>
        # @type Status: String
        # @param ConnectionId: <p>数据源连接ID（仅 CONNECTION 来源时返回）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectionId: String
        # @param ConnectionName: <p>数据源连接名称（仅CatalogSource=CONNECTION）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectionName: String
        # @param ConnectionType: <p>数据源类型（仅 CONNECTION 来源时返回）</p>
        # @type ConnectionType: String

        attr_accessor :Name, :Namespace, :CatalogSource, :Status, :ConnectionId, :ConnectionName, :ConnectionType

        def initialize(name=nil, namespace=nil, catalogsource=nil, status=nil, connectionid=nil, connectionname=nil, connectiontype=nil)
          @Name = name
          @Namespace = namespace
          @CatalogSource = catalogsource
          @Status = status
          @ConnectionId = connectionid
          @ConnectionName = connectionname
          @ConnectionType = connectiontype
        end

        def deserialize(params)
          @Name = params['Name']
          @Namespace = params['Namespace']
          @CatalogSource = params['CatalogSource']
          @Status = params['Status']
          @ConnectionId = params['ConnectionId']
          @ConnectionName = params['ConnectionName']
          @ConnectionType = params['ConnectionType']
        end
      end

      # 节点数据
      class NodeDataVO < TencentCloud::Common::AbstractModel
        # @param DatasourceId: 数据源ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasourceId: String
        # @param DatasourceName: 数据源名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasourceName: String
        # @param CatalogName: 数据目录名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogName: String
        # @param DatabaseId: 库ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseId: String
        # @param DatabaseName: 库名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatabaseName: String
        # @param TableId: 表ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableId: String
        # @param TableName: 表名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableName: String
        # @param TableNameCn: 表中文名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableNameCn: String
        # @param TableDesc: 表描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableDesc: String
        # @param TableType: 表类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableType: String
        # @param MainNode: 是否主表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MainNode: Boolean
        # @param ColList: 字段列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColList: Array
        # @param ExpressionList: 表达式列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpressionList: Array
        # @param AccessType: 接入类型: 0-PLATFORM
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessType: Integer
        # @param SourceCategory: 来源类型: 0-数据表 1-逻辑视图
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceCategory: Integer
        # @param LogicalViewId: 逻辑视图ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewId: String

        attr_accessor :DatasourceId, :DatasourceName, :CatalogName, :DatabaseId, :DatabaseName, :TableId, :TableName, :TableNameCn, :TableDesc, :TableType, :MainNode, :ColList, :ExpressionList, :AccessType, :SourceCategory, :LogicalViewId

        def initialize(datasourceid=nil, datasourcename=nil, catalogname=nil, databaseid=nil, databasename=nil, tableid=nil, tablename=nil, tablenamecn=nil, tabledesc=nil, tabletype=nil, mainnode=nil, collist=nil, expressionlist=nil, accesstype=nil, sourcecategory=nil, logicalviewid=nil)
          @DatasourceId = datasourceid
          @DatasourceName = datasourcename
          @CatalogName = catalogname
          @DatabaseId = databaseid
          @DatabaseName = databasename
          @TableId = tableid
          @TableName = tablename
          @TableNameCn = tablenamecn
          @TableDesc = tabledesc
          @TableType = tabletype
          @MainNode = mainnode
          @ColList = collist
          @ExpressionList = expressionlist
          @AccessType = accesstype
          @SourceCategory = sourcecategory
          @LogicalViewId = logicalviewid
        end

        def deserialize(params)
          @DatasourceId = params['DatasourceId']
          @DatasourceName = params['DatasourceName']
          @CatalogName = params['CatalogName']
          @DatabaseId = params['DatabaseId']
          @DatabaseName = params['DatabaseName']
          @TableId = params['TableId']
          @TableName = params['TableName']
          @TableNameCn = params['TableNameCn']
          @TableDesc = params['TableDesc']
          @TableType = params['TableType']
          @MainNode = params['MainNode']
          unless params['ColList'].nil?
            @ColList = []
            params['ColList'].each do |i|
              colvo_tmp = ColVO.new
              colvo_tmp.deserialize(i)
              @ColList << colvo_tmp
            end
          end
          unless params['ExpressionList'].nil?
            @ExpressionList = []
            params['ExpressionList'].each do |i|
              expressionvo_tmp = ExpressionVO.new
              expressionvo_tmp.deserialize(i)
              @ExpressionList << expressionvo_tmp
            end
          end
          @AccessType = params['AccessType']
          @SourceCategory = params['SourceCategory']
          @LogicalViewId = params['LogicalViewId']
        end
      end

      # 节点树
      class NodeTreeVO < TencentCloud::Common::AbstractModel
        # @param NodeList: 节点列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeList: Array
        # @param EdgeList: 连接列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EdgeList: Array

        attr_accessor :NodeList, :EdgeList

        def initialize(nodelist=nil, edgelist=nil)
          @NodeList = nodelist
          @EdgeList = edgelist
        end

        def deserialize(params)
          unless params['NodeList'].nil?
            @NodeList = []
            params['NodeList'].each do |i|
              nodevo_tmp = NodeVO.new
              nodevo_tmp.deserialize(i)
              @NodeList << nodevo_tmp
            end
          end
          unless params['EdgeList'].nil?
            @EdgeList = []
            params['EdgeList'].each do |i|
              edgevo_tmp = EdgeVO.new
              edgevo_tmp.deserialize(i)
              @EdgeList << edgevo_tmp
            end
          end
        end
      end

      # 节点
      class NodeVO < TencentCloud::Common::AbstractModel
        # @param NodeId: 节点ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeId: String
        # @param NodeType: 节点类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeType: String
        # @param Position: 节点坐标
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Position: String
        # @param NodeData: 节点数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeData: :class:`Tencentcloud::Databuddy.v20260715.models.NodeDataVO`

        attr_accessor :NodeId, :NodeType, :Position, :NodeData

        def initialize(nodeid=nil, nodetype=nil, position=nil, nodedata=nil)
          @NodeId = nodeid
          @NodeType = nodetype
          @Position = position
          @NodeData = nodedata
        end

        def deserialize(params)
          @NodeId = params['NodeId']
          @NodeType = params['NodeType']
          @Position = params['Position']
          unless params['NodeData'].nil?
            @NodeData = NodeDataVO.new
            @NodeData.deserialize(params['NodeData'])
          end
        end
      end

      # 偏移窗口
      class OffsetWindowVO < TencentCloud::Common::AbstractModel
        # @param OffsetWindowValue: 偏移窗口值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OffsetWindowValue: String
        # @param OffsetWindowUnit: 时间单位: 1-NANOSECOND 2-MICROSECOND 3-MILLISECOND 4-SECOND 5-MINUTE 6-HOUR 7-DAY 8-WEEK 9-MONTH 10-QUARTER 11-YEAR -999-UNKNOW
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OffsetWindowUnit: Integer

        attr_accessor :OffsetWindowValue, :OffsetWindowUnit

        def initialize(offsetwindowvalue=nil, offsetwindowunit=nil)
          @OffsetWindowValue = offsetwindowvalue
          @OffsetWindowUnit = offsetwindowunit
        end

        def deserialize(params)
          @OffsetWindowValue = params['OffsetWindowValue']
          @OffsetWindowUnit = params['OffsetWindowUnit']
        end
      end

      # 排序字段
      class OrderBy < TencentCloud::Common::AbstractModel
        # @param Direction: 排序方向，Asc（升序）或 Desc（降序），大小写不敏感
        # @type Direction: String
        # @param Name: 排序字段名
        # @type Name: String

        attr_accessor :Direction, :Name

        def initialize(direction=nil, name=nil)
          @Direction = direction
          @Name = name
        end

        def deserialize(params)
          @Direction = params['Direction']
          @Name = params['Name']
        end
      end

      # 责任人
      class Owner < TencentCloud::Common::AbstractModel
        # @param UserId: 用户ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserId: String
        # @param UserName: 用户名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserName: String
        # @param Type:  0:USER, 1:GROUP
        # @type Type: Integer

        attr_accessor :UserId, :UserName, :Type

        def initialize(userid=nil, username=nil, type=nil)
          @UserId = userid
          @UserName = username
          @Type = type
        end

        def deserialize(params)
          @UserId = params['UserId']
          @UserName = params['UserName']
          @Type = params['Type']
        end
      end

      # 参数键值对
      class ParamInfo < TencentCloud::Common::AbstractModel
        # @param ParamId: 参数ID，创建时无需传入，由服务端生成
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamId: String
        # @param ParamKey: 参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamKey: String
        # @param ParamValue: 参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamValue: String

        attr_accessor :ParamId, :ParamKey, :ParamValue

        def initialize(paramid=nil, paramkey=nil, paramvalue=nil)
          @ParamId = paramid
          @ParamKey = paramkey
          @ParamValue = paramvalue
        end

        def deserialize(params)
          @ParamId = params['ParamId']
          @ParamKey = params['ParamKey']
          @ParamValue = params['ParamValue']
        end
      end

      # 分区结构
      class Partitioning < TencentCloud::Common::AbstractModel
        # @param Strategy: 转换策略
        # @type Strategy: String
        # @param NumBuckets: 分桶策略参数
        # @type NumBuckets: Integer
        # @param FieldNames: 字段名称
        # @type FieldNames: Array
        # @param Width: 策略参数
        # @type Width: Integer
        # @param FieldName: 字段名称
        # @type FieldName: Array
        # @param YearPartitioning: 按年分区策略
        # @type YearPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.SingleFieldPartitioning`
        # @param MonthPartitioning: 按月分区策略
        # @type MonthPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.SingleFieldPartitioning`
        # @param DayPartitioning: 按天分区策略
        # @type DayPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.SingleFieldPartitioning`
        # @param HourPartitioning: 按小时分区策略
        # @type HourPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.SingleFieldPartitioning`
        # @param IdentityPartitioning: 按字段分区策略
        # @type IdentityPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.SingleFieldPartitioning`
        # @param ListPartitioning: 列表分区策略
        # @type ListPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.ListPartitioning`
        # @param RangePartitioning: 范围分区策略
        # @type RangePartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.RangePartitioning`
        # @param BucketPartitioning: 分桶分区策略
        # @type BucketPartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.BucketPartitioning`
        # @param TruncatePartitioning: 截断分区策略
        # @type TruncatePartitioning: :class:`Tencentcloud::Databuddy.v20260715.models.TruncatePartitioning`

        attr_accessor :Strategy, :NumBuckets, :FieldNames, :Width, :FieldName, :YearPartitioning, :MonthPartitioning, :DayPartitioning, :HourPartitioning, :IdentityPartitioning, :ListPartitioning, :RangePartitioning, :BucketPartitioning, :TruncatePartitioning

        def initialize(strategy=nil, numbuckets=nil, fieldnames=nil, width=nil, fieldname=nil, yearpartitioning=nil, monthpartitioning=nil, daypartitioning=nil, hourpartitioning=nil, identitypartitioning=nil, listpartitioning=nil, rangepartitioning=nil, bucketpartitioning=nil, truncatepartitioning=nil)
          @Strategy = strategy
          @NumBuckets = numbuckets
          @FieldNames = fieldnames
          @Width = width
          @FieldName = fieldname
          @YearPartitioning = yearpartitioning
          @MonthPartitioning = monthpartitioning
          @DayPartitioning = daypartitioning
          @HourPartitioning = hourpartitioning
          @IdentityPartitioning = identitypartitioning
          @ListPartitioning = listpartitioning
          @RangePartitioning = rangepartitioning
          @BucketPartitioning = bucketpartitioning
          @TruncatePartitioning = truncatepartitioning
        end

        def deserialize(params)
          @Strategy = params['Strategy']
          @NumBuckets = params['NumBuckets']
          @FieldNames = params['FieldNames']
          @Width = params['Width']
          @FieldName = params['FieldName']
          unless params['YearPartitioning'].nil?
            @YearPartitioning = SingleFieldPartitioning.new
            @YearPartitioning.deserialize(params['YearPartitioning'])
          end
          unless params['MonthPartitioning'].nil?
            @MonthPartitioning = SingleFieldPartitioning.new
            @MonthPartitioning.deserialize(params['MonthPartitioning'])
          end
          unless params['DayPartitioning'].nil?
            @DayPartitioning = SingleFieldPartitioning.new
            @DayPartitioning.deserialize(params['DayPartitioning'])
          end
          unless params['HourPartitioning'].nil?
            @HourPartitioning = SingleFieldPartitioning.new
            @HourPartitioning.deserialize(params['HourPartitioning'])
          end
          unless params['IdentityPartitioning'].nil?
            @IdentityPartitioning = SingleFieldPartitioning.new
            @IdentityPartitioning.deserialize(params['IdentityPartitioning'])
          end
          unless params['ListPartitioning'].nil?
            @ListPartitioning = ListPartitioning.new
            @ListPartitioning.deserialize(params['ListPartitioning'])
          end
          unless params['RangePartitioning'].nil?
            @RangePartitioning = RangePartitioning.new
            @RangePartitioning.deserialize(params['RangePartitioning'])
          end
          unless params['BucketPartitioning'].nil?
            @BucketPartitioning = BucketPartitioning.new
            @BucketPartitioning.deserialize(params['BucketPartitioning'])
          end
          unless params['TruncatePartitioning'].nil?
            @TruncatePartitioning = TruncatePartitioning.new
            @TruncatePartitioning.deserialize(params['TruncatePartitioning'])
          end
        end
      end

      # 付费信息（OpenAPI）
      class PayInfoOpenAPI < TencentCloud::Common::AbstractModel
        # @param AutoRenew: 自动续费。枚举值：0-手动续费（默认）、1-自动续费、2-明确不续费；后付费无需续费，固定 0
        # @type AutoRenew: Integer
        # @param TimeSpan: 购买/续费时长，包年包月必填，最少 1，最长 120
        # @type TimeSpan: Integer
        # @param TimeUnit: 时长单位。枚举值：m（月，默认）、y（年）；实时集群包年包月仅接受 m 或 y
        # @type TimeUnit: String

        attr_accessor :AutoRenew, :TimeSpan, :TimeUnit

        def initialize(autorenew=nil, timespan=nil, timeunit=nil)
          @AutoRenew = autorenew
          @TimeSpan = timespan
          @TimeUnit = timeunit
        end

        def deserialize(params)
          @AutoRenew = params['AutoRenew']
          @TimeSpan = params['TimeSpan']
          @TimeUnit = params['TimeUnit']
        end
      end

      # 实体权限信息，用于在get/list接口中返回当前用户对实体的权限列表
      class PermissionDetail < TencentCloud::Common::AbstractModel
        # @param Permissions: 当前用户对该实体拥有的权限列表
        # @type Permissions: Array
        # @param CatalogWorkspacePrivilege: catalog在工作空间上的权限信息（可选）。取值：WORKSPACE_READONLY（只读）或WORKSPACE_READWRITE（读写）
        # @type CatalogWorkspacePrivilege: String
        # @param DenyPrivilegeList: deny权限总列表（用户deny ∪ 角色deny ∪ 继承deny，已去重，已从Permissions中排除）
        # @type DenyPrivilegeList: Array

        attr_accessor :Permissions, :CatalogWorkspacePrivilege, :DenyPrivilegeList

        def initialize(permissions=nil, catalogworkspaceprivilege=nil, denyprivilegelist=nil)
          @Permissions = permissions
          @CatalogWorkspacePrivilege = catalogworkspaceprivilege
          @DenyPrivilegeList = denyprivilegelist
        end

        def deserialize(params)
          @Permissions = params['Permissions']
          @CatalogWorkspacePrivilege = params['CatalogWorkspacePrivilege']
          @DenyPrivilegeList = params['DenyPrivilegeList']
        end
      end

      # 权限操作失败项（对齐 platform_business.FailItem{UserEntityPermission + FailReason}）
      class PermissionFailItem < TencentCloud::Common::AbstractModel
        # @param Grant: 失败的授权项
        # @type Grant: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionGrantItem`
        # @param FailReason: 失败原因
        # @type FailReason: String

        attr_accessor :Grant, :FailReason

        def initialize(grant=nil, failreason=nil)
          @Grant = grant
          @FailReason = failreason
        end

        def deserialize(params)
          unless params['Grant'].nil?
            @Grant = PermissionGrantItem.new
            @Grant.deserialize(params['Grant'])
          end
          @FailReason = params['FailReason']
        end
      end

      # PermissionGrant 权限授予（OpenAPI 规范字段），对齐 OpenAPI 权限 Grant 标准化格式
      class PermissionGrant < TencentCloud::Common::AbstractModel
        # @param PrincipalUin: 用户UIN或用户组ID
        # @type PrincipalUin: String
        # @param PrincipalType: 参考 web_standard_enum.proto -> PrincipalType（User / Group / Owner）
        # @type PrincipalType: String
        # @param PrincipalName: 用户名或用户组名
        # @type PrincipalName: String
        # @param Permission: 参考 web_standard_enum.proto -> PermissionType（MANAGE / EDIT / RUN / VIEW / USE）
        # @type Permission: String
        # @param IsInherit: 是否继承自父级
        # @type IsInherit: Boolean
        # @param IsOwner: 是否是实体拥有者
        # @type IsOwner: Boolean
        # @param IsAdmin: 是否是系统管理员
        # @type IsAdmin: Boolean

        attr_accessor :PrincipalUin, :PrincipalType, :PrincipalName, :Permission, :IsInherit, :IsOwner, :IsAdmin

        def initialize(principaluin=nil, principaltype=nil, principalname=nil, permission=nil, isinherit=nil, isowner=nil, isadmin=nil)
          @PrincipalUin = principaluin
          @PrincipalType = principaltype
          @PrincipalName = principalname
          @Permission = permission
          @IsInherit = isinherit
          @IsOwner = isowner
          @IsAdmin = isadmin
        end

        def deserialize(params)
          @PrincipalUin = params['PrincipalUin']
          @PrincipalType = params['PrincipalType']
          @PrincipalName = params['PrincipalName']
          @Permission = params['Permission']
          @IsInherit = params['IsInherit']
          @IsOwner = params['IsOwner']
          @IsAdmin = params['IsAdmin']
        end
      end

      # 权限授予项（对齐 platform_business.UserEntityPermission{Subject + Entity + Permission}）
      class PermissionGrantItem < TencentCloud::Common::AbstractModel
        # @param PrincipalUin: 必填，用户UIN或用户组ID，max_len=64
        # @type PrincipalUin: String
        # @param PrincipalType: 必填，参考 web_standard_enum.proto -> PrincipalType（User / Group / Owner）
        # @type PrincipalType: String
        # @param EntityId: 必填，实体ID，max_len=128
        # @type EntityId: String
        # @param EntityType: 必填，实体类型，参考 ListEntityTypeMetas 返回值为准
        # @type EntityType: String
        # @param Permission: 必填，参考 web_standard_enum.proto -> PermissionType（MANAGE / EDIT / RUN / VIEW / USE）
        # @type Permission: String

        attr_accessor :PrincipalUin, :PrincipalType, :EntityId, :EntityType, :Permission

        def initialize(principaluin=nil, principaltype=nil, entityid=nil, entitytype=nil, permission=nil)
          @PrincipalUin = principaluin
          @PrincipalType = principaltype
          @EntityId = entityid
          @EntityType = entitytype
          @Permission = permission
        end

        def deserialize(params)
          @PrincipalUin = params['PrincipalUin']
          @PrincipalType = params['PrincipalType']
          @EntityId = params['EntityId']
          @EntityType = params['EntityType']
          @Permission = params['Permission']
        end
      end

      # 通用bool返回
      class PlatformStatusRsp < TencentCloud::Common::AbstractModel
        # @param Status: 通用返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # PublishQuery请求参数结构体
      class PublishQueryRequest < TencentCloud::Common::AbstractModel
        # @param QueryId: <p>SQL脚本ID，必填。来源：CreateQuery / ListQueries 接口返回的 QueryId</p>
        # @type QueryId: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param QueryConfig: <p>SQL脚本配置，可选</p>
        # @type QueryConfig: :class:`Tencentcloud::Databuddy.v20260715.models.QueryConfig`
        # @param Storage: <p>SQL脚本存储信息（含脚本内容），可选</p>
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.QueryStorage`

        attr_accessor :QueryId, :WorkspaceId, :QueryConfig, :Storage

        def initialize(queryid=nil, workspaceid=nil, queryconfig=nil, storage=nil)
          @QueryId = queryid
          @WorkspaceId = workspaceid
          @QueryConfig = queryconfig
          @Storage = storage
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @WorkspaceId = params['WorkspaceId']
          unless params['QueryConfig'].nil?
            @QueryConfig = QueryConfig.new
            @QueryConfig.deserialize(params['QueryConfig'])
          end
          unless params['Storage'].nil?
            @Storage = QueryStorage.new
            @Storage.deserialize(params['Storage'])
          end
        end
      end

      # PublishQuery返回参数结构体
      class PublishQueryResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>发布SQL脚本返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PublishQueryRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PublishQueryRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 发布SQL脚本返回
      class PublishQueryRsp < TencentCloud::Common::AbstractModel
        # @param Status: 发布结果：true(成功) 或 false(失败)
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # SQL脚本简要信息
      class QueryBrief < TencentCloud::Common::AbstractModel
        # @param QueryId: SQL脚本ID
        # @type QueryId: String
        # @param UpdateTime: 更新时间戳(毫秒)
        # @type UpdateTime: String

        attr_accessor :QueryId, :UpdateTime

        def initialize(queryid=nil, updatetime=nil)
          @QueryId = queryid
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @UpdateTime = params['UpdateTime']
        end
      end

      # SQL脚本配置
      class QueryConfig < TencentCloud::Common::AbstractModel
        # @param AdvanceConfig: <p>SQL脚本高级配置，base64</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvanceConfig: String
        # @param DefaultCatalog: <p>SQL脚本默认catalog</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCatalog: String
        # @param DefaultSchema: <p>SQL脚本默认schema</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultSchema: String
        # @param ExtraParams: <p>SQL脚本额外参数，json字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraParams: String
        # @param Params: <p>SQL脚本参数信息，json字符串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Params: String
        # @param ResourceId: <p>SQL脚本绑定的资源组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceId: String
        # @param SqlSyntax: <p>SQL脚本语法标记</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlSyntax: String
        # @param ClusterId: <p>平台集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterId: String
        # @param DefaultCatalogSource: <p>默认 Catalog 的来源类型，用于区分默认 Catalog 属于哪一套 Catalog 体系，可选。长度上限 32。取值：METALAKE - TC Catalog（元数据湖 Catalog）；SETATS - Setats Catalog。空值/非法值时后端读取兜底为 METALAKE。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DefaultCatalogSource: String

        attr_accessor :AdvanceConfig, :DefaultCatalog, :DefaultSchema, :ExtraParams, :Params, :ResourceId, :SqlSyntax, :ClusterId, :DefaultCatalogSource

        def initialize(advanceconfig=nil, defaultcatalog=nil, defaultschema=nil, extraparams=nil, params=nil, resourceid=nil, sqlsyntax=nil, clusterid=nil, defaultcatalogsource=nil)
          @AdvanceConfig = advanceconfig
          @DefaultCatalog = defaultcatalog
          @DefaultSchema = defaultschema
          @ExtraParams = extraparams
          @Params = params
          @ResourceId = resourceid
          @SqlSyntax = sqlsyntax
          @ClusterId = clusterid
          @DefaultCatalogSource = defaultcatalogsource
        end

        def deserialize(params)
          @AdvanceConfig = params['AdvanceConfig']
          @DefaultCatalog = params['DefaultCatalog']
          @DefaultSchema = params['DefaultSchema']
          @ExtraParams = params['ExtraParams']
          @Params = params['Params']
          @ResourceId = params['ResourceId']
          @SqlSyntax = params['SqlSyntax']
          @ClusterId = params['ClusterId']
          @DefaultCatalogSource = params['DefaultCatalogSource']
        end
      end

      # SQL脚本运行结果字段信息
      class QueryResultColumn < TencentCloud::Common::AbstractModel
        # @param ColumnName: 字段名称
        # @type ColumnName: String
        # @param ColumnType: 字段类型
        # @type ColumnType: String
        # @param Comment: 字段注释（可选）
        # @type Comment: String

        attr_accessor :ColumnName, :ColumnType, :Comment

        def initialize(columnname=nil, columntype=nil, comment=nil)
          @ColumnName = columnname
          @ColumnType = columntype
          @Comment = comment
        end

        def deserialize(params)
          @ColumnName = params['ColumnName']
          @ColumnType = params['ColumnType']
          @Comment = params['Comment']
        end
      end

      # SQL脚本详情返回
      class QueryRsp < TencentCloud::Common::AbstractModel
        # @param AppId: <p>应用ID</p>
        # @type AppId: String
        # @param CreateTime: <p>创建时间戳(毫秒)</p>
        # @type CreateTime: String
        # @param CreateUserUin: <p>SQL脚本创建人UIN</p>
        # @type CreateUserUin: String
        # @param InchargeUserUin: <p>SQL脚本负责人UIN</p>
        # @type InchargeUserUin: String
        # @param ParentFolderId: <p>父文件夹ID，根目录为空</p>
        # @type ParentFolderId: String
        # @param Path: <p>节点全路径，由各节点名称组成，如 /aaa/bbb/ccc.sql</p>
        # @type Path: String
        # @param Permissions: <p>权限信息</p>
        # @type Permissions: String
        # @param QueryConfig: <p>SQL脚本配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryConfig: :class:`Tencentcloud::Databuddy.v20260715.models.QueryConfig`
        # @param QueryId: <p>SQL脚本ID</p>
        # @type QueryId: String
        # @param QueryName: <p>SQL脚本名称</p>
        # @type QueryName: String
        # @param ReleaseStatus: <p>是否已发布</p>
        # @type ReleaseStatus: Boolean
        # @param Status: <p>状态：active(活跃) 或 deleted(已删除)</p>
        # @type Status: String
        # @param Storage: <p>SQL脚本存储信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.QueryStorage`
        # @param UpdateTime: <p>更新时间戳(毫秒)</p>
        # @type UpdateTime: String
        # @param UpdateUserUin: <p>SQL脚本最近一次操作人UIN</p>
        # @type UpdateUserUin: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :AppId, :CreateTime, :CreateUserUin, :InchargeUserUin, :ParentFolderId, :Path, :Permissions, :QueryConfig, :QueryId, :QueryName, :ReleaseStatus, :Status, :Storage, :UpdateTime, :UpdateUserUin, :WorkspaceId

        def initialize(appid=nil, createtime=nil, createuseruin=nil, inchargeuseruin=nil, parentfolderid=nil, path=nil, permissions=nil, queryconfig=nil, queryid=nil, queryname=nil, releasestatus=nil, status=nil, storage=nil, updatetime=nil, updateuseruin=nil, workspaceid=nil)
          @AppId = appid
          @CreateTime = createtime
          @CreateUserUin = createuseruin
          @InchargeUserUin = inchargeuseruin
          @ParentFolderId = parentfolderid
          @Path = path
          @Permissions = permissions
          @QueryConfig = queryconfig
          @QueryId = queryid
          @QueryName = queryname
          @ReleaseStatus = releasestatus
          @Status = status
          @Storage = storage
          @UpdateTime = updatetime
          @UpdateUserUin = updateuseruin
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @AppId = params['AppId']
          @CreateTime = params['CreateTime']
          @CreateUserUin = params['CreateUserUin']
          @InchargeUserUin = params['InchargeUserUin']
          @ParentFolderId = params['ParentFolderId']
          @Path = params['Path']
          @Permissions = params['Permissions']
          unless params['QueryConfig'].nil?
            @QueryConfig = QueryConfig.new
            @QueryConfig.deserialize(params['QueryConfig'])
          end
          @QueryId = params['QueryId']
          @QueryName = params['QueryName']
          @ReleaseStatus = params['ReleaseStatus']
          @Status = params['Status']
          unless params['Storage'].nil?
            @Storage = QueryStorage.new
            @Storage.deserialize(params['Storage'])
          end
          @UpdateTime = params['UpdateTime']
          @UpdateUserUin = params['UpdateUserUin']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # SQL脚本运行记录
      class QueryRun < TencentCloud::Common::AbstractModel
        # @param EndTime: <p>结束时间戳(毫秒)</p>
        # @type EndTime: String
        # @param ErrorMessage: <p>运行失败的错误信息</p>
        # @type ErrorMessage: String
        # @param Executions: <p>子查询执行记录</p>
        # @type Executions: Array
        # @param QueryId: <p>SQL脚本ID</p>
        # @type QueryId: String
        # @param RunId: <p>运行记录ID</p>
        # @type RunId: String
        # @param RunName: <p>运行记录名称</p>
        # @type RunName: String
        # @param StartTime: <p>开始时间戳(毫秒)</p>
        # @type StartTime: String
        # @param Status: <p>运行状态</p><p>枚举值：</p><ul><li>FAILED： 运行失败</li><li>RUNNING： 运行中</li></ul>
        # @type Status: String
        # @param TimeCost: <p>执行耗时(毫秒)</p>
        # @type TimeCost: String
        # @param SqlSyntax: <p>SQL语法标记快照：SPARK_SQL-Spark SQL语法(默认)，DORIS_SQL-Doris SQL语法</p><p>枚举值：</p><ul><li>SPARK_SQL： Spark SQL语法</li><li>DORIS_SQL： Doris SQL语法</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SqlSyntax: String

        attr_accessor :EndTime, :ErrorMessage, :Executions, :QueryId, :RunId, :RunName, :StartTime, :Status, :TimeCost, :SqlSyntax

        def initialize(endtime=nil, errormessage=nil, executions=nil, queryid=nil, runid=nil, runname=nil, starttime=nil, status=nil, timecost=nil, sqlsyntax=nil)
          @EndTime = endtime
          @ErrorMessage = errormessage
          @Executions = executions
          @QueryId = queryid
          @RunId = runid
          @RunName = runname
          @StartTime = starttime
          @Status = status
          @TimeCost = timecost
          @SqlSyntax = sqlsyntax
        end

        def deserialize(params)
          @EndTime = params['EndTime']
          @ErrorMessage = params['ErrorMessage']
          unless params['Executions'].nil?
            @Executions = []
            params['Executions'].each do |i|
              queryrunexecution_tmp = QueryRunExecution.new
              queryrunexecution_tmp.deserialize(i)
              @Executions << queryrunexecution_tmp
            end
          end
          @QueryId = params['QueryId']
          @RunId = params['RunId']
          @RunName = params['RunName']
          @StartTime = params['StartTime']
          @Status = params['Status']
          @TimeCost = params['TimeCost']
          @SqlSyntax = params['SqlSyntax']
        end
      end

      # SQL脚本子查询执行记录
      class QueryRunExecution < TencentCloud::Common::AbstractModel
        # @param Content: <p>子查询执行内容</p>
        # @type Content: String
        # @param EndTime: <p>结束执行时间(秒)</p>
        # @type EndTime: String
        # @param ErrorMessage: <p>执行失败的错误信息</p>
        # @type ErrorMessage: String
        # @param ExecutionId: <p>子查询执行ID</p>
        # @type ExecutionId: String
        # @param ExecutionName: <p>子查询名称</p>
        # @type ExecutionName: String
        # @param StartTime: <p>开始执行时间(秒)</p>
        # @type StartTime: String
        # @param Status: <p>子查询状态</p>
        # @type Status: String
        # @param TimeCost: <p>执行耗时(毫秒)</p>
        # @type TimeCost: String

        attr_accessor :Content, :EndTime, :ErrorMessage, :ExecutionId, :ExecutionName, :StartTime, :Status, :TimeCost

        def initialize(content=nil, endtime=nil, errormessage=nil, executionid=nil, executionname=nil, starttime=nil, status=nil, timecost=nil)
          @Content = content
          @EndTime = endtime
          @ErrorMessage = errormessage
          @ExecutionId = executionid
          @ExecutionName = executionname
          @StartTime = starttime
          @Status = status
          @TimeCost = timecost
        end

        def deserialize(params)
          @Content = params['Content']
          @EndTime = params['EndTime']
          @ErrorMessage = params['ErrorMessage']
          @ExecutionId = params['ExecutionId']
          @ExecutionName = params['ExecutionName']
          @StartTime = params['StartTime']
          @Status = params['Status']
          @TimeCost = params['TimeCost']
        end
      end

      # SQL脚本存储信息
      class QueryStorage < TencentCloud::Common::AbstractModel
        # @param Content: <p>SQL脚本内容，Content 必须改传 base64</p>
        # @type Content: String
        # @param StoragePath: <p>存储path</p>
        # @type StoragePath: String
        # @param StorageType: <p>存储类型，参考 platform_business.Workspace.StorageType</p><p>枚举值：</p><ul><li>1： 读/写请求中携带文件内容</li><li>2： 存储是cos</li></ul>
        # @type StorageType: Integer

        attr_accessor :Content, :StoragePath, :StorageType

        def initialize(content=nil, storagepath=nil, storagetype=nil)
          @Content = content
          @StoragePath = storagepath
          @StorageType = storagetype
        end

        def deserialize(params)
          @Content = params['Content']
          @StoragePath = params['StoragePath']
          @StorageType = params['StorageType']
        end
      end

      # 范围分区
      class RangePartition < TencentCloud::Common::AbstractModel
        # @param Name: 分区名
        # @type Name: String
        # @param Lower: 下界
        # @type Lower: :class:`Tencentcloud::Databuddy.v20260715.models.Literal`
        # @param Upper: 上界
        # @type Upper: :class:`Tencentcloud::Databuddy.v20260715.models.Literal`
        # @param Properties: 属性
        # @type Properties: Array

        attr_accessor :Name, :Lower, :Upper, :Properties

        def initialize(name=nil, lower=nil, upper=nil, properties=nil)
          @Name = name
          @Lower = lower
          @Upper = upper
          @Properties = properties
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Lower'].nil?
            @Lower = Literal.new
            @Lower.deserialize(params['Lower'])
          end
          unless params['Upper'].nil?
            @Upper = Literal.new
            @Upper.deserialize(params['Upper'])
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
        end
      end

      # 范围分区策略
      class RangePartitioning < TencentCloud::Common::AbstractModel
        # @param FieldName: 分区字段
        # @type FieldName: String
        # @param Assignments: 分区
        # @type Assignments: Array

        attr_accessor :FieldName, :Assignments

        def initialize(fieldname=nil, assignments=nil)
          @FieldName = fieldname
          @Assignments = assignments
        end

        def deserialize(params)
          @FieldName = params['FieldName']
          unless params['Assignments'].nil?
            @Assignments = []
            params['Assignments'].each do |i|
              rangepartition_tmp = RangePartition.new
              rangepartition_tmp.deserialize(i)
              @Assignments << rangepartition_tmp
            end
          end
        end
      end

      # ReadProductJson请求参数结构体
      class ReadProductJsonRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param RuntimeId: <p>沙盒runtimeId</p>
        # @type RuntimeId: String
        # @param SessionId: <p>沙盒sessionId</p>
        # @type SessionId: String

        attr_accessor :WorkspaceId, :RuntimeId, :SessionId

        def initialize(workspaceid=nil, runtimeid=nil, sessionid=nil)
          @WorkspaceId = workspaceid
          @RuntimeId = runtimeid
          @SessionId = sessionid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @RuntimeId = params['RuntimeId']
          @SessionId = params['SessionId']
        end
      end

      # ReadProductJson返回参数结构体
      class ReadProductJsonResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回对象实体</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.ReadProductJsonRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = ReadProductJsonRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # databuddy 产物json 响应
      class ReadProductJsonRsp < TencentCloud::Common::AbstractModel
        # @param Path: <p>文件路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Size: <p>文件大小</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Size: String
        # @param Content: <p>文件内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: String
        # @param ResultCode: <p>请求状态码 0-成功，其他-异常</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResultCode: Integer
        # @param Message: <p>返回结果提示信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Message: String

        attr_accessor :Path, :Size, :Content, :ResultCode, :Message

        def initialize(path=nil, size=nil, content=nil, resultcode=nil, message=nil)
          @Path = path
          @Size = size
          @Content = content
          @ResultCode = resultcode
          @Message = message
        end

        def deserialize(params)
          @Path = params['Path']
          @Size = params['Size']
          @Content = params['Content']
          @ResultCode = params['ResultCode']
          @Message = params['Message']
        end
      end

      # 已发布SQL脚本信息
      class ReleasedQuery < TencentCloud::Common::AbstractModel
        # @param NodePath: 节点路径，用/分隔
        # @type NodePath: String
        # @param QueryConfig: SQL脚本配置
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueryConfig: :class:`Tencentcloud::Databuddy.v20260715.models.QueryConfig`
        # @param QueryId: SQL脚本ID
        # @type QueryId: String
        # @param QueryName: SQL脚本名称
        # @type QueryName: String
        # @param VersionId: 发布版本ID
        # @type VersionId: String

        attr_accessor :NodePath, :QueryConfig, :QueryId, :QueryName, :VersionId

        def initialize(nodepath=nil, queryconfig=nil, queryid=nil, queryname=nil, versionid=nil)
          @NodePath = nodepath
          @QueryConfig = queryconfig
          @QueryId = queryid
          @QueryName = queryname
          @VersionId = versionid
        end

        def deserialize(params)
          @NodePath = params['NodePath']
          unless params['QueryConfig'].nil?
            @QueryConfig = QueryConfig.new
            @QueryConfig.deserialize(params['QueryConfig'])
          end
          @QueryId = params['QueryId']
          @QueryName = params['QueryName']
          @VersionId = params['VersionId']
        end
      end

      # RemoveConsoleUsers请求参数结构体
      class RemoveConsoleUsersRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>必填，待移除的用户 UIN 列表，单次最多10个</p>
        # @type UserUins: Array

        attr_accessor :UserUins

        def initialize(useruins=nil)
          @UserUins = useruins
        end

        def deserialize(params)
          @UserUins = params['UserUins']
        end
      end

      # RemoveConsoleUsers返回参数结构体
      class RemoveConsoleUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>批量移除控制台用户结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.RemoveConsoleUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RemoveConsoleUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量移除控制台用户响应
      class RemoveConsoleUsersRsp < TencentCloud::Common::AbstractModel
        # @param Status: <p>请求已完成处理；即使部分失败也为 true，逐个结果以 SuccessUins/FailItems 为准</p>
        # @type Status: Boolean
        # @param SuccessUins: <p>删除成功的用户 UIN 列表</p>
        # @type SuccessUins: Array
        # @param FailItems: <p>失败项列表（Item 为用户 UIN，FailReason 为失败原因）</p>
        # @type FailItems: Array

        attr_accessor :Status, :SuccessUins, :FailItems

        def initialize(status=nil, successuins=nil, failitems=nil)
          @Status = status
          @SuccessUins = successuins
          @FailItems = failitems
        end

        def deserialize(params)
          @Status = params['Status']
          @SuccessUins = params['SuccessUins']
          unless params['FailItems'].nil?
            @FailItems = []
            params['FailItems'].each do |i|
              commonfailitem_tmp = CommonFailItem.new
              commonfailitem_tmp.deserialize(i)
              @FailItems << commonfailitem_tmp
            end
          end
        end
      end

      # RemoveWorkspaceGroups请求参数结构体
      class RemoveWorkspaceGroupsRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: <p>用户组ID列表，可通过 ListWorkspaceGroups 接口获取</p>
        # @type GroupIds: Array
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :GroupIds, :WorkspaceId

        def initialize(groupids=nil, workspaceid=nil)
          @GroupIds = groupids
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # RemoveWorkspaceGroups返回参数结构体
      class RemoveWorkspaceGroupsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>移除工作空间用户组是否成功</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PlatformStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlatformStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # RemoveWorkspaceUsers请求参数结构体
      class RemoveWorkspaceUsersRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>必填，待移除的用户 UIN 列表，用户 UIN 可通过 ListWorkspaceUsers 接口获取，单次最多10个</p>
        # @type UserUins: Array
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String

        attr_accessor :UserUins, :WorkspaceId

        def initialize(useruins=nil, workspaceid=nil)
          @UserUins = useruins
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @UserUins = params['UserUins']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # RemoveWorkspaceUsers返回参数结构体
      class RemoveWorkspaceUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>批量移除工作空间用户结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.RemoveWorkspaceUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RemoveWorkspaceUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量移除工作空间用户响应
      class RemoveWorkspaceUsersRsp < TencentCloud::Common::AbstractModel
        # @param Status: <p>请求已完成处理；即使部分失败也为 true，逐个结果以 SuccessUins/FailItems 为准</p>
        # @type Status: Boolean
        # @param SuccessUins: <p>移除成功的用户 UIN 列表</p>
        # @type SuccessUins: Array
        # @param FailItems: <p>失败项列表（Item 为用户 UIN，FailReason 为失败原因）</p>
        # @type FailItems: Array

        attr_accessor :Status, :SuccessUins, :FailItems

        def initialize(status=nil, successuins=nil, failitems=nil)
          @Status = status
          @SuccessUins = successuins
          @FailItems = failitems
        end

        def deserialize(params)
          @Status = params['Status']
          @SuccessUins = params['SuccessUins']
          unless params['FailItems'].nil?
            @FailItems = []
            params['FailItems'].each do |i|
              commonfailitem_tmp = CommonFailItem.new
              commonfailitem_tmp.deserialize(i)
              @FailItems << commonfailitem_tmp
            end
          end
        end
      end

      # RerunWorkflowRun请求参数结构体
      class RerunWorkflowRunRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String
        # @param WorkflowRunId: <p>工作流运行ID，可通过 ListWorkflowRuns 获取。必填</p>
        # @type WorkflowRunId: String
        # @param RunType: <p>运行类型。必填。取值：1 普通运行，2 高级运行</p>
        # @type RunType: Integer
        # @param AdvancedParams: <p>运行类型为高级运行时填写的自定义运行参数</p>
        # @type AdvancedParams: Array
        # @param TaskIds: <p>本次需要重跑指定的任务ID集合，可通过 ListWorkflowTasks 获取，不传默认重跑该工作流下所有任务</p>
        # @type TaskIds: Array
        # @param ScheduledTimeConfig: <p>计划调度时间列表配置</p>
        # @type ScheduledTimeConfig: :class:`Tencentcloud::Databuddy.v20260715.models.ScheduledTimeConfig`

        attr_accessor :WorkspaceId, :WorkflowId, :WorkflowRunId, :RunType, :AdvancedParams, :TaskIds, :ScheduledTimeConfig

        def initialize(workspaceid=nil, workflowid=nil, workflowrunid=nil, runtype=nil, advancedparams=nil, taskids=nil, scheduledtimeconfig=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @WorkflowRunId = workflowrunid
          @RunType = runtype
          @AdvancedParams = advancedparams
          @TaskIds = taskids
          @ScheduledTimeConfig = scheduledtimeconfig
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @WorkflowRunId = params['WorkflowRunId']
          @RunType = params['RunType']
          unless params['AdvancedParams'].nil?
            @AdvancedParams = []
            params['AdvancedParams'].each do |i|
              taskschedulingparameterbrief_tmp = TaskSchedulingParameterBrief.new
              taskschedulingparameterbrief_tmp.deserialize(i)
              @AdvancedParams << taskschedulingparameterbrief_tmp
            end
          end
          @TaskIds = params['TaskIds']
          unless params['ScheduledTimeConfig'].nil?
            @ScheduledTimeConfig = ScheduledTimeConfig.new
            @ScheduledTimeConfig.deserialize(params['ScheduledTimeConfig'])
          end
        end
      end

      # RerunWorkflowRun返回参数结构体
      class RerunWorkflowRunResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>重跑工作流响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.AsyncActionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AsyncActionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 资源组信息
      class ResourceGroupInfo < TencentCloud::Common::AbstractModel
        # @param ResourceGroupId: <p>资源组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param ResourceGroupStatus: <p>资源组状态</p><p>参数格式：0 // 未指定 1 // 待创建 2 // 创建中 3 // 运行中 4 // 已停止 5 // 停止中 6 // 启动中 7 // 更新中 8 // 删除中 9 // 已删除 10 // 用户主动启动 / 自动启动（有任务提交且自动启停开启） 11 // 可用: 仅存在于数据计算型 12 // 不可用: 仅存在于数据计算型 13 // 失败</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupStatus: String

        attr_accessor :ResourceGroupId, :ResourceGroupName, :ResourceGroupStatus

        def initialize(resourcegroupid=nil, resourcegroupname=nil, resourcegroupstatus=nil)
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @ResourceGroupStatus = resourcegroupstatus
        end

        def deserialize(params)
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          @ResourceGroupStatus = params['ResourceGroupStatus']
        end
      end

      # RevokeEntityPermission请求参数结构体
      class RevokeEntityPermissionRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Grants: <p>回收列表，最多100条</p>
        # @type Grants: Array

        attr_accessor :WorkspaceId, :Grants

        def initialize(workspaceid=nil, grants=nil)
          @WorkspaceId = workspaceid
          @Grants = grants
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Grants'].nil?
            @Grants = []
            params['Grants'].each do |i|
              permissiongrantitem_tmp = PermissionGrantItem.new
              permissiongrantitem_tmp.deserialize(i)
              @Grants << permissiongrantitem_tmp
            end
          end
        end
      end

      # RevokeEntityPermission返回参数结构体
      class RevokeEntityPermissionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>响应数据</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.RevokeEntityPermissionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = RevokeEntityPermissionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 回收实体权限响应
      class RevokeEntityPermissionRsp < TencentCloud::Common::AbstractModel
        # @param AllSuccess: 是否全部成功回收
        # @type AllSuccess: Boolean
        # @param FailedItems: 回收失败的项
        # @type FailedItems: Array

        attr_accessor :AllSuccess, :FailedItems

        def initialize(allsuccess=nil, faileditems=nil)
          @AllSuccess = allsuccess
          @FailedItems = faileditems
        end

        def deserialize(params)
          @AllSuccess = params['AllSuccess']
          unless params['FailedItems'].nil?
            @FailedItems = []
            params['FailedItems'].each do |i|
              permissionfailitem_tmp = PermissionFailItem.new
              permissionfailitem_tmp.deserialize(i)
              @FailedItems << permissionfailitem_tmp
            end
          end
        end
      end

      # 角色完整信息
      class Role < TencentCloud::Common::AbstractModel
        # @param BasicInfo: <p>角色基本信息</p>
        # @type BasicInfo: :class:`Tencentcloud::Databuddy.v20260715.models.RoleBasicInfo`
        # @param Permissions: <p>角色权限</p>
        # @type Permissions: Array

        attr_accessor :BasicInfo, :Permissions

        def initialize(basicinfo=nil, permissions=nil)
          @BasicInfo = basicinfo
          @Permissions = permissions
        end

        def deserialize(params)
          unless params['BasicInfo'].nil?
            @BasicInfo = RoleBasicInfo.new
            @BasicInfo.deserialize(params['BasicInfo'])
          end
          unless params['Permissions'].nil?
            @Permissions = []
            params['Permissions'].each do |i|
              rolepermission_tmp = RolePermission.new
              rolepermission_tmp.deserialize(i)
              @Permissions << rolepermission_tmp
            end
          end
        end
      end

      # 角色基础信息
      class RoleBasicInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>角色ID，可通过 ListWorkspaceRoles / ListConsoleRoles 接口获取；创建/更新角色时无需填写（由系统自动生成，创建成功后从响应 Data.RoleId 获取）</p>
        # @type Id: String
        # @param Name: <p>角色名称</p>
        # @type Name: String
        # @param Description: <p>角色描述</p>
        # @type Description: String
        # @param DisplayName: <p>显示名称</p>
        # @type DisplayName: String
        # @param RoleType: <p>角色类型：workspace=工作空间系统角色，workspace_custom=工作空间自定义角色，console=控制台角色；查询时返回，创建时无需填写（系统固定创建自定义角色）</p>
        # @type RoleType: String
        # @param Source: <p>角色来源（查询侧字段，创建时无需填写）：0=未指定，1=用户直绑，2=用户组继承，3=两者都有</p>
        # @type Source: Integer
        # @param GroupNames: <p>继承来源的用户组名称列表（查询侧字段，创建时无需填写），Source=1 时为空</p>
        # @type GroupNames: Array

        attr_accessor :Id, :Name, :Description, :DisplayName, :RoleType, :Source, :GroupNames

        def initialize(id=nil, name=nil, description=nil, displayname=nil, roletype=nil, source=nil, groupnames=nil)
          @Id = id
          @Name = name
          @Description = description
          @DisplayName = displayname
          @RoleType = roletype
          @Source = source
          @GroupNames = groupnames
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Description = params['Description']
          @DisplayName = params['DisplayName']
          @RoleType = params['RoleType']
          @Source = params['Source']
          @GroupNames = params['GroupNames']
        end
      end

      # 角色元数据
      class RoleMetaData < TencentCloud::Common::AbstractModel
        # @param Creator: 创建者
        # @type Creator: String
        # @param CreateTime: 创建时间
        # @type CreateTime: String
        # @param Updater: 更新者
        # @type Updater: String
        # @param UpdateTime: 更新时间
        # @type UpdateTime: String

        attr_accessor :Creator, :CreateTime, :Updater, :UpdateTime

        def initialize(creator=nil, createtime=nil, updater=nil, updatetime=nil)
          @Creator = creator
          @CreateTime = createtime
          @Updater = updater
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @Creator = params['Creator']
          @CreateTime = params['CreateTime']
          @Updater = params['Updater']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 角色权限
      class RolePermission < TencentCloud::Common::AbstractModel
        # @param ModuleId: <p>模块ID，须为当前租户已开通的功能模块（叶子节点）的模块ID（层级编码字符串，如 101=快速开始、109=工作流、116101103=工作空间管理_角色权限），非法值返回 InvalidParameterValue。模块清单获取方式：调用 ListWorkspaceModules 接口查询工作空间模块列表，取返回 Items[].ModuleId 字段（IsLeaf 为 true 的叶子节点）；也可通过控制台「工作空间设置-角色权限」页面查看</p>
        # @type ModuleId: String
        # @param Permissions: <p>模块访问权限，单值：R=只读，RW=读写，RWD=读写删除，N=无权限</p>
        # @type Permissions: String

        attr_accessor :ModuleId, :Permissions

        def initialize(moduleid=nil, permissions=nil)
          @ModuleId = moduleid
          @Permissions = permissions
        end

        def deserialize(params)
          @ModuleId = params['ModuleId']
          @Permissions = params['Permissions']
        end
      end

      # 单个操作项的执行结果。 由 RunWorkflow / RerunWorkflowRun / KillWorkflowRun 共用： RunWorkflow—— WorkflowId / WorkflowName 有值，WorkflowRunId 为本次新创建的运行ID RerunWorkflowRun —— WorkflowId / WorkflowName / WorkflowRunId 均有值 KillWorkflowRun  —— WorkflowId / WorkflowName / WorkflowRunId 均有值
      class RunActionBrief < TencentCloud::Common::AbstractModel
        # @param WorkflowId: 工作流ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param WorkflowName: 工作流名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param RunActionId: 操作动作ID，用于追踪具体的执行动作
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunActionId: String
        # @param ErrorMessage: 失败错误信息，操作失败时返回具体的错误描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorMessage: String
        # @param OpStatus: 操作状态，true 表示成功，false 表示失败
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OpStatus: Boolean
        # @param WorkflowRunId: 工作流运行ID。运行工作流场景为本次新创建的运行ID；重跑 / 终止场景为被操作的运行ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String

        attr_accessor :WorkflowId, :WorkflowName, :RunActionId, :ErrorMessage, :OpStatus, :WorkflowRunId

        def initialize(workflowid=nil, workflowname=nil, runactionid=nil, errormessage=nil, opstatus=nil, workflowrunid=nil)
          @WorkflowId = workflowid
          @WorkflowName = workflowname
          @RunActionId = runactionid
          @ErrorMessage = errormessage
          @OpStatus = opstatus
          @WorkflowRunId = workflowrunid
        end

        def deserialize(params)
          @WorkflowId = params['WorkflowId']
          @WorkflowName = params['WorkflowName']
          @RunActionId = params['RunActionId']
          @ErrorMessage = params['ErrorMessage']
          @OpStatus = params['OpStatus']
          @WorkflowRunId = params['WorkflowRunId']
        end
      end

      # RunWorkflow请求参数结构体
      class RunWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String
        # @param RunType: <p>运行类型。必填。取值：1 普通运行，2 高级运行</p>
        # @type RunType: Integer
        # @param AdvancedParams: <p>运行类型为高级运行时填写的自定义运行参数</p>
        # @type AdvancedParams: Array
        # @param TaskIds: <p>本次需要运行指定的任务ID集合，可通过 ListWorkflowTasks 获取，不传默认运行该工作流下所有任务</p>
        # @type TaskIds: Array
        # @param IdempotencyToken: <p>幂等令牌。非必填，相同令牌的重复请求只会触发一次运行</p>
        # @type IdempotencyToken: String
        # @param ScheduledTimeConfig: <p>计划调度时间列表配置</p>
        # @type ScheduledTimeConfig: :class:`Tencentcloud::Databuddy.v20260715.models.ScheduledTimeConfig`

        attr_accessor :WorkspaceId, :WorkflowId, :RunType, :AdvancedParams, :TaskIds, :IdempotencyToken, :ScheduledTimeConfig

        def initialize(workspaceid=nil, workflowid=nil, runtype=nil, advancedparams=nil, taskids=nil, idempotencytoken=nil, scheduledtimeconfig=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @RunType = runtype
          @AdvancedParams = advancedparams
          @TaskIds = taskids
          @IdempotencyToken = idempotencytoken
          @ScheduledTimeConfig = scheduledtimeconfig
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @RunType = params['RunType']
          unless params['AdvancedParams'].nil?
            @AdvancedParams = []
            params['AdvancedParams'].each do |i|
              taskschedulingparameterbrief_tmp = TaskSchedulingParameterBrief.new
              taskschedulingparameterbrief_tmp.deserialize(i)
              @AdvancedParams << taskschedulingparameterbrief_tmp
            end
          end
          @TaskIds = params['TaskIds']
          @IdempotencyToken = params['IdempotencyToken']
          unless params['ScheduledTimeConfig'].nil?
            @ScheduledTimeConfig = ScheduledTimeConfig.new
            @ScheduledTimeConfig.deserialize(params['ScheduledTimeConfig'])
          end
        end
      end

      # RunWorkflow返回参数结构体
      class RunWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>运行工作流响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.AsyncActionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = AsyncActionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 枚举项统计（如运行状态、错误码的数量分布）
      class ScheduleBizEnumBrief < TencentCloud::Common::AbstractModel
        # @param LabelKey: 枚举标签键
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelKey: String
        # @param LabelValue: 枚举标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValue: String
        # @param Count: 枚举项统计数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Count: Integer

        attr_accessor :LabelKey, :LabelValue, :Count

        def initialize(labelkey=nil, labelvalue=nil, count=nil)
          @LabelKey = labelkey
          @LabelValue = labelvalue
          @Count = count
        end

        def deserialize(params)
          @LabelKey = params['LabelKey']
          @LabelValue = params['LabelValue']
          @Count = params['Count']
        end
      end

      # 定时任务详情
      class ScheduledTaskDetail < TencentCloud::Common::AbstractModel
        # @param ScheduledTaskId: <p>定时任务唯一标识</p>
        # @type ScheduledTaskId: String
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param Prompt: <p>任务提示词</p>
        # @type Prompt: String
        # @param Schedule: <p>六段 cron 表达式</p>
        # @type Schedule: String
        # @param Status: <p>任务状态：1=ACTIVE，2=PAUSED</p>
        # @type Status: Integer
        # @param SessionType: <p>会话类型：1=数据分析，2=数据工程</p>
        # @type SessionType: Integer
        # @param AnalysisSpaceId: <p>分析空间 ID</p>
        # @type AnalysisSpaceId: String
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param CreateUserUin: <p>创建人 UIN</p>
        # @type CreateUserUin: String
        # @param CreateTime: <p>创建时间，毫秒级 Unix 时间戳字符串</p>
        # @type CreateTime: String
        # @param ModifyTime: <p>最近修改时间，毫秒级 Unix 时间戳字符串</p>
        # @type ModifyTime: String
        # @param StartTime: <p>生效开始时间，上海时区本地零点的毫秒时间戳字符串；0 表示不传</p>
        # @type StartTime: String
        # @param EndTime: <p>生效结束时间，上海时区本地零点的毫秒时间戳字符串；0 表示不传</p>
        # @type EndTime: String
        # @param SkillIds: <p>技能 ID 列表</p>
        # @type SkillIds: String
        # @param ModelId: <p>模型 ID</p>
        # @type ModelId: String
        # @param ScheduleType: <p>调度类型：1=每天，2=间隔，3=单次</p>
        # @type ScheduleType: Integer
        # @param UpdateUserUin: <p>最近修改人 UIN</p>
        # @type UpdateUserUin: String
        # @param MCPIds: <p>mcpId列表（逗号分隔）</p>
        # @type MCPIds: String
        # @param Timezone: <p>标准时区</p>
        # @type Timezone: String
        # @param AlarmEnabled: <p>失败告警开关</p>
        # @type AlarmEnabled: Boolean
        # @param AlarmChannels: <p>告警渠道</p><p>参数格式：合法 JSON 数组（元素含 <code>notificationId</code>），≤512 字符</p>
        # @type AlarmChannels: String
        # @param Prompts: 结构化提示词块（块模式返回原始存储态：resource_link/image 块 Uri 为空、展示靠 Name/MimeType/MetaJson；外链块 Uri 为原值；string 模式不返回）
        # @type Prompts: Array
        # @param Tags: <p>任务标签，英文逗号分隔；无标签时为空。</p>
        # @type Tags: String
        # @param TimeZone: <p>实际生效的调度时区（IANA，如 Asia/Shanghai）。兼容期内与 Timezone 返回同值。</p>
        # @type TimeZone: String

        attr_accessor :ScheduledTaskId, :Name, :Prompt, :Schedule, :Status, :SessionType, :AnalysisSpaceId, :WorkspaceId, :CreateUserUin, :CreateTime, :ModifyTime, :StartTime, :EndTime, :SkillIds, :ModelId, :ScheduleType, :UpdateUserUin, :MCPIds, :Timezone, :AlarmEnabled, :AlarmChannels, :Prompts, :Tags, :TimeZone
        extend Gem::Deprecate
        deprecate :Timezone, :none, 2026, 12
        deprecate :Timezone=, :none, 2026, 12

        def initialize(scheduledtaskid=nil, name=nil, prompt=nil, schedule=nil, status=nil, sessiontype=nil, analysisspaceid=nil, workspaceid=nil, createuseruin=nil, createtime=nil, modifytime=nil, starttime=nil, endtime=nil, skillids=nil, modelid=nil, scheduletype=nil, updateuseruin=nil, mcpids=nil, alarmenabled=nil, alarmchannels=nil, prompts=nil, tags=nil, timezone=nil)
          @ScheduledTaskId = scheduledtaskid
          @Name = name
          @Prompt = prompt
          @Schedule = schedule
          @Status = status
          @SessionType = sessiontype
          @AnalysisSpaceId = analysisspaceid
          @WorkspaceId = workspaceid
          @CreateUserUin = createuseruin
          @CreateTime = createtime
          @ModifyTime = modifytime
          @StartTime = starttime
          @EndTime = endtime
          @SkillIds = skillids
          @ModelId = modelid
          @ScheduleType = scheduletype
          @UpdateUserUin = updateuseruin
          @MCPIds = mcpids
          @AlarmEnabled = alarmenabled
          @AlarmChannels = alarmchannels
          @Prompts = prompts
          @Tags = tags
          @TimeZone = timezone
        end

        def deserialize(params)
          @ScheduledTaskId = params['ScheduledTaskId']
          @Name = params['Name']
          @Prompt = params['Prompt']
          @Schedule = params['Schedule']
          @Status = params['Status']
          @SessionType = params['SessionType']
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @WorkspaceId = params['WorkspaceId']
          @CreateUserUin = params['CreateUserUin']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @SkillIds = params['SkillIds']
          @ModelId = params['ModelId']
          @ScheduleType = params['ScheduleType']
          @UpdateUserUin = params['UpdateUserUin']
          @MCPIds = params['MCPIds']
          @AlarmEnabled = params['AlarmEnabled']
          @AlarmChannels = params['AlarmChannels']
          unless params['Prompts'].nil?
            @Prompts = []
            params['Prompts'].each do |i|
              scheduledtaskpromptblock_tmp = ScheduledTaskPromptBlock.new
              scheduledtaskpromptblock_tmp.deserialize(i)
              @Prompts << scheduledtaskpromptblock_tmp
            end
          end
          @Tags = params['Tags']
          @TimeZone = params['TimeZone']
        end
      end

      # 定时任务提示词中引用的文件
      class ScheduledTaskFile < TencentCloud::Common::AbstractModel
        # @param FileId: <p>文件标识，与 Prompt 中占位符 [file:FileId/Name] 的 FileId 一致；仅支持 [A-Za-z0-9._-]</p>
        # @type FileId: String
        # @param Name: <p>文件名，与 Prompt 中占位符 [file:FileId/Name] 的 Name 一致</p>
        # @type Name: String
        # @param CosUrl: <p>可下载的 COS 地址（允许携带签名），仅用于一次性写入沙箱</p>
        # @type CosUrl: String

        attr_accessor :FileId, :Name, :CosUrl

        def initialize(fileid=nil, name=nil, cosurl=nil)
          @FileId = fileid
          @Name = name
          @CosUrl = cosurl
        end

        def deserialize(params)
          @FileId = params['FileId']
          @Name = params['Name']
          @CosUrl = params['CosUrl']
        end
      end

      # 定时任务结构化提示词块（与 ChatDataClaw prompt[] 对齐）：文件类块的临时签名 URL 不可持久化，后端按 Name 与 Files 匹配存稳定引用、执行时现签
      class ScheduledTaskPromptBlock < TencentCloud::Common::AbstractModel
        # @param Type: 块类型：text / resource_link / image / resource（与对话 ChatDataClaw 一致；选表/选指标块暂不支持）
        # @type Type: String
        # @param Text: 文本内容（type=text 时必填非空）
        # @type Text: String
        # @param Uri: 资源 URI（resource_link 块必填；为临时签名 URL，后端按 Name 与 Files 匹配转存稳定引用、执行时现签；纯外链原样存储，失效风险由调用方自担）
        # @type Uri: String
        # @param Name: 资源名（原始文件名；resource_link/image 块与 Files.Name 匹配的关键键）
        # @type Name: String
        # @param Title: 展示标题（可空）
        # @type Title: String
        # @param MimeType: MIME 类型
        # @type MimeType: String
        # @param MetaJson: 前端 _meta 扁平结构的 JSON 字符串透传（含 base64 内嵌图片等；后端不解析、原样存储与回放）
        # @type MetaJson: String
        # @param CatalogSource: <p>选表块服务端字段：Catalog 来源（仅 uri=databuddy://table/... 有意义；仅供后端绑定分析空间，不透传 ACP）</p>
        # @type CatalogSource: String
        # @param ConnectionId: <p>选表块服务端字段：直连数据源连接 ID（与 CatalogSource 配套；仅供后端绑定分析空间，不透传 ACP）</p>
        # @type ConnectionId: String
        # @param ResourceId: <p>选指标块服务端字段：指标模型 ID（非表 uri 的 resource_link 块；仅供后端写入分析空间，不透传 ACP）</p>
        # @type ResourceId: String

        attr_accessor :Type, :Text, :Uri, :Name, :Title, :MimeType, :MetaJson, :CatalogSource, :ConnectionId, :ResourceId

        def initialize(type=nil, text=nil, uri=nil, name=nil, title=nil, mimetype=nil, metajson=nil, catalogsource=nil, connectionid=nil, resourceid=nil)
          @Type = type
          @Text = text
          @Uri = uri
          @Name = name
          @Title = title
          @MimeType = mimetype
          @MetaJson = metajson
          @CatalogSource = catalogsource
          @ConnectionId = connectionid
          @ResourceId = resourceid
        end

        def deserialize(params)
          @Type = params['Type']
          @Text = params['Text']
          @Uri = params['Uri']
          @Name = params['Name']
          @Title = params['Title']
          @MimeType = params['MimeType']
          @MetaJson = params['MetaJson']
          @CatalogSource = params['CatalogSource']
          @ConnectionId = params['ConnectionId']
          @ResourceId = params['ResourceId']
        end
      end

      # 计划调度时间配置
      class ScheduledTimeConfig < TencentCloud::Common::AbstractModel
        # @param ScheduledTimeZone: <p>调度时区，IANA 时区 ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduledTimeZone: String
        # @param StartTime: <p>调度生效开始时间</p><p>参数格式：毫秒时间戳（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>调度生效结束时间</p><p>参数格式：毫秒时间戳（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param CycleType: <p>周期类型</p><p>枚举值：</p><ul><li>DAY_CYCLE： 天</li><li>HOUR_CYCLE： 小时</li><li>MINUTE_CYCLE： 分钟</li><li>WEEK_CYCLE： 周</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CycleType: String
        # @param CycleNum: <p>周期步长</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CycleNum: Integer

        attr_accessor :ScheduledTimeZone, :StartTime, :EndTime, :CycleType, :CycleNum

        def initialize(scheduledtimezone=nil, starttime=nil, endtime=nil, cycletype=nil, cyclenum=nil)
          @ScheduledTimeZone = scheduledtimezone
          @StartTime = starttime
          @EndTime = endtime
          @CycleType = cycletype
          @CycleNum = cyclenum
        end

        def deserialize(params)
          @ScheduledTimeZone = params['ScheduledTimeZone']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @CycleType = params['CycleType']
          @CycleNum = params['CycleNum']
        end
      end

      # Schema信息
      class Schema < TencentCloud::Common::AbstractModel
        # @param Name: <p>schema名称</p>
        # @type Name: String
        # @param Comment: <p>描述。注意：此字段可能返回null，表示取不到有效值</p>
        # @type Comment: String
        # @param Properties: <p>属性。注意：此字段可能返回null，表示取不到有效值</p>
        # @type Properties: Array
        # @param Audit: <p>审计信息。注意：此字段可能返回null，表示取不到有效值</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param MetaOwner: <p>owner信息</p>
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param AssetGuid: <p>资产全局唯一ID，通过WedataAssetUIDUtils.generateUID生成</p>
        # @type AssetGuid: String
        # @param PermissionDetail: <p>当前用户对该schema的权限信息。注意：此字段可能返回null，请求中未开启FetchPermissions时不返回</p>
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: <p>标签信息列表。注意：此字段可能返回null，请求中未开启FetchTags时不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :Name, :Comment, :Properties, :Audit, :MetaOwner, :AssetGuid, :PermissionDetail, :Tags

        def initialize(name=nil, comment=nil, properties=nil, audit=nil, metaowner=nil, assetguid=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @Comment = comment
          @Properties = properties
          @Audit = audit
          @MetaOwner = metaowner
          @AssetGuid = assetguid
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @AssetGuid = params['AssetGuid']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # SearchAsset请求参数结构体
      class SearchAssetRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param MaxResults: <p>最大结果条数，默认30，可选30～50</p>
        # @type MaxResults: Integer
        # @param Keyword: <p>关键字</p>
        # @type Keyword: String
        # @param AssetTypes: <p>资产类型列表，类型参见ListEntityTypeMetas的返回</p>
        # @type AssetTypes: Array
        # @param PageToken: <p>分页token信息，取上一页返回NextPageToken</p>
        # @type PageToken: String
        # @param Owner: <p>按资产负责人检索</p><ul><li>my 我负责的(包含my时其他uin不生效)</li><li>uin 指定用户uin</li></ul>
        # @type Owner: Array
        # @param TagIds: <p>标签IDs，可通过 ListTags 获取</p>
        # @type TagIds: Array
        # @param TagValueIds: <p>标签值IDs，可通过 ListTags 获取</p>
        # @type TagValueIds: Array
        # @param ModifiedTime: <p>更新时间，13位时间戳</p>
        # @type ModifiedTime: String
        # @param CatalogNames: <p>数据目录列表</p>
        # @type CatalogNames: Array
        # @param WorkspacePaths: <p>工作空间路径筛选(非catalog类资产)</p>
        # @type WorkspacePaths: Array
        # @param EnableHybridSearch: <p>是否开启混合搜索</p>
        # @type EnableHybridSearch: Boolean
        # @param FieldTagIds: <p>字段标签ID列表（可选）。使用场景：根据字段上打的标签检索资产（表），返回包含该字段标签的资产。与 TagIds 的区别：TagIds 是表级标签过滤，FieldTagIds 是字段级标签过滤。规格要求：int64 数组，最多支持 20 个标签 ID 同时过滤。可通过 ListTags 获取</p>
        # @type FieldTagIds: Array
        # @param OrderBys: <p>排序，为空时默认按相关度倒排序</p><p>Name:<br>PopularityQuantity 热度</p><p>Direction:<br>Desc 降序<br>Asc 升序</p>
        # @type OrderBys: Array

        attr_accessor :WorkspaceId, :MaxResults, :Keyword, :AssetTypes, :PageToken, :Owner, :TagIds, :TagValueIds, :ModifiedTime, :CatalogNames, :WorkspacePaths, :EnableHybridSearch, :FieldTagIds, :OrderBys

        def initialize(workspaceid=nil, maxresults=nil, keyword=nil, assettypes=nil, pagetoken=nil, owner=nil, tagids=nil, tagvalueids=nil, modifiedtime=nil, catalognames=nil, workspacepaths=nil, enablehybridsearch=nil, fieldtagids=nil, orderbys=nil)
          @WorkspaceId = workspaceid
          @MaxResults = maxresults
          @Keyword = keyword
          @AssetTypes = assettypes
          @PageToken = pagetoken
          @Owner = owner
          @TagIds = tagids
          @TagValueIds = tagvalueids
          @ModifiedTime = modifiedtime
          @CatalogNames = catalognames
          @WorkspacePaths = workspacepaths
          @EnableHybridSearch = enablehybridsearch
          @FieldTagIds = fieldtagids
          @OrderBys = orderbys
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @MaxResults = params['MaxResults']
          @Keyword = params['Keyword']
          @AssetTypes = params['AssetTypes']
          @PageToken = params['PageToken']
          @Owner = params['Owner']
          @TagIds = params['TagIds']
          @TagValueIds = params['TagValueIds']
          @ModifiedTime = params['ModifiedTime']
          @CatalogNames = params['CatalogNames']
          @WorkspacePaths = params['WorkspacePaths']
          @EnableHybridSearch = params['EnableHybridSearch']
          @FieldTagIds = params['FieldTagIds']
          unless params['OrderBys'].nil?
            @OrderBys = []
            params['OrderBys'].each do |i|
              orderby_tmp = OrderBy.new
              orderby_tmp.deserialize(i)
              @OrderBys << orderby_tmp
            end
          end
        end
      end

      # SearchAsset返回参数结构体
      class SearchAssetResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.SearchAssetRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = SearchAssetRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 统一搜索出参
      class SearchAssetRsp < TencentCloud::Common::AbstractModel
        # @param Items: 结果列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Items: Array
        # @param NextPageToken: 分页token，不为空时表示还有下一页数据，作为参数PageToken传递
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NextPageToken: String

        attr_accessor :Items, :NextPageToken

        def initialize(items=nil, nextpagetoken=nil)
          @Items = items
          @NextPageToken = nextpagetoken
        end

        def deserialize(params)
          unless params['Items'].nil?
            @Items = []
            params['Items'].each do |i|
              searchresult_tmp = SearchResult.new
              searchresult_tmp.deserialize(i)
              @Items << searchresult_tmp
            end
          end
          @NextPageToken = params['NextPageToken']
        end
      end

      # 统一搜索返回结果
      class SearchResult < TencentCloud::Common::AbstractModel
        # @param FullName: <p>资产全名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullName: String
        # @param AssetGuid: <p>资产全局ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetGuid: String
        # @param AssetId: <p>各资产类别下的唯一ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetId: String
        # @param AssetName: <p>资产名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetName: String
        # @param AssetType: <p>资产类型，参见ListEntityTypeMetas返回的EntityType</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AssetType: String
        # @param UserActivityInfo: <p>用户活动</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserActivityInfo: :class:`Tencentcloud::Databuddy.v20260715.models.UserActivityInfo`
        # @param Popularity: <p>热度，值范围：[1,2,3,4]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Popularity: String
        # @param Tags: <p>资产标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param Owner: <p>责任人</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: :class:`Tencentcloud::Databuddy.v20260715.models.Owner`
        # @param ModifiedTime: <p>最近更新时间，毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ModifiedTime: String
        # @param Comment: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param WorkspaceFolderPath: <p>工作空间文件夹路径（废弃）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceFolderPath: String
        # @param Highlighting: <p>高亮(废弃)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Highlighting: Array
        # @param Properties: <p>各类资产扩展信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param WorkspacePath: <p>工作空间文件夹路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspacePath: String
        # @param FieldInfo: <p>字段信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FieldInfo: Array
        # @param SignalLevel: <p>废弃</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SignalLevel: String
        # @param PopularityQuantity: <p>热度值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PopularityQuantity: String
        # @param HighlightingInfo: <p>高亮</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HighlightingInfo: :class:`Tencentcloud::Databuddy.v20260715.models.HighlightingInfo`
        # @param FieldTags: <p>字段标签列表，返回资产下所有字段上打的标签信息，用于展示字段级标签；每项包含 LabelId、LabelName、LabelType、FieldName、FieldType</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FieldTags: Array
        # @param Aliases: <p>资产别名列表。使用场景：仅指标、语义模型等业务资产支持多别名，其他资产类型返回空列表。前端可选择在资产名后面以【别名1、别名2】的形式展示</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Aliases: Array
        # @param CatalogSource: <p>资产元数据来源。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。仅catalog类资产（CATALOG/SCHEMA/TABLE/VIEW/MODEL/VOLUME/FUNCTION/TABLE_COLUMN）返回该字段，非catalog类资产该字段为空字符串。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogSource: String

        attr_accessor :FullName, :AssetGuid, :AssetId, :AssetName, :AssetType, :UserActivityInfo, :Popularity, :Tags, :Owner, :ModifiedTime, :Comment, :WorkspaceId, :WorkspaceFolderPath, :Highlighting, :Properties, :WorkspacePath, :FieldInfo, :SignalLevel, :PopularityQuantity, :HighlightingInfo, :FieldTags, :Aliases, :CatalogSource

        def initialize(fullname=nil, assetguid=nil, assetid=nil, assetname=nil, assettype=nil, useractivityinfo=nil, popularity=nil, tags=nil, owner=nil, modifiedtime=nil, comment=nil, workspaceid=nil, workspacefolderpath=nil, highlighting=nil, properties=nil, workspacepath=nil, fieldinfo=nil, signallevel=nil, popularityquantity=nil, highlightinginfo=nil, fieldtags=nil, aliases=nil, catalogsource=nil)
          @FullName = fullname
          @AssetGuid = assetguid
          @AssetId = assetid
          @AssetName = assetname
          @AssetType = assettype
          @UserActivityInfo = useractivityinfo
          @Popularity = popularity
          @Tags = tags
          @Owner = owner
          @ModifiedTime = modifiedtime
          @Comment = comment
          @WorkspaceId = workspaceid
          @WorkspaceFolderPath = workspacefolderpath
          @Highlighting = highlighting
          @Properties = properties
          @WorkspacePath = workspacepath
          @FieldInfo = fieldinfo
          @SignalLevel = signallevel
          @PopularityQuantity = popularityquantity
          @HighlightingInfo = highlightinginfo
          @FieldTags = fieldtags
          @Aliases = aliases
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @FullName = params['FullName']
          @AssetGuid = params['AssetGuid']
          @AssetId = params['AssetId']
          @AssetName = params['AssetName']
          @AssetType = params['AssetType']
          unless params['UserActivityInfo'].nil?
            @UserActivityInfo = UserActivityInfo.new
            @UserActivityInfo.deserialize(params['UserActivityInfo'])
          end
          @Popularity = params['Popularity']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              taginfo_tmp = TagInfo.new
              taginfo_tmp.deserialize(i)
              @Tags << taginfo_tmp
            end
          end
          unless params['Owner'].nil?
            @Owner = Owner.new
            @Owner.deserialize(params['Owner'])
          end
          @ModifiedTime = params['ModifiedTime']
          @Comment = params['Comment']
          @WorkspaceId = params['WorkspaceId']
          @WorkspaceFolderPath = params['WorkspaceFolderPath']
          unless params['Highlighting'].nil?
            @Highlighting = []
            params['Highlighting'].each do |i|
              highlighting_tmp = Highlighting.new
              highlighting_tmp.deserialize(i)
              @Highlighting << highlighting_tmp
            end
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          @WorkspacePath = params['WorkspacePath']
          unless params['FieldInfo'].nil?
            @FieldInfo = []
            params['FieldInfo'].each do |i|
              fieldinfo_tmp = FieldInfo.new
              fieldinfo_tmp.deserialize(i)
              @FieldInfo << fieldinfo_tmp
            end
          end
          @SignalLevel = params['SignalLevel']
          @PopularityQuantity = params['PopularityQuantity']
          unless params['HighlightingInfo'].nil?
            @HighlightingInfo = HighlightingInfo.new
            @HighlightingInfo.deserialize(params['HighlightingInfo'])
          end
          unless params['FieldTags'].nil?
            @FieldTags = []
            params['FieldTags'].each do |i|
              fieldtaginfo_tmp = FieldTagInfo.new
              fieldtaginfo_tmp.deserialize(i)
              @FieldTags << fieldtaginfo_tmp
            end
          end
          @Aliases = params['Aliases']
          @CatalogSource = params['CatalogSource']
        end
      end

      # 语义模型
      class SemanticModelVO < TencentCloud::Common::AbstractModel
        # @param Id: ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 标识
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Label: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String
        # @param MetadataStatus: 元数据状态: 3-草稿 1-已发布 2-已下线
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetadataStatus: Integer
        # @param OwnerId: 负责人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerId: String
        # @param OwnerName: 负责人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerName: String
        # @param RelatedMetricIdList: 关联指标ID列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedMetricIdList: Array
        # @param RelatedMetricList: 关联指标列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedMetricList: Array
        # @param MainNode: 主节点
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MainNode: :class:`Tencentcloud::Databuddy.v20260715.models.SourceVO`
        # @param NodeTree: 节点树
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeTree: :class:`Tencentcloud::Databuddy.v20260715.models.NodeTreeVO`
        # @param PublishUserId: 发布人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishUserId: String
        # @param PublishUserName: 发布人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishUserName: String
        # @param PublishTime: 发布时间（毫秒时间戳）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PublishTime: String
        # @param TenantId: 应用ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TenantId: String
        # @param OwnerUserId: 主账号ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserId: String
        # @param UserId: 子账号ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserId: String
        # @param UniqueId: 唯一ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UniqueId: String
        # @param PermissionStatus: 读写权限: 0-只读 1-可读写
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PermissionStatus: Integer
        # @param TableList: 表列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableList: Array
        # @param YamlId: YAML ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type YamlId: String
        # @param CreateSourceType: 创建来源类型: 0-表单创建 1-YAML创建
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateSourceType: Integer
        # @param CreateUserId: 创建人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserId: String
        # @param CreateUserName: 创建人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserName: String
        # @param CreateTime: 创建时间（毫秒时间戳）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateUserId: 更新人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateUserId: String
        # @param UpdateUserName: 更新人
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateUserName: String
        # @param UpdateTime: 更新时间（毫秒时间戳）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param WorkspaceId: 工作空间ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param WorkspaceName: 工作空间名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceName: String
        # @param CatalogId: 目录ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogId: String
        # @param CatalogName: 目录名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogName: String
        # @param PermissionPoints: 权限点列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PermissionPoints: Array
        # @param RelatedDimensionList: 关联维度列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedDimensionList: Array
        # @param Tags: 标签列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param LogicalViewList: 逻辑视图列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewList: Array
        # @param CatalogSource: <p>目录来源：TCC / SETATS；直连场景为空串</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CatalogSource: String
        # @param DatasourceType: 主表数据源类型：主表直连时为主表数据源类型（如 MYSQL / DORIS）；主表为逻辑视图时取主逻辑视图的数据源类型；平台接入（METALAKE / SETATS）或无主表时为空串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasourceType: String

        attr_accessor :Id, :Name, :Description, :Label, :MetadataStatus, :OwnerId, :OwnerName, :RelatedMetricIdList, :RelatedMetricList, :MainNode, :NodeTree, :PublishUserId, :PublishUserName, :PublishTime, :TenantId, :OwnerUserId, :UserId, :UniqueId, :PermissionStatus, :TableList, :YamlId, :CreateSourceType, :CreateUserId, :CreateUserName, :CreateTime, :UpdateUserId, :UpdateUserName, :UpdateTime, :WorkspaceId, :WorkspaceName, :CatalogId, :CatalogName, :PermissionPoints, :RelatedDimensionList, :Tags, :LogicalViewList, :CatalogSource, :DatasourceType

        def initialize(id=nil, name=nil, description=nil, label=nil, metadatastatus=nil, ownerid=nil, ownername=nil, relatedmetricidlist=nil, relatedmetriclist=nil, mainnode=nil, nodetree=nil, publishuserid=nil, publishusername=nil, publishtime=nil, tenantid=nil, owneruserid=nil, userid=nil, uniqueid=nil, permissionstatus=nil, tablelist=nil, yamlid=nil, createsourcetype=nil, createuserid=nil, createusername=nil, createtime=nil, updateuserid=nil, updateusername=nil, updatetime=nil, workspaceid=nil, workspacename=nil, catalogid=nil, catalogname=nil, permissionpoints=nil, relateddimensionlist=nil, tags=nil, logicalviewlist=nil, catalogsource=nil, datasourcetype=nil)
          @Id = id
          @Name = name
          @Description = description
          @Label = label
          @MetadataStatus = metadatastatus
          @OwnerId = ownerid
          @OwnerName = ownername
          @RelatedMetricIdList = relatedmetricidlist
          @RelatedMetricList = relatedmetriclist
          @MainNode = mainnode
          @NodeTree = nodetree
          @PublishUserId = publishuserid
          @PublishUserName = publishusername
          @PublishTime = publishtime
          @TenantId = tenantid
          @OwnerUserId = owneruserid
          @UserId = userid
          @UniqueId = uniqueid
          @PermissionStatus = permissionstatus
          @TableList = tablelist
          @YamlId = yamlid
          @CreateSourceType = createsourcetype
          @CreateUserId = createuserid
          @CreateUserName = createusername
          @CreateTime = createtime
          @UpdateUserId = updateuserid
          @UpdateUserName = updateusername
          @UpdateTime = updatetime
          @WorkspaceId = workspaceid
          @WorkspaceName = workspacename
          @CatalogId = catalogid
          @CatalogName = catalogname
          @PermissionPoints = permissionpoints
          @RelatedDimensionList = relateddimensionlist
          @Tags = tags
          @LogicalViewList = logicalviewlist
          @CatalogSource = catalogsource
          @DatasourceType = datasourcetype
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Description = params['Description']
          @Label = params['Label']
          @MetadataStatus = params['MetadataStatus']
          @OwnerId = params['OwnerId']
          @OwnerName = params['OwnerName']
          @RelatedMetricIdList = params['RelatedMetricIdList']
          unless params['RelatedMetricList'].nil?
            @RelatedMetricList = []
            params['RelatedMetricList'].each do |i|
              simplemetricvo_tmp = SimpleMetricVO.new
              simplemetricvo_tmp.deserialize(i)
              @RelatedMetricList << simplemetricvo_tmp
            end
          end
          unless params['MainNode'].nil?
            @MainNode = SourceVO.new
            @MainNode.deserialize(params['MainNode'])
          end
          unless params['NodeTree'].nil?
            @NodeTree = NodeTreeVO.new
            @NodeTree.deserialize(params['NodeTree'])
          end
          @PublishUserId = params['PublishUserId']
          @PublishUserName = params['PublishUserName']
          @PublishTime = params['PublishTime']
          @TenantId = params['TenantId']
          @OwnerUserId = params['OwnerUserId']
          @UserId = params['UserId']
          @UniqueId = params['UniqueId']
          @PermissionStatus = params['PermissionStatus']
          unless params['TableList'].nil?
            @TableList = []
            params['TableList'].each do |i|
              sourcevo_tmp = SourceVO.new
              sourcevo_tmp.deserialize(i)
              @TableList << sourcevo_tmp
            end
          end
          @YamlId = params['YamlId']
          @CreateSourceType = params['CreateSourceType']
          @CreateUserId = params['CreateUserId']
          @CreateUserName = params['CreateUserName']
          @CreateTime = params['CreateTime']
          @UpdateUserId = params['UpdateUserId']
          @UpdateUserName = params['UpdateUserName']
          @UpdateTime = params['UpdateTime']
          @WorkspaceId = params['WorkspaceId']
          @WorkspaceName = params['WorkspaceName']
          @CatalogId = params['CatalogId']
          @CatalogName = params['CatalogName']
          @PermissionPoints = params['PermissionPoints']
          unless params['RelatedDimensionList'].nil?
            @RelatedDimensionList = []
            params['RelatedDimensionList'].each do |i|
              simpledimensionvo_tmp = SimpleDimensionVO.new
              simpledimensionvo_tmp.deserialize(i)
              @RelatedDimensionList << simpledimensionvo_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tagrefvo_tmp = TagRefVO.new
              tagrefvo_tmp.deserialize(i)
              @Tags << tagrefvo_tmp
            end
          end
          unless params['LogicalViewList'].nil?
            @LogicalViewList = []
            params['LogicalViewList'].each do |i|
              simplelogicalviewvo_tmp = SimpleLogicalViewVO.new
              simplelogicalviewvo_tmp.deserialize(i)
              @LogicalViewList << simplelogicalviewvo_tmp
            end
          end
          @CatalogSource = params['CatalogSource']
          @DatasourceType = params['DatasourceType']
        end
      end

      # Force级联下线时因无权限等原因被跳过下线的对象明细（design §3.6）
      class SemanticSkippedOfflineItem < TencentCloud::Common::AbstractModel
        # @param ItemType: <p>对象类型：METRIC / MODEL / DIMENSION / ENTITY</p>
        # @type ItemType: String
        # @param ItemId: <p>对象ID</p>
        # @type ItemId: Integer
        # @param ItemName: <p>对象名称（label优先，name兜底），用于前端展示</p>
        # @type ItemName: String
        # @param Reason: <p>跳过原因（如「当前用户没有该指标的Manage权限，已跳过下线」），面向前端提示的可读文案</p>
        # @type Reason: String

        attr_accessor :ItemType, :ItemId, :ItemName, :Reason

        def initialize(itemtype=nil, itemid=nil, itemname=nil, reason=nil)
          @ItemType = itemtype
          @ItemId = itemid
          @ItemName = itemname
          @Reason = reason
        end

        def deserialize(params)
          @ItemType = params['ItemType']
          @ItemId = params['ItemId']
          @ItemName = params['ItemName']
          @Reason = params['Reason']
        end
      end

      # 会话任务状态单条结果
      class SessionStatusItem < TencentCloud::Common::AbstractModel
        # @param SessionId: 对话 Session ID
        # @type SessionId: String
        # @param RuntimeId: 沙箱 Runtime ID
        # @type RuntimeId: String
        # @param TaskStatus: 任务运行状态: planning/working/pending/completed/failed
        # @type TaskStatus: String

        attr_accessor :SessionId, :RuntimeId, :TaskStatus

        def initialize(sessionid=nil, runtimeid=nil, taskstatus=nil)
          @SessionId = sessionid
          @RuntimeId = runtimeid
          @TaskStatus = taskstatus
        end

        def deserialize(params)
          @SessionId = params['SessionId']
          @RuntimeId = params['RuntimeId']
          @TaskStatus = params['TaskStatus']
        end
      end

      # 查询会话任务状态的单条查询项
      class SessionStatusQueryItem < TencentCloud::Common::AbstractModel
        # @param RuntimeId: 沙箱 Runtime ID
        # @type RuntimeId: String
        # @param SessionId: 对话 Session ID
        # @type SessionId: String

        attr_accessor :RuntimeId, :SessionId

        def initialize(runtimeid=nil, sessionid=nil)
          @RuntimeId = runtimeid
          @SessionId = sessionid
        end

        def deserialize(params)
          @RuntimeId = params['RuntimeId']
          @SessionId = params['SessionId']
        end
      end

      # 维度简要信息
      class SimpleDimensionVO < TencentCloud::Common::AbstractModel
        # @param Id: <p>维度ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: <p>维度标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Label: <p>维度标签</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String
        # @param Type: <p>维度类型: 0-普通维度 1-时间维度 2-字典维度</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param Description: <p>维度描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param ColName: <p>维度字段名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColName: String
        # @param TypeParam: <p>维度参数JSON</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TypeParam: :class:`Tencentcloud::Databuddy.v20260715.models.DimensionTypeParamVO`
        # @param DictCodeId: <p>字典编码ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DictCodeId: String
        # @param SourceId: <p>来源ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceId: String
        # @param Source: <p>来源表信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: :class:`Tencentcloud::Databuddy.v20260715.models.SourceVO`
        # @param OwnerId: <p>负责人ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerId: String
        # @param Owner: <p>负责人名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Owner: String
        # @param UpdateTime: <p>更新时间（毫秒时间戳）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param LogicalViewId: <p>逻辑视图ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewId: String
        # @param LogicalViewName: <p>逻辑视图名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewName: String
        # @param SourceCategory: <p>来源类型: 0-数据表 1-逻辑视图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceCategory: Integer
        # @param HasColumnPermission: <p>是否有该维度的查询权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasColumnPermission: Boolean
        # @param SourceList: 维度关联的全部来源字段（指标详情/模型详情的维度展示用），物理表和逻辑视图均支持多个、可混合
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceList: Array
        # @param SourceCount: 关联来源数量（= SourceList 长度，单来源维度为 1）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceCount: Integer

        attr_accessor :Id, :Name, :Label, :Type, :Description, :ColName, :TypeParam, :DictCodeId, :SourceId, :Source, :OwnerId, :Owner, :UpdateTime, :LogicalViewId, :LogicalViewName, :SourceCategory, :HasColumnPermission, :SourceList, :SourceCount

        def initialize(id=nil, name=nil, label=nil, type=nil, description=nil, colname=nil, typeparam=nil, dictcodeid=nil, sourceid=nil, source=nil, ownerid=nil, owner=nil, updatetime=nil, logicalviewid=nil, logicalviewname=nil, sourcecategory=nil, hascolumnpermission=nil, sourcelist=nil, sourcecount=nil)
          @Id = id
          @Name = name
          @Label = label
          @Type = type
          @Description = description
          @ColName = colname
          @TypeParam = typeparam
          @DictCodeId = dictcodeid
          @SourceId = sourceid
          @Source = source
          @OwnerId = ownerid
          @Owner = owner
          @UpdateTime = updatetime
          @LogicalViewId = logicalviewid
          @LogicalViewName = logicalviewname
          @SourceCategory = sourcecategory
          @HasColumnPermission = hascolumnpermission
          @SourceList = sourcelist
          @SourceCount = sourcecount
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Label = params['Label']
          @Type = params['Type']
          @Description = params['Description']
          @ColName = params['ColName']
          unless params['TypeParam'].nil?
            @TypeParam = DimensionTypeParamVO.new
            @TypeParam.deserialize(params['TypeParam'])
          end
          @DictCodeId = params['DictCodeId']
          @SourceId = params['SourceId']
          unless params['Source'].nil?
            @Source = SourceVO.new
            @Source.deserialize(params['Source'])
          end
          @OwnerId = params['OwnerId']
          @Owner = params['Owner']
          @UpdateTime = params['UpdateTime']
          @LogicalViewId = params['LogicalViewId']
          @LogicalViewName = params['LogicalViewName']
          @SourceCategory = params['SourceCategory']
          @HasColumnPermission = params['HasColumnPermission']
          unless params['SourceList'].nil?
            @SourceList = []
            params['SourceList'].each do |i|
              dimensionsourcevo_tmp = DimensionSourceVO.new
              dimensionsourcevo_tmp.deserialize(i)
              @SourceList << dimensionsourcevo_tmp
            end
          end
          @SourceCount = params['SourceCount']
        end
      end

      # 简要逻辑视图信息
      class SimpleLogicalViewVO < TencentCloud::Common::AbstractModel
        # @param Id: <p>逻辑视图ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: <p>逻辑视图名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Description: <p>逻辑视图描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String

        attr_accessor :Id, :Name, :Description

        def initialize(id=nil, name=nil, description=nil)
          @Id = id
          @Name = name
          @Description = description
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Description = params['Description']
        end
      end

      # 简要指标
      class SimpleMetricVO < TencentCloud::Common::AbstractModel
        # @param Id: 指标ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Id: String
        # @param Name: 指标英文名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Label: 指标标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String
        # @param Description: 指标业务口径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param CalculateDescription: 指标技术口径
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CalculateDescription: String
        # @param Note: 指标备注
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Note: String
        # @param MetricLevel: 指标等级: 0-未定义 1-T1 2-T2 3-T3
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricLevel: Integer
        # @param Type: 指标类型: 0-简单指标 1-派生指标 2-转化指标 3-比例指标 4-累积指标等
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param DevelopOwnerId: 技术负责人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DevelopOwnerId: String
        # @param DevelopOwnerName: 技术负责人名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DevelopOwnerName: String
        # @param BusinessOwnerId: 业务负责人ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessOwnerId: String
        # @param BusinessOwnerName: 业务负责人名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BusinessOwnerName: String
        # @param MetadataStatus: 元数据状态: 3-草稿 1-已发布 2-已下线
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetadataStatus: Integer
        # @param Index: 指标首字母索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Index: String
        # @param OffsetWindow: 偏移窗口
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OffsetWindow: :class:`Tencentcloud::Databuddy.v20260715.models.OffsetWindowVO`
        # @param Filter: 指标过滤条件
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Filter: String
        # @param SourceId: 来源ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceId: String
        # @param RelatedSourceIdList: 依赖指标SourceId列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedSourceIdList: Array
        # @param LogicalViewId: <p>逻辑视图 ID（与 SourceId 二选一，SourceCategory=1 时有值）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogicalViewId: String
        # @param SourceCategory: <p>来源类型：0-数据源表 1-逻辑视图</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceCategory: Integer
        # @param RelatedLogicalViewIdList: <p>依赖的简单指标的 LogicalViewId 列表（仅衍生指标有值，与 RelatedSourceIdList 互补：衍生指标可同时依赖数据表指标和逻辑视图指标，前端需两个列表都读取才能拿到完整的依赖来源集合）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RelatedLogicalViewIdList: Array

        attr_accessor :Id, :Name, :Label, :Description, :CalculateDescription, :Note, :MetricLevel, :Type, :DevelopOwnerId, :DevelopOwnerName, :BusinessOwnerId, :BusinessOwnerName, :MetadataStatus, :Index, :OffsetWindow, :Filter, :SourceId, :RelatedSourceIdList, :LogicalViewId, :SourceCategory, :RelatedLogicalViewIdList

        def initialize(id=nil, name=nil, label=nil, description=nil, calculatedescription=nil, note=nil, metriclevel=nil, type=nil, developownerid=nil, developownername=nil, businessownerid=nil, businessownername=nil, metadatastatus=nil, index=nil, offsetwindow=nil, filter=nil, sourceid=nil, relatedsourceidlist=nil, logicalviewid=nil, sourcecategory=nil, relatedlogicalviewidlist=nil)
          @Id = id
          @Name = name
          @Label = label
          @Description = description
          @CalculateDescription = calculatedescription
          @Note = note
          @MetricLevel = metriclevel
          @Type = type
          @DevelopOwnerId = developownerid
          @DevelopOwnerName = developownername
          @BusinessOwnerId = businessownerid
          @BusinessOwnerName = businessownername
          @MetadataStatus = metadatastatus
          @Index = index
          @OffsetWindow = offsetwindow
          @Filter = filter
          @SourceId = sourceid
          @RelatedSourceIdList = relatedsourceidlist
          @LogicalViewId = logicalviewid
          @SourceCategory = sourcecategory
          @RelatedLogicalViewIdList = relatedlogicalviewidlist
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @Label = params['Label']
          @Description = params['Description']
          @CalculateDescription = params['CalculateDescription']
          @Note = params['Note']
          @MetricLevel = params['MetricLevel']
          @Type = params['Type']
          @DevelopOwnerId = params['DevelopOwnerId']
          @DevelopOwnerName = params['DevelopOwnerName']
          @BusinessOwnerId = params['BusinessOwnerId']
          @BusinessOwnerName = params['BusinessOwnerName']
          @MetadataStatus = params['MetadataStatus']
          @Index = params['Index']
          unless params['OffsetWindow'].nil?
            @OffsetWindow = OffsetWindowVO.new
            @OffsetWindow.deserialize(params['OffsetWindow'])
          end
          @Filter = params['Filter']
          @SourceId = params['SourceId']
          @RelatedSourceIdList = params['RelatedSourceIdList']
          @LogicalViewId = params['LogicalViewId']
          @SourceCategory = params['SourceCategory']
          @RelatedLogicalViewIdList = params['RelatedLogicalViewIdList']
        end
      end

      # 单字段分区
      class SingleFieldPartitioning < TencentCloud::Common::AbstractModel
        # @param FieldName: 分区字段
        # @type FieldName: String

        attr_accessor :FieldName

        def initialize(fieldname=nil)
          @FieldName = fieldname
        end

        def deserialize(params)
          @FieldName = params['FieldName']
        end
      end

      # 数据源
      class SourceVO < TencentCloud::Common::AbstractModel
        # @param Id: <p>ID</p>
        # @type Id: String
        # @param CatalogName: <p>目录名</p>
        # @type CatalogName: String
        # @param DatabaseName: <p>库名</p>
        # @type DatabaseName: String
        # @param TableName: <p>表名</p>
        # @type TableName: String
        # @param DatasourceId: <p>数据源 ID</p>
        # @type DatasourceId: String
        # @param TableType: <p>表类型。直连（AccessType=1）：数据源 ConnectionType（MYSQL / DORIS / ...）；非直连（AccessType=2）：TCC / SETATS</p>
        # @type TableType: String
        # @param AccessType: <p>接入类型：1=DIRECT（直连数据源）2=PLATFORM（非直连 / 平台接入）</p>
        # @type AccessType: Integer
        # @param DatasourceName: <p>数据源名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DatasourceName: String

        attr_accessor :Id, :CatalogName, :DatabaseName, :TableName, :DatasourceId, :TableType, :AccessType, :DatasourceName

        def initialize(id=nil, catalogname=nil, databasename=nil, tablename=nil, datasourceid=nil, tabletype=nil, accesstype=nil, datasourcename=nil)
          @Id = id
          @CatalogName = catalogname
          @DatabaseName = databasename
          @TableName = tablename
          @DatasourceId = datasourceid
          @TableType = tabletype
          @AccessType = accesstype
          @DatasourceName = datasourcename
        end

        def deserialize(params)
          @Id = params['Id']
          @CatalogName = params['CatalogName']
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
          @DatasourceId = params['DatasourceId']
          @TableType = params['TableType']
          @AccessType = params['AccessType']
          @DatasourceName = params['DatasourceName']
        end
      end

      # git检出规则
      class SparseCheckoutConfig < TencentCloud::Common::AbstractModel
        # @param Enabled: <p>是否启用稀疏检出</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enabled: Boolean
        # @param ConeMode: <p>是否使用 cone 模式（推荐 true，按目录匹配更高效）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConeMode: Boolean
        # @param Patterns: <p>稀疏检出路径列表（如 [&quot;src/module-a/&quot;, &quot;docs/&quot;]）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Patterns: Array

        attr_accessor :Enabled, :ConeMode, :Patterns

        def initialize(enabled=nil, conemode=nil, patterns=nil)
          @Enabled = enabled
          @ConeMode = conemode
          @Patterns = patterns
        end

        def deserialize(params)
          @Enabled = params['Enabled']
          @ConeMode = params['ConeMode']
          @Patterns = params['Patterns']
        end
      end

      # 用户基础展示信息
      class StandardUserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: 用户UIN
        # @type UserUin: String
        # @param UserName: 用户名
        # @type UserName: String
        # @param Nickname: 昵称
        # @type Nickname: String
        # @param UserTag: 0: 普通用户 1: entraId用户
        # @type UserTag: String

        attr_accessor :UserUin, :UserName, :Nickname, :UserTag

        def initialize(useruin=nil, username=nil, nickname=nil, usertag=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @UserTag = usertag
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          @UserTag = params['UserTag']
        end
      end

      # StartCompute请求参数结构体
      class StartComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间 ID
        # @type WorkspaceId: String
        # @param ComputeResourceId: 计算资源 ID，可通过 ListComputes 接口获取（返回字段 Items[].BasicInfo.ResourceId）。替代已废弃的 ResourceId；过渡期 ComputeResourceId 与 ResourceId 至少传一个，同时传时必须一致
        # @type ComputeResourceId: String

        attr_accessor :WorkspaceId, :ComputeResourceId

        def initialize(workspaceid=nil, computeresourceid=nil)
          @WorkspaceId = workspaceid
          @ComputeResourceId = computeresourceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ComputeResourceId = params['ComputeResourceId']
        end
      end

      # StartCompute返回参数结构体
      class StartComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 启动计算资源返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.StartComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = StartComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 启动计算资源返回结果
      class StartComputeRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # StopCompute请求参数结构体
      class StopComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间 ID
        # @type WorkspaceId: String
        # @param ComputeResourceId: 计算资源 ID，可通过 ListComputes 接口获取（返回字段 Items[].BasicInfo.ResourceId）。替代已废弃的 ResourceId；过渡期 ComputeResourceId 与 ResourceId 至少传一个，同时传时必须一致
        # @type ComputeResourceId: String

        attr_accessor :WorkspaceId, :ComputeResourceId

        def initialize(workspaceid=nil, computeresourceid=nil)
          @WorkspaceId = workspaceid
          @ComputeResourceId = computeresourceid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ComputeResourceId = params['ComputeResourceId']
        end
      end

      # StopCompute返回参数结构体
      class StopComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 停止计算资源返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.StopComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = StopComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 停止计算资源返回结果
      class StopComputeRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 表信息
      class TableInfo < TencentCloud::Common::AbstractModel
        # @param Name: 表名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Comment: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Columns: 字段信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param Properties: 属性值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param Partitioning: 分区
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Partitioning: Array
        # @param Indexes: 索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Indexes: Array
        # @param Audit: 编辑者
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param TableFormat: 表版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableFormat: String
        # @param MetaOwner: owner信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param AssetGuid: 资产全局唯一ID
        # @type AssetGuid: String
        # @param FilesCount: 总文件数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FilesCount: String
        # @param FilesSize: 总数据量大小
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FilesSize: String
        # @param TableType: 表类型

        # - Managed 内部
        # - External 外部
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TableType: String
        # @param FeatureTableType: 特征表类型：Online-在线表 Offline-离线表 空字符串-非特征表
        # @type FeatureTableType: String
        # @param FeatureTableDetail: 特征表详细信息，仅当FeatureTableType不为空时有值
        # @type FeatureTableDetail: :class:`Tencentcloud::Databuddy.v20260715.models.FeatureTableDetail`
        # @param PermissionDetail: 当前用户对该实体的权限信息
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: 表级标签列表，仅当请求中FetchOption.FetchTags=true时返回，默认不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :Name, :Comment, :Columns, :Properties, :Partitioning, :Indexes, :Audit, :TableFormat, :MetaOwner, :AssetGuid, :FilesCount, :FilesSize, :TableType, :FeatureTableType, :FeatureTableDetail, :PermissionDetail, :Tags

        def initialize(name=nil, comment=nil, columns=nil, properties=nil, partitioning=nil, indexes=nil, audit=nil, tableformat=nil, metaowner=nil, assetguid=nil, filescount=nil, filessize=nil, tabletype=nil, featuretabletype=nil, featuretabledetail=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @Comment = comment
          @Columns = columns
          @Properties = properties
          @Partitioning = partitioning
          @Indexes = indexes
          @Audit = audit
          @TableFormat = tableformat
          @MetaOwner = metaowner
          @AssetGuid = assetguid
          @FilesCount = filescount
          @FilesSize = filessize
          @TableType = tabletype
          @FeatureTableType = featuretabletype
          @FeatureTableDetail = featuretabledetail
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              columninfo_tmp = ColumnInfo.new
              columninfo_tmp.deserialize(i)
              @Columns << columninfo_tmp
            end
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Partitioning'].nil?
            @Partitioning = []
            params['Partitioning'].each do |i|
              partitioning_tmp = Partitioning.new
              partitioning_tmp.deserialize(i)
              @Partitioning << partitioning_tmp
            end
          end
          unless params['Indexes'].nil?
            @Indexes = []
            params['Indexes'].each do |i|
              index_tmp = Index.new
              index_tmp.deserialize(i)
              @Indexes << index_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          @TableFormat = params['TableFormat']
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @AssetGuid = params['AssetGuid']
          @FilesCount = params['FilesCount']
          @FilesSize = params['FilesSize']
          @TableType = params['TableType']
          @FeatureTableType = params['FeatureTableType']
          unless params['FeatureTableDetail'].nil?
            @FeatureTableDetail = FeatureTableDetail.new
            @FeatureTableDetail.deserialize(params['FeatureTableDetail'])
          end
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # 标签
      class Tag < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: 值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: String
        # @param Type: 标签类型，参考 LabelType 枚举：0=未知，1=治理标签，2=自定义标签，3=属性标签，4=脱敏标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer

        attr_accessor :Name, :Value, :Type

        def initialize(name=nil, value=nil, type=nil)
          @Name = name
          @Value = value
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Value = params['Value']
          @Type = params['Type']
        end
      end

      # 创建标签的单个结果（CreateTags 返回的 Tags[] 元素）
      class TagIdRelation < TencentCloud::Common::AbstractModel
        # @param TagId: 创建的标签ID
        # @type TagId: String
        # @param TagValueIds: 该标签下创建的标签值ID列表
        # @type TagValueIds: Array

        attr_accessor :TagId, :TagValueIds

        def initialize(tagid=nil, tagvalueids=nil)
          @TagId = tagid
          @TagValueIds = tagvalueids
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagValueIds = params['TagValueIds']
        end
      end

      # 标签信息，入参时用于指定打标标签，出参时返回资产已打的标签（入参+出参共用）
      class TagInfo < TencentCloud::Common::AbstractModel
        # @param LabelId: 标签ID（入参必填）
        # @type LabelId: String
        # @param LabelName: 标签名称（入参必填）
        # @type LabelName: String
        # @param Type: <p>标签类型（入参必填）</p><p>枚举值：</p><ul><li>1：GOVERNANCE_LABEL：治理标签（标签管理页手动创建）</li><li>2：CUSTOM_LABEL：自定义标签（打标时自动创建）</li><li>3：PROPERTY_LABEL：属性标签（Key-Value键值对）</li><li>4：DESENSITIZATION_LABEL：脱敏标签（与脱敏策略绑定）</li></ul>
        # @type Type: Integer
        # @param LabelValueId: 标签值ID（可选）；属性标签可为0；LabelType=4（脱敏标签）时非必填
        # @type LabelValueId: String
        # @param LabelValue: 标签值（可选）；LabelType=4（脱敏标签）时非必填
        # @type LabelValue: String
        # @param IsDeleted: 【仅出参，入参无需填写】标签是否已被物理删除（true=已删除）
        # @type IsDeleted: Boolean
        # @param CreateCustomLabel: 【仅入参，出参不返回】是否自动创建自定义标签（可选，默认 false）；true=当 LabelName 非空且标签不存在时，自动创建 LabelType=2（CUSTOM_LABEL）的自定义标签；false=仅使用已有标签打标，标签不存在时报错
        # @type CreateCustomLabel: Boolean

        attr_accessor :LabelId, :LabelName, :Type, :LabelValueId, :LabelValue, :IsDeleted, :CreateCustomLabel

        def initialize(labelid=nil, labelname=nil, type=nil, labelvalueid=nil, labelvalue=nil, isdeleted=nil, createcustomlabel=nil)
          @LabelId = labelid
          @LabelName = labelname
          @Type = type
          @LabelValueId = labelvalueid
          @LabelValue = labelvalue
          @IsDeleted = isdeleted
          @CreateCustomLabel = createcustomlabel
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelName = params['LabelName']
          @Type = params['Type']
          @LabelValueId = params['LabelValueId']
          @LabelValue = params['LabelValue']
          @IsDeleted = params['IsDeleted']
          @CreateCustomLabel = params['CreateCustomLabel']
        end
      end

      # GetTags 出参中标签信息结果
      class TagInfoResult < TencentCloud::Common::AbstractModel
        # @param TagId: 标签ID；对应 ListTags 返回的 Items[].TagId
        # @type TagId: String
        # @param TagName: 标签名称；对应 ListTags 返回的 Items[].TagName
        # @type TagName: String
        # @param TagValues: 该标签下的标签值结果列表；请求时传了 TagValueIds 则仅返回对应值，未传则返回空列表
        # @type TagValues: Array

        attr_accessor :TagId, :TagName, :TagValues

        def initialize(tagid=nil, tagname=nil, tagvalues=nil)
          @TagId = tagid
          @TagName = tagname
          @TagValues = tagvalues
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          unless params['TagValues'].nil?
            @TagValues = []
            params['TagValues'].each do |i|
              tagvalueresultitem_tmp = TagValueResultItem.new
              tagvalueresultitem_tmp.deserialize(i)
              @TagValues << tagvalueresultitem_tmp
            end
          end
        end
      end

      # ListTags出参中标签条目
      class TagItem < TencentCloud::Common::AbstractModel
        # @param TagId: 标签主键ID
        # @type TagId: String
        # @param TagName: 标签名称
        # @type TagName: String
        # @param Description: 标签描述
        # @type Description: String
        # @param WorkspaceId: 工作空间：all-跨工作空间，其他值-工作空间隔离
        # @type WorkspaceId: String
        # @param Control: 管控状态；枚举值：1-UNCONTROLLED:未管控，2-SYSTEM_CONTROLLED:系统定义已管控，3-CUSTOMER_CONTROLLED:用户自定义已管控
        # @type Control: Integer
        # @param CreateUserUin: 创建人腾讯云子账号UIN
        # @type CreateUserUin: String
        # @param UpdateUserUin: 最后修改人腾讯云子账号UIN
        # @type UpdateUserUin: String
        # @param CreateTime: 创建时间（毫秒时间戳）
        # @type CreateTime: String
        # @param ModifyTime: 更新时间（毫秒时间戳）
        # @type ModifyTime: String
        # @param TagValues: 标签值列表；TagType=4（脱敏标签）时可为空
        # @type TagValues: Array
        # @param Type: 标签类型；枚举值：1-GOVERNANCE_LABEL:治理标签，2-CUSTOM_LABEL:自定义标签，3-PROPERTY_LABEL:属性标签，4-DESENSITIZATION_LABEL:脱敏标签
        # @type Type: Integer
        # @param SourceType: 标签来源类型：1-系统，2-自定义
        # @type SourceType: Integer
        # @param SecurityTypes: 安全规范类型（仅Type=4有效）；枚举值：PII/GDPR/HIPAA/PCI-DSS/CCPA/PDPA
        # @type SecurityTypes: Array
        # @param MaskPolicy: 关联的脱敏策略简要信息（仅Type=4时回填）
        # @type MaskPolicy: :class:`Tencentcloud::Databuddy.v20260715.models.TagMaskPolicyBrief`
        # @param IsDeleted: 是否已软删进回收站（v3.5 新增）；ListTags 恒返回 false（回收站不通过 OpenAPI 暴露）
        # @type IsDeleted: Boolean
        # @param DeletedBy: 删除人 UIN（仅 IsDeleted=true 时有值）
        # @type DeletedBy: String
        # @param DeletedTime: 删除时间（13 位毫秒时间戳，仅 IsDeleted=true 时有值；0 表示未知）
        # @type DeletedTime: String

        attr_accessor :TagId, :TagName, :Description, :WorkspaceId, :Control, :CreateUserUin, :UpdateUserUin, :CreateTime, :ModifyTime, :TagValues, :Type, :SourceType, :SecurityTypes, :MaskPolicy, :IsDeleted, :DeletedBy, :DeletedTime

        def initialize(tagid=nil, tagname=nil, description=nil, workspaceid=nil, control=nil, createuseruin=nil, updateuseruin=nil, createtime=nil, modifytime=nil, tagvalues=nil, type=nil, sourcetype=nil, securitytypes=nil, maskpolicy=nil, isdeleted=nil, deletedby=nil, deletedtime=nil)
          @TagId = tagid
          @TagName = tagname
          @Description = description
          @WorkspaceId = workspaceid
          @Control = control
          @CreateUserUin = createuseruin
          @UpdateUserUin = updateuseruin
          @CreateTime = createtime
          @ModifyTime = modifytime
          @TagValues = tagvalues
          @Type = type
          @SourceType = sourcetype
          @SecurityTypes = securitytypes
          @MaskPolicy = maskpolicy
          @IsDeleted = isdeleted
          @DeletedBy = deletedby
          @DeletedTime = deletedtime
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          @Description = params['Description']
          @WorkspaceId = params['WorkspaceId']
          @Control = params['Control']
          @CreateUserUin = params['CreateUserUin']
          @UpdateUserUin = params['UpdateUserUin']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
          unless params['TagValues'].nil?
            @TagValues = []
            params['TagValues'].each do |i|
              tagvalueitem_tmp = TagValueItem.new
              tagvalueitem_tmp.deserialize(i)
              @TagValues << tagvalueitem_tmp
            end
          end
          @Type = params['Type']
          @SourceType = params['SourceType']
          @SecurityTypes = params['SecurityTypes']
          unless params['MaskPolicy'].nil?
            @MaskPolicy = TagMaskPolicyBrief.new
            @MaskPolicy.deserialize(params['MaskPolicy'])
          end
          @IsDeleted = params['IsDeleted']
          @DeletedBy = params['DeletedBy']
          @DeletedTime = params['DeletedTime']
        end
      end

      # 标签关联的脱敏策略简要信息（ListTags 返回的 Items[].MaskPolicy）
      class TagMaskPolicyBrief < TencentCloud::Common::AbstractModel
        # @param PolicyId: 脱敏策略 ID（前端用于跳转脱敏策略详情页）
        # @type PolicyId: String
        # @param PolicyName: 脱敏策略名称
        # @type PolicyName: String
        # @param BindTime: 关联建立时间（13位时间戳）
        # @type BindTime: String

        attr_accessor :PolicyId, :PolicyName, :BindTime

        def initialize(policyid=nil, policyname=nil, bindtime=nil)
          @PolicyId = policyid
          @PolicyName = policyname
          @BindTime = bindtime
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @PolicyName = params['PolicyName']
          @BindTime = params['BindTime']
        end
      end

      # 标签引用
      class TagRefVO < TencentCloud::Common::AbstractModel
        # @param LabelId: 标签ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelId: String
        # @param LabelValueId: 标签值ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValueId: String
        # @param LabelName: 标签名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelName: String
        # @param LabelValue: 标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelValue: String
        # @param Stale: 是否已失效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Stale: Boolean

        attr_accessor :LabelId, :LabelValueId, :LabelName, :LabelValue, :Stale

        def initialize(labelid=nil, labelvalueid=nil, labelname=nil, labelvalue=nil, stale=nil)
          @LabelId = labelid
          @LabelValueId = labelvalueid
          @LabelName = labelname
          @LabelValue = labelvalue
          @Stale = stale
        end

        def deserialize(params)
          @LabelId = params['LabelId']
          @LabelValueId = params['LabelValueId']
          @LabelName = params['LabelName']
          @LabelValue = params['LabelValue']
          @Stale = params['Stale']
        end
      end

      # 标签值信息
      class TagValueInfo < TencentCloud::Common::AbstractModel
        # @param TagValueId: <p>标签值ID。ID 模式写接口（UpdateWorkspaceUsersTags / UpdateWorkspaceGroupsTags）中必填，可通过 ListTags 接口出参 Items[].TagValues[].TagValueId 获取，也可通过 CreateTagValues 创建后获取；按名称模式接口（AttachWorkspaceUserTags / DetachWorkspaceUserTags）中无需传入；查询接口出参中回填。ID 不存在或已删除时接口报错 TagValueNotExist</p>
        # @type TagValueId: String
        # @param TagValue: <p>标签值内容。按名称模式接口（AttachWorkspaceUserTags / DetachWorkspaceUserTags）中必填；ID 模式写接口（UpdateWorkspaceUsersTags / UpdateWorkspaceGroupsTags）中无需传入，服务端忽略；查询接口出参中回填</p>
        # @type TagValue: String
        # @param Source: <p>标签来源，枚举值：0=未指定 1=用户直绑 2=用户组继承 3=两者都有。仅查询接口出参中返回；所有写接口均无需传入，服务端忽略</p>
        # @type Source: Integer
        # @param GroupNames: <p>继承来源的用户组名称列表（标签来源 Source=1 用户直绑时为空）。仅查询接口出参中返回；所有写接口均无需传入，服务端忽略</p>
        # @type GroupNames: Array

        attr_accessor :TagValueId, :TagValue, :Source, :GroupNames

        def initialize(tagvalueid=nil, tagvalue=nil, source=nil, groupnames=nil)
          @TagValueId = tagvalueid
          @TagValue = tagvalue
          @Source = source
          @GroupNames = groupnames
        end

        def deserialize(params)
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
          @Source = params['Source']
          @GroupNames = params['GroupNames']
        end
      end

      # ListTags出参中标签值条目
      class TagValueItem < TencentCloud::Common::AbstractModel
        # @param TagValueId: 标签值主键ID
        # @type TagValueId: String
        # @param TagId: 所属标签ID
        # @type TagId: String
        # @param TagValue: 标签值内容
        # @type TagValue: String
        # @param Weight: 标签值权重，正整数；值越小排序越靠前，默认为1
        # @type Weight: Integer
        # @param CreateUserUin: 创建人腾讯云子账号UIN
        # @type CreateUserUin: String
        # @param UpdateUserUin: 最后修改人腾讯云子账号UIN
        # @type UpdateUserUin: String
        # @param CreateTime: 创建时间（毫秒时间戳）
        # @type CreateTime: String
        # @param ModifyTime: 更新时间（毫秒时间戳）
        # @type ModifyTime: String

        attr_accessor :TagValueId, :TagId, :TagValue, :Weight, :CreateUserUin, :UpdateUserUin, :CreateTime, :ModifyTime

        def initialize(tagvalueid=nil, tagid=nil, tagvalue=nil, weight=nil, createuseruin=nil, updateuseruin=nil, createtime=nil, modifytime=nil)
          @TagValueId = tagvalueid
          @TagId = tagid
          @TagValue = tagvalue
          @Weight = weight
          @CreateUserUin = createuseruin
          @UpdateUserUin = updateuseruin
          @CreateTime = createtime
          @ModifyTime = modifytime
        end

        def deserialize(params)
          @TagValueId = params['TagValueId']
          @TagId = params['TagId']
          @TagValue = params['TagValue']
          @Weight = params['Weight']
          @CreateUserUin = params['CreateUserUin']
          @UpdateUserUin = params['UpdateUserUin']
          @CreateTime = params['CreateTime']
          @ModifyTime = params['ModifyTime']
        end
      end

      # 标签和值的查询项，GetTags 接口 QueryItems 列表的元素（仅入参）
      class TagValueQueryItem < TencentCloud::Common::AbstractModel
        # @param TagId: 标签ID（必填）；来源：ListTags 返回的 Items[].TagId
        # @type TagId: String
        # @param TagValueIds: 该标签下要查询的标签值ID列表（可选，不传则返回 TagValues 为空列表）；来源：ListTags 返回的 Items[].TagValues[].TagValueId
        # @type TagValueIds: Array

        attr_accessor :TagId, :TagValueIds

        def initialize(tagid=nil, tagvalueids=nil)
          @TagId = tagid
          @TagValueIds = tagvalueids
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagValueIds = params['TagValueIds']
        end
      end

      # GetTags 出参中标签值结果项
      class TagValueResultItem < TencentCloud::Common::AbstractModel
        # @param TagValueId: 标签值ID；对应 ListTags 返回的 Items[].TagValues[].TagValueId
        # @type TagValueId: String
        # @param TagValue: 标签值内容；对应 ListTags 返回的 Items[].TagValues[].TagValue
        # @type TagValue: String

        attr_accessor :TagValueId, :TagValue

        def initialize(tagvalueid=nil, tagvalue=nil)
          @TagValueId = tagvalueid
          @TagValue = tagvalue
        end

        def deserialize(params)
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
        end
      end

      # 任务重试策略
      class TaskRetryStrategy < TencentCloud::Common::AbstractModel
        # @param MaxRetryTimes: 最多重试次数，默认3
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxRetryTimes: Integer
        # @param RetryBetweenWaitTime: 重试之间等待时间，默认5
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetryBetweenWaitTime: Integer
        # @param RetryBetweenWaitTimeUnit: 重试之间等待时间单位
        # 毫秒：MILLISECOND秒：SECOND分钟（默认）：MINUTE小时：HOUR
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetryBetweenWaitTimeUnit: String
        # @param TaskRunFailureRetrySwitch: 任务运行失败时重试开关，默认为true
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRunFailureRetrySwitch: Boolean
        # @param TaskRunTimeoutRetrySwitch: 任务运行超时时重试开关，默认为false
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRunTimeoutRetrySwitch: Boolean

        attr_accessor :MaxRetryTimes, :RetryBetweenWaitTime, :RetryBetweenWaitTimeUnit, :TaskRunFailureRetrySwitch, :TaskRunTimeoutRetrySwitch

        def initialize(maxretrytimes=nil, retrybetweenwaittime=nil, retrybetweenwaittimeunit=nil, taskrunfailureretryswitch=nil, taskruntimeoutretryswitch=nil)
          @MaxRetryTimes = maxretrytimes
          @RetryBetweenWaitTime = retrybetweenwaittime
          @RetryBetweenWaitTimeUnit = retrybetweenwaittimeunit
          @TaskRunFailureRetrySwitch = taskrunfailureretryswitch
          @TaskRunTimeoutRetrySwitch = taskruntimeoutretryswitch
        end

        def deserialize(params)
          @MaxRetryTimes = params['MaxRetryTimes']
          @RetryBetweenWaitTime = params['RetryBetweenWaitTime']
          @RetryBetweenWaitTimeUnit = params['RetryBetweenWaitTimeUnit']
          @TaskRunFailureRetrySwitch = params['TaskRunFailureRetrySwitch']
          @TaskRunTimeoutRetrySwitch = params['TaskRunTimeoutRetrySwitch']
        end
      end

      # 任务运行条件规则
      class TaskRunConditionRule < TencentCloud::Common::AbstractModel
        # @param UpstreamTaskId: <p>上游任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpstreamTaskId: String
        # @param UpstreamTaskName: <p>上游任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpstreamTaskName: String
        # @param AllowedStates: <p>任务可运行条件<br>支持的状态值： - SUCCESS: 成功 - FAILED: 失败 - UPSTREAM_FAILED: 上游失败 - EXCLUDED: 排除运行</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AllowedStates: Array

        attr_accessor :UpstreamTaskId, :UpstreamTaskName, :AllowedStates

        def initialize(upstreamtaskid=nil, upstreamtaskname=nil, allowedstates=nil)
          @UpstreamTaskId = upstreamtaskid
          @UpstreamTaskName = upstreamtaskname
          @AllowedStates = allowedstates
        end

        def deserialize(params)
          @UpstreamTaskId = params['UpstreamTaskId']
          @UpstreamTaskName = params['UpstreamTaskName']
          @AllowedStates = params['AllowedStates']
        end
      end

      # 任务调度参数（运行/重跑工作流时的自定义参数）
      class TaskSchedulingParameterBrief < TencentCloud::Common::AbstractModel
        # @param ParamKey: 参数名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamKey: String
        # @param ParamValue: 参数值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamValue: String

        attr_accessor :ParamKey, :ParamValue

        def initialize(paramkey=nil, paramvalue=nil)
          @ParamKey = paramkey
          @ParamValue = paramvalue
        end

        def deserialize(params)
          @ParamKey = params['ParamKey']
          @ParamValue = params['ParamValue']
        end
      end

      # ### `TaskTypePropertyList` 中 `TaskTypeProperty` 针对不同任务类型需要填写不同的 key 和 value；

      # ### 1. NOTEBOOK 任务类型

      # #### 属性配置

      # | 属性键       | 属性名称          | 描述                               | 是否必需                |
      # | ------------ | ----------------- | ---------------------------------- | ----------------------- |
      # | Source       | 来源              | 只支持填2或5,来源 2:GIT, 5:工作空间    | 是                      |
      # | NotebookPath | Notebook 相对路径 | Source为5时，需从（ListFiles）获取 | Source 为 2、5 时，必填 |

      # ### 2. DATA_INTEGRATION 任务类型

      # #### 属性配置

      # | 属性键                | 属性名称             | 描述                                    | 是否必需 |
      # | --------------------- | -------------------- | --------------------------------------- | -------- |
      # | Source                | 来源                 | 必填:4,表示来源为COS                    | 是       |
      # | TemplatePath          | 数据接入任务配置路径 | 需从（ListBatchIngestionTasks）接口获取 | 是       |
      # | DataIntegrationTaskId | 数据接入任务ID       | 需从（ListBatchIngestionTasks）接口获取 | 是       |

      # ### 3. RUN_WORKFLOW 任务类型

      # #### 属性配置

      # | 属性键     | 属性名称   | 描述                          | 是否必需 |
      # | ---------- | ---------- | ----------------------------- | -------- |
      # | WorkflowId | 选择工作流 | 需从（ListWorkflows）接口获取 | 是       |

      # ### 4. SQL 任务类型

      # #### 属性配置

      # | 属性键          | 属性名称    | 描述                                          | 是否必需             |
      # | --------------- | ----------- | --------------------------------------------- | -------------------- |
      # | Source          | 来源        | 只支持填2或5,来源 2:GIT, 5:工作空间               | 是                   |
      # | SqlPath         | SQL脚本路径 | SQL脚本路径                                   | Source 为 2 时，必填 |
      # | CodeFileName    | 文件名称    | Source为5时，需从（ListReleasedQueries）接口获取 | 否                |
      # | CodeFileId      | 文件ID      | Source为5时，需从（ListReleasedQueries）接口获取 | Source 为 5 时，必填 |
      # | CodeFileVersion | 文件版本    | Source为5时，需从（ListReleasedQueries）接口获取 | 否                |

      # ### 5. PYTHON 任务类型

      # #### 属性配置

      # | 属性键     | 属性名称       | 描述                                   | 是否必需 |
      # | ---------- | -------------- | -------------------------------------- | -------- |
      # | Source     | 来源           | 只支持填2或5,来源 2:GIT, 5:工作空间        | 是       |
      # | SourcePath | Python脚本路径 | Source为5时，需从（ListFiles）接口获取 | 是       |

      # ### 6. DATA_QUALITY（质量监控）任务类型

      # #### 属性配置

      # | 属性键         | 属性名称         | 描述                                          | 是否必需 |
      # | -------------- | ---------------- | --------------------------------------------- | -------- |
      # | Source         | 来源             | 必填:4,表示来源为COS                          | 是       |
      # | TemplatePath   | 质量监控配置路径 | 需从（ListDataQualityTaskSummaries）接口获取  | 是       |
      # | SourceUniqueId | 质量监控ID       | 需从（ListDataQualityTaskSummaries）接口获取  | 是       |
      # | ExecutionType  | 执行类型         | 必填:SQL                                      | 是       |
      # | AfterAspect    | 质量任务后置切面 | 需从（ListDataQualityTaskSummaries）接口获取  | 否       |
      # | BeforeAspect   | 质量任务前置切面 | 需从（ListDataQualityTaskSummaries）接口获取  | 否       |

      # ### 7. IF_ELSE 任务类型

      # #### 属性配置

      # | 属性键     | 属性名称 | 描述            | 是否必需 |
      # | ---------- | -------- | --------------- | -------- |
      # | Conditions | 条件列表 | IF-ELSE条件配置 | 是       |

      # ### 8. FOR_EACH 任务类型

      # #### 属性配置

      # | 属性键         | 属性名称     | 描述                               | 是否必需 |
      # | -------------- | ------------ | ---------------------------------- | -------- |
      # | MaxConcurrency | 最大并发数   | 最大并发数，默认为1                | 是       |
      # | MaxIterations  | 最大迭代次数 | 最大迭代次数，默认1000             | 是       |
      # | LoopDataArray  | 循环参数     | JSON格式的数组，或 {{}} 包裹的变量 | 是       |

      # ### 9. RAY_JOB（Ray作业）任务类型

      # #### 属性配置

      # | 属性键         | 属性名称             | 描述                               | 是否必需 |
      # | -------------- | -------------------- | ---------------------------------- | -------- |
      # | RunMode        | 运行方式             | 运行方式，取值：SERVERLESS（按需拉起集群）/ DEDICATED（提交到指定集群）。默认 DEDICATED | 是 |
      # | Entrypoint     | 入口指令             | 入口指令                           | 是       |
      # | JobConfig      | 任务配置             | 如存储配置 + 计算环境。传值请参考前端页面保存Ray作业任务时调用UpdateWorkflow。Image请调用DLC接口ListImages接口Url字段获取 | RunMode 为 SERVERLESS 时，必填 |
      # | ClusterId      | Ray 集群             | 需从所选计算资源下已配置的 Ray 集群（引擎）列表中选择，可通过计算资源相关接口获取 | RunMode 为 DEDICATED 时，必填 |
      # | Source         | 任务来源             | 任务来源，取值：1（本地文件）/ 5（工作空间） | 是 |
      # | JobPackage     | 任务来源文件地址     | 任务来源路径：Source 为 1 时存本地上传文件的 COS 地址（支持 .zip / .py 文件）；Source 为 5 时存所选工作空间文件/文件夹路径 | 是 |
      # | JobPackageName | 任务来源本地文件名   | 任务来源本地文件名                 | Source 为 1 时，必填 |
      # | CodeFileId     | 代码文件ID           | Source 为 5 时，需从工作空间文件选择组件获取所选文件/文件夹对应的ID | Source 为 5 时，必填 |
      # | WorkspaceEntryType | 工作空间入口类型 | Source 为 5 时，所选工作空间条目的类型：FILE（文件）/ FOLDER（文件夹），由前端选择器随选择目标自动写入 | Source 为 5 时，必填 |

      # ### 10. DEPENDENCY_SENSOR（依赖检查）任务类型

      # #### 属性配置

      # | 属性键                      | 属性名称       | 描述                                                       | 是否必需 |
      # | --------------------------- | -------------- | ---------------------------------------------------------- | -------- |
      # | checkIntervalSeconds        | 检查间隔（秒） | 轮询检查间隔，数字字符串，取值 5~600，缺省默认 10          | 否       |
      # | workflowDependencyCondition | 依赖工作流配置 | 依赖条件 JSON 字符串，结构见下方说明                       | 是       |

      # > 说明：
      # > 1. 属性键大小写敏感，仅允许以上两个 key，不允许重复或出现未知 key。
      # > 2. 该任务类型不支持 `RuntimePropertyList`，传入会报错。

      # #### workflowDependencyCondition 结构

      # ```json
      # {
      #   "condition": {
      #     "dependencies": [
      #       {
      #         "workflowId": "被依赖工作流ID",
      #         "workflowName": "工作流名称",
      #         "taskIds": [],
      #         "timeOffsetExpression": "${yyyyMMdd-1d}",
      #         "expectedState": "SUCCESS",
      #         "logicalRelWithPre": "and"
      #       }
      #     ]
      #   }
      # }
      # ```

      # | 字段                 | 是否必需               | 描述                                                                 |
      # | -------------------- | ---------------------- | -------------------------------------------------------------------- |
      # | dependencies         | 是                     | 依赖项列表，1~20 项                                                  |
      # | workflowId           | 是                     | 被依赖工作流 ID，不能等于当前工作流自身 ID                           |
      # | workflowName         | 否                     | 工作流名称快照，仅用于回显，读取时以最新名称覆盖                     |
      # | taskIds              | 否                     | 本期必须为空数组（表示依赖整个工作流），传非空值会被忽略             |
      # | timeOffsetExpression | 是                     | 时间偏移表达式，格式见下                                             |
      # | expectedState        | 是                     | 期望上游状态，本期仅支持 `SUCCESS`                                   |
      # | logicalRelWithPre    | 首项可空，其余项必填   | 与前一项的逻辑关系，本期仅支持 `and`                                 |

      # **timeOffsetExpression 格式**：`${基础格式[±N单位]}`

      # - 基础格式：`yyyy` / `yyyyMM` / `yyyyMMdd` / `yyyyMMddHH` / `yyyyMMddHHmm` / `yyyyMMddHHmmss`
      # - 偏移单位（大小写敏感）：`y`（年）/ `M`（月）/ `w`（周）/ `d`（天）/ `H`（时）/ `m`（分）/ `s`（秒）
      # - 不允许包含空格
      # - 示例：`${yyyyMMdd}`、`${yyyyMMdd-1d}`、`${yyyyMM+1y}`

      # ### 11. JAR（Spark Jar）任务类型

      # #### 属性配置

      # | 属性键       | 属性名称     | 描述                                                                                         | 是否必需 |
      # | ------------ | ------------ | -------------------------------------------------------------------------------------------- | -------- |
      # | Source       | 来源         | 只支持填 5，表示来源为工作空间                                                               | 是       |
      # | SourcePath   | Jar 文件路径 | 工作空间中 Jar 文件的完整路径，必须以 `.jar` 结尾（不区分大小写）                            | 是       |
      # | MainClass    | 主类         | 作业入口类全限定名，如 `com.example.JobMain`，长度 1~128                                     | 是       |
      # | ProgramArgs  | 程序参数     | 传给 main 方法的参数，单个字符串，多个参数以空格分隔，长度不超过 65536，支持 `${}` 参数      | 否       |
      # | EngineConfig | 引擎参数     | Spark 参数（SparkConfig，最多 100 项，key 唯一）及数据访问策略（RoleArn，数字字符串）        | 否       |

      # > 说明：
      # > 1. 仅支持作业集群（DATA_COMPUTE），不支持交互式集群。
      # > 2. 资源配置通过 `RuntimePropertyList` 传入，参见下方 RuntimePropertyList 说明（ResourceMode、ExecutorCU 等）。


      # ### RuntimePropertyList
      # <p>任务运行参数列表，用于配置任务运行时的计算资源，与 TaskTypePropertyList（任务扩展属性）区分：TaskTypePropertyList 承载任务自身的业务配置（如脚本来源、路径等），RuntimePropertyList 承载任务运行时的资源配置（如资源模式、CU规格、Executor数量等）。</p>
      # <p>主要适用于需要配置计算资源的任务类型（如 NOTEBOOK、PYTHON）。</p>
      # <p>具体可填写的属性键以任务类型属性配置为准，可通过 ListWorkflowTaskTypeProperties 接口获取（propertyType 为 RUNTIME 的属性项）。常见运行参数键说明：</p>

      # | 属性键 | 属性名称 | 描述 | 必填性（联动条件满足时） | 默认值 |
      # | ---------- | -------------- | ---------------------------------- | -------- | -------- |
      # | ResourceMode | 资源模式 | 1：分布式；2：单节点 | 是 | 1 |
      # | ConfigType | 配置类型 | DEFAULT：默认配置；CUSTOM：自定义配置 | 是 | DEFAULT |
      # | ExecutorAllocation | Executor分配模式 | DYNAMIC：动态分配；FIXED：固定分配 | 是（分布式且自定义配置时） | DYNAMIC |
      # | ExecutorMinNum | Executor最小个数 | 正整数 | 是（动态分配时） | 1 |
      # | ExecutorMaxNum | Executor最大个数 | 正整数 | 是（动态分配时） | 1 |
      # | ExecutorFixedNum | Executor固定个数 | 正整数 | 否（固定分配时） | - |
      # | ExecutorCU | Executor资源规格 | small / medium / large / xlarge / 4xlarge | 否（分布式且自定义配置时） | - |
      # | DriverCU | Driver资源规格 | small / medium / large / xlarge / 4xlarge | 否（分布式且自定义配置时 或者单节点时） | - |
      # | ExecutorGPU | Executor GPU数量 | 0表示不使用GPU | 否（分布式且自定义配置时） | - |
      # | DriverGPU | Driver GPU数量 | 0表示不使用GPU | 否（分布式且自定义配置时） | - |
      # | Style | 配置样式 | UI / JSON | 是（自定义配置时） | UI |

      # <p>补充说明：</p>
      # <p>1. "必填性"指属性配置中的必填标记，仅当属性联动条件（如 ResourceMode=1 且 ConfigType=CUSTOM）满足时才触发必填校验；</p>
      # <p>2. ConfigType 为 DEFAULT（默认配置）时，需调用 ListComputeResourceOptions 接口获取所选计算资源的默认规格值，并将其填充到运行参数（ExecutorCU、DriverCU、ExecutorMinNum、ExecutorMaxNum 等）后传入；ConfigType 为 CUSTOM（自定义配置）时，运行参数由调用方自行指定；</p>
      class TaskType < TencentCloud::Common::AbstractModel
        # @param TaskTypeName: <p>任务类型：SQL：用于执行SQL查询和数据处理操作；DATA_INTEGRATION：用于离线数据接入操作；NOTEBOOK：用于运行Notebook脚本；RUN_WORKFLOW：用于执行嵌套工作流；PYTHON：用于运行Python脚本；RAY_JOB：用于运行Ray作业；DATA_QUALITY：用于数据质量监控；IF_ELSE：用于条件分支判断；FOR_EACH：用于循环遍历执行；</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeName: String
        # @param Notebook: <p>Notebook 类型扩展信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Notebook: :class:`Tencentcloud::Databuddy.v20260715.models.TaskTypeNotebookExt`
        # @param TaskTypePropertyList: <p>任务扩展属性列表，具体填写参考TaskType.TaskPropertyList描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypePropertyList: Array
        # @param RuntimePropertyList: <p>运行时属性列表，具体填写参考TaskType.RuntimePropertyList描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RuntimePropertyList: Array

        attr_accessor :TaskTypeName, :Notebook, :TaskTypePropertyList, :RuntimePropertyList
        extend Gem::Deprecate
        deprecate :Notebook, :none, 2026, 12
        deprecate :Notebook=, :none, 2026, 12

        def initialize(tasktypename=nil, notebook=nil, tasktypepropertylist=nil, runtimepropertylist=nil)
          @TaskTypeName = tasktypename
          @Notebook = notebook
          @TaskTypePropertyList = tasktypepropertylist
          @RuntimePropertyList = runtimepropertylist
        end

        def deserialize(params)
          @TaskTypeName = params['TaskTypeName']
          unless params['Notebook'].nil?
            @Notebook = TaskTypeNotebookExt.new
            @Notebook.deserialize(params['Notebook'])
          end
          unless params['TaskTypePropertyList'].nil?
            @TaskTypePropertyList = []
            params['TaskTypePropertyList'].each do |i|
              tasktypeproperty_tmp = TaskTypeProperty.new
              tasktypeproperty_tmp.deserialize(i)
              @TaskTypePropertyList << tasktypeproperty_tmp
            end
          end
          unless params['RuntimePropertyList'].nil?
            @RuntimePropertyList = []
            params['RuntimePropertyList'].each do |i|
              tasktypeproperty_tmp = TaskTypeProperty.new
              tasktypeproperty_tmp.deserialize(i)
              @RuntimePropertyList << tasktypeproperty_tmp
            end
          end
        end
      end

      # （本对象在TaskType内已废弃，统一使用TaskType.TaskTypePropertyList）Notebook 类型任务扩展
      class TaskTypeNotebookExt < TencentCloud::Common::AbstractModel
        # @param Source: <p>脚本来源。取值：SCRIPT_SOURCE_LOCAL（本地）/ SCRIPT_SOURCE_GIT（Git 仓库）/<br>SCRIPT_SOURCE_CFS（CFS 文件系统）/ SCRIPT_SOURCE_COS（COS 对象存储）/<br>SCRIPT_SOURCE_WORKSPACE（工作空间）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Source: String
        # @param DisplayPath: <p>前端显示使用，对执行平台无意义</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DisplayPath: String
        # @param NotebookPath: <p>Notebook 相对路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NotebookPath: String
        # @param NotebookAbsolutePath: <p>Notebook 绝对路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NotebookAbsolutePath: String

        attr_accessor :Source, :DisplayPath, :NotebookPath, :NotebookAbsolutePath
        extend Gem::Deprecate
        deprecate :Source, :none, 2026, 12
        deprecate :Source=, :none, 2026, 12
        deprecate :DisplayPath, :none, 2026, 12
        deprecate :DisplayPath=, :none, 2026, 12
        deprecate :NotebookPath, :none, 2026, 12
        deprecate :NotebookPath=, :none, 2026, 12
        deprecate :NotebookAbsolutePath, :none, 2026, 12
        deprecate :NotebookAbsolutePath=, :none, 2026, 12

        def initialize(source=nil, displaypath=nil, notebookpath=nil, notebookabsolutepath=nil)
          @Source = source
          @DisplayPath = displaypath
          @NotebookPath = notebookpath
          @NotebookAbsolutePath = notebookabsolutepath
        end

        def deserialize(params)
          @Source = params['Source']
          @DisplayPath = params['DisplayPath']
          @NotebookPath = params['NotebookPath']
          @NotebookAbsolutePath = params['NotebookAbsolutePath']
        end
      end

      # 任务类型属性键值对
      class TaskTypeProperty < TencentCloud::Common::AbstractModel
        # @param PropertyKey: <p>属性键名。用于TaskType内的入参时，若不传或为空，该属性项被服务端静默忽略（不报错），等同于该属性未配置。合法 PropertyKey 清单请参考TaskType中描述。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PropertyKey: String
        # @param PropertyValue: <p>属性值</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PropertyValue: String

        attr_accessor :PropertyKey, :PropertyValue

        def initialize(propertykey=nil, propertyvalue=nil)
          @PropertyKey = propertykey
          @PropertyValue = propertyvalue
        end

        def deserialize(params)
          @PropertyKey = params['PropertyKey']
          @PropertyValue = params['PropertyValue']
        end
      end

      # 训练数据配置
      class TrainingData < TencentCloud::Common::AbstractModel
        # @param Catalog: Catalog名称（必填，三段式第一部分），可通过 ListCatalogs 接口获取（返回 Items[].Name）
        # @type Catalog: String
        # @param Schema: Schema名称（必填，三段式第二部分），可通过 ListSchemas 接口获取（返回 Items[].Name）
        # @type Schema: String
        # @param Table: Table名称（必填，三段式第三部分），可通过 ListTables 接口获取（返回 Items[].Name）
        # @type Table: String
        # @param TargetLabel: 目标标签列（必填），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）；分类为结果列、回归为标签列、时序预测为预测目标列
        # @type TargetLabel: :class:`Tencentcloud::Databuddy.v20260715.models.Label`
        # @param DiscardedLabels: 忽略的列（可选），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）
        # @type DiscardedLabels: Array
        # @param PredictionLabel: 时序预测 时间列（可选，仅预测类型需要），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）
        # @type PredictionLabel: :class:`Tencentcloud::Databuddy.v20260715.models.Label`
        # @param EvaluationInterval: 时间间隔单位
        # @type EvaluationInterval: String
        # @param ForecastHorizon: 时序步长
        # @type ForecastHorizon: Integer
        # @param StorageCatalog: 结果集Catalog名称（可选，三段式第一部分），可通过 ListCatalogs 接口获取（返回 Items[].Name）
        # @type StorageCatalog: String
        # @param StorageSchema: 结果集Schema名称（可选，三段式第二部分），可通过 ListSchemas 接口获取（返回 Items[].Name）
        # @type StorageSchema: String
        # @param StorageTable: 结果集Table名称（可选，三段式第三部分），可通过 ListTables 接口获取（返回 Items[].Name）
        # @type StorageTable: String
        # @param SelectedLabels: 选中的列（可选），列名可通过 GetTable 接口获取（返回 Table.Columns[].Name）
        # @type SelectedLabels: Array
        # @param FeatureLookup: 特征查找配置
        # @type FeatureLookup: Array

        attr_accessor :Catalog, :Schema, :Table, :TargetLabel, :DiscardedLabels, :PredictionLabel, :EvaluationInterval, :ForecastHorizon, :StorageCatalog, :StorageSchema, :StorageTable, :SelectedLabels, :FeatureLookup

        def initialize(catalog=nil, schema=nil, table=nil, targetlabel=nil, discardedlabels=nil, predictionlabel=nil, evaluationinterval=nil, forecasthorizon=nil, storagecatalog=nil, storageschema=nil, storagetable=nil, selectedlabels=nil, featurelookup=nil)
          @Catalog = catalog
          @Schema = schema
          @Table = table
          @TargetLabel = targetlabel
          @DiscardedLabels = discardedlabels
          @PredictionLabel = predictionlabel
          @EvaluationInterval = evaluationinterval
          @ForecastHorizon = forecasthorizon
          @StorageCatalog = storagecatalog
          @StorageSchema = storageschema
          @StorageTable = storagetable
          @SelectedLabels = selectedlabels
          @FeatureLookup = featurelookup
        end

        def deserialize(params)
          @Catalog = params['Catalog']
          @Schema = params['Schema']
          @Table = params['Table']
          unless params['TargetLabel'].nil?
            @TargetLabel = Label.new
            @TargetLabel.deserialize(params['TargetLabel'])
          end
          unless params['DiscardedLabels'].nil?
            @DiscardedLabels = []
            params['DiscardedLabels'].each do |i|
              label_tmp = Label.new
              label_tmp.deserialize(i)
              @DiscardedLabels << label_tmp
            end
          end
          unless params['PredictionLabel'].nil?
            @PredictionLabel = Label.new
            @PredictionLabel.deserialize(params['PredictionLabel'])
          end
          @EvaluationInterval = params['EvaluationInterval']
          @ForecastHorizon = params['ForecastHorizon']
          @StorageCatalog = params['StorageCatalog']
          @StorageSchema = params['StorageSchema']
          @StorageTable = params['StorageTable']
          unless params['SelectedLabels'].nil?
            @SelectedLabels = []
            params['SelectedLabels'].each do |i|
              label_tmp = Label.new
              label_tmp.deserialize(i)
              @SelectedLabels << label_tmp
            end
          end
          unless params['FeatureLookup'].nil?
            @FeatureLookup = []
            params['FeatureLookup'].each do |i|
              featurelookup_tmp = FeatureLookup.new
              featurelookup_tmp.deserialize(i)
              @FeatureLookup << featurelookup_tmp
            end
          end
        end
      end

      # 截断分区策略
      class TruncatePartitioning < TencentCloud::Common::AbstractModel
        # @param FiledName: 字段名
        # @type FiledName: String
        # @param Width: 截取长度
        # @type Width: String

        attr_accessor :FiledName, :Width

        def initialize(filedname=nil, width=nil)
          @FiledName = filedname
          @Width = width
        end

        def deserialize(params)
          @FiledName = params['FiledName']
          @Width = params['Width']
        end
      end

      # UnbindWorkflowBundle请求参数结构体
      class UnbindWorkflowBundleRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String

        attr_accessor :WorkspaceId, :WorkflowId

        def initialize(workspaceid=nil, workflowid=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
        end
      end

      # UnbindWorkflowBundle返回参数结构体
      class UnbindWorkflowBundleResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>解绑工作流Bundle信息响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UnbindWorkflowBundleRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UnbindWorkflowBundleRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UnbindWorkflowBundleRsp
      class UnbindWorkflowBundleRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作状态，true 表示成功
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateAnalysisSpace请求参数结构体
      class UpdateAnalysisSpaceRequest < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: <p>分析空间唯一标识。可通过 CreateAnalysisSpace 的返回值、ListAnalysisSpaces 列表项或 GetAnalysisSpace 返回值获取。</p>
        # @type AnalysisSpaceId: String
        # @param WorkspaceId: <p>工作空间 ID。可从当前 DataBuddy 工作空间上下文获取。</p>
        # @type WorkspaceId: String
        # @param ExampleQuestions: <p>示例问题列表（必填，采用全量覆盖语义）。调用方必须完整回传当前列表；传空数组 [] 表示清空。最多 20 条，单条长度不超过 500 字符。</p>
        # @type ExampleQuestions: Array
        # @param Name: <p>分析空间名称（可选；传入则更新；1.UTF-8 不超过255字节（大约85个汉字。2.不含/或\。3.ASCII 控制字符范围（0-31和 127）。4.去掉首尾空格后不能是.或..））</p>
        # @type Name: String
        # @param Description: <p>分析空间描述（可选；传入则更新）</p>
        # @type Description: String
        # @param ComputeResourceId: <p>分析空间计算资源id（通过listComputeResources接口获取）</p>
        # @type ComputeResourceId: String
        # @param ClusterType: <p>计算资源类型标签（SPARK/DORIS）（通过listComputeResources接口获取）</p>
        # @type ClusterType: String
        # @param HomepageImage: <p>嵌出页首页图片 URL（可选；华莱士嵌出界面优化需求）。proto3 optional PATCH 三态：未传→不修改（保留原值）；显式传空串→清空首页图片（回到未上传态）；显式传非空→更新首页图片 URL。</p>
        # @type HomepageImage: String
        # @param WelcomeMessage: <p>嵌出页首页欢迎语（可选；华莱士嵌出界面优化需求）。proto3 optional PATCH 三态（语义同 HomepageImage）；建议 ≤ 30 字。</p>
        # @type WelcomeMessage: String
        # @param ShowSql: <p>是否展示sql（0-不展示，1-展示），默认1</p>
        # @type ShowSql: Integer
        # @param Avatar: <p>用户头像（只接受cos白名单cos.wedata3.hos以及随机头像CDN：cloudcache.tencent-cloud.com/qcloud/ui/static/We_Data/*.png）</p>
        # @type Avatar: String
        # @param ReportStyle: <p>分析报告偏好（可选）：TRACEABLE=分析溯源，PRESENTATION=汇报与分享；未传表示不修改。</p>
        # @type ReportStyle: String
        # @param ModelPolicyPatch: <p>未传不修改模型策略。提交时须携带版本及至少一项变更。</p>
        # @type ModelPolicyPatch: :class:`Tencentcloud::Databuddy.v20260715.models.AnalysisAgentModelPolicyPatch`

        attr_accessor :AnalysisSpaceId, :WorkspaceId, :ExampleQuestions, :Name, :Description, :ComputeResourceId, :ClusterType, :HomepageImage, :WelcomeMessage, :ShowSql, :Avatar, :ReportStyle, :ModelPolicyPatch

        def initialize(analysisspaceid=nil, workspaceid=nil, examplequestions=nil, name=nil, description=nil, computeresourceid=nil, clustertype=nil, homepageimage=nil, welcomemessage=nil, showsql=nil, avatar=nil, reportstyle=nil, modelpolicypatch=nil)
          @AnalysisSpaceId = analysisspaceid
          @WorkspaceId = workspaceid
          @ExampleQuestions = examplequestions
          @Name = name
          @Description = description
          @ComputeResourceId = computeresourceid
          @ClusterType = clustertype
          @HomepageImage = homepageimage
          @WelcomeMessage = welcomemessage
          @ShowSql = showsql
          @Avatar = avatar
          @ReportStyle = reportstyle
          @ModelPolicyPatch = modelpolicypatch
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @WorkspaceId = params['WorkspaceId']
          @ExampleQuestions = params['ExampleQuestions']
          @Name = params['Name']
          @Description = params['Description']
          @ComputeResourceId = params['ComputeResourceId']
          @ClusterType = params['ClusterType']
          @HomepageImage = params['HomepageImage']
          @WelcomeMessage = params['WelcomeMessage']
          @ShowSql = params['ShowSql']
          @Avatar = params['Avatar']
          @ReportStyle = params['ReportStyle']
          unless params['ModelPolicyPatch'].nil?
            @ModelPolicyPatch = AnalysisAgentModelPolicyPatch.new
            @ModelPolicyPatch.deserialize(params['ModelPolicyPatch'])
          end
        end
      end

      # UpdateAnalysisSpace返回参数结构体
      class UpdateAnalysisSpaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateAnalysisSpaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateAnalysisSpaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新分析空间响应
      class UpdateAnalysisSpaceRsp < TencentCloud::Common::AbstractModel
        # @param AnalysisSpaceId: 已更新的分析空间唯一标识，与请求中的 AnalysisSpaceId 一致。
        # @type AnalysisSpaceId: String
        # @param PolicyRevision: 仅提交模型策略时返回更新后的版本。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PolicyRevision: String

        attr_accessor :AnalysisSpaceId, :PolicyRevision

        def initialize(analysisspaceid=nil, policyrevision=nil)
          @AnalysisSpaceId = analysisspaceid
          @PolicyRevision = policyrevision
        end

        def deserialize(params)
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @PolicyRevision = params['PolicyRevision']
        end
      end

      # UpdateCatalog请求参数结构体
      class UpdateCatalogRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称，必填</p>
        # @type CatalogName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param NewComment: <p>新描述，可选，为空表示不修改注释</p>
        # @type NewComment: String
        # @param ConnectionId: <p>数据源连接ID，可选。分析版catalog不支持写操作，传入非空时返回错误。</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :WorkspaceId, :NewComment, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, workspaceid=nil, newcomment=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @WorkspaceId = workspaceid
          @NewComment = newcomment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @WorkspaceId = params['WorkspaceId']
          @NewComment = params['NewComment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # UpdateCatalog返回参数结构体
      class UpdateCatalogResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateCatalogRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateCatalogRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改数据目录信息响应
      class UpdateCatalogRsp < TencentCloud::Common::AbstractModel
        # @param Result: 是否成功
        # @type Result: Boolean

        attr_accessor :Result

        def initialize(result=nil)
          @Result = result
        end

        def deserialize(params)
          @Result = params['Result']
        end
      end

      # UpdateCompute请求参数结构体
      class UpdateComputeRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param ComputeResourceId: 计算资源 ID，可通过 ListComputes 接口获取（返回字段 Items[].BasicInfo.ResourceId）。替代已废弃的 ResourceId；过渡期 ComputeResourceId 与 ResourceId 至少传一个，同时传时必须一致
        # @type ComputeResourceId: String
        # @param Config: <p>资源配置信息</p>
        # @type Config: :class:`Tencentcloud::Databuddy.v20260715.models.ComputeConfig`
        # @param Description: <p>描述信息</p>
        # @type Description: String
        # @param ResourceName: <p>计算资源名称</p>
        # @type ResourceName: String
        # @param UpdateFields: <p>更新字段掩码，空列表表示全量更新，包含 &quot;Config&quot; 触发引擎变配</p>
        # @type UpdateFields: Array

        attr_accessor :WorkspaceId, :ComputeResourceId, :Config, :Description, :ResourceName, :UpdateFields

        def initialize(workspaceid=nil, computeresourceid=nil, config=nil, description=nil, resourcename=nil, updatefields=nil)
          @WorkspaceId = workspaceid
          @ComputeResourceId = computeresourceid
          @Config = config
          @Description = description
          @ResourceName = resourcename
          @UpdateFields = updatefields
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ComputeResourceId = params['ComputeResourceId']
          unless params['Config'].nil?
            @Config = ComputeConfig.new
            @Config.deserialize(params['Config'])
          end
          @Description = params['Description']
          @ResourceName = params['ResourceName']
          @UpdateFields = params['UpdateFields']
        end
      end

      # UpdateCompute返回参数结构体
      class UpdateComputeResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>更新计算资源返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateComputeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateComputeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新计算资源返回结果
      class UpdateComputeRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateConsoleGroup请求参数结构体
      class UpdateConsoleGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: <p>用户组 ID，可通过 ListConsoleGroups 接口获取</p>
        # @type GroupId: String
        # @param OperType: <p>修改标识：USER_GROUP_OPER_TYPE_ADD_USER(1)=添加成员、USER_GROUP_OPER_TYPE_DELETE_USER(2)=删除成员、USER_GROUP_OPER_TYPE_BASIC_INFO(3)=基础信息（别名和描述）</p>
        # @type OperType: Integer
        # @param GroupName: <p>用户组名称</p>
        # @type GroupName: String
        # @param GroupNickname: <p>用户组别名</p>
        # @type GroupNickname: String
        # @param Description: <p>用户组描述</p>
        # @type Description: String
        # @param UserUins: <p>成员 UIN 列表（OperType 为添加/删除成员时使用），单次最多100个</p>
        # @type UserUins: Array

        attr_accessor :GroupId, :OperType, :GroupName, :GroupNickname, :Description, :UserUins

        def initialize(groupid=nil, opertype=nil, groupname=nil, groupnickname=nil, description=nil, useruins=nil)
          @GroupId = groupid
          @OperType = opertype
          @GroupName = groupname
          @GroupNickname = groupnickname
          @Description = description
          @UserUins = useruins
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @OperType = params['OperType']
          @GroupName = params['GroupName']
          @GroupNickname = params['GroupNickname']
          @Description = params['Description']
          @UserUins = params['UserUins']
        end
      end

      # UpdateConsoleGroup返回参数结构体
      class UpdateConsoleGroupResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateConsoleGroupRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateConsoleGroupRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改控制台用户组响应
      class UpdateConsoleGroupRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateConsoleUsers请求参数结构体
      class UpdateConsoleUsersRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>用户 UIN 列表，单次最多100个</p>
        # @type UserUins: Array
        # @param RoleIds: <p>角色 ID 列表</p><p>枚举值：</p><ul><li>2001： 控制台管理员</li><li>2002： 控制台成员</li></ul><p>可通过 ListConsoleRoles 接口获取</p>
        # @type RoleIds: Array

        attr_accessor :UserUins, :RoleIds

        def initialize(useruins=nil, roleids=nil)
          @UserUins = useruins
          @RoleIds = roleids
        end

        def deserialize(params)
          @UserUins = params['UserUins']
          @RoleIds = params['RoleIds']
        end
      end

      # UpdateConsoleUsers返回参数结构体
      class UpdateConsoleUsersResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateConsoleUsersRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateConsoleUsersRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改控制台用户响应
      class UpdateConsoleUsersRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateEntityPermission请求参数结构体
      class UpdateEntityPermissionRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Grants: <p>更新列表，最多100条</p>
        # @type Grants: Array

        attr_accessor :WorkspaceId, :Grants

        def initialize(workspaceid=nil, grants=nil)
          @WorkspaceId = workspaceid
          @Grants = grants
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Grants'].nil?
            @Grants = []
            params['Grants'].each do |i|
              permissiongrantitem_tmp = PermissionGrantItem.new
              permissiongrantitem_tmp.deserialize(i)
              @Grants << permissiongrantitem_tmp
            end
          end
        end
      end

      # UpdateEntityPermission返回参数结构体
      class UpdateEntityPermissionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>响应数据</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateEntityPermissionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateEntityPermissionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新实体权限响应
      class UpdateEntityPermissionRsp < TencentCloud::Common::AbstractModel
        # @param AllSuccess: 是否全部成功
        # @type AllSuccess: Boolean
        # @param FailedItems: 失败的项
        # @type FailedItems: Array

        attr_accessor :AllSuccess, :FailedItems

        def initialize(allsuccess=nil, faileditems=nil)
          @AllSuccess = allsuccess
          @FailedItems = faileditems
        end

        def deserialize(params)
          @AllSuccess = params['AllSuccess']
          unless params['FailedItems'].nil?
            @FailedItems = []
            params['FailedItems'].each do |i|
              permissionfailitem_tmp = PermissionFailItem.new
              permissionfailitem_tmp.deserialize(i)
              @FailedItems << permissionfailitem_tmp
            end
          end
        end
      end

      # UpdateFile请求参数结构体
      class UpdateFileRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID。来源：ListWorkspaces 接口返回的 WorkspaceId</p>
        # @type WorkspaceId: String
        # @param FileId: <p>文件 ID。来源：CreateFile / ListFiles / GetFile 接口返回的 FileId</p>
        # @type FileId: String
        # @param FileConfig: <p>文件运行配置。不传则不更新配置</p>
        # @type FileConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileConfig`
        # @param FileType: <p>文件类型。取值：FILE（普通文件/脚本）、NOTEBOOK_FILE（Notebook）、SQL_FILE（SQL文件）。对应 common/domain/entity.proto EntityType</p>
        # @type FileType: String
        # @param BundleId: <p>绑定的 BundleId。来源：ListBundles 接口返回的 BundleId</p>
        # @type BundleId: String
        # @param BundleInfo: <p>绑定的 BundleInfo，JSON 字符串</p>
        # @type BundleInfo: String
        # @param Storage: <p>文件内容。不传则不更新内容</p>
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.FileStorage`
        # @param FileName: <p>目标文件名，非空且与当前文件名不同时执行 rename 动作。长度不超过 SCRIPT_NAME_MAX_LENGTH，禁止以 . 或 .. 开头/结尾，禁止空格、双点、控制字符及 Linux 保留名（参考 docs/linux_filename_rules.md）。与 ExtensionType 一起校验后缀合法性</p>
        # @type FileName: String
        # @param ParentFolderPath: <p>目标父目录路径，非空时执行 move 动作。根目录传 /；与 FileName 可同时出现，语义为「移动+重命名」。与 CreateFile 的 ParentFolderPath 保持一致</p>
        # @type ParentFolderPath: String
        # @param TargetFileType: <p>目标父目录的 FileType。取值：FOLDER、GIT_FOLDER。仅当 ParentFolderPath 非空时使用；缺省时按解析出的父目录实际类型处理</p>
        # @type TargetFileType: String
        # @param UpdateAction: <p>动作类型（选填，默认取值1，未来版本会强制校验）。取值：1 = UPDATE_CONTENT（仅更新 FileConfig / Storage / Bundle*，禁止传 FileName / ParentFolderPath / TargetFileType）；2 = RENAME（仅重命名，必须传 FileName，禁止传 ParentFolderPath / FileConfig / Storage / Bundle*）；3 = MOVE（仅移动，必须传 ParentFolderPath，禁止传 FileName / FileConfig / Storage / Bundle*）。参数互斥校验失败会返回 ParamIllegal 错误</p>
        # @type UpdateAction: Integer

        attr_accessor :WorkspaceId, :FileId, :FileConfig, :FileType, :BundleId, :BundleInfo, :Storage, :FileName, :ParentFolderPath, :TargetFileType, :UpdateAction

        def initialize(workspaceid=nil, fileid=nil, fileconfig=nil, filetype=nil, bundleid=nil, bundleinfo=nil, storage=nil, filename=nil, parentfolderpath=nil, targetfiletype=nil, updateaction=nil)
          @WorkspaceId = workspaceid
          @FileId = fileid
          @FileConfig = fileconfig
          @FileType = filetype
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @Storage = storage
          @FileName = filename
          @ParentFolderPath = parentfolderpath
          @TargetFileType = targetfiletype
          @UpdateAction = updateaction
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @FileId = params['FileId']
          unless params['FileConfig'].nil?
            @FileConfig = FileConfig.new
            @FileConfig.deserialize(params['FileConfig'])
          end
          @FileType = params['FileType']
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          unless params['Storage'].nil?
            @Storage = FileStorage.new
            @Storage.deserialize(params['Storage'])
          end
          @FileName = params['FileName']
          @ParentFolderPath = params['ParentFolderPath']
          @TargetFileType = params['TargetFileType']
          @UpdateAction = params['UpdateAction']
        end
      end

      # UpdateFile返回参数结构体
      class UpdateFileResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.FileInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = FileInfo.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateFolder请求参数结构体
      class UpdateFolderRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Folder: <p>待更新文件夹</p>
        # @type Folder: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`
        # @param OperationType: <p>操作类型</p><p>枚举值：</p><ul><li>1： 重命名</li><li>2： 移动</li></ul>
        # @type OperationType: String
        # @param FolderName: <p>重命名后的文件名，OperationType = 1时生效</p>
        # @type FolderName: String
        # @param TargetParent: <p>移动的目的文件夹，OperationType = 2时生效</p>
        # @type TargetParent: :class:`Tencentcloud::Databuddy.v20260715.models.FolderLocator`

        attr_accessor :WorkspaceId, :Folder, :OperationType, :FolderName, :TargetParent

        def initialize(workspaceid=nil, folder=nil, operationtype=nil, foldername=nil, targetparent=nil)
          @WorkspaceId = workspaceid
          @Folder = folder
          @OperationType = operationtype
          @FolderName = foldername
          @TargetParent = targetparent
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Folder'].nil?
            @Folder = FolderLocator.new
            @Folder.deserialize(params['Folder'])
          end
          @OperationType = params['OperationType']
          @FolderName = params['FolderName']
          unless params['TargetParent'].nil?
            @TargetParent = FolderLocator.new
            @TargetParent.deserialize(params['TargetParent'])
          end
        end
      end

      # UpdateFolder返回参数结构体
      class UpdateFolderResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>更新文件夹结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateFolderRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateFolderRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新文件夹回包
      class UpdateFolderRsp < TencentCloud::Common::AbstractModel
        # @param Status: <p>更新文件夹结果，true为成功</p>
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateFunction请求参数结构体
      class UpdateFunctionRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: 数据目录名称，必填
        # @type CatalogName: String
        # @param SchemaName: schema名称，必填
        # @type SchemaName: String
        # @param FunctionName: 函数名称，必填
        # @type FunctionName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String
        # @param NewComment: 新描述，可选，为空表示不修改注释
        # @type NewComment: String

        attr_accessor :CatalogName, :SchemaName, :FunctionName, :WorkspaceId, :NewComment

        def initialize(catalogname=nil, schemaname=nil, functionname=nil, workspaceid=nil, newcomment=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @FunctionName = functionname
          @WorkspaceId = workspaceid
          @NewComment = newcomment
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @FunctionName = params['FunctionName']
          @WorkspaceId = params['WorkspaceId']
          @NewComment = params['NewComment']
        end
      end

      # UpdateFunction返回参数结构体
      class UpdateFunctionResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateFunctionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateFunctionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改函数信息响应
      class UpdateFunctionRsp < TencentCloud::Common::AbstractModel
        # @param Function: 更新后的函数信息
        # @type Function: :class:`Tencentcloud::Databuddy.v20260715.models.FunctionInfo`

        attr_accessor :Function

        def initialize(function=nil)
          @Function = function
        end

        def deserialize(params)
          unless params['Function'].nil?
            @Function = FunctionInfo.new
            @Function.deserialize(params['Function'])
          end
        end
      end

      # UpdateLocation请求参数结构体
      class UpdateLocationRequest < TencentCloud::Common::AbstractModel
        # @param LocationName: 存储位置名，必填
        # @type LocationName: String
        # @param Updates: 更新location的操作列表，必填。通过 UpdateType 指定操作类型，支持的 UpdateType：modify_location_name（修改名称）、modify_location_comment（修改描述）、modify_location_properties（修改属性）、modify_file_event_subscription（操作COS文件事件订阅开关）
        # @type Updates: Array
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String
        # @param FileEventSubscription: COS 文件事件订阅配置，可选；不设置时不改动现有订阅（仅 COS 类型 Location 生效）。设置时：先按新配置重新订阅（同桶覆盖写，幂等），再修改 Location 元数据。与 Updates 中的 modify_file_event_subscription 配合表达开关操作：Updates 含该类型且本字段有值=开启/编辑订阅；Updates 含该类型且本字段未设置=关闭订阅；Updates 不含该类型时维持默认语义（不设置不动、设置覆盖）
        # @type FileEventSubscription: :class:`Tencentcloud::Databuddy.v20260715.models.CosEventSubscription`

        attr_accessor :LocationName, :Updates, :WorkspaceId, :FileEventSubscription

        def initialize(locationname=nil, updates=nil, workspaceid=nil, fileeventsubscription=nil)
          @LocationName = locationname
          @Updates = updates
          @WorkspaceId = workspaceid
          @FileEventSubscription = fileeventsubscription
        end

        def deserialize(params)
          @LocationName = params['LocationName']
          unless params['Updates'].nil?
            @Updates = []
            params['Updates'].each do |i|
              locationupdate_tmp = LocationUpdate.new
              locationupdate_tmp.deserialize(i)
              @Updates << locationupdate_tmp
            end
          end
          @WorkspaceId = params['WorkspaceId']
          unless params['FileEventSubscription'].nil?
            @FileEventSubscription = CosEventSubscription.new
            @FileEventSubscription.deserialize(params['FileEventSubscription'])
          end
        end
      end

      # UpdateLocation返回参数结构体
      class UpdateLocationResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateLocationRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateLocationRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改存储位置响应
      class UpdateLocationRsp < TencentCloud::Common::AbstractModel
        # @param Location: 修改后的存储位置详情
        # @type Location: :class:`Tencentcloud::Databuddy.v20260715.models.LocationInfo`
        # @param FileEventSubscription: COS 文件事件订阅明细（未订阅时为空）
        # @type FileEventSubscription: :class:`Tencentcloud::Databuddy.v20260715.models.CosEventSubscription`

        attr_accessor :Location, :FileEventSubscription

        def initialize(location=nil, fileeventsubscription=nil)
          @Location = location
          @FileEventSubscription = fileeventsubscription
        end

        def deserialize(params)
          unless params['Location'].nil?
            @Location = LocationInfo.new
            @Location.deserialize(params['Location'])
          end
          unless params['FileEventSubscription'].nil?
            @FileEventSubscription = CosEventSubscription.new
            @FileEventSubscription.deserialize(params['FileEventSubscription'])
          end
        end
      end

      # UpdateModel请求参数结构体
      class UpdateModelRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: 目录名称，必填
        # @type CatalogName: String
        # @param SchemaName: 模式名称，必填
        # @type SchemaName: String
        # @param ModelName: 模型名称，必填
        # @type ModelName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String
        # @param NewName: 新名称，可选，为空表示不修改名称
        # @type NewName: String
        # @param NewComment: 新注释，可选，为空表示不修改注释
        # @type NewComment: String

        attr_accessor :CatalogName, :SchemaName, :ModelName, :WorkspaceId, :NewName, :NewComment

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, workspaceid=nil, newname=nil, newcomment=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @WorkspaceId = workspaceid
          @NewName = newname
          @NewComment = newcomment
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @WorkspaceId = params['WorkspaceId']
          @NewName = params['NewName']
          @NewComment = params['NewComment']
        end
      end

      # UpdateModel返回参数结构体
      class UpdateModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateModelRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateModelRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改模型信息响应
      class UpdateModelRsp < TencentCloud::Common::AbstractModel
        # @param Model: 更新后的模型信息
        # @type Model: :class:`Tencentcloud::Databuddy.v20260715.models.ModelInfo`

        attr_accessor :Model

        def initialize(model=nil)
          @Model = model
        end

        def deserialize(params)
          unless params['Model'].nil?
            @Model = ModelInfo.new
            @Model.deserialize(params['Model'])
          end
        end
      end

      # UpdateModelVersion请求参数结构体
      class UpdateModelVersionRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>目录名称，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>模式名称，必填</p>
        # @type SchemaName: String
        # @param ModelName: <p>模型名称，必填</p>
        # @type ModelName: String
        # @param ModelVersion: <p>模型版本号，必填</p>
        # @type ModelVersion: Integer
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param AddedAliases: <p>要添加的别名，可选</p>
        # @type AddedAliases: Array
        # @param RemovedAliases: <p>要移除的别名，可选</p>
        # @type RemovedAliases: Array
        # @param NewComment: <p>新注释，可选，为空表示不修改注释</p>
        # @type NewComment: String

        attr_accessor :CatalogName, :SchemaName, :ModelName, :ModelVersion, :WorkspaceId, :AddedAliases, :RemovedAliases, :NewComment

        def initialize(catalogname=nil, schemaname=nil, modelname=nil, modelversion=nil, workspaceid=nil, addedaliases=nil, removedaliases=nil, newcomment=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ModelName = modelname
          @ModelVersion = modelversion
          @WorkspaceId = workspaceid
          @AddedAliases = addedaliases
          @RemovedAliases = removedaliases
          @NewComment = newcomment
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ModelName = params['ModelName']
          @ModelVersion = params['ModelVersion']
          @WorkspaceId = params['WorkspaceId']
          @AddedAliases = params['AddedAliases']
          @RemovedAliases = params['RemovedAliases']
          @NewComment = params['NewComment']
        end
      end

      # UpdateModelVersion返回参数结构体
      class UpdateModelVersionResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateModelVersionRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateModelVersionRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改模型版本信息响应
      class UpdateModelVersionRsp < TencentCloud::Common::AbstractModel
        # @param ModelVersion: 更新后的模型版本信息
        # @type ModelVersion: :class:`Tencentcloud::Databuddy.v20260715.models.ModelVersionInfo`

        attr_accessor :ModelVersion

        def initialize(modelversion=nil)
          @ModelVersion = modelversion
        end

        def deserialize(params)
          unless params['ModelVersion'].nil?
            @ModelVersion = ModelVersionInfo.new
            @ModelVersion.deserialize(params['ModelVersion'])
          end
        end
      end

      # 修改脱敏策略关联的 wrapper（三态语义：不传=保持/PolicyId非空=关联或更换/PolicyId空字符串=解绑）
      class UpdatePolicyAttaching < TencentCloud::Common::AbstractModel
        # @param PolicyId: 目标策略 ID；非空=关联/更换，空字符串=解绑；来源：ListDataMaskPolicies 返回的 Items[].PolicyId；一个脱敏标签同一时刻只能关联 1 个脱敏策略
        # @type PolicyId: String
        # @param WorkspaceId: 关联调用方的工作空间 ID；关联/更换场景必填且禁止传 all；解绑场景可选
        # @type WorkspaceId: String

        attr_accessor :PolicyId, :WorkspaceId

        def initialize(policyid=nil, workspaceid=nil)
          @PolicyId = policyid
          @WorkspaceId = workspaceid
        end

        def deserialize(params)
          @PolicyId = params['PolicyId']
          @WorkspaceId = params['WorkspaceId']
        end
      end

      # UpdateQuery请求参数结构体
      class UpdateQueryRequest < TencentCloud::Common::AbstractModel
        # @param QueryId: <p>SQL脚本ID，必填 来源CreateQuery / ListQueryRuns 接口返回的 QueryId</p>
        # @type QueryId: String
        # @param WorkspaceId: <p>工作空间ID，必填</p>
        # @type WorkspaceId: String
        # @param QueryConfig: <p>SQL脚本配置</p>
        # @type QueryConfig: :class:`Tencentcloud::Databuddy.v20260715.models.QueryConfig`
        # @param Storage: <p>SQL脚本存储信息</p>
        # @type Storage: :class:`Tencentcloud::Databuddy.v20260715.models.QueryStorage`

        attr_accessor :QueryId, :WorkspaceId, :QueryConfig, :Storage

        def initialize(queryid=nil, workspaceid=nil, queryconfig=nil, storage=nil)
          @QueryId = queryid
          @WorkspaceId = workspaceid
          @QueryConfig = queryconfig
          @Storage = storage
        end

        def deserialize(params)
          @QueryId = params['QueryId']
          @WorkspaceId = params['WorkspaceId']
          unless params['QueryConfig'].nil?
            @QueryConfig = QueryConfig.new
            @QueryConfig.deserialize(params['QueryConfig'])
          end
          unless params['Storage'].nil?
            @Storage = QueryStorage.new
            @Storage.deserialize(params['Storage'])
          end
        end
      end

      # UpdateQuery返回参数结构体
      class UpdateQueryResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>SQL脚本详情返回</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.QueryRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = QueryRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateScheduledTask请求参数结构体
      class UpdateScheduledTaskRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间 ID</p>
        # @type WorkspaceId: String
        # @param ScheduledTaskId: <p>定时任务唯一标识</p>
        # @type ScheduledTaskId: String
        # @param Files: <p>本次编辑新上传的文件列表，在 Prompt 中通过占位符 [file:FileId/Name] 引用；只需传本次新增的文件，历史文件已在沙箱中无需重传。</p>
        # @type Files: Array
        # @param Timezone: <p>标准时区</p>
        # @type Timezone: String
        # @param AlarmEnabled: <p>失败告警开关</p>
        # @type AlarmEnabled: Boolean
        # @param AlarmChannels: <p>告警渠道</p>
        # @type AlarmChannels: String
        # @param Prompts: <p>结构化提示词块（PATCH：非空数组=块模式全量替换并按块引用重算附件；空/未传=不更新；与 Prompt 互斥）</p>
        # @type Prompts: Array
        # @param AnalysisSpaceId: <p>分析空间 ID（不传=保持原值；传空串=解除绑定，数据分析任务解除后执行时默认使用隐藏智能体；非空=改为该分析空间，须为当前工作空间下存在的分析空间）</p>
        # @type AnalysisSpaceId: String
        # @param TimeZone: <p>调度时区（IANA，如 Asia/Shanghai）。不传保持原值，空串恢复部署地域默认时区；与 Timezone 同传时必须同值。</p>
        # @type TimeZone: String
        # @param Tags: <p>任务标签（英文逗号分隔，最多 256 字符，不含控制字符；不传保留，空串清空，非空覆盖）。</p>
        # @type Tags: String

        attr_accessor :WorkspaceId, :ScheduledTaskId, :Files, :Timezone, :AlarmEnabled, :AlarmChannels, :Prompts, :AnalysisSpaceId, :TimeZone, :Tags
        extend Gem::Deprecate
        deprecate :Timezone, :none, 2026, 12
        deprecate :Timezone=, :none, 2026, 12

        def initialize(workspaceid=nil, scheduledtaskid=nil, files=nil, alarmenabled=nil, alarmchannels=nil, prompts=nil, analysisspaceid=nil, timezone=nil, tags=nil)
          @WorkspaceId = workspaceid
          @ScheduledTaskId = scheduledtaskid
          @Files = files
          @AlarmEnabled = alarmenabled
          @AlarmChannels = alarmchannels
          @Prompts = prompts
          @AnalysisSpaceId = analysisspaceid
          @TimeZone = timezone
          @Tags = tags
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @ScheduledTaskId = params['ScheduledTaskId']
          unless params['Files'].nil?
            @Files = []
            params['Files'].each do |i|
              scheduledtaskfile_tmp = ScheduledTaskFile.new
              scheduledtaskfile_tmp.deserialize(i)
              @Files << scheduledtaskfile_tmp
            end
          end
          @AlarmEnabled = params['AlarmEnabled']
          @AlarmChannels = params['AlarmChannels']
          unless params['Prompts'].nil?
            @Prompts = []
            params['Prompts'].each do |i|
              scheduledtaskpromptblock_tmp = ScheduledTaskPromptBlock.new
              scheduledtaskpromptblock_tmp.deserialize(i)
              @Prompts << scheduledtaskpromptblock_tmp
            end
          end
          @AnalysisSpaceId = params['AnalysisSpaceId']
          @TimeZone = params['TimeZone']
          @Tags = params['Tags']
        end
      end

      # UpdateScheduledTask返回参数结构体
      class UpdateScheduledTaskResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>更新后的定时任务详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateScheduledTaskRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateScheduledTaskRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新定时任务响应
      class UpdateScheduledTaskRsp < TencentCloud::Common::AbstractModel
        # @param Task: <p>定时任务</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Task: :class:`Tencentcloud::Databuddy.v20260715.models.ScheduledTaskDetail`

        attr_accessor :Task

        def initialize(task=nil)
          @Task = task
        end

        def deserialize(params)
          unless params['Task'].nil?
            @Task = ScheduledTaskDetail.new
            @Task.deserialize(params['Task'])
          end
        end
      end

      # UpdateSchema请求参数结构体
      class UpdateSchemaRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema名称，必填</p>
        # @type SchemaName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param NewComment: <p>新描述，可选，为空表示不修改注释</p>
        # @type NewComment: String
        # @param ConnectionId: <p>数据源连接ID，可选。分析版catalog不支持写操作，传入非空时返回错误。可通过 ListConnections 获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :WorkspaceId, :NewComment, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, workspaceid=nil, newcomment=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @WorkspaceId = workspaceid
          @NewComment = newcomment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @WorkspaceId = params['WorkspaceId']
          @NewComment = params['NewComment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # UpdateSchema返回参数结构体
      class UpdateSchemaResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateSchemaRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateSchemaRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改 schema 信息响应
      class UpdateSchemaRsp < TencentCloud::Common::AbstractModel
        # @param Schema: <p>更新后的 schema 信息</p>
        # @type Schema: :class:`Tencentcloud::Databuddy.v20260715.models.Schema`

        attr_accessor :Schema

        def initialize(schema=nil)
          @Schema = schema
        end

        def deserialize(params)
          unless params['Schema'].nil?
            @Schema = Schema.new
            @Schema.deserialize(params['Schema'])
          end
        end
      end

      # 修改安全规范的 wrapper（区分未传与显式清空）；不传该字段=保持原值；传空数组=显式清空；传非空=覆盖更新
      class UpdateSecurityTypes < TencentCloud::Common::AbstractModel
        # @param SecurityTypes: 安全规范列表（覆盖更新；空数组 = 显式清空）；取值范围：PII / GDPR / HIPAA / PCI-DSS / CCPA / PDPA
        # @type SecurityTypes: Array

        attr_accessor :SecurityTypes

        def initialize(securitytypes=nil)
          @SecurityTypes = securitytypes
        end

        def deserialize(params)
          @SecurityTypes = params['SecurityTypes']
        end
      end

      # UpdateSemanticModel请求参数结构体
      class UpdateSemanticModelRequest < TencentCloud::Common::AbstractModel
        # @param YamlContent: <p>YAML</p>
        # @type YamlContent: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param Async: <p>异步开关,缺省false保持同步</p>
        # @type Async: Boolean
        # @param Force: <p>强制下线开关,缺省false保持存量校验;Async+Force可组合</p>
        # @type Force: Boolean

        attr_accessor :YamlContent, :WorkspaceId, :Async, :Force

        def initialize(yamlcontent=nil, workspaceid=nil, async=nil, force=nil)
          @YamlContent = yamlcontent
          @WorkspaceId = workspaceid
          @Async = async
          @Force = force
        end

        def deserialize(params)
          @YamlContent = params['YamlContent']
          @WorkspaceId = params['WorkspaceId']
          @Async = params['Async']
          @Force = params['Force']
        end
      end

      # UpdateSemanticModel返回参数结构体
      class UpdateSemanticModelResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.YamlOpRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = YamlOpRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateTableColumn请求参数结构体
      class UpdateTableColumnRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名称，必填</p>
        # @type SchemaName: String
        # @param TableName: <p>表名，必填</p>
        # @type TableName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param Columns: <p>字段描述列表，必填</p>
        # @type Columns: Array
        # @param ConnectionId: <p>数据源连接ID，可选。分析版catalog不支持写操作，传入非空时返回错误。可通过 ListConnections 获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :TableName, :WorkspaceId, :Columns, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, tablename=nil, workspaceid=nil, columns=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @TableName = tablename
          @WorkspaceId = workspaceid
          @Columns = columns
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @TableName = params['TableName']
          @WorkspaceId = params['WorkspaceId']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              columnbrief_tmp = ColumnBrief.new
              columnbrief_tmp.deserialize(i)
              @Columns << columnbrief_tmp
            end
          end
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # UpdateTableColumn返回参数结构体
      class UpdateTableColumnResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateTableColumnRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateTableColumnRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改表字段描述响应
      class UpdateTableColumnRsp < TencentCloud::Common::AbstractModel
        # @param Result: 整体结果，true表示全部成功
        # @type Result: Boolean
        # @param FailedColumns: 失败的字段列表（部分成功场景），全部成功时为空
        # @type FailedColumns: Array

        attr_accessor :Result, :FailedColumns

        def initialize(result=nil, failedcolumns=nil)
          @Result = result
          @FailedColumns = failedcolumns
        end

        def deserialize(params)
          @Result = params['Result']
          unless params['FailedColumns'].nil?
            @FailedColumns = []
            params['FailedColumns'].each do |i|
              columnerrormessages_tmp = ColumnErrorMessages.new
              columnerrormessages_tmp.deserialize(i)
              @FailedColumns << columnerrormessages_tmp
            end
          end
        end
      end

      # UpdateTable请求参数结构体
      class UpdateTableRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: <p>数据目录名称，必填</p>
        # @type CatalogName: String
        # @param SchemaName: <p>数据库名称，必填</p>
        # @type SchemaName: String
        # @param TableName: <p>表名，必填</p>
        # @type TableName: String
        # @param WorkspaceId: <p>调用时所在workspace唯一id，必填</p>
        # @type WorkspaceId: String
        # @param NewName: <p>新名称，可选，为空表示不修改名称</p>
        # @type NewName: String
        # @param NewComment: <p>新描述，可选，为空表示不修改注释</p>
        # @type NewComment: String
        # @param ConnectionId: <p>数据源连接ID，可选。分析版catalog不支持写操作，传入非空时返回错误。可通过 ListConnections 获取</p>
        # @type ConnectionId: String
        # @param CatalogSource: <p>数据目录来源，可选（Setats融合新增字段）。取值：METALAKE（专业版tclake）/ CONNECTION（分析版Linked Catalog）/ SETATS（Setats元数据）。路由优先级：显式非空CatalogSource &gt; 非空ConnectionId（视为CONNECTION）&gt; 默认METALAKE；CatalogSource非空时ConnectionId将被忽略。</p>
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :TableName, :WorkspaceId, :NewName, :NewComment, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, tablename=nil, workspaceid=nil, newname=nil, newcomment=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @TableName = tablename
          @WorkspaceId = workspaceid
          @NewName = newname
          @NewComment = newcomment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @TableName = params['TableName']
          @WorkspaceId = params['WorkspaceId']
          @NewName = params['NewName']
          @NewComment = params['NewComment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # UpdateTable返回参数结构体
      class UpdateTableResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateTableRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateTableRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改表信息响应
      class UpdateTableRsp < TencentCloud::Common::AbstractModel
        # @param Table: 更新后的表信息
        # @type Table: :class:`Tencentcloud::Databuddy.v20260715.models.TableInfo`

        attr_accessor :Table

        def initialize(table=nil)
          @Table = table
        end

        def deserialize(params)
          unless params['Table'].nil?
            @Table = TableInfo.new
            @Table.deserialize(params['Table'])
          end
        end
      end

      # 修改标签入参
      class UpdateTagInfo < TencentCloud::Common::AbstractModel
        # @param TagId: 标签ID（必填）；来源：ListTags 返回的 Items[].TagId 或 CreateTags 返回的 TagIds[]
        # @type TagId: Integer
        # @param Name: 标签名称（可选；系统标签 SourceType=1 不可改）
        # @type Name: String
        # @param Description: 标签描述（可选）
        # @type Description: String
        # @param Control: 管控状态（可选，不传则保持原值不变）；枚举值：1-UNCONTROLLED，2-SYSTEM_CONTROLLED，3-CUSTOMER_CONTROLLED
        # @type Control: Integer
        # @param TagValues: 标签值列表（可选；系统标签 SourceType=1 不可改）；TagValues[].TagValueId 来源：ListTags 返回的 Items[].TagValues[].TagValueId（0 表示新增）
        # @type TagValues: Array
        # @param SecurityTypes: 安全规范变更（仅 Type=4 脱敏标签有效）；不传=保持原值；传 SecurityTypes.Values=[]（空数组）=显式清空；传非空=覆盖更新；枚举值：PII/GDPR/HIPAA/PCI-DSS/CCPA/PDPA
        # @type SecurityTypes: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateSecurityTypes`
        # @param Policy: 脱敏策略关联变更（仅 Type=4 脱敏标签有效）；不传=保持原关联不动；PolicyId 非空=关联/更换；PolicyId 空字符串=解绑；⚠️ 一个脱敏标签同一时刻只能关联 1 个脱敏策略
        # @type Policy: :class:`Tencentcloud::Databuddy.v20260715.models.UpdatePolicyAttaching`

        attr_accessor :TagId, :Name, :Description, :Control, :TagValues, :SecurityTypes, :Policy

        def initialize(tagid=nil, name=nil, description=nil, control=nil, tagvalues=nil, securitytypes=nil, policy=nil)
          @TagId = tagid
          @Name = name
          @Description = description
          @Control = control
          @TagValues = tagvalues
          @SecurityTypes = securitytypes
          @Policy = policy
        end

        def deserialize(params)
          @TagId = params['TagId']
          @Name = params['Name']
          @Description = params['Description']
          @Control = params['Control']
          unless params['TagValues'].nil?
            @TagValues = []
            params['TagValues'].each do |i|
              updatetagvalueinfo_tmp = UpdateTagValueInfo.new
              updatetagvalueinfo_tmp.deserialize(i)
              @TagValues << updatetagvalueinfo_tmp
            end
          end
          unless params['SecurityTypes'].nil?
            @SecurityTypes = UpdateSecurityTypes.new
            @SecurityTypes.deserialize(params['SecurityTypes'])
          end
          unless params['Policy'].nil?
            @Policy = UpdatePolicyAttaching.new
            @Policy.deserialize(params['Policy'])
          end
        end
      end

      # 修改标签值入参
      class UpdateTagValueInfo < TencentCloud::Common::AbstractModel
        # @param TagValueId: 标签值ID（必填）；0 表示新增；来源：ListTags 返回的 Items[].TagValues[].TagValueId
        # @type TagValueId: Integer
        # @param TagValue: 标签值内容（可选，不传则保持原值）
        # @type TagValue: String
        # @param Weight: 标签值权重（可选，不传则保持原值）
        # @type Weight: Integer
        # @param DeleteFlag: 删除标志：true-删除该标签值，false-保留
        # @type DeleteFlag: Boolean

        attr_accessor :TagValueId, :TagValue, :Weight, :DeleteFlag

        def initialize(tagvalueid=nil, tagvalue=nil, weight=nil, deleteflag=nil)
          @TagValueId = tagvalueid
          @TagValue = tagvalue
          @Weight = weight
          @DeleteFlag = deleteflag
        end

        def deserialize(params)
          @TagValueId = params['TagValueId']
          @TagValue = params['TagValue']
          @Weight = params['Weight']
          @DeleteFlag = params['DeleteFlag']
        end
      end

      # UpdateTags请求参数结构体
      class UpdateTagsRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID（必填）</p>
        # @type WorkspaceId: String
        # @param Tags: <p>要修改的标签列表（必填）</p>
        # @type Tags: Array

        attr_accessor :WorkspaceId, :Tags

        def initialize(workspaceid=nil, tags=nil)
          @WorkspaceId = workspaceid
          @Tags = tags
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              updatetaginfo_tmp = UpdateTagInfo.new
              updatetaginfo_tmp.deserialize(i)
              @Tags << updatetaginfo_tmp
            end
          end
        end
      end

      # UpdateTags返回参数结构体
      class UpdateTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>返回结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改标签响应
      class UpdateTagsRsp < TencentCloud::Common::AbstractModel
        # @param Message: 响应消息
        # @type Message: String
        # @param TagIds: 受影响的标签ID列表
        # @type TagIds: Array

        attr_accessor :Message, :TagIds

        def initialize(message=nil, tagids=nil)
          @Message = message
          @TagIds = tagids
        end

        def deserialize(params)
          @Message = params['Message']
          @TagIds = params['TagIds']
        end
      end

      # UpdateView请求参数结构体
      class UpdateViewRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: 数据目录名称，必填
        # @type CatalogName: String
        # @param SchemaName: 数据库名称，必填
        # @type SchemaName: String
        # @param ViewName: View名，必填
        # @type ViewName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String
        # @param NewName: 新名称，可选，为空表示不修改名称
        # @type NewName: String
        # @param NewComment: 新描述，可选，为空表示不修改注释
        # @type NewComment: String
        # @param ConnectionId: 数据源连接ID，可选（融合版新增字段）
        # @type ConnectionId: String
        # @param CatalogSource: 数据目录来源，可选（Setats 融合新增字段）；取值参考 CatalogSourceEnum：METALAKE / CONNECTION / SETATS；路由优先级：显式非空 CatalogSource > 非空 ConnectionId（视为 CONNECTION）> 默认 METALAKE；行为说明：METALAKE 下发 tcLake 引擎（支持改视图名+描述）；CONNECTION 外接直连数据源不支持修改视图，一律返回 CATALOG_SOURCE_NOT_SUPPORTED；SETATS 待支持。
        # @type CatalogSource: String

        attr_accessor :CatalogName, :SchemaName, :ViewName, :WorkspaceId, :NewName, :NewComment, :ConnectionId, :CatalogSource

        def initialize(catalogname=nil, schemaname=nil, viewname=nil, workspaceid=nil, newname=nil, newcomment=nil, connectionid=nil, catalogsource=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @ViewName = viewname
          @WorkspaceId = workspaceid
          @NewName = newname
          @NewComment = newcomment
          @ConnectionId = connectionid
          @CatalogSource = catalogsource
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @ViewName = params['ViewName']
          @WorkspaceId = params['WorkspaceId']
          @NewName = params['NewName']
          @NewComment = params['NewComment']
          @ConnectionId = params['ConnectionId']
          @CatalogSource = params['CatalogSource']
        end
      end

      # UpdateView返回参数结构体
      class UpdateViewResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateViewRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateViewRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改视图信息响应
      class UpdateViewRsp < TencentCloud::Common::AbstractModel
        # @param View: 更新后的视图信息
        # @type View: :class:`Tencentcloud::Databuddy.v20260715.models.ViewInfo`

        attr_accessor :View

        def initialize(view=nil)
          @View = view
        end

        def deserialize(params)
          unless params['View'].nil?
            @View = ViewInfo.new
            @View.deserialize(params['View'])
          end
        end
      end

      # UpdateVolume请求参数结构体
      class UpdateVolumeRequest < TencentCloud::Common::AbstractModel
        # @param CatalogName: 目录名称，必填
        # @type CatalogName: String
        # @param SchemaName: 模式名称，必填
        # @type SchemaName: String
        # @param VolumeName: 数据卷名称，必填
        # @type VolumeName: String
        # @param WorkspaceId: 调用时所在workspace唯一id，必填
        # @type WorkspaceId: String
        # @param NewName: 新名称，可选，为空表示不修改名称
        # @type NewName: String
        # @param NewComment: 新注释，可选，为空表示不修改注释
        # @type NewComment: String

        attr_accessor :CatalogName, :SchemaName, :VolumeName, :WorkspaceId, :NewName, :NewComment

        def initialize(catalogname=nil, schemaname=nil, volumename=nil, workspaceid=nil, newname=nil, newcomment=nil)
          @CatalogName = catalogname
          @SchemaName = schemaname
          @VolumeName = volumename
          @WorkspaceId = workspaceid
          @NewName = newname
          @NewComment = newcomment
        end

        def deserialize(params)
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @VolumeName = params['VolumeName']
          @WorkspaceId = params['WorkspaceId']
          @NewName = params['NewName']
          @NewComment = params['NewComment']
        end
      end

      # UpdateVolume返回参数结构体
      class UpdateVolumeResponse < TencentCloud::Common::AbstractModel
        # @param Data: 返回结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateVolumeRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateVolumeRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改数据卷信息响应
      class UpdateVolumeRsp < TencentCloud::Common::AbstractModel
        # @param Volume: 更新后的数据卷信息
        # @type Volume: :class:`Tencentcloud::Databuddy.v20260715.models.Volume`

        attr_accessor :Volume

        def initialize(volume=nil)
          @Volume = volume
        end

        def deserialize(params)
          unless params['Volume'].nil?
            @Volume = Volume.new
            @Volume.deserialize(params['Volume'])
          end
        end
      end

      # UpdateWorkflow请求参数结构体
      class UpdateWorkflowRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取。必填</p>
        # @type WorkspaceId: String
        # @param WorkflowId: <p>待更新的工作流ID，可通过 ListWorkflows 获取。必填</p>
        # @type WorkflowId: String
        # @param FieldToRemoveList: <p>需要清空的字段名列表，用于将指定字段重置为空。每项为斜杠分隔的字段路径（如 /BaseInfo/Description、/ParamList:[参数ID]），路径段与 NewSetting 字段名一致；列表字段用 字段名:[主键值] 定位单个元素、不带 [] 表示清空整个列表；workflowId、workspaceId、baseInfo 等标识类受保护字段不可删除，路径无效或未命中将返回 InvalidParameterValue 报错。</p>
        # @type FieldToRemoveList: Array
        # @param NewSetting: <p>更新后的工作流配置，仅传入需要变更的部分即可</p>
        # @type NewSetting: :class:`Tencentcloud::Databuddy.v20260715.models.Workflow`

        attr_accessor :WorkspaceId, :WorkflowId, :FieldToRemoveList, :NewSetting

        def initialize(workspaceid=nil, workflowid=nil, fieldtoremovelist=nil, newsetting=nil)
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @FieldToRemoveList = fieldtoremovelist
          @NewSetting = newsetting
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @FieldToRemoveList = params['FieldToRemoveList']
          unless params['NewSetting'].nil?
            @NewSetting = Workflow.new
            @NewSetting.deserialize(params['NewSetting'])
          end
        end
      end

      # UpdateWorkflow返回参数结构体
      class UpdateWorkflowResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>更新工作流响应内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateWorkflowRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateWorkflowRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateWorkflowRsp
      class UpdateWorkflowRsp < TencentCloud::Common::AbstractModel
        # @param Status: 更新状态，true 表示成功
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateWorkspaceGroupsRoles请求参数结构体
      class UpdateWorkspaceGroupsRolesRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: 用户组ID，可通过 ListWorkspaceGroups 接口获取
        # @type GroupIds: Array
        # @param WorkspaceId: 工作空间ID
        # @type WorkspaceId: String
        # @param RoleIds: 角色ID，可通过 ListWorkspaceRoles 接口获取
        # @type RoleIds: Array

        attr_accessor :GroupIds, :WorkspaceId, :RoleIds

        def initialize(groupids=nil, workspaceid=nil, roleids=nil)
          @GroupIds = groupids
          @WorkspaceId = workspaceid
          @RoleIds = roleids
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
          @WorkspaceId = params['WorkspaceId']
          @RoleIds = params['RoleIds']
        end
      end

      # UpdateWorkspaceGroupsRoles返回参数结构体
      class UpdateWorkspaceGroupsRolesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 修改工作空间用户组角色是否成功
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PlatformStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlatformStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateWorkspaceGroupsTags请求参数结构体
      class UpdateWorkspaceGroupsTagsRequest < TencentCloud::Common::AbstractModel
        # @param GroupIds: <p>必填，用户组ID列表，单次最多100个；可通过 ListWorkspaceGroups 接口获取</p>
        # @type GroupIds: Array
        # @param WorkspaceId: <p>必填，工作空间ID</p>
        # @type WorkspaceId: String
        # @param Tags: <p>标签列表，覆盖写用户组的标签；传即覆盖更新，不传或为空则清除全部标签</p>
        # @type Tags: Array

        attr_accessor :GroupIds, :WorkspaceId, :Tags

        def initialize(groupids=nil, workspaceid=nil, tags=nil)
          @GroupIds = groupids
          @WorkspaceId = workspaceid
          @Tags = tags
        end

        def deserialize(params)
          @GroupIds = params['GroupIds']
          @WorkspaceId = params['WorkspaceId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              usertaginfo_tmp = UserTagInfo.new
              usertaginfo_tmp.deserialize(i)
              @Tags << usertaginfo_tmp
            end
          end
        end
      end

      # UpdateWorkspaceGroupsTags返回参数结构体
      class UpdateWorkspaceGroupsTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>修改工作空间用户组标签响应</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateWorkspaceGroupsTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateWorkspaceGroupsTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改工作空间用户组标签响应
      class UpdateWorkspaceGroupsTagsRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateWorkspace请求参数结构体
      class UpdateWorkspaceRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param WorkspaceName: <p>工作空间名称，max_len=128</p>
        # @type WorkspaceName: String
        # @param Description: <p>工作空间描述，max_len=300</p>
        # @type Description: String

        attr_accessor :WorkspaceId, :WorkspaceName, :Description

        def initialize(workspaceid=nil, workspacename=nil, description=nil)
          @WorkspaceId = workspaceid
          @WorkspaceName = workspacename
          @Description = description
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkspaceName = params['WorkspaceName']
          @Description = params['Description']
        end
      end

      # UpdateWorkspace返回参数结构体
      class UpdateWorkspaceResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>操作结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateWorkspaceRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateWorkspaceRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateWorkspaceRole请求参数结构体
      class UpdateWorkspaceRoleRequest < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间ID
        # @type WorkspaceId: String
        # @param BasicInfo: 角色信息
        # @type BasicInfo: :class:`Tencentcloud::Databuddy.v20260715.models.RoleBasicInfo`
        # @param Permissions: 功能点权限
        # @type Permissions: Array

        attr_accessor :WorkspaceId, :BasicInfo, :Permissions

        def initialize(workspaceid=nil, basicinfo=nil, permissions=nil)
          @WorkspaceId = workspaceid
          @BasicInfo = basicinfo
          @Permissions = permissions
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['BasicInfo'].nil?
            @BasicInfo = RoleBasicInfo.new
            @BasicInfo.deserialize(params['BasicInfo'])
          end
          unless params['Permissions'].nil?
            @Permissions = []
            params['Permissions'].each do |i|
              rolepermission_tmp = RolePermission.new
              rolepermission_tmp.deserialize(i)
              @Permissions << rolepermission_tmp
            end
          end
        end
      end

      # UpdateWorkspaceRole返回参数结构体
      class UpdateWorkspaceRoleResponse < TencentCloud::Common::AbstractModel
        # @param Data: 更新工作空间角色结果
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateWorkspaceRoleResult`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateWorkspaceRoleResult.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 更新工作空间角色结果
      class UpdateWorkspaceRoleResult < TencentCloud::Common::AbstractModel
        # @param Status: 更新工作空间角色是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 修改工作空间响应
      class UpdateWorkspaceRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # UpdateWorkspaceUsersRoles请求参数结构体
      class UpdateWorkspaceUsersRolesRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>用户ID</p>
        # @type UserUins: Array
        # @param WorkspaceId: <p>工作空间ID</p>
        # @type WorkspaceId: String
        # @param RoleIds: <p>角色ID，可通过 ListWorkspaceRoles 接口获取</p>
        # @type RoleIds: Array

        attr_accessor :UserUins, :WorkspaceId, :RoleIds

        def initialize(useruins=nil, workspaceid=nil, roleids=nil)
          @UserUins = useruins
          @WorkspaceId = workspaceid
          @RoleIds = roleids
        end

        def deserialize(params)
          @UserUins = params['UserUins']
          @WorkspaceId = params['WorkspaceId']
          @RoleIds = params['RoleIds']
        end
      end

      # UpdateWorkspaceUsersRoles返回参数结构体
      class UpdateWorkspaceUsersRolesResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>结果</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.PlatformStatusRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = PlatformStatusRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # UpdateWorkspaceUsersTags请求参数结构体
      class UpdateWorkspaceUsersTagsRequest < TencentCloud::Common::AbstractModel
        # @param UserUins: <p>必填，用户UIN列表，单次最多100个</p>
        # @type UserUins: Array
        # @param WorkspaceId: <p>必填，工作空间ID</p>
        # @type WorkspaceId: String
        # @param Tags: <p>待更新的标签集合（标签维度及标签值通过 ID 指定），覆盖更新语义：传入后将被覆盖为目标用户的全部直绑标签，不传或传空数组则清空目标用户的所有直绑标签。每个元素中 TagId 必填，Values[].TagValueId 必填；传入的 TagValue、Source、GroupNames 服务端不读取，无需传入。标签维度与标签值可先通过 CreateTags / CreateTagValues 创建，再通过 ListTags 获取 ID（TagId 取 Items[].TagId，TagValueId 取 Items[].TagValues[].TagValueId）。</p>
        # @type Tags: Array

        attr_accessor :UserUins, :WorkspaceId, :Tags

        def initialize(useruins=nil, workspaceid=nil, tags=nil)
          @UserUins = useruins
          @WorkspaceId = workspaceid
          @Tags = tags
        end

        def deserialize(params)
          @UserUins = params['UserUins']
          @WorkspaceId = params['WorkspaceId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              usertaginfo_tmp = UserTagInfo.new
              usertaginfo_tmp.deserialize(i)
              @Tags << usertaginfo_tmp
            end
          end
        end
      end

      # UpdateWorkspaceUsersTags返回参数结构体
      class UpdateWorkspaceUsersTagsResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>修改工作空间用户标签响应</p>
        # @type Data: :class:`Tencentcloud::Databuddy.v20260715.models.UpdateWorkspaceUsersTagsRsp`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = UpdateWorkspaceUsersTagsRsp.new
            @Data.deserialize(params['Data'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 修改工作空间用户标签响应
      class UpdateWorkspaceUsersTagsRsp < TencentCloud::Common::AbstractModel
        # @param Status: 操作是否成功
        # @type Status: Boolean

        attr_accessor :Status

        def initialize(status=nil)
          @Status = status
        end

        def deserialize(params)
          @Status = params['Status']
        end
      end

      # 用户对资产的操作信息
      class UserActivityInfo < TencentCloud::Common::AbstractModel
        # @param IsFavorite: 是否收藏
        # - true  是
        # - false 否
        # @type IsFavorite: Boolean
        # @param LastViewTime: 上次查看时间
        # @type LastViewTime: String

        attr_accessor :IsFavorite, :LastViewTime

        def initialize(isfavorite=nil, lastviewtime=nil)
          @IsFavorite = isfavorite
          @LastViewTime = lastviewtime
        end

        def deserialize(params)
          @IsFavorite = params['IsFavorite']
          @LastViewTime = params['LastViewTime']
        end
      end

      # 用户基本信息
      class UserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: <p>uin</p>
        # @type UserUin: String
        # @param UserName: <p>子用户名称</p>
        # @type UserName: String
        # @param Nickname: <p>子用户昵称</p>
        # @type Nickname: String
        # @param UserTag: <p>0: 普通用户 1: entraId用户</p>
        # @type UserTag: String

        attr_accessor :UserUin, :UserName, :Nickname, :UserTag

        def initialize(useruin=nil, username=nil, nickname=nil, usertag=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @UserTag = usertag
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          @UserTag = params['UserTag']
        end
      end

      # 用户/用户组标签维度信息（用户管理域独立结构，与通用 TagInfo 解耦，仅供用户/用户组标签接口使用）
      class UserTagInfo < TencentCloud::Common::AbstractModel
        # @param TagId: <p>标签维度ID。ID 模式写接口（UpdateWorkspaceUsersTags / UpdateWorkspaceGroupsTags）中必填，可通过 ListTags 接口出参 Items[].TagId 获取，也可通过 CreateTags 创建后获取；按名称模式接口（AttachWorkspaceUserTags / DetachWorkspaceUserTags）中无需传入；查询接口出参中回填。ID 不存在或已删除时接口报错 TagNotExist</p>
        # @type TagId: String
        # @param TagName: <p>标签名称。按名称模式接口（AttachWorkspaceUserTags / DetachWorkspaceUserTags）中必填；ID 模式写接口（UpdateWorkspaceUsersTags / UpdateWorkspaceGroupsTags）中无需传入，服务端忽略；查询接口出参中回填</p>
        # @type TagName: String
        # @param Values: <p>该标签维度下绑定的标签值集合，元素结构见 TagValueInfo。ID 模式写接口中元素 TagValueId 必填；按名称模式接口中元素 TagValue 必填；查询接口出参中回填</p>
        # @type Values: Array

        attr_accessor :TagId, :TagName, :Values

        def initialize(tagid=nil, tagname=nil, values=nil)
          @TagId = tagid
          @TagName = tagname
          @Values = values
        end

        def deserialize(params)
          @TagId = params['TagId']
          @TagName = params['TagName']
          unless params['Values'].nil?
            @Values = []
            params['Values'].each do |i|
              tagvalueinfo_tmp = TagValueInfo.new
              tagvalueinfo_tmp.deserialize(i)
              @Values << tagvalueinfo_tmp
            end
          end
        end
      end

      # 视图信息
      class ViewInfo < TencentCloud::Common::AbstractModel
        # @param Name: 表名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Comment: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Comment: String
        # @param Columns: 字段信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param Properties: 属性值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: Array
        # @param Audit: 编辑者
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param MetaOwner: owner信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param AssetGuid: 资产全局唯一ID
        # @type AssetGuid: String
        # @param PermissionDetail: 当前用户对该实体的权限信息
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: 标签信息列表。注意：仅当请求中 FetchTags=true 时返回，默认不返回
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :Name, :Comment, :Columns, :Properties, :Audit, :MetaOwner, :AssetGuid, :PermissionDetail, :Tags

        def initialize(name=nil, comment=nil, columns=nil, properties=nil, audit=nil, metaowner=nil, assetguid=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @Comment = comment
          @Columns = columns
          @Properties = properties
          @Audit = audit
          @MetaOwner = metaowner
          @AssetGuid = assetguid
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Comment = params['Comment']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              columninfo_tmp = ColumnInfo.new
              columninfo_tmp.deserialize(i)
              @Columns << columninfo_tmp
            end
          end
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @AssetGuid = params['AssetGuid']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # 数据卷信息
      class Volume < TencentCloud::Common::AbstractModel
        # @param Name: <p>名称</p>
        # @type Name: String
        # @param CatalogName: <p>catalog信息</p>
        # @type CatalogName: String
        # @param SchemaName: <p>schema 信息</p>
        # @type SchemaName: String
        # @param Comment: <p>模型描述</p>
        # @type Comment: String
        # @param StorageLocation: <p>存储位置</p>
        # @type StorageLocation: String
        # @param Properties: <p>扩展数据</p>
        # @type Properties: Array
        # @param Audit: <p>审计数据</p>
        # @type Audit: :class:`Tencentcloud::Databuddy.v20260715.models.Audit`
        # @param Type: 数据卷类型，取值：MANAGED(内部管理)、EXTERNAL(外部存储)
        # @type Type: String
        # @param MetaOwner: <p>责任人信息</p>
        # @type MetaOwner: :class:`Tencentcloud::Databuddy.v20260715.models.MetaOwner`
        # @param AssetGuid: <p>资产全局唯一ID</p>
        # @type AssetGuid: String
        # @param PermissionDetail: <p>当前用户对该实体的权限信息</p>
        # @type PermissionDetail: :class:`Tencentcloud::Databuddy.v20260715.models.PermissionDetail`
        # @param Tags: <p>标签信息列表。注意：仅当请求中 FetchTags=true 时返回，默认不返回</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array

        attr_accessor :Name, :CatalogName, :SchemaName, :Comment, :StorageLocation, :Properties, :Audit, :Type, :MetaOwner, :AssetGuid, :PermissionDetail, :Tags

        def initialize(name=nil, catalogname=nil, schemaname=nil, comment=nil, storagelocation=nil, properties=nil, audit=nil, type=nil, metaowner=nil, assetguid=nil, permissiondetail=nil, tags=nil)
          @Name = name
          @CatalogName = catalogname
          @SchemaName = schemaname
          @Comment = comment
          @StorageLocation = storagelocation
          @Properties = properties
          @Audit = audit
          @Type = type
          @MetaOwner = metaowner
          @AssetGuid = assetguid
          @PermissionDetail = permissiondetail
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @CatalogName = params['CatalogName']
          @SchemaName = params['SchemaName']
          @Comment = params['Comment']
          @StorageLocation = params['StorageLocation']
          unless params['Properties'].nil?
            @Properties = []
            params['Properties'].each do |i|
              kvpair_tmp = KVPair.new
              kvpair_tmp.deserialize(i)
              @Properties << kvpair_tmp
            end
          end
          unless params['Audit'].nil?
            @Audit = Audit.new
            @Audit.deserialize(params['Audit'])
          end
          @Type = params['Type']
          unless params['MetaOwner'].nil?
            @MetaOwner = MetaOwner.new
            @MetaOwner.deserialize(params['MetaOwner'])
          end
          @AssetGuid = params['AssetGuid']
          unless params['PermissionDetail'].nil?
            @PermissionDetail = PermissionDetail.new
            @PermissionDetail.deserialize(params['PermissionDetail'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              commontaginfo_tmp = CommonTagInfo.new
              commontaginfo_tmp.deserialize(i)
              @Tags << commontaginfo_tmp
            end
          end
        end
      end

      # 工作流完整配置
      class Workflow < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: <p>工作空间ID，可通过 ListWorkspaces 获取</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param BaseInfo: <p>工作流基本信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BaseInfo: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowBaseInfo`
        # @param Trigger: <p>工作流调度配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Trigger: Array
        # @param ParamList: <p>工作流参数列表 参数名必填且只能包含数字、大小写字母、空格、.$@#!%^&amp;*()-_+=&gt; 最长128个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamList: Array
        # @param LabelList: <p>标签 标签名必填且只能包含数字、大小写字母、空格、.$@#!%^&amp;*()-_+=&gt;'，最长128个字符</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelList: Array
        # @param Alarm: <p>工作流告警配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alarm: :class:`Tencentcloud::Databuddy.v20260715.models.AlarmBrief`
        # @param MonitorMetric: <p>监控指标配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorMetric: :class:`Tencentcloud::Databuddy.v20260715.models.MonitorMetricBrief`
        # @param AdvanceConfig: <p>工作流高级设置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvanceConfig: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowAdvanceConfig`
        # @param TaskList: <p>工作流任务列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskList: Array
        # @param BundleId: <p>BundleId，可通过 Bundle 相关接口获取</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleId: String
        # @param BundleInfo: <p>Bundle信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleInfo: String
        # @param GitConfigId: <p>GIT配置ID，对应GetWorkspaceConfig接口中的ConfigKey</p>    -
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitConfigId: String
        # @param GitBranch: <p>Git分支信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitBranch: String

        attr_accessor :WorkspaceId, :BaseInfo, :Trigger, :ParamList, :LabelList, :Alarm, :MonitorMetric, :AdvanceConfig, :TaskList, :BundleId, :BundleInfo, :GitConfigId, :GitBranch

        def initialize(workspaceid=nil, baseinfo=nil, trigger=nil, paramlist=nil, labellist=nil, alarm=nil, monitormetric=nil, advanceconfig=nil, tasklist=nil, bundleid=nil, bundleinfo=nil, gitconfigid=nil, gitbranch=nil)
          @WorkspaceId = workspaceid
          @BaseInfo = baseinfo
          @Trigger = trigger
          @ParamList = paramlist
          @LabelList = labellist
          @Alarm = alarm
          @MonitorMetric = monitormetric
          @AdvanceConfig = advanceconfig
          @TaskList = tasklist
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @GitConfigId = gitconfigid
          @GitBranch = gitbranch
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          unless params['BaseInfo'].nil?
            @BaseInfo = WorkflowBaseInfo.new
            @BaseInfo.deserialize(params['BaseInfo'])
          end
          unless params['Trigger'].nil?
            @Trigger = []
            params['Trigger'].each do |i|
              workflowtriggerconfiguration_tmp = WorkflowTriggerConfiguration.new
              workflowtriggerconfiguration_tmp.deserialize(i)
              @Trigger << workflowtriggerconfiguration_tmp
            end
          end
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paraminfo_tmp = ParamInfo.new
              paraminfo_tmp.deserialize(i)
              @ParamList << paraminfo_tmp
            end
          end
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelbrief_tmp = LabelBrief.new
              labelbrief_tmp.deserialize(i)
              @LabelList << labelbrief_tmp
            end
          end
          unless params['Alarm'].nil?
            @Alarm = AlarmBrief.new
            @Alarm.deserialize(params['Alarm'])
          end
          unless params['MonitorMetric'].nil?
            @MonitorMetric = MonitorMetricBrief.new
            @MonitorMetric.deserialize(params['MonitorMetric'])
          end
          unless params['AdvanceConfig'].nil?
            @AdvanceConfig = WorkflowAdvanceConfig.new
            @AdvanceConfig.deserialize(params['AdvanceConfig'])
          end
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              workflowtask_tmp = WorkflowTask.new
              workflowtask_tmp.deserialize(i)
              @TaskList << workflowtask_tmp
            end
          end
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          @GitConfigId = params['GitConfigId']
          @GitBranch = params['GitBranch']
        end
      end

      # 工作流高级设置
      class WorkflowAdvanceConfig < TencentCloud::Common::AbstractModel
        # @param QueuingMode: 排队模式，决定运行数达到最大并发数上限时的处理方式。ON：排队等待，最长等待 48 小时，超时后自动跳过；OFF：直接跳过本次运行。取值：ON、OFF。非必填，默认 OFF
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueuingMode: String
        # @param MaxConcurrentNum: 同一工作流同时运行的实例数上限。默认值为 1，只能输入大于 0 的整数，输入非法值自动转换为 1。排队模式为 ON 或 OFF 时均生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxConcurrentNum: Integer

        attr_accessor :QueuingMode, :MaxConcurrentNum

        def initialize(queuingmode=nil, maxconcurrentnum=nil)
          @QueuingMode = queuingmode
          @MaxConcurrentNum = maxconcurrentnum
        end

        def deserialize(params)
          @QueuingMode = params['QueuingMode']
          @MaxConcurrentNum = params['MaxConcurrentNum']
        end
      end

      # 工作流基本信息（入参用）
      class WorkflowBaseInfo < TencentCloud::Common::AbstractModel
        # @param WorkflowName: 工作流名称，长度不超过 1024
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param WorkflowId: 工作流ID，创建时无需传入，由服务端生成
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param RunUserUin: 工作流运行人UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param Description: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param OwnerUserName: 工作流负责人用户名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserName: String
        # @param CreateUserUin: <p>创建人UIN。系统生成字段，仅出参返回，入参无需传入（传入不生效，服务端忽略且不报错）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String

        attr_accessor :WorkflowName, :WorkflowId, :RunUserUin, :Description, :OwnerUserName, :CreateUserUin
        extend Gem::Deprecate
        deprecate :CreateUserUin, :none, 2026, 12
        deprecate :CreateUserUin=, :none, 2026, 12

        def initialize(workflowname=nil, workflowid=nil, runuseruin=nil, description=nil, ownerusername=nil, createuseruin=nil)
          @WorkflowName = workflowname
          @WorkflowId = workflowid
          @RunUserUin = runuseruin
          @Description = description
          @OwnerUserName = ownerusername
          @CreateUserUin = createuseruin
        end

        def deserialize(params)
          @WorkflowName = params['WorkflowName']
          @WorkflowId = params['WorkflowId']
          @RunUserUin = params['RunUserUin']
          @Description = params['Description']
          @OwnerUserName = params['OwnerUserName']
          @CreateUserUin = params['CreateUserUin']
        end
      end

      # 工作流基本信息（出参用，含系统生成字段与负责人展示信息）
      class WorkflowBaseInfoDetail < TencentCloud::Common::AbstractModel
        # @param WorkflowName: 工作流名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param WorkflowId: 工作流ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param CreateUserUin: 创建人UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String
        # @param RunUserUin: 工作流运行人UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param Description: 描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param OwnerUserName: 工作流负责人用户名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserName: String
        # @param OwnerUserUin: 工作流负责人UIN
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserUin: String
        # @param OwnerDisplayName: 工作流负责人展示名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerDisplayName: String
        # @param CreateTime: 创建时间，单位：毫秒时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: 更新时间，单位：毫秒时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String

        attr_accessor :WorkflowName, :WorkflowId, :CreateUserUin, :RunUserUin, :Description, :OwnerUserName, :OwnerUserUin, :OwnerDisplayName, :CreateTime, :UpdateTime

        def initialize(workflowname=nil, workflowid=nil, createuseruin=nil, runuseruin=nil, description=nil, ownerusername=nil, owneruseruin=nil, ownerdisplayname=nil, createtime=nil, updatetime=nil)
          @WorkflowName = workflowname
          @WorkflowId = workflowid
          @CreateUserUin = createuseruin
          @RunUserUin = runuseruin
          @Description = description
          @OwnerUserName = ownerusername
          @OwnerUserUin = owneruseruin
          @OwnerDisplayName = ownerdisplayname
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @WorkflowName = params['WorkflowName']
          @WorkflowId = params['WorkflowId']
          @CreateUserUin = params['CreateUserUin']
          @RunUserUin = params['RunUserUin']
          @Description = params['Description']
          @OwnerUserName = params['OwnerUserName']
          @OwnerUserUin = params['OwnerUserUin']
          @OwnerDisplayName = params['OwnerDisplayName']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 工作流列表项
      class WorkflowBrief < TencentCloud::Common::AbstractModel
        # @param WorkflowName: <p>工作流名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param WorkflowId: <p>工作流ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param Description: <p>描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param CreateUserUin: <p>创建人UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String
        # @param OwnerUserName: <p>工作流负责人用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserName: String
        # @param OwnerUserUin: <p>工作流负责人UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerUserUin: String
        # @param OwnerDisplayName: <p>工作流负责人展示名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OwnerDisplayName: String
        # @param CreateTime: <p>创建时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param LabelList: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelList: Array
        # @param Trigger: <p>工作流调度配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Trigger: Array
        # @param RunUserUin: <p>工作流运行人UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param RunUserName: <p>工作流运行人用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserName: String
        # @param TaskList: <p>工作流任务节点列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskList: Array
        # @param WorkflowRunList: <p>工作流运行情况列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunList: Array
        # @param ResourceGroupInfoList: <p>资源组信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupInfoList: Array
        # @param Permission: <p>授权权限类型<br>PERMISSION_TYPE_UNSPECIFIED：未指定权限<br>MANAGE : 管理权限：包含所有操作权限<br>RUN : 运行权限：可执行实体<br>VIEW : 查看权限：可查看实体内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permission: String
        # @param BundleId: <p>工作流绑定的 Bundle 唯一标识，未绑定时为空</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleId: String
        # @param BundleInfo: <p>Bundle信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BundleInfo: String
        # @param GitConfigId: <p>Git配置ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitConfigId: String
        # @param GitBranch: <p>Git分支信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GitBranch: String

        attr_accessor :WorkflowName, :WorkflowId, :Description, :CreateUserUin, :OwnerUserName, :OwnerUserUin, :OwnerDisplayName, :CreateTime, :UpdateTime, :LabelList, :Trigger, :RunUserUin, :RunUserName, :TaskList, :WorkflowRunList, :ResourceGroupInfoList, :Permission, :BundleId, :BundleInfo, :GitConfigId, :GitBranch

        def initialize(workflowname=nil, workflowid=nil, description=nil, createuseruin=nil, ownerusername=nil, owneruseruin=nil, ownerdisplayname=nil, createtime=nil, updatetime=nil, labellist=nil, trigger=nil, runuseruin=nil, runusername=nil, tasklist=nil, workflowrunlist=nil, resourcegroupinfolist=nil, permission=nil, bundleid=nil, bundleinfo=nil, gitconfigid=nil, gitbranch=nil)
          @WorkflowName = workflowname
          @WorkflowId = workflowid
          @Description = description
          @CreateUserUin = createuseruin
          @OwnerUserName = ownerusername
          @OwnerUserUin = owneruseruin
          @OwnerDisplayName = ownerdisplayname
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LabelList = labellist
          @Trigger = trigger
          @RunUserUin = runuseruin
          @RunUserName = runusername
          @TaskList = tasklist
          @WorkflowRunList = workflowrunlist
          @ResourceGroupInfoList = resourcegroupinfolist
          @Permission = permission
          @BundleId = bundleid
          @BundleInfo = bundleinfo
          @GitConfigId = gitconfigid
          @GitBranch = gitbranch
        end

        def deserialize(params)
          @WorkflowName = params['WorkflowName']
          @WorkflowId = params['WorkflowId']
          @Description = params['Description']
          @CreateUserUin = params['CreateUserUin']
          @OwnerUserName = params['OwnerUserName']
          @OwnerUserUin = params['OwnerUserUin']
          @OwnerDisplayName = params['OwnerDisplayName']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelbrief_tmp = LabelBrief.new
              labelbrief_tmp.deserialize(i)
              @LabelList << labelbrief_tmp
            end
          end
          unless params['Trigger'].nil?
            @Trigger = []
            params['Trigger'].each do |i|
              workflowtriggerconfiguration_tmp = WorkflowTriggerConfiguration.new
              workflowtriggerconfiguration_tmp.deserialize(i)
              @Trigger << workflowtriggerconfiguration_tmp
            end
          end
          @RunUserUin = params['RunUserUin']
          @RunUserName = params['RunUserName']
          unless params['TaskList'].nil?
            @TaskList = []
            params['TaskList'].each do |i|
              workflowtasknodebrief_tmp = WorkflowTaskNodeBrief.new
              workflowtasknodebrief_tmp.deserialize(i)
              @TaskList << workflowtasknodebrief_tmp
            end
          end
          unless params['WorkflowRunList'].nil?
            @WorkflowRunList = []
            params['WorkflowRunList'].each do |i|
              workflowrunbrief_tmp = WorkflowRunBrief.new
              workflowrunbrief_tmp.deserialize(i)
              @WorkflowRunList << workflowrunbrief_tmp
            end
          end
          unless params['ResourceGroupInfoList'].nil?
            @ResourceGroupInfoList = []
            params['ResourceGroupInfoList'].each do |i|
              resourcegroupinfo_tmp = ResourceGroupInfo.new
              resourcegroupinfo_tmp.deserialize(i)
              @ResourceGroupInfoList << resourcegroupinfo_tmp
            end
          end
          @Permission = params['Permission']
          @BundleId = params['BundleId']
          @BundleInfo = params['BundleInfo']
          @GitConfigId = params['GitConfigId']
          @GitBranch = params['GitBranch']
        end
      end

      # 工作流运行信息
      class WorkflowRun < TencentCloud::Common::AbstractModel
        # @param AppId: <p>主账号ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AppId: String
        # @param WorkflowName: <p>工作流名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param WorkflowId: <p>工作流ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param WorkflowRunId: <p>工作流运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param TriggerType: <p>触发方式，Scheduler、ManualTrigger、Event (参考SchedulerTriggerType)</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerType: String
        # @param RunStartTime: <p>运行开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param PendingStartTime: <p>pending 状态开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PendingStartTime: String
        # @param QueueStartTime: <p>queue 状态开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueStartTime: String
        # @param RunEndTime: <p>运行结束时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunEndTime: String
        # @param EndTime: <p>终态时间，运行进入终态时都有值，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param RunCostTime: <p>运行时长，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunCostTime: String
        # @param QueueCostTime: <p>并发排队花费时间，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueCostTime: String
        # @param PendingCostTime: <p>等待资源花费时间，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PendingCostTime: String
        # @param RunState: <p>运行状态。CREATE(&quot;初始化&quot;),     QUEUED(&quot;等待中&quot;),     PENDING(&quot;准备中&quot;),     RUNNING(&quot;运行中&quot;),     SKIPPED(&quot;跳过运行&quot;),     SUCCESS(&quot;成功&quot;),     FAILED(&quot;失败&quot;),     TERMINATING(&quot;终止中&quot;),     TERMINATED(&quot;终止&quot;),     CANCELLED(&quot;被手动终止&quot;)等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param ResourceGroupIds: <p>计算资源（任务的资源组ID集合）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupIds: Array
        # @param RunUserUin: <p>运行用户UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param RunUserName: <p>运行用户名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserName: String
        # @param ErrorCodeString: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String
        # @param WorkflowParams: <p>运行参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowParams: String
        # @param WorkflowVersionId: <p>工作流版本ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowVersionId: String
        # @param SupportRerun: <p>当前工作流是否支持重跑</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SupportRerun: Boolean
        # @param CreateTime: <p>工作流运行创建时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param RerunTimes: <p>重跑次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RerunTimes: Integer
        # @param SelectedTaskIds: <p>运行的任务范围，任务ID列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SelectedTaskIds: Array
        # @param ResourceGroupInfoList: <p>资源组信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupInfoList: Array
        # @param LabelList: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LabelList: Array
        # @param ParentWorkflowRunId: <p>父工作流运行ID 【由嵌套工作流触发独有】</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentWorkflowRunId: String
        # @param ParentWorkflowTaskRunId: <p>父工作流任务运行ID 【由嵌套工作流触发独有】</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentWorkflowTaskRunId: String
        # @param ParentWorkflowTaskRunName: <p>父工作流任务运行名称 【由嵌套工作流触发独有】</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParentWorkflowTaskRunName: String
        # @param Permission: <p>授权权限类型<br>PERMISSION_TYPE_UNSPECIFIED：未指定权限<br>MANAGE : 管理权限：包含所有操作权限<br>RUN : 运行权限：可执行实体<br>VIEW : 查看权限：可查看实体内容</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Permission: String
        # @param AdvancedParameters: <p>工作流高级运行时用户填入的参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedParameters: Array
        # @param ScheduledTime: <p>计划调度时间</p><p>参数格式：毫秒时间戳（UTC）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduledTime: String
        # @param FileArrivalConfig: <p>工作流调度文件到达方式配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileArrivalConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileArrivalConfig`

        attr_accessor :AppId, :WorkflowName, :WorkflowId, :WorkflowRunId, :WorkspaceId, :TriggerType, :RunStartTime, :PendingStartTime, :QueueStartTime, :RunEndTime, :EndTime, :RunCostTime, :QueueCostTime, :PendingCostTime, :RunState, :ResourceGroupIds, :RunUserUin, :RunUserName, :ErrorCodeString, :WorkflowParams, :WorkflowVersionId, :SupportRerun, :CreateTime, :RerunTimes, :SelectedTaskIds, :ResourceGroupInfoList, :LabelList, :ParentWorkflowRunId, :ParentWorkflowTaskRunId, :ParentWorkflowTaskRunName, :Permission, :AdvancedParameters, :ScheduledTime, :FileArrivalConfig

        def initialize(appid=nil, workflowname=nil, workflowid=nil, workflowrunid=nil, workspaceid=nil, triggertype=nil, runstarttime=nil, pendingstarttime=nil, queuestarttime=nil, runendtime=nil, endtime=nil, runcosttime=nil, queuecosttime=nil, pendingcosttime=nil, runstate=nil, resourcegroupids=nil, runuseruin=nil, runusername=nil, errorcodestring=nil, workflowparams=nil, workflowversionid=nil, supportrerun=nil, createtime=nil, reruntimes=nil, selectedtaskids=nil, resourcegroupinfolist=nil, labellist=nil, parentworkflowrunid=nil, parentworkflowtaskrunid=nil, parentworkflowtaskrunname=nil, permission=nil, advancedparameters=nil, scheduledtime=nil, filearrivalconfig=nil)
          @AppId = appid
          @WorkflowName = workflowname
          @WorkflowId = workflowid
          @WorkflowRunId = workflowrunid
          @WorkspaceId = workspaceid
          @TriggerType = triggertype
          @RunStartTime = runstarttime
          @PendingStartTime = pendingstarttime
          @QueueStartTime = queuestarttime
          @RunEndTime = runendtime
          @EndTime = endtime
          @RunCostTime = runcosttime
          @QueueCostTime = queuecosttime
          @PendingCostTime = pendingcosttime
          @RunState = runstate
          @ResourceGroupIds = resourcegroupids
          @RunUserUin = runuseruin
          @RunUserName = runusername
          @ErrorCodeString = errorcodestring
          @WorkflowParams = workflowparams
          @WorkflowVersionId = workflowversionid
          @SupportRerun = supportrerun
          @CreateTime = createtime
          @RerunTimes = reruntimes
          @SelectedTaskIds = selectedtaskids
          @ResourceGroupInfoList = resourcegroupinfolist
          @LabelList = labellist
          @ParentWorkflowRunId = parentworkflowrunid
          @ParentWorkflowTaskRunId = parentworkflowtaskrunid
          @ParentWorkflowTaskRunName = parentworkflowtaskrunname
          @Permission = permission
          @AdvancedParameters = advancedparameters
          @ScheduledTime = scheduledtime
          @FileArrivalConfig = filearrivalconfig
        end

        def deserialize(params)
          @AppId = params['AppId']
          @WorkflowName = params['WorkflowName']
          @WorkflowId = params['WorkflowId']
          @WorkflowRunId = params['WorkflowRunId']
          @WorkspaceId = params['WorkspaceId']
          @TriggerType = params['TriggerType']
          @RunStartTime = params['RunStartTime']
          @PendingStartTime = params['PendingStartTime']
          @QueueStartTime = params['QueueStartTime']
          @RunEndTime = params['RunEndTime']
          @EndTime = params['EndTime']
          @RunCostTime = params['RunCostTime']
          @QueueCostTime = params['QueueCostTime']
          @PendingCostTime = params['PendingCostTime']
          @RunState = params['RunState']
          @ResourceGroupIds = params['ResourceGroupIds']
          @RunUserUin = params['RunUserUin']
          @RunUserName = params['RunUserName']
          @ErrorCodeString = params['ErrorCodeString']
          @WorkflowParams = params['WorkflowParams']
          @WorkflowVersionId = params['WorkflowVersionId']
          @SupportRerun = params['SupportRerun']
          @CreateTime = params['CreateTime']
          @RerunTimes = params['RerunTimes']
          @SelectedTaskIds = params['SelectedTaskIds']
          unless params['ResourceGroupInfoList'].nil?
            @ResourceGroupInfoList = []
            params['ResourceGroupInfoList'].each do |i|
              resourcegroupinfo_tmp = ResourceGroupInfo.new
              resourcegroupinfo_tmp.deserialize(i)
              @ResourceGroupInfoList << resourcegroupinfo_tmp
            end
          end
          unless params['LabelList'].nil?
            @LabelList = []
            params['LabelList'].each do |i|
              labelbrief_tmp = LabelBrief.new
              labelbrief_tmp.deserialize(i)
              @LabelList << labelbrief_tmp
            end
          end
          @ParentWorkflowRunId = params['ParentWorkflowRunId']
          @ParentWorkflowTaskRunId = params['ParentWorkflowTaskRunId']
          @ParentWorkflowTaskRunName = params['ParentWorkflowTaskRunName']
          @Permission = params['Permission']
          unless params['AdvancedParameters'].nil?
            @AdvancedParameters = []
            params['AdvancedParameters'].each do |i|
              advancedparameter_tmp = AdvancedParameter.new
              advancedparameter_tmp.deserialize(i)
              @AdvancedParameters << advancedparameter_tmp
            end
          end
          @ScheduledTime = params['ScheduledTime']
          unless params['FileArrivalConfig'].nil?
            @FileArrivalConfig = FileArrivalConfig.new
            @FileArrivalConfig.deserialize(params['FileArrivalConfig'])
          end
        end
      end

      # 工作流列表项的运行情况
      class WorkflowRunBrief < TencentCloud::Common::AbstractModel
        # @param WorkflowRunId: 工作流运行ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String
        # @param RunStartTime: 运行开始时间，单位：毫秒时间戳
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param RunState: <p>运行状态。CREATE(&quot;初始化&quot;),     QUEUED(&quot;等待中&quot;),     PENDING(&quot;准备中&quot;),     RUNNING(&quot;运行中&quot;),     SKIPPED(&quot;跳过运行&quot;),     SUCCESS(&quot;成功&quot;),     FAILED(&quot;失败&quot;),     TERMINATING(&quot;终止中&quot;),     TERMINATED(&quot;终止&quot;),     CANCELLED(&quot;被手动终止&quot;)等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param ErrorCodeString: 运行错误码
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String

        attr_accessor :WorkflowRunId, :RunStartTime, :RunState, :ErrorCodeString

        def initialize(workflowrunid=nil, runstarttime=nil, runstate=nil, errorcodestring=nil)
          @WorkflowRunId = workflowrunid
          @RunStartTime = runstarttime
          @RunState = runstate
          @ErrorCodeString = errorcodestring
        end

        def deserialize(params)
          @WorkflowRunId = params['WorkflowRunId']
          @RunStartTime = params['RunStartTime']
          @RunState = params['RunState']
          @ErrorCodeString = params['ErrorCodeString']
        end
      end

      # 工作流任务信息。 注意：本结构同时用于入参（CreateWorkflow / UpdateWorkflow）与出参（GetWorkflow）， 其中 CreateTime / UpdateTime / CreateUserUin 为系统生成字段，仅在出参中有值， 入参传值不生效（服务端忽略且不报错）。
      class WorkflowTask < TencentCloud::Common::AbstractModel
        # @param ParamList: <p>任务参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ParamList: Array
        # @param DependOnList: <p>任务依赖</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnList: Array
        # @param TaskId: <p>任务ID，创建时无需传入，由服务端生成</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param TaskType: <p>任务类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskType: :class:`Tencentcloud::Databuddy.v20260715.models.TaskType`
        # @param ResourceGroupId: <p>计算资源组ID，计算资源取值通过 ListComputeResourceOptions 接口获取，入参 ResourceTypes 需按任务类型传值：DATA_INTEGRATION 传 [1]（平台集群），PYTHON/NOTEBOOK/RAY_JOB/DATA_QUALITY/IF_ELSE 传 [2]（作业集群），SQL 传 [2,3]（交互式+作业集群），其余任务类型无需填写本字段。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param Description: <p>任务描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Description: String
        # @param Alarm: <p>任务告警</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Alarm: :class:`Tencentcloud::Databuddy.v20260715.models.AlarmBrief`
        # @param MonitorMetric: <p>监控指标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MonitorMetric: :class:`Tencentcloud::Databuddy.v20260715.models.MonitorMetricBrief`
        # @param TaskRetryStrategy: <p>任务重试策略</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRetryStrategy: :class:`Tencentcloud::Databuddy.v20260715.models.TaskRetryStrategy`
        # @param DependOnRunCondition: <p>任依赖运行条件</p><ul><li>ALL_SUCCESS: 全部成功：所有上游依赖任务均已执行并成功</li><li>ONE_SUCCESS: 至少一个成功：至少有一个上游依赖任务成功</li><li>NONE_FAILED: 目前没有失败：没有依赖任务失败，并且至少有一个依赖任务在运行中</li><li>ALL_DONE: 全部完成：所有上游依赖任务均已执行并完成（无论成功或失败</li><li>ONE_FAILED: 至少一个失败：至少有一个上游依赖任务失败</li><li>ALL_FAILED: 全部失败：所有上游依赖任务都失败</li><li>ALL_DONE_AT_LEAST_ONE_SUCCESS：上游全部完成至少一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个成功，则依赖判断成功，否则就是跳过运行</li><li>ALL_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行</li><li>ONE_DONE：至少一个完成：上游只要有一个完成了，就进行依赖判断，且依赖判断成功，否则还是等待上游</li><li>ALL_DONE_NONE_FAILED_AT_LEAST_ONE_SUCCESS：上游全部完成，没有失败，至少有一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，上游没有一个失败且至少有一个成功的情况下，依赖判断成功，否则就是跳过运行</li><li>NONE_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行</li><li>ALL_DONE_AT_LEAST_ONE_FAILED：上游全部完成至少一个失败: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个失败，则依赖判断成功，否则就是跳过运行</li><li>ADVANCED:运行条件为高级模式时配置</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnRunCondition: String
        # @param LeftCoordinate: <p>任务X坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LeftCoordinate: Float
        # @param TopCoordinate: <p>任务Y坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopCoordinate: Float
        # @param AdvancedDependencyConfig: <p>任务高级运行参数，当DependOnRunCondition为ADVANCED时配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedDependencyConfig: :class:`Tencentcloud::Databuddy.v20260715.models.AdvancedDependencyConfig`
        # @param InnerTask: <p>内嵌任务（FOR_EACH任务的子任务）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTask: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowTask`
        # @param CreateTime: <p>创建时间，单位：毫秒时间戳。系统生成字段，仅出参返回，入参无需传入（传入不生效，服务端忽略且不报错）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，单位：毫秒时间戳。系统生成字段，仅出参返回，入参无需传入（传入不生效，服务端忽略且不报错）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param CreateUserUin: <p>创建人UIN。系统生成字段，仅出参返回，入参无需传入（传入不生效，服务端忽略且不报错）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String

        attr_accessor :ParamList, :DependOnList, :TaskId, :TaskName, :TaskType, :ResourceGroupId, :Description, :Alarm, :MonitorMetric, :TaskRetryStrategy, :DependOnRunCondition, :LeftCoordinate, :TopCoordinate, :AdvancedDependencyConfig, :InnerTask, :CreateTime, :UpdateTime, :CreateUserUin

        def initialize(paramlist=nil, dependonlist=nil, taskid=nil, taskname=nil, tasktype=nil, resourcegroupid=nil, description=nil, alarm=nil, monitormetric=nil, taskretrystrategy=nil, dependonruncondition=nil, leftcoordinate=nil, topcoordinate=nil, advanceddependencyconfig=nil, innertask=nil, createtime=nil, updatetime=nil, createuseruin=nil)
          @ParamList = paramlist
          @DependOnList = dependonlist
          @TaskId = taskid
          @TaskName = taskname
          @TaskType = tasktype
          @ResourceGroupId = resourcegroupid
          @Description = description
          @Alarm = alarm
          @MonitorMetric = monitormetric
          @TaskRetryStrategy = taskretrystrategy
          @DependOnRunCondition = dependonruncondition
          @LeftCoordinate = leftcoordinate
          @TopCoordinate = topcoordinate
          @AdvancedDependencyConfig = advanceddependencyconfig
          @InnerTask = innertask
          @CreateTime = createtime
          @UpdateTime = updatetime
          @CreateUserUin = createuseruin
        end

        def deserialize(params)
          unless params['ParamList'].nil?
            @ParamList = []
            params['ParamList'].each do |i|
              paraminfo_tmp = ParamInfo.new
              paraminfo_tmp.deserialize(i)
              @ParamList << paraminfo_tmp
            end
          end
          unless params['DependOnList'].nil?
            @DependOnList = []
            params['DependOnList'].each do |i|
              dependonbrief_tmp = DependOnBrief.new
              dependonbrief_tmp.deserialize(i)
              @DependOnList << dependonbrief_tmp
            end
          end
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          unless params['TaskType'].nil?
            @TaskType = TaskType.new
            @TaskType.deserialize(params['TaskType'])
          end
          @ResourceGroupId = params['ResourceGroupId']
          @Description = params['Description']
          unless params['Alarm'].nil?
            @Alarm = AlarmBrief.new
            @Alarm.deserialize(params['Alarm'])
          end
          unless params['MonitorMetric'].nil?
            @MonitorMetric = MonitorMetricBrief.new
            @MonitorMetric.deserialize(params['MonitorMetric'])
          end
          unless params['TaskRetryStrategy'].nil?
            @TaskRetryStrategy = TaskRetryStrategy.new
            @TaskRetryStrategy.deserialize(params['TaskRetryStrategy'])
          end
          @DependOnRunCondition = params['DependOnRunCondition']
          @LeftCoordinate = params['LeftCoordinate']
          @TopCoordinate = params['TopCoordinate']
          unless params['AdvancedDependencyConfig'].nil?
            @AdvancedDependencyConfig = AdvancedDependencyConfig.new
            @AdvancedDependencyConfig.deserialize(params['AdvancedDependencyConfig'])
          end
          unless params['InnerTask'].nil?
            @InnerTask = WorkflowTask.new
            @InnerTask.deserialize(params['InnerTask'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @CreateUserUin = params['CreateUserUin']
        end
      end

      # 工作流列表项中的工作流任务节点简要信息
      class WorkflowTaskNodeBrief < TencentCloud::Common::AbstractModel
        # @param WorkflowId: <p>工作流ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param TaskId: <p>任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param TaskTypeName: <p>任务类型名称，请参考数据结构TaskType中TaskTypeName字段描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeName: String
        # @param DependOnList: <p>任务依赖列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnList: Array
        # @param ResourceGroupId: <p>任务资源组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ResourceGroupName: <p>任务资源组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupName: String
        # @param LeftCoordinate: <p>任务X坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LeftCoordinate: Float
        # @param TopCoordinate: <p>任务Y坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopCoordinate: Float
        # @param TaskRetryStrategy: <p>任务重试策略</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRetryStrategy: :class:`Tencentcloud::Databuddy.v20260715.models.TaskRetryStrategy`
        # @param DependOnRunCondition: <p>任务依赖运行条件</p><p>ALL_SUCCESS: 全部成功：所有上游依赖任务均已执行并成功<br>ONE_SUCCESS: 至少一个成功：至少有一个上游依赖任务成功<br>NONE_FAILED: 目前没有失败：没有依赖任务失败，并且至少有一个依赖任务在运行中<br>ALL_DONE: 全部完成：所有上游依赖任务均已执行并完成（无论成功或失败<br>ONE_FAILED: 至少一个失败：至少有一个上游依赖任务失败<br>ALL_FAILED: 全部失败：所有上游依赖任务都失败<br>ALL_DONE_AT_LEAST_ONE_SUCCESS：上游全部完成至少一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个成功，则依赖判断成功，否则就是跳过运行<br>ALL_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行<br>ONE_DONE：至少一个完成：上游只要有一个完成了，就进行依赖判断，且依赖判断成功，否则还是等待上游<br>ALL_DONE_NONE_FAILED_AT_LEAST_ONE_SUCCESS：上游全部完成，没有失败，至少有一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，上游没有一个失败且至少有一个成功的情况下，依赖判断成功，否则就是跳过运行<br>NONE_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行<br>ALL_DONE_AT_LEAST_ONE_FAILED：上游全部完成至少一个失败: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个失败，则依赖判断成功，否则就是跳过运行<br>ADVANCED:运行条件为高级模式时配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnRunCondition: String
        # @param AdvancedDependencyConfig: <p>高级依赖配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedDependencyConfig: :class:`Tencentcloud::Databuddy.v20260715.models.AdvancedDependencyConfig`
        # @param InnerTask: <p>内嵌工作流任务节点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTask: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowTaskNodeBrief`

        attr_accessor :WorkflowId, :TaskId, :TaskName, :TaskTypeName, :DependOnList, :ResourceGroupId, :ResourceGroupName, :LeftCoordinate, :TopCoordinate, :TaskRetryStrategy, :DependOnRunCondition, :AdvancedDependencyConfig, :InnerTask

        def initialize(workflowid=nil, taskid=nil, taskname=nil, tasktypename=nil, dependonlist=nil, resourcegroupid=nil, resourcegroupname=nil, leftcoordinate=nil, topcoordinate=nil, taskretrystrategy=nil, dependonruncondition=nil, advanceddependencyconfig=nil, innertask=nil)
          @WorkflowId = workflowid
          @TaskId = taskid
          @TaskName = taskname
          @TaskTypeName = tasktypename
          @DependOnList = dependonlist
          @ResourceGroupId = resourcegroupid
          @ResourceGroupName = resourcegroupname
          @LeftCoordinate = leftcoordinate
          @TopCoordinate = topcoordinate
          @TaskRetryStrategy = taskretrystrategy
          @DependOnRunCondition = dependonruncondition
          @AdvancedDependencyConfig = advanceddependencyconfig
          @InnerTask = innertask
        end

        def deserialize(params)
          @WorkflowId = params['WorkflowId']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @TaskTypeName = params['TaskTypeName']
          unless params['DependOnList'].nil?
            @DependOnList = []
            params['DependOnList'].each do |i|
              dependonbrief_tmp = DependOnBrief.new
              dependonbrief_tmp.deserialize(i)
              @DependOnList << dependonbrief_tmp
            end
          end
          @ResourceGroupId = params['ResourceGroupId']
          @ResourceGroupName = params['ResourceGroupName']
          @LeftCoordinate = params['LeftCoordinate']
          @TopCoordinate = params['TopCoordinate']
          unless params['TaskRetryStrategy'].nil?
            @TaskRetryStrategy = TaskRetryStrategy.new
            @TaskRetryStrategy.deserialize(params['TaskRetryStrategy'])
          end
          @DependOnRunCondition = params['DependOnRunCondition']
          unless params['AdvancedDependencyConfig'].nil?
            @AdvancedDependencyConfig = AdvancedDependencyConfig.new
            @AdvancedDependencyConfig.deserialize(params['AdvancedDependencyConfig'])
          end
          unless params['InnerTask'].nil?
            @InnerTask = WorkflowTaskNodeBrief.new
            @InnerTask.deserialize(params['InnerTask'])
          end
        end
      end

      # 工作流任务运行信息
      class WorkflowTaskRun < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param WorkflowTaskRunId: <p>任务运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowTaskRunId: String
        # @param RunState: <p>运行状态。如CREATE("初始化"), QUEUED("等待中"), PENDING("准备中"), RUNNING("运行中"), SKIPPED("跳过运行"), SUCCESS("成功"), FAILED("失败"), TERMINATING("终止中"), TERMINATED("终止"), CANCELLED("被手动终止")等</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunState: String
        # @param WorkspaceId: <p>工作空间ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkspaceId: String
        # @param WorkflowId: <p>工作流ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowId: String
        # @param WorkflowRunId: <p>工作流运行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowRunId: String
        # @param TaskId: <p>任务ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskTypeName: <p>任务类型名称，请参考数据结构TaskType中TaskTypeName字段描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeName: String
        # @param TaskVersionId: <p>任务版本ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskVersionId: String
        # @param TriggerType: <p>触发类型</p><p>枚举值：</p><ul><li>Manual： 手动触发</li><li>Scheduler： 调度触发</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerType: String
        # @param ResourceGroupId: <p>所属资源组ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupId: String
        # @param ErrorCodeString: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrorCodeString: String
        # @param RunUserUin: <p>运行用户UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserUin: String
        # @param RunUserName: <p>运行用户名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunUserName: String
        # @param CreateUserUin: <p>创建人UIN</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateUserUin: String
        # @param JobId: <p>执行平台执行ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JobId: String
        # @param CreateTime: <p>创建时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param DependenceFinishedTime: <p>依赖任务完成时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependenceFinishedTime: String
        # @param RunStartTime: <p>运行开始时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunStartTime: String
        # @param RunEndTime: <p>运行结束时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunEndTime: String
        # @param RunCostTime: <p>运行时长，单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunCostTime: String
        # @param WaitTime: <p>等待时长（依赖就绪到开始运行的等待耗时），单位：秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WaitTime: String
        # @param IssueTime: <p>下发执行平台时间，单位：毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IssueTime: String
        # @param TimeZone: <p>时区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TimeZone: String
        # @param DependOnList: <p>依赖上游任务ID列表。保留字段，暂时返回为[]</p><p>保留字段，暂时返回为[]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnList: Array
        # @param RunParams: <p>运行参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunParams: String
        # @param TaskTypeExtensions: <p>任务扩展信息，包含脚本路径</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskTypeExtensions: String
        # @param LeftCoordinate: <p>任务X坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LeftCoordinate: Float
        # @param TopCoordinate: <p>任务Y坐标</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopCoordinate: Float
        # @param RetryTimes: <p>重试次数，为 0 则表示首次运行</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RetryTimes: Integer
        # @param WorkflowName: <p>工作流名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkflowName: String
        # @param RerunTimes: <p>重跑次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RerunTimes: Integer
        # @param IsLatestRun: <p>是否最新一次运行</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsLatestRun: Boolean
        # @param ResourceGroupInfoList: <p>资源组信息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResourceGroupInfoList: Array
        # @param RunResult: <p>运行结果</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RunResult: String
        # @param DependOnRunCondition: <p>任务依赖运行条件</p><p>ALL_SUCCESS: 全部成功：所有上游依赖任务均已执行并成功<br>ONE_SUCCESS: 至少一个成功：至少有一个上游依赖任务成功<br>NONE_FAILED: 目前没有失败：没有依赖任务失败，并且至少有一个依赖任务在运行中<br>ALL_DONE: 全部完成：所有上游依赖任务均已执行并完成（无论成功或失败<br>ONE_FAILED: 至少一个失败：至少有一个上游依赖任务失败<br>ALL_FAILED: 全部失败：所有上游依赖任务都失败<br>ALL_DONE_AT_LEAST_ONE_SUCCESS：上游全部完成至少一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个成功，则依赖判断成功，否则就是跳过运行<br>ALL_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行<br>ONE_DONE：至少一个完成：上游只要有一个完成了，就进行依赖判断，且依赖判断成功，否则还是等待上游<br>ALL_DONE_NONE_FAILED_AT_LEAST_ONE_SUCCESS：上游全部完成，没有失败，至少有一个成功: 所有上游依赖任务都达到终态时，进行依赖判断，上游没有一个失败且至少有一个成功的情况下，依赖判断成功，否则就是跳过运行<br>NONE_SKIPPED：上游全部完成，没有跳过运行: 所有上游依赖任务都达到终态时，进行依赖判断, 如果上游状态全部都是成功、失败、上游失败状态，则依赖判断成功，否则为跳过运行<br>ALL_DONE_AT_LEAST_ONE_FAILED：上游全部完成至少一个失败: 所有上游依赖任务都达到终态时，进行依赖判断，至少有一个失败，则依赖判断成功，否则就是跳过运行<br>ADVANCED:运行条件为高级模式时配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DependOnRunCondition: String
        # @param AdvancedDependencyConfig: <p>高级依赖配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedDependencyConfig: :class:`Tencentcloud::Databuddy.v20260715.models.AdvancedDependencyConfig`
        # @param InnerTask: <p>内嵌工作流任务信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InnerTask: :class:`Tencentcloud::Databuddy.v20260715.models.InnerWorkflowTaskBrief`
        # @param ScheduledTime: <p>计划调度时间</p><p>参数格式：毫秒时间戳，UTC</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScheduledTime: String
        # @param FileArrivalConfig: <p>工作流调度文件到达方式配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileArrivalConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileArrivalConfig`
        # @param OutputParams: <p>任务输出参数（JSON 字符串）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type OutputParams: String

        attr_accessor :TaskName, :WorkflowTaskRunId, :RunState, :WorkspaceId, :WorkflowId, :WorkflowRunId, :TaskId, :TaskTypeName, :TaskVersionId, :TriggerType, :ResourceGroupId, :ErrorCodeString, :RunUserUin, :RunUserName, :CreateUserUin, :JobId, :CreateTime, :UpdateTime, :DependenceFinishedTime, :RunStartTime, :RunEndTime, :RunCostTime, :WaitTime, :IssueTime, :TimeZone, :DependOnList, :RunParams, :TaskTypeExtensions, :LeftCoordinate, :TopCoordinate, :RetryTimes, :WorkflowName, :RerunTimes, :IsLatestRun, :ResourceGroupInfoList, :RunResult, :DependOnRunCondition, :AdvancedDependencyConfig, :InnerTask, :ScheduledTime, :FileArrivalConfig, :OutputParams

        def initialize(taskname=nil, workflowtaskrunid=nil, runstate=nil, workspaceid=nil, workflowid=nil, workflowrunid=nil, taskid=nil, tasktypename=nil, taskversionid=nil, triggertype=nil, resourcegroupid=nil, errorcodestring=nil, runuseruin=nil, runusername=nil, createuseruin=nil, jobid=nil, createtime=nil, updatetime=nil, dependencefinishedtime=nil, runstarttime=nil, runendtime=nil, runcosttime=nil, waittime=nil, issuetime=nil, timezone=nil, dependonlist=nil, runparams=nil, tasktypeextensions=nil, leftcoordinate=nil, topcoordinate=nil, retrytimes=nil, workflowname=nil, reruntimes=nil, islatestrun=nil, resourcegroupinfolist=nil, runresult=nil, dependonruncondition=nil, advanceddependencyconfig=nil, innertask=nil, scheduledtime=nil, filearrivalconfig=nil, outputparams=nil)
          @TaskName = taskname
          @WorkflowTaskRunId = workflowtaskrunid
          @RunState = runstate
          @WorkspaceId = workspaceid
          @WorkflowId = workflowid
          @WorkflowRunId = workflowrunid
          @TaskId = taskid
          @TaskTypeName = tasktypename
          @TaskVersionId = taskversionid
          @TriggerType = triggertype
          @ResourceGroupId = resourcegroupid
          @ErrorCodeString = errorcodestring
          @RunUserUin = runuseruin
          @RunUserName = runusername
          @CreateUserUin = createuseruin
          @JobId = jobid
          @CreateTime = createtime
          @UpdateTime = updatetime
          @DependenceFinishedTime = dependencefinishedtime
          @RunStartTime = runstarttime
          @RunEndTime = runendtime
          @RunCostTime = runcosttime
          @WaitTime = waittime
          @IssueTime = issuetime
          @TimeZone = timezone
          @DependOnList = dependonlist
          @RunParams = runparams
          @TaskTypeExtensions = tasktypeextensions
          @LeftCoordinate = leftcoordinate
          @TopCoordinate = topcoordinate
          @RetryTimes = retrytimes
          @WorkflowName = workflowname
          @RerunTimes = reruntimes
          @IsLatestRun = islatestrun
          @ResourceGroupInfoList = resourcegroupinfolist
          @RunResult = runresult
          @DependOnRunCondition = dependonruncondition
          @AdvancedDependencyConfig = advanceddependencyconfig
          @InnerTask = innertask
          @ScheduledTime = scheduledtime
          @FileArrivalConfig = filearrivalconfig
          @OutputParams = outputparams
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          @WorkflowTaskRunId = params['WorkflowTaskRunId']
          @RunState = params['RunState']
          @WorkspaceId = params['WorkspaceId']
          @WorkflowId = params['WorkflowId']
          @WorkflowRunId = params['WorkflowRunId']
          @TaskId = params['TaskId']
          @TaskTypeName = params['TaskTypeName']
          @TaskVersionId = params['TaskVersionId']
          @TriggerType = params['TriggerType']
          @ResourceGroupId = params['ResourceGroupId']
          @ErrorCodeString = params['ErrorCodeString']
          @RunUserUin = params['RunUserUin']
          @RunUserName = params['RunUserName']
          @CreateUserUin = params['CreateUserUin']
          @JobId = params['JobId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @DependenceFinishedTime = params['DependenceFinishedTime']
          @RunStartTime = params['RunStartTime']
          @RunEndTime = params['RunEndTime']
          @RunCostTime = params['RunCostTime']
          @WaitTime = params['WaitTime']
          @IssueTime = params['IssueTime']
          @TimeZone = params['TimeZone']
          @DependOnList = params['DependOnList']
          @RunParams = params['RunParams']
          @TaskTypeExtensions = params['TaskTypeExtensions']
          @LeftCoordinate = params['LeftCoordinate']
          @TopCoordinate = params['TopCoordinate']
          @RetryTimes = params['RetryTimes']
          @WorkflowName = params['WorkflowName']
          @RerunTimes = params['RerunTimes']
          @IsLatestRun = params['IsLatestRun']
          unless params['ResourceGroupInfoList'].nil?
            @ResourceGroupInfoList = []
            params['ResourceGroupInfoList'].each do |i|
              resourcegroupinfo_tmp = ResourceGroupInfo.new
              resourcegroupinfo_tmp.deserialize(i)
              @ResourceGroupInfoList << resourcegroupinfo_tmp
            end
          end
          @RunResult = params['RunResult']
          @DependOnRunCondition = params['DependOnRunCondition']
          unless params['AdvancedDependencyConfig'].nil?
            @AdvancedDependencyConfig = AdvancedDependencyConfig.new
            @AdvancedDependencyConfig.deserialize(params['AdvancedDependencyConfig'])
          end
          unless params['InnerTask'].nil?
            @InnerTask = InnerWorkflowTaskBrief.new
            @InnerTask.deserialize(params['InnerTask'])
          end
          @ScheduledTime = params['ScheduledTime']
          unless params['FileArrivalConfig'].nil?
            @FileArrivalConfig = FileArrivalConfig.new
            @FileArrivalConfig.deserialize(params['FileArrivalConfig'])
          end
          @OutputParams = params['OutputParams']
        end
      end

      # 工作流调度高级配置。
      class WorkflowTriggerAdvancedConfiguration < TencentCloud::Common::AbstractModel
        # @param TaskRetryMode: <p>&lt;p&gt;该工作流下的所有任务重试模式，仅当TriggerMode为CONTINUE_RUN时有效。</p><p>枚举值：</p><ul><li>onFailure： 失败时自动重试</li><li>never： 从不重试</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRetryMode: String

        attr_accessor :TaskRetryMode

        def initialize(taskretrymode=nil)
          @TaskRetryMode = taskretrymode
        end

        def deserialize(params)
          @TaskRetryMode = params['TaskRetryMode']
        end
      end

      # 工作流调度配置。
      class WorkflowTriggerConfiguration < TencentCloud::Common::AbstractModel
        # @param TriggerId: <p>调度配置ID，创建时无需传入，由服务端生成</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerId: String
        # @param SchedulerStatus: <p>调度状态 启动：START，暂停：PAUSE</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SchedulerStatus: String
        # @param TriggerMode: <p>触发方式，</p><ul><li>定时触发：TIME_TRIGGER</li><li>持续运行：CONTINUE_RUN</li></ul><p>注意：</p><ul><li>TIME_TRIGGER 模式下，SchedulerStatus、SchedulerTimeZone、StartTime、EndTime、ConfigMode、CycleType、CrontabExpression 必填；</li><li>CONTINUE_RUN 模式下，AdvancedConfig必填；</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TriggerMode: String
        # @param SchedulerTimeZone: <p>调度时区</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SchedulerTimeZone: String
        # @param StartTime: <p>调度生效时间，单位：毫秒时间戳。必须小于 EndTime</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type StartTime: String
        # @param EndTime: <p>调度结束时间，单位：毫秒时间戳。必须大于 StartTime</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndTime: String
        # @param ConfigMode: <p>配置方式，常规：COMMON，CRON表达式：CRON_EXPRESSION</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigMode: String
        # @param CycleType: <p>周期类型：支持的类型为 ONEOFF_CYCLE: 一次性 YEAR_CYCLE: 年 MONTH_CYCLE: 月 WEEK_CYCLE: 周 DAY_CYCLE: 天<br>HOUR_CYCLE: 小时 MINUTE_CYCLE: 分钟 CRONTAB_CYCLE: crontab表达式类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CycleType: String
        # @param CrontabExpression: <p>cron表达式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CrontabExpression: String
        # @param ExtraInfo: <p>Json格式，对账使用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExtraInfo: String
        # @param AdvancedConfig: <p>高级配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvancedConfig: :class:`Tencentcloud::Databuddy.v20260715.models.WorkflowTriggerAdvancedConfiguration`
        # @param FileArrivalConfig: <p>工作流调度文件到达方式配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileArrivalConfig: :class:`Tencentcloud::Databuddy.v20260715.models.FileArrivalConfig`

        attr_accessor :TriggerId, :SchedulerStatus, :TriggerMode, :SchedulerTimeZone, :StartTime, :EndTime, :ConfigMode, :CycleType, :CrontabExpression, :ExtraInfo, :AdvancedConfig, :FileArrivalConfig

        def initialize(triggerid=nil, schedulerstatus=nil, triggermode=nil, schedulertimezone=nil, starttime=nil, endtime=nil, configmode=nil, cycletype=nil, crontabexpression=nil, extrainfo=nil, advancedconfig=nil, filearrivalconfig=nil)
          @TriggerId = triggerid
          @SchedulerStatus = schedulerstatus
          @TriggerMode = triggermode
          @SchedulerTimeZone = schedulertimezone
          @StartTime = starttime
          @EndTime = endtime
          @ConfigMode = configmode
          @CycleType = cycletype
          @CrontabExpression = crontabexpression
          @ExtraInfo = extrainfo
          @AdvancedConfig = advancedconfig
          @FileArrivalConfig = filearrivalconfig
        end

        def deserialize(params)
          @TriggerId = params['TriggerId']
          @SchedulerStatus = params['SchedulerStatus']
          @TriggerMode = params['TriggerMode']
          @SchedulerTimeZone = params['SchedulerTimeZone']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @ConfigMode = params['ConfigMode']
          @CycleType = params['CycleType']
          @CrontabExpression = params['CrontabExpression']
          @ExtraInfo = params['ExtraInfo']
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = WorkflowTriggerAdvancedConfiguration.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          unless params['FileArrivalConfig'].nil?
            @FileArrivalConfig = FileArrivalConfig.new
            @FileArrivalConfig.deserialize(params['FileArrivalConfig'])
          end
        end
      end

      # 工作空间用户组信息
      class WorkspaceGroupInfo < TencentCloud::Common::AbstractModel
        # @param GroupId: <p>用户组ID</p>
        # @type GroupId: String
        # @param GroupName: <p>用户组名称</p>
        # @type GroupName: String
        # @param Roles: <p>角色列表</p>
        # @type Roles: Array
        # @param CreateTime: <p>创建时间，毫秒时间戳</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，毫秒时间戳</p>
        # @type UpdateTime: String
        # @param UserCount: <p>用户组下用户数量</p>
        # @type UserCount: Integer
        # @param GroupType: <p>用户组类型。取值为枚举数值的字符串形式：&quot;0&quot;=控制台系统类型（包含全部user）、&quot;1&quot;=控制台自定义类型、&quot;2&quot;=工作空间系统类型（包含工作空间全部user）、&quot;3&quot;=工作空间自定义类型</p>
        # @type GroupType: String
        # @param Tags: <p>该组直接绑定的标签（不含继承）</p>
        # @type Tags: Array

        attr_accessor :GroupId, :GroupName, :Roles, :CreateTime, :UpdateTime, :UserCount, :GroupType, :Tags

        def initialize(groupid=nil, groupname=nil, roles=nil, createtime=nil, updatetime=nil, usercount=nil, grouptype=nil, tags=nil)
          @GroupId = groupid
          @GroupName = groupname
          @Roles = roles
          @CreateTime = createtime
          @UpdateTime = updatetime
          @UserCount = usercount
          @GroupType = grouptype
          @Tags = tags
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              rolebasicinfo_tmp = RoleBasicInfo.new
              rolebasicinfo_tmp.deserialize(i)
              @Roles << rolebasicinfo_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @UserCount = params['UserCount']
          @GroupType = params['GroupType']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              usertaginfo_tmp = UserTagInfo.new
              usertaginfo_tmp.deserialize(i)
              @Tags << usertaginfo_tmp
            end
          end
        end
      end

      # 工作空间信息
      class WorkspaceInfo < TencentCloud::Common::AbstractModel
        # @param WorkspaceId: 工作空间ID
        # @type WorkspaceId: String
        # @param WorkspaceName: 工作空间名称
        # @type WorkspaceName: String
        # @param Description: 工作空间描述
        # @type Description: String
        # @param WorkspaceRegion: 工作空间地域（如 ap-guangzhou）
        # @type WorkspaceRegion: String
        # @param Status: 工作空间状态：0=未指定 1=创建中 2=创建失败 3=正常运行中 4=已删除
        # @type Status: Integer
        # @param ErrorReason: 失败原因（Status=2 创建失败时有值）
        # @type ErrorReason: String
        # @param Creator: 创建者信息
        # @type Creator: :class:`Tencentcloud::Databuddy.v20260715.models.StandardUserInfo`
        # @param CreateTime: 创建时间，毫秒时间戳
        # @type CreateTime: String
        # @param UpdateTime: 更新时间，毫秒时间戳
        # @type UpdateTime: String
        # @param HasAccess: 当前用户是否拥有该工作空间的访问权限
        # @type HasAccess: Boolean

        attr_accessor :WorkspaceId, :WorkspaceName, :Description, :WorkspaceRegion, :Status, :ErrorReason, :Creator, :CreateTime, :UpdateTime, :HasAccess

        def initialize(workspaceid=nil, workspacename=nil, description=nil, workspaceregion=nil, status=nil, errorreason=nil, creator=nil, createtime=nil, updatetime=nil, hasaccess=nil)
          @WorkspaceId = workspaceid
          @WorkspaceName = workspacename
          @Description = description
          @WorkspaceRegion = workspaceregion
          @Status = status
          @ErrorReason = errorreason
          @Creator = creator
          @CreateTime = createtime
          @UpdateTime = updatetime
          @HasAccess = hasaccess
        end

        def deserialize(params)
          @WorkspaceId = params['WorkspaceId']
          @WorkspaceName = params['WorkspaceName']
          @Description = params['Description']
          @WorkspaceRegion = params['WorkspaceRegion']
          @Status = params['Status']
          @ErrorReason = params['ErrorReason']
          unless params['Creator'].nil?
            @Creator = StandardUserInfo.new
            @Creator.deserialize(params['Creator'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @HasAccess = params['HasAccess']
        end
      end

      # 工作空间用户信息
      class WorkspaceUserInfo < TencentCloud::Common::AbstractModel
        # @param UserUin: <p>用户UIN</p>
        # @type UserUin: String
        # @param UserName: <p>用户名</p>
        # @type UserName: String
        # @param Nickname: <p>昵称</p>
        # @type Nickname: String
        # @param Roles: <p>角色列表</p>
        # @type Roles: Array
        # @param UserSource: <p>用户来源，group：用户组、user：用户</p>
        # @type UserSource: String
        # @param CreateTime: <p>创建时间，毫秒时间戳</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间，毫秒时间戳</p>
        # @type UpdateTime: String
        # @param IsOwner: <p>是否主账号</p>
        # @type IsOwner: Boolean
        # @param UserTag: <p>0: 普通用户 1: entraId用户</p>
        # @type UserTag: Integer
        # @param IsAdmin: <p>是否具有 admin 权限的子账号</p>
        # @type IsAdmin: Boolean
        # @param Tags: <p>合并后标签（用户直绑 + 用户组继承）</p>
        # @type Tags: Array
        # @param PhoneNum: <p>CAM用户绑定的手机号</p>
        # @type PhoneNum: String
        # @param Email: <p>CAM用户绑定的邮箱地址</p>
        # @type Email: String

        attr_accessor :UserUin, :UserName, :Nickname, :Roles, :UserSource, :CreateTime, :UpdateTime, :IsOwner, :UserTag, :IsAdmin, :Tags, :PhoneNum, :Email

        def initialize(useruin=nil, username=nil, nickname=nil, roles=nil, usersource=nil, createtime=nil, updatetime=nil, isowner=nil, usertag=nil, isadmin=nil, tags=nil, phonenum=nil, email=nil)
          @UserUin = useruin
          @UserName = username
          @Nickname = nickname
          @Roles = roles
          @UserSource = usersource
          @CreateTime = createtime
          @UpdateTime = updatetime
          @IsOwner = isowner
          @UserTag = usertag
          @IsAdmin = isadmin
          @Tags = tags
          @PhoneNum = phonenum
          @Email = email
        end

        def deserialize(params)
          @UserUin = params['UserUin']
          @UserName = params['UserName']
          @Nickname = params['Nickname']
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              rolebasicinfo_tmp = RoleBasicInfo.new
              rolebasicinfo_tmp.deserialize(i)
              @Roles << rolebasicinfo_tmp
            end
          end
          @UserSource = params['UserSource']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @IsOwner = params['IsOwner']
          @UserTag = params['UserTag']
          @IsAdmin = params['IsAdmin']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              usertaginfo_tmp = UserTagInfo.new
              usertaginfo_tmp.deserialize(i)
              @Tags << usertaginfo_tmp
            end
          end
          @PhoneNum = params['PhoneNum']
          @Email = params['Email']
        end
      end

      # YAML操作详情
      class YamlDetail < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # @type Name: String
        # @param ItemType: 类型
        # @type ItemType: String
        # @param OperationType: 操作
        # @type OperationType: String
        # @param Success: 成功
        # @type Success: Boolean
        # @param ErrorMessage: 错误
        # @type ErrorMessage: String
        # @param Id: ID
        # @type Id: String

        attr_accessor :Name, :ItemType, :OperationType, :Success, :ErrorMessage, :Id

        def initialize(name=nil, itemtype=nil, operationtype=nil, success=nil, errormessage=nil, id=nil)
          @Name = name
          @ItemType = itemtype
          @OperationType = operationtype
          @Success = success
          @ErrorMessage = errormessage
          @Id = id
        end

        def deserialize(params)
          @Name = params['Name']
          @ItemType = params['ItemType']
          @OperationType = params['OperationType']
          @Success = params['Success']
          @ErrorMessage = params['ErrorMessage']
          @Id = params['Id']
        end
      end

      # YAML操作响应
      class YamlOpRsp < TencentCloud::Common::AbstractModel
        # @param Success: <p>成功</p>
        # @type Success: Boolean
        # @param Message: <p>消息</p>
        # @type Message: String
        # @param Summary: <p>汇总</p>
        # @type Summary: :class:`Tencentcloud::Databuddy.v20260715.models.YamlSummary`
        # @param Model: <p>模型</p>
        # @type Model: :class:`Tencentcloud::Databuddy.v20260715.models.YamlDetail`
        # @param Dimensions: <p>维度</p>
        # @type Dimensions: Array
        # @param Metrics: <p>指标</p>
        # @type Metrics: Array
        # @param Models: <p>模型操作结果列表（YAML 用 models 数组写法时回填；YAML 用 model 单数写法时该字段为空，请读 Model）。model 与 models 在同一 YAML 内互斥；多 models 允许同时携带 metrics（通过 model_ref 归属）/ dimensions（与 model 解耦）</p>
        # @type Models: Array
        # @param Entities: <p>实体操作结果列表（YAML 用 entities 数组写法时回填；YAML 用 entity 单数写法时该字段为空）。entity 与 entities 在同一 YAML 内互斥，不会同时出现</p>
        # @type Entities: Array
        # @param TaskId: <p>异步任务ID(Async=true时返回,同步为0)</p>
        # @type TaskId: String
        # @param TaskStatus: <p>任务状态 PENDING/RUNNING/SUCCESS/FAILED</p>
        # @type TaskStatus: String
        # @param ErrorMessage: <p>错误摘要(仅FAILED时非空)</p>
        # @type ErrorMessage: String
        # @param SkippedOfflineItems: <p>Force级联下线时因无权限等原因被跳过下线的对象明细（design §3.6）。整体仍Success，这些对象未下线并在此逐项列出（含可读Reason）。同步/预算内异步等价响应均回填此字段。</p>
        # @type SkippedOfflineItems: Array

        attr_accessor :Success, :Message, :Summary, :Model, :Dimensions, :Metrics, :Models, :Entities, :TaskId, :TaskStatus, :ErrorMessage, :SkippedOfflineItems

        def initialize(success=nil, message=nil, summary=nil, model=nil, dimensions=nil, metrics=nil, models=nil, entities=nil, taskid=nil, taskstatus=nil, errormessage=nil, skippedofflineitems=nil)
          @Success = success
          @Message = message
          @Summary = summary
          @Model = model
          @Dimensions = dimensions
          @Metrics = metrics
          @Models = models
          @Entities = entities
          @TaskId = taskid
          @TaskStatus = taskstatus
          @ErrorMessage = errormessage
          @SkippedOfflineItems = skippedofflineitems
        end

        def deserialize(params)
          @Success = params['Success']
          @Message = params['Message']
          unless params['Summary'].nil?
            @Summary = YamlSummary.new
            @Summary.deserialize(params['Summary'])
          end
          unless params['Model'].nil?
            @Model = YamlDetail.new
            @Model.deserialize(params['Model'])
          end
          unless params['Dimensions'].nil?
            @Dimensions = []
            params['Dimensions'].each do |i|
              yamldetail_tmp = YamlDetail.new
              yamldetail_tmp.deserialize(i)
              @Dimensions << yamldetail_tmp
            end
          end
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              yamldetail_tmp = YamlDetail.new
              yamldetail_tmp.deserialize(i)
              @Metrics << yamldetail_tmp
            end
          end
          unless params['Models'].nil?
            @Models = []
            params['Models'].each do |i|
              yamldetail_tmp = YamlDetail.new
              yamldetail_tmp.deserialize(i)
              @Models << yamldetail_tmp
            end
          end
          unless params['Entities'].nil?
            @Entities = []
            params['Entities'].each do |i|
              yamldetail_tmp = YamlDetail.new
              yamldetail_tmp.deserialize(i)
              @Entities << yamldetail_tmp
            end
          end
          @TaskId = params['TaskId']
          @TaskStatus = params['TaskStatus']
          @ErrorMessage = params['ErrorMessage']
          unless params['SkippedOfflineItems'].nil?
            @SkippedOfflineItems = []
            params['SkippedOfflineItems'].each do |i|
              semanticskippedofflineitem_tmp = SemanticSkippedOfflineItem.new
              semanticskippedofflineitem_tmp.deserialize(i)
              @SkippedOfflineItems << semanticskippedofflineitem_tmp
            end
          end
        end
      end

      # YAML操作汇总
      class YamlSummary < TencentCloud::Common::AbstractModel
        # @param TotalItems: 总数
        # @type TotalItems: Integer
        # @param SuccessCount: 成功
        # @type SuccessCount: Integer
        # @param FailedCount: 失败
        # @type FailedCount: Integer
        # @param OperationType: 操作类型
        # @type OperationType: String

        attr_accessor :TotalItems, :SuccessCount, :FailedCount, :OperationType

        def initialize(totalitems=nil, successcount=nil, failedcount=nil, operationtype=nil)
          @TotalItems = totalitems
          @SuccessCount = successcount
          @FailedCount = failedcount
          @OperationType = operationtype
        end

        def deserialize(params)
          @TotalItems = params['TotalItems']
          @SuccessCount = params['SuccessCount']
          @FailedCount = params['FailedCount']
          @OperationType = params['OperationType']
        end
      end

    end
  end
end

