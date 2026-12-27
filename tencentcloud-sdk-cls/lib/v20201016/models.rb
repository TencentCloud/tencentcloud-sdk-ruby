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
  module Cls
    module V20201016
      # 开启告警AI诊断。UserPrompt是给AI诊断告警时使用的提示词，比如请详细分析根因。AnalysisDataScope示例：{"DataScopeType":"CLSLogTopic","DataScopeEntry":[{"Key":"TopicId",Value:"work-topic"},{"Key":"Region",Value:"ap-guangzhou"}]}
      class AIAnalysis < TencentCloud::Common::AbstractModel
        # @param Enable: <p>是否开启告警AI诊断</p><p>默认值：false</p>
        # @type Enable: Boolean
        # @param HideProcess: <p>是否显示诊断过程</p><p>默认值：false</p>
        # @type HideProcess: Boolean
        # @param UserPrompt: <p>AI诊断告警时给AI的提示词</p><p>参数格式：请详细诊断根因</p>
        # @type UserPrompt: String
        # @param AnalysisDataScope: <p>AI 分析的数据范围</p>
        # @type AnalysisDataScope: Array

        attr_accessor :Enable, :HideProcess, :UserPrompt, :AnalysisDataScope

        def initialize(enable=nil, hideprocess=nil, userprompt=nil, analysisdatascope=nil)
          @Enable = enable
          @HideProcess = hideprocess
          @UserPrompt = userprompt
          @AnalysisDataScope = analysisdatascope
        end

        def deserialize(params)
          @Enable = params['Enable']
          @HideProcess = params['HideProcess']
          @UserPrompt = params['UserPrompt']
          unless params['AnalysisDataScope'].nil?
            @AnalysisDataScope = []
            params['AnalysisDataScope'].each do |i|
              aianalysisdatascope_tmp = AIAnalysisDataScope.new
              aianalysisdatascope_tmp.deserialize(i)
              @AnalysisDataScope << aianalysisdatascope_tmp
            end
          end
        end
      end

      # AI 分析的数据范围。DataScopeType值是CLSLogTopic。DataScopeEntry是数组结构，TopicId类型和Region类型是必填。实例： [{"Key":"TopicId",Value:"work-topic"},{"Key":"Region",Value:"ap-guangzhou"}]
      class AIAnalysisDataScope < TencentCloud::Common::AbstractModel
        # @param DataScopeEntry: <p>告警AI诊断时查询的数据范围（查询哪些日志主题）</p>
        # @type DataScopeEntry: Array
        # @param DataScopeType: <p>告警AI诊断的数据范围类型</p><p>枚举值：</p><ul><li>CLSLogTopic： 日志主题</li></ul><p>默认值：CLSLogTopic</p>
        # @type DataScopeType: String

        attr_accessor :DataScopeEntry, :DataScopeType

        def initialize(datascopeentry=nil, datascopetype=nil)
          @DataScopeEntry = datascopeentry
          @DataScopeType = datascopetype
        end

        def deserialize(params)
          unless params['DataScopeEntry'].nil?
            @DataScopeEntry = []
            params['DataScopeEntry'].each do |i|
              aianalysisdatascopeentry_tmp = AIAnalysisDataScopeEntry.new
              aianalysisdatascopeentry_tmp.deserialize(i)
              @DataScopeEntry << aianalysisdatascopeentry_tmp
            end
          end
          @DataScopeType = params['DataScopeType']
        end
      end

      # AI 分析的数据范围配置，如CLS日志主题配置。Key如果设置为TopicId，Value是对应日志主题topic_id，Key如果设置为Region，Value是地域的英文名，在https://cloud.tencent.com/document/product/614/18940查询。
      class AIAnalysisDataScopeEntry < TencentCloud::Common::AbstractModel
        # @param Key: <p>值类型</p><p>枚举值：</p><ul><li>TopicId： 日志主题ID</li><li>Region： 地域</li></ul>
        # @type Key: String
        # @param Value: <p>Key如果设置为TopicId，Value是对应日志主题topic_id 在https://cloud.tencent.com/document/product/614/56454 查询，Key如果设置为Region，Value是地域的英文名，在https://cloud.tencent.com/document/product/614/18940查询。</p>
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

      # DataSight访问控制规则
      class AccessControlRule < TencentCloud::Common::AbstractModel
        # @param CidrBlocks: <p>网段或IP，支持IPv4或IPv6。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CidrBlocks: Array
        # @param Action: <p>ACCEPT 或 DROP。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Action: String
        # @param AccessMode: <p>访问方式：public - 公网，internal - 内网</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessMode: String

        attr_accessor :CidrBlocks, :Action, :AccessMode

        def initialize(cidrblocks=nil, action=nil, accessmode=nil)
          @CidrBlocks = cidrblocks
          @Action = action
          @AccessMode = accessmode
        end

        def deserialize(params)
          @CidrBlocks = params['CidrBlocks']
          @Action = params['Action']
          @AccessMode = params['AccessMode']
        end
      end

      # AddMachineGroupInfo请求参数结构体
      class AddMachineGroupInfoRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组Id
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/product/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param MachineGroupType: 机器组类型
        # 目前type支持 ip 和 label
        # @type MachineGroupType: :class:`Tencentcloud::Cls.v20201016.models.MachineGroupTypeInfo`

        attr_accessor :GroupId, :MachineGroupType

        def initialize(groupid=nil, machinegrouptype=nil)
          @GroupId = groupid
          @MachineGroupType = machinegrouptype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          unless params['MachineGroupType'].nil?
            @MachineGroupType = MachineGroupTypeInfo.new
            @MachineGroupType.deserialize(params['MachineGroupType'])
          end
        end
      end

      # AddMachineGroupInfo返回参数结构体
      class AddMachineGroupInfoResponse < TencentCloud::Common::AbstractModel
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

      # 高级过滤规则
      class AdvanceFilterRuleInfo < TencentCloud::Common::AbstractModel
        # @param Key: 用于过滤日志的字段名。自建 Kubernetes 采集配置中不能为空，且仅允许字母、数字及 _、.、/、@、-。
        # @type Key: String
        # @param Rule: 过滤规则：0 表示等于，1 表示字段存在，2 表示字段不存在。自建 Kubernetes 采集配置还支持 3，表示不等于。
        # @type Rule: Integer
        # @param Value: 过滤匹配值。自建 Kubernetes 采集配置中，Rule 为 0（等于）或 3（不等于）时按此值匹配，允许空字符串；Rule 为 1 或 2 时按字段是否存在过滤，无需传入 Value。
        # @type Value: String

        attr_accessor :Key, :Rule, :Value

        def initialize(key=nil, rule=nil, value=nil)
          @Key = key
          @Rule = rule
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Rule = params['Rule']
          @Value = params['Value']
        end
      end

      # 投递Ckafka 高级配置
      class AdvancedConsumerConfiguration < TencentCloud::Common::AbstractModel
        # @param PartitionHashStatus: Ckafka分区hash状态。 默认 false

        # - true：开启根据字段 Hash 值结果相等的信息投递到统一 ckafka 分区
        # - false：关闭根据字段 Hash 值结果相等的信息投递到统一 ckafka 分区
        # @type PartitionHashStatus: Boolean
        # @param PartitionFields: 需要计算 hash 的字段列表。最大支持5个字段。
        # @type PartitionFields: Array

        attr_accessor :PartitionHashStatus, :PartitionFields

        def initialize(partitionhashstatus=nil, partitionfields=nil)
          @PartitionHashStatus = partitionhashstatus
          @PartitionFields = partitionfields
        end

        def deserialize(params)
          @PartitionHashStatus = params['PartitionHashStatus']
          @PartitionFields = params['PartitionFields']
        end
      end

      # agent 应用信息
      class AgentApplicationInfo < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String
        # @param ApplicationName: <p>应用名称</p>
        # @type ApplicationName: String
        # @param AccessType: <p>接入类型</p><p>枚举值：</p><ul><li>Langfuse：  Langfuse 是一款开源的 LLM（大语言模型）工程与可观测性平台（LLMOps Tool）</li></ul>
        # @type AccessType: String
        # @param Region: <p>应用下资源所属地域</p><p>例如：ap-guangzhou</p>
        # @type Region: String
        # @param LogTopics: <p>日志主题列表</p>
        # @type LogTopics: Array
        # @param MetricsTopics: <p>指标主题列表</p>
        # @type MetricsTopics: Array
        # @param CreateTime: <p>创建时间</p><p>单位：秒</p><p>秒级时间戳</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p><p>单位：秒</p><p>秒级时间戳</p>
        # @type UpdateTime: Integer
        # @param LogsetId: <p>日志集id</p>
        # @type LogsetId: String
        # @param AssumerName: <p>服务方名称</p>
        # @type AssumerName: String
        # @param SubAssumerName: <p>服务方子名称</p>
        # @type SubAssumerName: String
        # @param AssumerUin: <p>服务方Uin</p>
        # @type AssumerUin: Integer
        # @param RoleName: <p>服务方使用的角色</p>
        # @type RoleName: String

        attr_accessor :ApplicationId, :ApplicationName, :AccessType, :Region, :LogTopics, :MetricsTopics, :CreateTime, :UpdateTime, :LogsetId, :AssumerName, :SubAssumerName, :AssumerUin, :RoleName

        def initialize(applicationid=nil, applicationname=nil, accesstype=nil, region=nil, logtopics=nil, metricstopics=nil, createtime=nil, updatetime=nil, logsetid=nil, assumername=nil, subassumername=nil, assumeruin=nil, rolename=nil)
          @ApplicationId = applicationid
          @ApplicationName = applicationname
          @AccessType = accesstype
          @Region = region
          @LogTopics = logtopics
          @MetricsTopics = metricstopics
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LogsetId = logsetid
          @AssumerName = assumername
          @SubAssumerName = subassumername
          @AssumerUin = assumeruin
          @RoleName = rolename
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApplicationName = params['ApplicationName']
          @AccessType = params['AccessType']
          @Region = params['Region']
          unless params['LogTopics'].nil?
            @LogTopics = []
            params['LogTopics'].each do |i|
              agenttopicinfo_tmp = AgentTopicInfo.new
              agenttopicinfo_tmp.deserialize(i)
              @LogTopics << agenttopicinfo_tmp
            end
          end
          unless params['MetricsTopics'].nil?
            @MetricsTopics = []
            params['MetricsTopics'].each do |i|
              agenttopicinfo_tmp = AgentTopicInfo.new
              agenttopicinfo_tmp.deserialize(i)
              @MetricsTopics << agenttopicinfo_tmp
            end
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LogsetId = params['LogsetId']
          @AssumerName = params['AssumerName']
          @SubAssumerName = params['SubAssumerName']
          @AssumerUin = params['AssumerUin']
          @RoleName = params['RoleName']
        end
      end

      # agent 应用主题信息
      class AgentTopicInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String
        # @param Flag: <p>主题对应的标识</p><p>Langfuse类型对应一个trace标识的日志主题</p>
        # @type Flag: String

        attr_accessor :TopicId, :Flag

        def initialize(topicid=nil, flag=nil)
          @TopicId = topicid
          @Flag = flag
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Flag = params['Flag']
        end
      end

      # 告警多维分析一些配置信息
      class AlarmAnalysisConfig < TencentCloud::Common::AbstractModel
        # @param Key: 键。支持以下key：
        # SyntaxRule：语法规则，value支持 0：Lucene语法；1： CQL语法。
        # QueryIndex：执行语句序号。value支持  -1：自定义； 1：执行语句1； 2：执行语句2。
        # CustomQuery：检索语句。 QueryIndex为-1时有效且必填，value示例： "* | select count(*) as count"。
        # Fields：字段。value支持 __SOURCE__；__FILENAME__；__HOSTNAME__；__TIMESTAMP__；__INDEX_STATUS__；__PKG_LOGID__；__TOPIC__。
        # Format：显示形式。value支持 1：每条日志一行；2：每条日志每个字段一行。
        # Limit：最大日志条数。 value示例： 5。
        # @type Key: String
        # @param Value: 值。
        # 键对应值如下：
        # SyntaxRule：语法规则，value支持 0：Lucene语法；1： CQL语法。
        # QueryIndex：执行语句序号。value支持  -1：自定义； 1：执行语句1； 2：执行语句2。
        # CustomQuery：检索语句。 QueryIndex为-1时有效且必填，value示例： "* | select count(*) as count"。
        # Fields：字段。value支持 __SOURCE__；__FILENAME__；__HOSTNAME__；__TIMESTAMP__；__INDEX_STATUS__；__PKG_LOGID__；__TOPIC__。
        # Format：显示形式。value支持 1：每条日志一行；2：每条日志每个字段一行。
        # Limit：最大日志条数。 value示例： 5。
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

      # 告警分类信息
      class AlarmClassification < TencentCloud::Common::AbstractModel
        # @param Key: 分类键
        # @type Key: String
        # @param Value: 分类值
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

      # 告警策略描述
      class AlarmInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>告警策略名称。</p>
        # @type Name: String
        # @param AlarmTargets: <p>监控对象列表。</p>
        # @type AlarmTargets: Array
        # @param MonitorTime: <p>监控任务运行时间点。</p>
        # @type MonitorTime: :class:`Tencentcloud::Cls.v20201016.models.MonitorTime`
        # @param Condition: <p>是否触发告警的单触发条件。与MultiConditions参数互斥。</p>
        # @type Condition: String
        # @param TriggerCount: <p>持续周期。持续满足触发条件TriggerCount个周期后，再进行告警；最小值为1，最大值为10。</p>
        # @type TriggerCount: Integer
        # @param AlarmPeriod: <p>告警重复的周期。单位是min。取值范围是0~1440。</p>
        # @type AlarmPeriod: Integer
        # @param AlarmNoticeIds: <p>关联的告警通知渠道组列表。-通过<a href="https://cloud.tencent.com/document/product/614/56462">获取通知渠道组列表</a>获取关联的告警通知渠道组列表，和MonitorNotice互斥</p>
        # @type AlarmNoticeIds: Array
        # @param Status: <p>开启状态。</p>
        # @type Status: Boolean
        # @param AlarmId: <p>告警策略ID。</p>
        # @type AlarmId: String
        # @param CreateTime: <p>创建时间。格式： YYYY-MM-DD HH:MM:SS</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最近更新时间。格式： YYYY-MM-DD HH:MM:SS</p>
        # @type UpdateTime: String
        # @param MessageTemplate: <p>自定义通知模板</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageTemplate: String
        # @param CallBack: <p>自定义回调模板</p>
        # @type CallBack: :class:`Tencentcloud::Cls.v20201016.models.CallBackInfo`
        # @param Analysis: <p>多维分析设置</p>
        # @type Analysis: Array
        # @param GroupTriggerStatus: <p>分组触发状态。true：开启，false：关闭（默认）</p>
        # @type GroupTriggerStatus: Boolean
        # @param GroupTriggerCondition: <p>分组触发条件。</p>
        # @type GroupTriggerCondition: Array
        # @param Tags: <p>告警策略绑定的标签信息。</p>
        # @type Tags: Array
        # @param MonitorObjectType: <p>监控对象类型。0:执行语句共用监控对象;1:每个执行语句单独选择监控对象。</p>
        # @type MonitorObjectType: Integer
        # @param AlarmLevel: <p>告警级别。0:警告(Warn);1:提醒(Info);2:紧急 (Critical)。</p>
        # @type AlarmLevel: Integer
        # @param Classifications: <p>告警附加分类字段。</p>
        # @type Classifications: Array
        # @param MultiConditions: <p>多触发条件。与<br>Condition互斥。</p>
        # @type MultiConditions: Array
        # @param MonitorNotice: <p>腾讯云可观测平台通知渠道相关信息，和AlarmNoticeIds互斥</p>
        # @type MonitorNotice: :class:`Tencentcloud::Cls.v20201016.models.MonitorNotice`
        # @param AIAnalysis: <p>AI分析内容</p>
        # @type AIAnalysis: :class:`Tencentcloud::Cls.v20201016.models.AIAnalysis`
        # @param SubUin: <p>最后修改人的uin信息</p>
        # @type SubUin: Integer

        attr_accessor :Name, :AlarmTargets, :MonitorTime, :Condition, :TriggerCount, :AlarmPeriod, :AlarmNoticeIds, :Status, :AlarmId, :CreateTime, :UpdateTime, :MessageTemplate, :CallBack, :Analysis, :GroupTriggerStatus, :GroupTriggerCondition, :Tags, :MonitorObjectType, :AlarmLevel, :Classifications, :MultiConditions, :MonitorNotice, :AIAnalysis, :SubUin

        def initialize(name=nil, alarmtargets=nil, monitortime=nil, condition=nil, triggercount=nil, alarmperiod=nil, alarmnoticeids=nil, status=nil, alarmid=nil, createtime=nil, updatetime=nil, messagetemplate=nil, callback=nil, analysis=nil, grouptriggerstatus=nil, grouptriggercondition=nil, tags=nil, monitorobjecttype=nil, alarmlevel=nil, classifications=nil, multiconditions=nil, monitornotice=nil, aianalysis=nil, subuin=nil)
          @Name = name
          @AlarmTargets = alarmtargets
          @MonitorTime = monitortime
          @Condition = condition
          @TriggerCount = triggercount
          @AlarmPeriod = alarmperiod
          @AlarmNoticeIds = alarmnoticeids
          @Status = status
          @AlarmId = alarmid
          @CreateTime = createtime
          @UpdateTime = updatetime
          @MessageTemplate = messagetemplate
          @CallBack = callback
          @Analysis = analysis
          @GroupTriggerStatus = grouptriggerstatus
          @GroupTriggerCondition = grouptriggercondition
          @Tags = tags
          @MonitorObjectType = monitorobjecttype
          @AlarmLevel = alarmlevel
          @Classifications = classifications
          @MultiConditions = multiconditions
          @MonitorNotice = monitornotice
          @AIAnalysis = aianalysis
          @SubUin = subuin
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['AlarmTargets'].nil?
            @AlarmTargets = []
            params['AlarmTargets'].each do |i|
              alarmtargetinfo_tmp = AlarmTargetInfo.new
              alarmtargetinfo_tmp.deserialize(i)
              @AlarmTargets << alarmtargetinfo_tmp
            end
          end
          unless params['MonitorTime'].nil?
            @MonitorTime = MonitorTime.new
            @MonitorTime.deserialize(params['MonitorTime'])
          end
          @Condition = params['Condition']
          @TriggerCount = params['TriggerCount']
          @AlarmPeriod = params['AlarmPeriod']
          @AlarmNoticeIds = params['AlarmNoticeIds']
          @Status = params['Status']
          @AlarmId = params['AlarmId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @MessageTemplate = params['MessageTemplate']
          unless params['CallBack'].nil?
            @CallBack = CallBackInfo.new
            @CallBack.deserialize(params['CallBack'])
          end
          unless params['Analysis'].nil?
            @Analysis = []
            params['Analysis'].each do |i|
              analysisdimensional_tmp = AnalysisDimensional.new
              analysisdimensional_tmp.deserialize(i)
              @Analysis << analysisdimensional_tmp
            end
          end
          @GroupTriggerStatus = params['GroupTriggerStatus']
          @GroupTriggerCondition = params['GroupTriggerCondition']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @MonitorObjectType = params['MonitorObjectType']
          @AlarmLevel = params['AlarmLevel']
          unless params['Classifications'].nil?
            @Classifications = []
            params['Classifications'].each do |i|
              alarmclassification_tmp = AlarmClassification.new
              alarmclassification_tmp.deserialize(i)
              @Classifications << alarmclassification_tmp
            end
          end
          unless params['MultiConditions'].nil?
            @MultiConditions = []
            params['MultiConditions'].each do |i|
              multicondition_tmp = MultiCondition.new
              multicondition_tmp.deserialize(i)
              @MultiConditions << multicondition_tmp
            end
          end
          unless params['MonitorNotice'].nil?
            @MonitorNotice = MonitorNotice.new
            @MonitorNotice.deserialize(params['MonitorNotice'])
          end
          unless params['AIAnalysis'].nil?
            @AIAnalysis = AIAnalysis.new
            @AIAnalysis.deserialize(params['AIAnalysis'])
          end
          @SubUin = params['SubUin']
        end
      end

      # 告警通知渠道组详细配置
      class AlarmNotice < TencentCloud::Common::AbstractModel
        # @param Name: <p>告警通知渠道组名称。</p>
        # @type Name: String
        # @param Tags: <p>告警通知渠道组绑定的标签信息。</p>
        # @type Tags: Array
        # @param Type: <p>告警模板的类型。可选值：<br><br><li> Trigger - 告警触发</li><br><br><li> Recovery - 告警恢复</li><br><br><li> All - 告警触发和告警恢复</li></p>
        # @type Type: String
        # @param NoticeReceivers: <p>告警通知模板接收者信息。</p>
        # @type NoticeReceivers: Array
        # @param WebCallbacks: <p>告警通知模板回调信息。</p>
        # @type WebCallbacks: Array
        # @param AlarmNoticeId: <p>告警通知模板ID。</p>
        # @type AlarmNoticeId: String
        # @param NoticeRules: <p>通知规则。</p>
        # @type NoticeRules: Array
        # @param AlarmShieldStatus: <p>免登录操作告警开关。<br>参数值： 1：关闭 2：开启（默认开启）</p>
        # @type AlarmShieldStatus: Integer
        # @param SecureDetailStatus: <p>告警详情需要安全认证登录开关，未传时默认&quot;关闭&quot;</p><p>枚举值：</p><ul><li>1： 关闭（默认值）</li><li>2： 开启</li></ul>
        # @type SecureDetailStatus: Integer
        # @param JumpDomain: <p>调用链接域名。http:// 或者 https:// 开头，不能/结尾</p>
        # @type JumpDomain: String
        # @param AlarmNoticeDeliverConfig: <p>投递相关信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmNoticeDeliverConfig: :class:`Tencentcloud::Cls.v20201016.models.AlarmNoticeDeliverConfig`
        # @param CreateTime: <p>创建时间。格式： YYYY-MM-DD HH:MM:SS</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最近更新时间。格式： YYYY-MM-DD HH:MM:SS</p>
        # @type UpdateTime: String
        # @param DeliverStatus: <p>投递日志开关。</p><p>参数值：</p><p>1：关闭</p><p>2：开启</p>
        # @type DeliverStatus: Integer
        # @param DeliverFlag: <p>投递日志标识。</p><p>参数值：</p><p>1：未启用</p><p>2：已启用</p><p>3：投递异常</p>
        # @type DeliverFlag: Integer
        # @param AlarmShieldCount: <p>通知渠道组配置的告警屏蔽统计状态数量信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AlarmShieldCount: :class:`Tencentcloud::Cls.v20201016.models.AlarmShieldCount`
        # @param CallbackPrioritize: <p>统一设定自定义回调参数。</p><ul><li>true: 使用通知内容模板中的自定义回调参数覆盖告警策略中单独配置的请求头及请求内容。</li><li>false:优先使用告警策略中单独配置的请求头及请求内容。</li></ul>
        # @type CallbackPrioritize: Boolean

        attr_accessor :Name, :Tags, :Type, :NoticeReceivers, :WebCallbacks, :AlarmNoticeId, :NoticeRules, :AlarmShieldStatus, :SecureDetailStatus, :JumpDomain, :AlarmNoticeDeliverConfig, :CreateTime, :UpdateTime, :DeliverStatus, :DeliverFlag, :AlarmShieldCount, :CallbackPrioritize

        def initialize(name=nil, tags=nil, type=nil, noticereceivers=nil, webcallbacks=nil, alarmnoticeid=nil, noticerules=nil, alarmshieldstatus=nil, securedetailstatus=nil, jumpdomain=nil, alarmnoticedeliverconfig=nil, createtime=nil, updatetime=nil, deliverstatus=nil, deliverflag=nil, alarmshieldcount=nil, callbackprioritize=nil)
          @Name = name
          @Tags = tags
          @Type = type
          @NoticeReceivers = noticereceivers
          @WebCallbacks = webcallbacks
          @AlarmNoticeId = alarmnoticeid
          @NoticeRules = noticerules
          @AlarmShieldStatus = alarmshieldstatus
          @SecureDetailStatus = securedetailstatus
          @JumpDomain = jumpdomain
          @AlarmNoticeDeliverConfig = alarmnoticedeliverconfig
          @CreateTime = createtime
          @UpdateTime = updatetime
          @DeliverStatus = deliverstatus
          @DeliverFlag = deliverflag
          @AlarmShieldCount = alarmshieldcount
          @CallbackPrioritize = callbackprioritize
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Type = params['Type']
          unless params['NoticeReceivers'].nil?
            @NoticeReceivers = []
            params['NoticeReceivers'].each do |i|
              noticereceiver_tmp = NoticeReceiver.new
              noticereceiver_tmp.deserialize(i)
              @NoticeReceivers << noticereceiver_tmp
            end
          end
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallback_tmp = WebCallback.new
              webcallback_tmp.deserialize(i)
              @WebCallbacks << webcallback_tmp
            end
          end
          @AlarmNoticeId = params['AlarmNoticeId']
          unless params['NoticeRules'].nil?
            @NoticeRules = []
            params['NoticeRules'].each do |i|
              noticerule_tmp = NoticeRule.new
              noticerule_tmp.deserialize(i)
              @NoticeRules << noticerule_tmp
            end
          end
          @AlarmShieldStatus = params['AlarmShieldStatus']
          @SecureDetailStatus = params['SecureDetailStatus']
          @JumpDomain = params['JumpDomain']
          unless params['AlarmNoticeDeliverConfig'].nil?
            @AlarmNoticeDeliverConfig = AlarmNoticeDeliverConfig.new
            @AlarmNoticeDeliverConfig.deserialize(params['AlarmNoticeDeliverConfig'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @DeliverStatus = params['DeliverStatus']
          @DeliverFlag = params['DeliverFlag']
          unless params['AlarmShieldCount'].nil?
            @AlarmShieldCount = AlarmShieldCount.new
            @AlarmShieldCount.deserialize(params['AlarmShieldCount'])
          end
          @CallbackPrioritize = params['CallbackPrioritize']
        end
      end

      # 通知渠道投递日志配置信息
      class AlarmNoticeDeliverConfig < TencentCloud::Common::AbstractModel
        # @param DeliverConfig: 通知渠道投递日志配置信息。
        # @type DeliverConfig: :class:`Tencentcloud::Cls.v20201016.models.DeliverConfig`
        # @param ErrMsg: 投递失败原因。
        # @type ErrMsg: String

        attr_accessor :DeliverConfig, :ErrMsg

        def initialize(deliverconfig=nil, errmsg=nil)
          @DeliverConfig = deliverconfig
          @ErrMsg = errmsg
        end

        def deserialize(params)
          unless params['DeliverConfig'].nil?
            @DeliverConfig = DeliverConfig.new
            @DeliverConfig.deserialize(params['DeliverConfig'])
          end
          @ErrMsg = params['ErrMsg']
        end
      end

      # 告警屏蔽统计信息
      class AlarmShieldCount < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合检索条件的告警屏蔽总数量
        # @type TotalCount: Integer
        # @param InvalidCount: 告警屏蔽未生效数量
        # @type InvalidCount: Integer
        # @param ValidCount: 告警屏蔽生效中数量
        # @type ValidCount: Integer
        # @param ExpireCount: 告警屏蔽已过期数量
        # @type ExpireCount: Integer

        attr_accessor :TotalCount, :InvalidCount, :ValidCount, :ExpireCount

        def initialize(totalcount=nil, invalidcount=nil, validcount=nil, expirecount=nil)
          @TotalCount = totalcount
          @InvalidCount = invalidcount
          @ValidCount = validcount
          @ExpireCount = expirecount
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @InvalidCount = params['InvalidCount']
          @ValidCount = params['ValidCount']
          @ExpireCount = params['ExpireCount']
        end
      end

      # 告警屏蔽任务配置
      class AlarmShieldInfo < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: 通知渠道组Id
        # @type AlarmNoticeId: String
        # @param TaskId: 屏蔽规则id
        # @type TaskId: String
        # @param StartTime: 屏蔽开始时间（秒级时间戳）。
        # @type StartTime: Integer
        # @param EndTime: 屏蔽结束时间（秒级时间戳）。
        # @type EndTime: Integer
        # @param Type: 屏蔽类型。1：屏蔽所有通知，2：按照Rule参数屏蔽匹配规则的通知。
        # @type Type: Integer
        # @param Rule: 屏蔽规则，当Type为2时必填。规则填写方式详见[产品文档](https://cloud.tencent.com/document/product/614/103178#rule)。
        # @type Rule: String
        # @param Reason: 屏蔽原因。
        # @type Reason: String
        # @param Source: 规则创建来源。
        # 1. 控制台，2.api，3.告警通知
        # @type Source: Integer
        # @param Operator: 操作者。
        # @type Operator: String
        # @param Status: 规则状态。
        # 0：暂未生效，1：生效中，2：已失效
        # @type Status: Integer
        # @param CreateTime: 规则创建时间。秒级时间戳(s)
        # @type CreateTime: Integer
        # @param UpdateTime: 规则更新时间。秒级时间戳(s)
        # @type UpdateTime: Integer

        attr_accessor :AlarmNoticeId, :TaskId, :StartTime, :EndTime, :Type, :Rule, :Reason, :Source, :Operator, :Status, :CreateTime, :UpdateTime

        def initialize(alarmnoticeid=nil, taskid=nil, starttime=nil, endtime=nil, type=nil, rule=nil, reason=nil, source=nil, operator=nil, status=nil, createtime=nil, updatetime=nil)
          @AlarmNoticeId = alarmnoticeid
          @TaskId = taskid
          @StartTime = starttime
          @EndTime = endtime
          @Type = type
          @Rule = rule
          @Reason = reason
          @Source = source
          @Operator = operator
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
          @TaskId = params['TaskId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Type = params['Type']
          @Rule = params['Rule']
          @Reason = params['Reason']
          @Source = params['Source']
          @Operator = params['Operator']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 告警对象
      class AlarmTarget < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID。-通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题ID
        # @type TopicId: String
        # @param Query: 查询语句。
        # @type Query: String
        # @param Number: 告警对象序号；从1开始递增。
        # @type Number: Integer
        # @param StartTimeOffset: 查询范围起始时间相对于告警执行时间的偏移，单位为分钟，取值为非正，最大值为0，最小值为-1440。
        # @type StartTimeOffset: Integer
        # @param EndTimeOffset: 查询范围终止时间相对于告警执行时间的偏移，单位为分钟，取值为非正，须大于StartTimeOffset，最大值为0，最小值为-1440。
        # @type EndTimeOffset: Integer
        # @param LogsetId: 日志集ID。通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志集ID
        # @type LogsetId: String
        # @param SyntaxRule: 检索语法规则，默认值为0。
        # 0：Lucene语法，1：CQL语法。
        # 详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>
        # @type SyntaxRule: Integer

        attr_accessor :TopicId, :Query, :Number, :StartTimeOffset, :EndTimeOffset, :LogsetId, :SyntaxRule

        def initialize(topicid=nil, query=nil, number=nil, starttimeoffset=nil, endtimeoffset=nil, logsetid=nil, syntaxrule=nil)
          @TopicId = topicid
          @Query = query
          @Number = number
          @StartTimeOffset = starttimeoffset
          @EndTimeOffset = endtimeoffset
          @LogsetId = logsetid
          @SyntaxRule = syntaxrule
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Query = params['Query']
          @Number = params['Number']
          @StartTimeOffset = params['StartTimeOffset']
          @EndTimeOffset = params['EndTimeOffset']
          @LogsetId = params['LogsetId']
          @SyntaxRule = params['SyntaxRule']
        end
      end

      # 告警对象
      class AlarmTargetInfo < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志集ID。
        # @type LogsetId: String
        # @param LogsetName: 日志集名称。
        # @type LogsetName: String
        # @param TopicId: 日志主题ID。
        # @type TopicId: String
        # @param TopicName: 日志主题名称。
        # @type TopicName: String
        # @param Query: 查询语句。
        # @type Query: String
        # @param Number: 告警对象序号。
        # @type Number: Integer
        # @param StartTimeOffset: 查询范围起始时间相对于告警执行时间的偏移，单位为分钟，取值为非正，最大值为0，最小值为-1440。
        # @type StartTimeOffset: Integer
        # @param EndTimeOffset: 查询范围终止时间相对于告警执行时间的偏移，单位为分钟，取值为非正，须大于StartTimeOffset，最大值为0，最小值为-1440。
        # @type EndTimeOffset: Integer
        # @param SyntaxRule: 检索语法规则，默认值为0。
        # 0：Lucene语法，1：CQL语法。
        # 详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>
        # @type SyntaxRule: Integer
        # @param BizType: 主题类型。
        # 0: 日志主题，1: 指标主题
        # @type BizType: Integer

        attr_accessor :LogsetId, :LogsetName, :TopicId, :TopicName, :Query, :Number, :StartTimeOffset, :EndTimeOffset, :SyntaxRule, :BizType

        def initialize(logsetid=nil, logsetname=nil, topicid=nil, topicname=nil, query=nil, number=nil, starttimeoffset=nil, endtimeoffset=nil, syntaxrule=nil, biztype=nil)
          @LogsetId = logsetid
          @LogsetName = logsetname
          @TopicId = topicid
          @TopicName = topicname
          @Query = query
          @Number = number
          @StartTimeOffset = starttimeoffset
          @EndTimeOffset = endtimeoffset
          @SyntaxRule = syntaxrule
          @BizType = biztype
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Query = params['Query']
          @Number = params['Number']
          @StartTimeOffset = params['StartTimeOffset']
          @EndTimeOffset = params['EndTimeOffset']
          @SyntaxRule = params['SyntaxRule']
          @BizType = params['BizType']
        end
      end

      # 告警通知渠道组详情
      class AlertHistoryNotice < TencentCloud::Common::AbstractModel
        # @param Name: 通知渠道组名称
        # @type Name: String
        # @param AlarmNoticeId: 通知渠道组ID
        # @type AlarmNoticeId: String

        attr_accessor :Name, :AlarmNoticeId

        def initialize(name=nil, alarmnoticeid=nil)
          @Name = name
          @AlarmNoticeId = alarmnoticeid
        end

        def deserialize(params)
          @Name = params['Name']
          @AlarmNoticeId = params['AlarmNoticeId']
        end
      end

      # 告警历史详情
      class AlertHistoryRecord < TencentCloud::Common::AbstractModel
        # @param RecordId: 告警历史ID
        # @type RecordId: String
        # @param AlarmId: 告警策略ID
        # @type AlarmId: String
        # @param AlarmName: 告警策略名称
        # @type AlarmName: String
        # @param TopicId: 监控对象ID
        # @type TopicId: String
        # @param TopicName: 监控对象名称
        # @type TopicName: String
        # @param Region: 监控对象所属地域
        # @type Region: String
        # @param Trigger: 触发条件
        # @type Trigger: String
        # @param TriggerCount: 持续周期，持续满足触发条件TriggerCount个周期后，再进行告警
        # @type TriggerCount: Integer
        # @param AlarmPeriod: 告警通知发送频率，单位为分钟(min)
        # @type AlarmPeriod: Integer
        # @param Notices: 通知渠道组
        # @type Notices: Array
        # @param Duration: 告警持续时间，单位为分钟(min)
        # @type Duration: Integer
        # @param Status: 告警状态，0代表未恢复，1代表已恢复，2代表已失效
        # @type Status: Integer
        # @param CreateTime: 告警发生时间，毫秒级Unix时间戳(ms)
        # @type CreateTime: Integer
        # @param GroupTriggerCondition: 告警分组触发时对应的分组信息
        # @type GroupTriggerCondition: Array
        # @param AlarmLevel: 告警级别，0代表警告(Warn)，1代表提醒(Info)，2代表紧急 (Critical)
        # @type AlarmLevel: Integer
        # @param MonitorObjectType: 监控对象类型。
        # 0:执行语句共用监控对象; 1:每个执行语句单独选择监控对象。
        # @type MonitorObjectType: Integer
        # @param SendType: 通知渠道类型，0默认代表cls内部通知渠道，1代表腾讯云可观测平台通知渠道
        # @type SendType: Integer

        attr_accessor :RecordId, :AlarmId, :AlarmName, :TopicId, :TopicName, :Region, :Trigger, :TriggerCount, :AlarmPeriod, :Notices, :Duration, :Status, :CreateTime, :GroupTriggerCondition, :AlarmLevel, :MonitorObjectType, :SendType

        def initialize(recordid=nil, alarmid=nil, alarmname=nil, topicid=nil, topicname=nil, region=nil, trigger=nil, triggercount=nil, alarmperiod=nil, notices=nil, duration=nil, status=nil, createtime=nil, grouptriggercondition=nil, alarmlevel=nil, monitorobjecttype=nil, sendtype=nil)
          @RecordId = recordid
          @AlarmId = alarmid
          @AlarmName = alarmname
          @TopicId = topicid
          @TopicName = topicname
          @Region = region
          @Trigger = trigger
          @TriggerCount = triggercount
          @AlarmPeriod = alarmperiod
          @Notices = notices
          @Duration = duration
          @Status = status
          @CreateTime = createtime
          @GroupTriggerCondition = grouptriggercondition
          @AlarmLevel = alarmlevel
          @MonitorObjectType = monitorobjecttype
          @SendType = sendtype
        end

        def deserialize(params)
          @RecordId = params['RecordId']
          @AlarmId = params['AlarmId']
          @AlarmName = params['AlarmName']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Region = params['Region']
          @Trigger = params['Trigger']
          @TriggerCount = params['TriggerCount']
          @AlarmPeriod = params['AlarmPeriod']
          unless params['Notices'].nil?
            @Notices = []
            params['Notices'].each do |i|
              alerthistorynotice_tmp = AlertHistoryNotice.new
              alerthistorynotice_tmp.deserialize(i)
              @Notices << alerthistorynotice_tmp
            end
          end
          @Duration = params['Duration']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          unless params['GroupTriggerCondition'].nil?
            @GroupTriggerCondition = []
            params['GroupTriggerCondition'].each do |i|
              grouptriggerconditioninfo_tmp = GroupTriggerConditionInfo.new
              grouptriggerconditioninfo_tmp.deserialize(i)
              @GroupTriggerCondition << grouptriggerconditioninfo_tmp
            end
          end
          @AlarmLevel = params['AlarmLevel']
          @MonitorObjectType = params['MonitorObjectType']
          @SendType = params['SendType']
        end
      end

      # 多维分析的分析维度
      class AnalysisDimensional < TencentCloud::Common::AbstractModel
        # @param Name: 分析名称
        # @type Name: String
        # @param Type: 分析类型：query(自定义检索分析)，field(字段TOP5及占比统计) ，original(相关原始日志)
        # @type Type: String
        # @param Content: 分析内容
        # @type Content: String
        # @param ConfigInfo: 多维分析配置。

        # 当Analysis的Type字段为query（自定义）时，支持
        # {
        # "Key": "SyntaxRule",  // 语法规则
        # "Value": "1"  //0：Lucene语法 ，1： CQL语法
        # }

        # 当Analysis的Type字段为field（top5）时,  支持
        #  {
        #     "Key": "QueryIndex",
        #     "Value": "-1" //  -1：自定义， 1：执行语句1， 2：执行语句2
        # },{
        #     "Key": "CustomQuery", //检索语句。 QueryIndex为-1时有效且必填
        #     "Value": "* | select count(*) as count"
        # },{
        #     "Key": "SyntaxRule", // 查不到这个字段也是老语法（Lucene）
        #     "Value": "0"//0:Lucene, 1:CQL
        # }

        # 当Analysis的Type字段为original（原始日志）时,  支持
        # {
        #     "Key": "Fields",
        #     "Value": "__SOURCE__,__HOSTNAME__,__TIMESTAMP__,__PKG_LOGID__,__TAG__.pod_ip"
        # }, {
        #     "Key": "QueryIndex",
        #     "Value": "-1" //  -1：自定义， 1：执行语句1， 2：执行语句2
        # },{
        #     "Key": "CustomQuery", //  //检索语句。 QueryIndex为-1时有效且必填
        #     "Value": "* | select count(*) as count"
        # },{
        #     "Key": "Format", //显示形式。1：每条日志一行，2：每条日志每个字段一行
        #     "Value": "2"
        # },
        # {
        #     "Key": "Limit", //最大日志条数
        #     "Value": "5"
        # },{
        #     "Key": "SyntaxRule", // 查不到这个字段也是老语法
        #     "Value": "0"//0:Lucene, 1:CQL
        # }
        # @type ConfigInfo: Array

        attr_accessor :Name, :Type, :Content, :ConfigInfo

        def initialize(name=nil, type=nil, content=nil, configinfo=nil)
          @Name = name
          @Type = type
          @Content = content
          @ConfigInfo = configinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Content = params['Content']
          unless params['ConfigInfo'].nil?
            @ConfigInfo = []
            params['ConfigInfo'].each do |i|
              alarmanalysisconfig_tmp = AlarmAnalysisConfig.new
              alarmanalysisconfig_tmp.deserialize(i)
              @ConfigInfo << alarmanalysisconfig_tmp
            end
          end
        end
      end

      # 免鉴权信息
      class AnonymousInfo < TencentCloud::Common::AbstractModel
        # @param Operations: 操作列表，支持trackLog(JS/HTTP上传日志  )和realtimeProducer(kafka协议上传日志)
        # @type Operations: Array
        # @param Conditions: 条件列表
        # @type Conditions: Array

        attr_accessor :Operations, :Conditions

        def initialize(operations=nil, conditions=nil)
          @Operations = operations
          @Conditions = conditions
        end

        def deserialize(params)
          @Operations = params['Operations']
          unless params['Conditions'].nil?
            @Conditions = []
            params['Conditions'].each do |i|
              conditioninfo_tmp = ConditionInfo.new
              conditioninfo_tmp.deserialize(i)
              @Conditions << conditioninfo_tmp
            end
          end
        end
      end

      # DataSight内网匿名登录账号信息
      class AnonymousLoginInfo < TencentCloud::Common::AbstractModel
        # @param SecretId: <p>匿名登录账号secretId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretId: String
        # @param SecretKey: <p>匿名登录账号secretKey</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretKey: String
        # @param RoleArn: <p>角色的资源描述，可在<a href="https://console.cloud.tencent.com/cam/role">访问管理</a>，点击角色名获取。<br>普通角色：<br>qcs::cam::uin/12345678:role/4611686018427397919、qcs::cam::uin/12345678:roleName/testRoleName<br>服务角色：<br>qcs::cam::uin/12345678:role/tencentcloudServiceRole/4611686018427397920、qcs::cam::uin/12345678:role/tencentcloudServiceRoleName/testServiceRoleName</p><p>DataSight将扮演此角色，使用此角色的临时密钥来发起API请求。</p>
        # @type RoleArn: String

        attr_accessor :SecretId, :SecretKey, :RoleArn

        def initialize(secretid=nil, secretkey=nil, rolearn=nil)
          @SecretId = secretid
          @SecretKey = secretkey
          @RoleArn = rolearn
        end

        def deserialize(params)
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @RoleArn = params['RoleArn']
        end
      end

      # Api Key信息
      class ApiKeyListItem < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API Key ID</p>
        # @type ApiKeyId: String
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ApiKeyName: <p>API Key名称</p>
        # @type ApiKeyName: String
        # @param Status: <p>状态：1启用，0禁用</p>
        # @type Status: Integer
        # @param ApiKey: <p>API Key掩码</p>
        # @type ApiKey: String
        # @param SubUin: <p>创建者子账号Uin</p>
        # @type SubUin: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param LastUsedTime: <p>最近使用时间（Unix时间戳）</p>
        # @type LastUsedTime: Integer
        # @param CreateTime: <p>创建时间（Unix时间戳）</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间（Unix时间戳）</p>
        # @type UpdateTime: Integer

        attr_accessor :ApiKeyId, :ApplicationId, :ApiKeyName, :Status, :ApiKey, :SubUin, :Region, :LastUsedTime, :CreateTime, :UpdateTime

        def initialize(apikeyid=nil, applicationid=nil, apikeyname=nil, status=nil, apikey=nil, subuin=nil, region=nil, lastusedtime=nil, createtime=nil, updatetime=nil)
          @ApiKeyId = apikeyid
          @ApplicationId = applicationid
          @ApiKeyName = apikeyname
          @Status = status
          @ApiKey = apikey
          @SubUin = subuin
          @Region = region
          @LastUsedTime = lastusedtime
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @ApplicationId = params['ApplicationId']
          @ApiKeyName = params['ApiKeyName']
          @Status = params['Status']
          @ApiKey = params['ApiKey']
          @SubUin = params['SubUin']
          @Region = params['Region']
          @LastUsedTime = params['LastUsedTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 日志附加信息
      class AppendFieldConfigInfo < TencentCloud::Common::AbstractModel
        # @param SourceFields: <p>系统来源字段，系统自动获取对应值。可选值：uin、region、topic_id、logset_id</p>
        # @type SourceFields: Array
        # @param CustomFields: <p>自定义字段键值对。</p><p>入参限制：最多可以创建5个自定义字段键值对；自定义字段名非空、同一任务内不重复、不得与已选来源字段 Key 重复。</p>
        # @type CustomFields: Array

        attr_accessor :SourceFields, :CustomFields

        def initialize(sourcefields=nil, customfields=nil)
          @SourceFields = sourcefields
          @CustomFields = customfields
        end

        def deserialize(params)
          @SourceFields = params['SourceFields']
          unless params['CustomFields'].nil?
            @CustomFields = []
            params['CustomFields'].each do |i|
              customfield_tmp = CustomField.new
              customfield_tmp.deserialize(i)
              @CustomFields << customfield_tmp
            end
          end
        end
      end

      # ApplyConfigToMachineGroup请求参数结构体
      class ApplyConfigToMachineGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集配置ID
        #  - 通过[获取采集规则配置](https://cloud.tencent.com/document/product/614/58616)获取采集配置Id。
        # @type ConfigId: String
        # @param GroupId: 机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # @type GroupId: String

        attr_accessor :ConfigId, :GroupId

        def initialize(configid=nil, groupid=nil)
          @ConfigId = configid
          @GroupId = groupid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @GroupId = params['GroupId']
        end
      end

      # ApplyConfigToMachineGroup返回参数结构体
      class ApplyConfigToMachineGroupResponse < TencentCloud::Common::AbstractModel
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

      # 元数据Pod label标签结构体
      class AppointLabel < TencentCloud::Common::AbstractModel
        # @param Type: 指定标签类型。

        # - 0：所有Pod label，Keys字段无效
        # - 1：指定Pod label，Keys字段不能为空
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: Integer
        # @param Keys: 元数据Pod标签的键。有效标签键有两个部分：可选前缀和名称，以斜杠 (/) 分隔。名称部分是必需的，并且必须不超过 63 个字符，以字母数字字符 ([a-z0-9A-Z]) 开头和结尾，中间有破折号(-)、下划线(_)、点(.) 和字母数字。前缀是可选的。如果指定，前缀必须是 DNS 子域：一系列以点 (.) 分隔的 DNS 标签，总长度不超过 253 个字符，后跟斜杠 ( /)。

        # -  prefix 格式  `[a-z0-9]([-a-z0-9]*[a-z0-9])?(\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*`
        # -  name 格式 `([A-Za-z0-9][-A-Za-z0-9_.]*)?[A-Za-z0-9]`
        # - key不能重复
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: Array

        attr_accessor :Type, :Keys

        def initialize(type=nil, keys=nil)
          @Type = type
          @Keys = keys
        end

        def deserialize(params)
          @Type = params['Type']
          @Keys = params['Keys']
        end
      end

      # dataSight 第三方验证登录角色配置信息
      class AuthRoleInfo < TencentCloud::Common::AbstractModel
        # @param RoleName: <p>Auth角色名称</p>
        # @type RoleName: String
        # @param SecretId: <p>Auth角色对应权限SecretId</p>
        # @type SecretId: String
        # @param SecretKey: <p>Auth角色对应权限SecretKey</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretKey: String
        # @param RoleArn: <p>角色的资源描述，可在<a href="https://console.cloud.tencent.com/cam/role">访问管理</a>，点击角色名获取。<br>普通角色：<br>qcs::cam::uin/12345678:role/4611686018427397919、qcs::cam::uin/12345678:roleName/testRoleName<br>服务角色：<br>qcs::cam::uin/12345678:role/tencentcloudServiceRole/4611686018427397920、qcs::cam::uin/12345678:role/tencentcloudServiceRoleName/testServiceRoleName</p><p>DataSight将扮演此角色，使用此角色的临时密钥来发起API请求。</p>
        # @type RoleArn: String

        attr_accessor :RoleName, :SecretId, :SecretKey, :RoleArn

        def initialize(rolename=nil, secretid=nil, secretkey=nil, rolearn=nil)
          @RoleName = rolename
          @SecretId = secretid
          @SecretKey = secretkey
          @RoleArn = rolearn
        end

        def deserialize(params)
          @RoleName = params['RoleName']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @RoleArn = params['RoleArn']
        end
      end

      # 指标采集配置
      class BaseMetricCollectConfig < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupId: String
        # @param Configs: 基础监控采集配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configs: Array

        attr_accessor :GroupId, :Configs

        def initialize(groupid=nil, configs=nil)
          @GroupId = groupid
          @Configs = configs
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              metriccollectconfig_tmp = MetricCollectConfig.new
              metriccollectconfig_tmp.deserialize(i)
              @Configs << metriccollectconfig_tmp
            end
          end
        end
      end

      # 跨账号投递任务信息
      class CLSDeliverTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p>
        # @type TaskName: String
        # @param Uin: <p>主账号id</p>
        # @type Uin: Integer
        # @param SourceTopicConfig: <p>源主题信息</p>
        # @type SourceTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.SourceTopicConfig`
        # @param TargetTopicConfig: <p>目标主题信息</p>
        # @type TargetTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.TargetTopicConfig`
        # @param DeliverRule: <p>投递规则</p>
        # @type DeliverRule: :class:`Tencentcloud::Cls.v20201016.models.DeliverRule`
        # @param Compliance: <p>合规承诺</p>
        # @type Compliance: Integer
        # @param Status: <p>任务状态。</p><p>枚举值：</p><ul><li>0： 运行中</li><li>1： 已暂停</li><li>2： 已完成</li><li>3： 异常</li></ul>
        # @type Status: Integer
        # @param Enable: <p>状态 </p><p>枚举值：</p><ul><li>0： 运行</li><li>1： 暂停</li></ul>
        # @type Enable: Integer
        # @param Progress: <p>任务进度百分比</p>
        # @type Progress: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。</p><p>枚举值：</p><ul><li>1： 关闭</li><li>2： 开启</li></ul>
        # @type HasServicesLog: Integer
        # @param CreateTime: <p>创建时间。</p><p>单位：秒级时间戳</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p><p>单位：秒级时间戳</p>
        # @type UpdateTime: Integer
        # @param AppendFieldConfig: <p>日志附加信息配置</p>
        # @type AppendFieldConfig: :class:`Tencentcloud::Cls.v20201016.models.AppendFieldConfigInfo`

        attr_accessor :TaskId, :TaskName, :Uin, :SourceTopicConfig, :TargetTopicConfig, :DeliverRule, :Compliance, :Status, :Enable, :Progress, :HasServicesLog, :CreateTime, :UpdateTime, :AppendFieldConfig

        def initialize(taskid=nil, taskname=nil, uin=nil, sourcetopicconfig=nil, targettopicconfig=nil, deliverrule=nil, compliance=nil, status=nil, enable=nil, progress=nil, hasserviceslog=nil, createtime=nil, updatetime=nil, appendfieldconfig=nil)
          @TaskId = taskid
          @TaskName = taskname
          @Uin = uin
          @SourceTopicConfig = sourcetopicconfig
          @TargetTopicConfig = targettopicconfig
          @DeliverRule = deliverrule
          @Compliance = compliance
          @Status = status
          @Enable = enable
          @Progress = progress
          @HasServicesLog = hasserviceslog
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AppendFieldConfig = appendfieldconfig
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @Uin = params['Uin']
          unless params['SourceTopicConfig'].nil?
            @SourceTopicConfig = SourceTopicConfig.new
            @SourceTopicConfig.deserialize(params['SourceTopicConfig'])
          end
          unless params['TargetTopicConfig'].nil?
            @TargetTopicConfig = TargetTopicConfig.new
            @TargetTopicConfig.deserialize(params['TargetTopicConfig'])
          end
          unless params['DeliverRule'].nil?
            @DeliverRule = DeliverRule.new
            @DeliverRule.deserialize(params['DeliverRule'])
          end
          @Compliance = params['Compliance']
          @Status = params['Status']
          @Enable = params['Enable']
          @Progress = params['Progress']
          @HasServicesLog = params['HasServicesLog']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['AppendFieldConfig'].nil?
            @AppendFieldConfig = AppendFieldConfigInfo.new
            @AppendFieldConfig.deserialize(params['AppendFieldConfig'])
          end
        end
      end

      # 回调配置
      class CallBackInfo < TencentCloud::Common::AbstractModel
        # @param Body: 回调时的Body。
        # 可将各类告警变量放在请求内容中，详见[帮助文档](https://cloud.tencent.com/document/product/614/74718)。
        # 如下示例：

        # ```
        # {
        # "TopicId": "{{ .QueryLog[0][0].topicId }}",
        # "key": "{{.Alarm}}",
        # "time": "{{ .QueryLog[0][0].time }}",
        # "log": "{{ .QueryLog[0][0].content.__CONTENT__ }}",
        # "namespace": "{{ .QueryLog[0][0].content.__TAG__.namespace }}"
        # }
        # ```
        # @type Body: String
        # @param Headers: 回调时的HTTP请求头部字段。
        # 例如：下面请求头部字段来告知服务器请求主体的内容类型为JSON。
        # ```
        # "Content-Type: application/json"
        # ```
        # @type Headers: Array

        attr_accessor :Body, :Headers

        def initialize(body=nil, headers=nil)
          @Body = body
          @Headers = headers
        end

        def deserialize(params)
          @Body = params['Body']
          @Headers = params['Headers']
        end
      end

      # CancelRebuildIndexTask请求参数结构体
      class CancelRebuildIndexTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/614/56454">DescribeTopics</a></p>
        # @type TopicId: String
        # @param TaskId: <p>索引重建任务ID</p><p>取值参考：<a href="https://cloud.tencent.com/document/api/614/127535">DescribeRebuildIndexTasks</a></p>
        # @type TaskId: String

        attr_accessor :TopicId, :TaskId

        def initialize(topicid=nil, taskid=nil)
          @TopicId = topicid
          @TaskId = taskid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TaskId = params['TaskId']
        end
      end

      # CancelRebuildIndexTask返回参数结构体
      class CancelRebuildIndexTaskResponse < TencentCloud::Common::AbstractModel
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

      # ChatCompletions请求参数结构体
      class ChatCompletionsRequest < TencentCloud::Common::AbstractModel
        # @param Model: <p>功能名称</p><p>枚举值：</p><ul><li>text2sql： 智能生成检索分析语句</li><li>text2insight： 智能分析日志洞察问题根因</li></ul>
        # @type Model: String
        # @param Messages: <p>聊天上下文信息。<br>说明：</p><ol><li>长度最多为 11 (5轮历史会话 + user新提问) ，按对话时间从旧到新在数组中排列。超出此长度会丢弃旧会话数据。</li><li>Message.Role 可选值：user、assistant。<br>user 和 assistant 需交替出现，以 user 提问开始，user 提问结束，Content 不能为空。Role 的顺序示例：[user assistant user assistant user ...]。</li></ol>
        # @type Messages: Array
        # @param Stream: <p>流式调用开关。<br>说明：</p><ol><li>未传值时默认为非流式调用（false）。</li><li>流式调用时以 SSE 协议增量返回结果（返回值取 Choices[n].Delta 中的值，需要拼接增量数据才能获得完整结果）。</li><li>非流式调用时：<br>调用方式与普通 HTTP 请求无异。<br>接口响应耗时较长，如需更低时延建议设置为 true。<br>只返回一次最终结果（返回值取 Choices[n].Message 中的值）。</li></ol><p>注意：</p><ol><li>通过 SDK 调用时，流式和非流式调用需用不同的方式获取返回值，具体参考 SDK 中的注释或示例（在各语言 SDK 代码仓库的 examples/cls/v20201016/ 目录中）。</li><li>可能会出现部分内容已输出，但中间某一段响应中的 FinishReason 值为 sensitive，此时说明安全审核未通过。如果业务场景有实时文字上屏的需求，需要自行撤回已上屏的内容，并建议自定义替换为一条提示语，如 “这个问题我不方便回答，不如我们换个话题试试”，以保障终端体验。</li></ol>
        # @type Stream: Boolean
        # @param Metadata: <p>额外元数据信息。例如：[{&quot;Key&quot;:&quot;topic_id&quot;,&quot;Value&quot;:&quot;xxxxxxxx-xxxx&quot;},{&quot;Key&quot;:&quot;topic_region&quot;,&quot;Value&quot;:&quot;ap-guangzhou&quot;}]</p><p>建议按照示例传递元数据信息，否则可能造成结果不准确。例如 text2sql 和 text2insight，不传 topic_id, topic_region，将导致无法根据日志主题索引生成准确的检索语句。</p>
        # @type Metadata: Array

        attr_accessor :Model, :Messages, :Stream, :Metadata

        def initialize(model=nil, messages=nil, stream=nil, metadata=nil)
          @Model = model
          @Messages = messages
          @Stream = stream
          @Metadata = metadata
        end

        def deserialize(params)
          @Model = params['Model']
          unless params['Messages'].nil?
            @Messages = []
            params['Messages'].each do |i|
              message_tmp = Message.new
              message_tmp.deserialize(i)
              @Messages << message_tmp
            end
          end
          @Stream = params['Stream']
          unless params['Metadata'].nil?
            @Metadata = []
            params['Metadata'].each do |i|
              metadataitem_tmp = MetadataItem.new
              metadataitem_tmp.deserialize(i)
              @Metadata << metadataitem_tmp
            end
          end
        end
      end

      # ChatCompletions返回参数结构体
      class ChatCompletionsResponse < TencentCloud::Common::AbstractModel
        # @param Created: <p>Unix 时间戳，单位为秒。</p>
        # @type Created: Integer
        # @param Usage: <p>Token 统计信息。</p>
        # @type Usage: :class:`Tencentcloud::Cls.v20201016.models.ChatUsage`
        # @param Id: <p>本次请求的 Id。</p>
        # @type Id: String
        # @param Choices: <p>回复内容。</p>
        # @type Choices: Array
        # @param Model: <p>功能名称</p><p>枚举值：</p><ul><li>text2sql： 智能生成检索分析语句</li><li>text2insight： 智能分析日志洞察问题根因</li></ul>
        # @type Model: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。本接口为流式响应接口，当请求成功时，RequestId 会被放在 HTTP 响应的 Header "X-TC-RequestId" 中。
        # @type RequestId: String

        attr_accessor :Created, :Usage, :Id, :Choices, :Model, :RequestId

        def initialize(created=nil, usage=nil, id=nil, choices=nil, model=nil, requestid=nil)
          @Created = created
          @Usage = usage
          @Id = id
          @Choices = choices
          @Model = model
          @RequestId = requestid
        end

        def deserialize(params)
          @Created = params['Created']
          unless params['Usage'].nil?
            @Usage = ChatUsage.new
            @Usage.deserialize(params['Usage'])
          end
          @Id = params['Id']
          unless params['Choices'].nil?
            @Choices = []
            params['Choices'].each do |i|
              choice_tmp = Choice.new
              choice_tmp.deserialize(i)
              @Choices << choice_tmp
            end
          end
          @Model = params['Model']
          @RequestId = params['RequestId']
        end
      end

      # 消耗量
      class ChatUsage < TencentCloud::Common::AbstractModel
        # @param PromptTokens: 输入token数
        # @type PromptTokens: Integer
        # @param CompletionTokens: 输出token数
        # @type CompletionTokens: Integer
        # @param TotalTokens: 总token数
        # @type TotalTokens: Integer

        attr_accessor :PromptTokens, :CompletionTokens, :TotalTokens

        def initialize(prompttokens=nil, completiontokens=nil, totaltokens=nil)
          @PromptTokens = prompttokens
          @CompletionTokens = completiontokens
          @TotalTokens = totaltokens
        end

        def deserialize(params)
          @PromptTokens = params['PromptTokens']
          @CompletionTokens = params['CompletionTokens']
          @TotalTokens = params['TotalTokens']
        end
      end

      # CheckFunction请求参数结构体
      class CheckFunctionRequest < TencentCloud::Common::AbstractModel
        # @param EtlContent: 加工语句。 当FuncType为2时，EtlContent必须使用[log_auto_output](https://cloud.tencent.com/document/product/614/70733#b3c58797-4825-4807-bef4-68106e25024f)

        # 其他参考文档：

        # - [创建加工任务](https://cloud.tencent.com/document/product/614/63940)
        # -  [函数总览](https://cloud.tencent.com/document/product/614/70395)
        # @type EtlContent: String
        # @param DstResources: 加工任务目标topic_id以及别名，当 FuncType 为 1 时，必填。
        # 目标日志主题ID通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type DstResources: Array
        # @param FuncType: 数据加工目标主题的类型. 1 固定主题 2动态创建
        # @type FuncType: Integer

        attr_accessor :EtlContent, :DstResources, :FuncType

        def initialize(etlcontent=nil, dstresources=nil, functype=nil)
          @EtlContent = etlcontent
          @DstResources = dstresources
          @FuncType = functype
        end

        def deserialize(params)
          @EtlContent = params['EtlContent']
          unless params['DstResources'].nil?
            @DstResources = []
            params['DstResources'].each do |i|
              datatransformresouceinfo_tmp = DataTransformResouceInfo.new
              datatransformresouceinfo_tmp.deserialize(i)
              @DstResources << datatransformresouceinfo_tmp
            end
          end
          @FuncType = params['FuncType']
        end
      end

      # CheckFunction返回参数结构体
      class CheckFunctionResponse < TencentCloud::Common::AbstractModel
        # @param ErrorCode: 失败错误码
        # @type ErrorCode: Integer
        # @param ErrorMsg: 失败错误信息
        # @type ErrorMsg: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorCode, :ErrorMsg, :RequestId

        def initialize(errorcode=nil, errormsg=nil, requestid=nil)
          @ErrorCode = errorcode
          @ErrorMsg = errormsg
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorCode = params['ErrorCode']
          @ErrorMsg = params['ErrorMsg']
          @RequestId = params['RequestId']
        end
      end

      # CheckRechargeKafkaServer请求参数结构体
      class CheckRechargeKafkaServerRequest < TencentCloud::Common::AbstractModel
        # @param KafkaType: <p>导入Kafka类型，0: 腾讯云CKafka；1: 用户自建Kafka。</p>
        # @type KafkaType: Integer
        # @param KafkaInstance: <p>腾讯云CKafka实例ID。<br>KafkaType为0时，KafkaInstance必填</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/597/40835">获取实例列表信息</a> 获取实例id。</li></ul>
        # @type KafkaInstance: String
        # @param ServerAddr: <p>服务地址。<br>KafkaType为1时，ServerAddr必填</p>
        # @type ServerAddr: String
        # @param IsEncryptionAddr: <p>ServerAddr是否为加密连接，默认值false。当KafkaType为1用户自建kafka时生效。</p>
        # @type IsEncryptionAddr: Boolean
        # @param Protocol: <p>加密访问协议。KafkaType参数为1并且IsEncryptionAddr参数为true时必填。</p>
        # @type Protocol: :class:`Tencentcloud::Cls.v20201016.models.KafkaProtocolInfo`
        # @param NetworkInfo: <p>网络信息参数</p>
        # @type NetworkInfo: :class:`Tencentcloud::Cls.v20201016.models.NetworkInfo`
        # @param UserKafkaMeta: <p>用户kafka拓展信息</p>
        # @type UserKafkaMeta: :class:`Tencentcloud::Cls.v20201016.models.UserKafkaMeta`

        attr_accessor :KafkaType, :KafkaInstance, :ServerAddr, :IsEncryptionAddr, :Protocol, :NetworkInfo, :UserKafkaMeta

        def initialize(kafkatype=nil, kafkainstance=nil, serveraddr=nil, isencryptionaddr=nil, protocol=nil, networkinfo=nil, userkafkameta=nil)
          @KafkaType = kafkatype
          @KafkaInstance = kafkainstance
          @ServerAddr = serveraddr
          @IsEncryptionAddr = isencryptionaddr
          @Protocol = protocol
          @NetworkInfo = networkinfo
          @UserKafkaMeta = userkafkameta
        end

        def deserialize(params)
          @KafkaType = params['KafkaType']
          @KafkaInstance = params['KafkaInstance']
          @ServerAddr = params['ServerAddr']
          @IsEncryptionAddr = params['IsEncryptionAddr']
          unless params['Protocol'].nil?
            @Protocol = KafkaProtocolInfo.new
            @Protocol.deserialize(params['Protocol'])
          end
          unless params['NetworkInfo'].nil?
            @NetworkInfo = NetworkInfo.new
            @NetworkInfo.deserialize(params['NetworkInfo'])
          end
          unless params['UserKafkaMeta'].nil?
            @UserKafkaMeta = UserKafkaMeta.new
            @UserKafkaMeta.deserialize(params['UserKafkaMeta'])
          end
        end
      end

      # CheckRechargeKafkaServer返回参数结构体
      class CheckRechargeKafkaServerResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>Kafka集群可访问状态。</p><ul><li>0：可正常访问 </li><li>-1：broker 连接失败</li><li>-2：sasl 鉴权失败</li><li>-3：ckafka 角色未授权</li><li>-4：topic 列表不存在</li><li>-5：topic 内暂无数据</li><li>-6：用户没有 ckafka 权限</li><li>-7：消费组已经存在</li><li>-8：kafka 实例不存在或已销毁</li><li>-9：Broker 列表为空</li><li>-10：Broker 地址格式不正确</li><li>-11：Broker 端口非整型</li></ul>
        # @type Status: Integer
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

      # 返回的回复, 支持多个
      class Choice < TencentCloud::Common::AbstractModel
        # @param FinishReason: <p>结束标志位，可能为 stop、 sensitive或者tool_calls。<br>stop 表示输出正常结束。<br>sensitive 表示安全审核未通过。<br>tool_calls 标识函数调用。</p><p>注意：<br>可能会出现部分内容已输出，但中间某一段响应中的 FinishReason 值为 sensitive，此时说明安全审核未通过。如果业务场景有实时文字上屏的需求，需要自行撤回已上屏的内容，并建议自定义替换为一条提示语，如 “这个问题我不方便回答，不如我们换个话题试试”，以保障终端体验。</p>
        # @type FinishReason: String
        # @param Delta: <p>增量返回值，流式调用时使用该字段。</p>
        # @type Delta: :class:`Tencentcloud::Cls.v20201016.models.Delta`
        # @param Message: <p>返回值，非流式调用时使用该字段。</p>
        # @type Message: :class:`Tencentcloud::Cls.v20201016.models.Message`
        # @param Index: <p>索引值，流式调用时使用该字段。</p>
        # @type Index: Integer

        attr_accessor :FinishReason, :Delta, :Message, :Index

        def initialize(finishreason=nil, delta=nil, message=nil, index=nil)
          @FinishReason = finishreason
          @Delta = delta
          @Message = message
          @Index = index
        end

        def deserialize(params)
          @FinishReason = params['FinishReason']
          unless params['Delta'].nil?
            @Delta = Delta.new
            @Delta.deserialize(params['Delta'])
          end
          unless params['Message'].nil?
            @Message = Message.new
            @Message.deserialize(params['Message'])
          end
          @Index = params['Index']
        end
      end

      # CKafka的描述-需要投递到的kafka信息
      class Ckafka < TencentCloud::Common::AbstractModel
        # @param InstanceId: Ckafka 的 InstanceId。
        # - 通过 [获取实例列表信息](https://cloud.tencent.com/document/product/597/40835) 获取实例id。
        # - 通过 [创建实例](https://cloud.tencent.com/document/product/597/53207) 获取实例id。
        # @type InstanceId: String
        # @param TopicName: Ckafka 的 TopicName。
        # - 通过 [创建 Topic](https://cloud.tencent.com/document/product/597/73566) 获得TopicName。
        # - 通过 [获取主题列表](https://cloud.tencent.com/document/product/597/40847) 获得TopicName。
        # @type TopicName: String
        # @param Vip: Ckafka 的 Vip。
        # - 通过 [获取实例属性 ](https://cloud.tencent.com/document/product/597/40836) 获取vip信息。
        # - 如果是通过 角色ARN 方式创建投递任务，则Vip字段可为空。
        # @type Vip: String
        # @param Vport: Ckafka 的 Vport。
        # - 通过 [获取实例属性 ](https://cloud.tencent.com/document/product/597/40836) 获取vip port信息。
        # - 如果是通过 角色ARN 方式创建投递任务，则Vport字段可为空。
        # @type Vport: String
        # @param InstanceName: Ckafka 的 InstanceName。
        # - 通过 [获取实例列表信息](https://cloud.tencent.com/document/product/597/40835) 获取InstanceName。
        # - 通过 [创建实例](https://cloud.tencent.com/document/product/597/53207) 获取InstanceName。
        # - 如果是通过 角色ARN 方式创建投递任务，则InstanceName字段可为空。
        # @type InstanceName: String
        # @param TopicId: Ckafka 的 TopicId。
        # - 通过 [创建 Topic](https://cloud.tencent.com/document/product/597/73566) 获得TopicId。
        # - 通过 [获取主题列表](https://cloud.tencent.com/document/product/597/40847) 获得TopicId。
        # - 如果是通过 角色ARN 方式创建投递任务，则TopicId字段可为空。
        # @type TopicId: String

        attr_accessor :InstanceId, :TopicName, :Vip, :Vport, :InstanceName, :TopicId

        def initialize(instanceid=nil, topicname=nil, vip=nil, vport=nil, instancename=nil, topicid=nil)
          @InstanceId = instanceid
          @TopicName = topicname
          @Vip = vip
          @Vport = vport
          @InstanceName = instancename
          @TopicId = topicid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @TopicName = params['TopicName']
          @Vip = params['Vip']
          @Vport = params['Vport']
          @InstanceName = params['InstanceName']
          @TopicId = params['TopicId']
        end
      end

      # CloseKafkaConsumer请求参数结构体
      class CloseKafkaConsumerRequest < TencentCloud::Common::AbstractModel
        # @param FromTopicId: 日志主题Id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type FromTopicId: String

        attr_accessor :FromTopicId

        def initialize(fromtopicid=nil)
          @FromTopicId = fromtopicid
        end

        def deserialize(params)
          @FromTopicId = params['FromTopicId']
        end
      end

      # CloseKafkaConsumer返回参数结构体
      class CloseKafkaConsumerResponse < TencentCloud::Common::AbstractModel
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

      # 云产品日志投递任务信息
      class CloudProductLogTaskInfo < TencentCloud::Common::AbstractModel
        # @param ClsRegion: <p>日志服务地域</p>
        # @type ClsRegion: String
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param LogsetId: <p>日志集ID</p>
        # @type LogsetId: String
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param Extend: <p>日志配置拓展信息， 一般用于存储额外的日志投递配置</p>
        # @type Extend: String
        # @param LogType: <p>日志类型，支持枚举：CDS-AUDIT、CDS-RISK、CDB-AUDIT、TDSQL-C-AUDIT、MongoDB-AUDIT、MongoDB-SlowLog、MongoDB-ErrorLog、TDMYSQL-SLOW、DCDB-AUDIT、DCDB-SLOW、DCDB-ERROR、MariaDB-AUDIT、MariaDB-SLOW、MariaDB-ERROR、PostgreSQL-SLOW、PostgreSQL-ERROR、PostgreSQL-AUDIT、BH-FILELOG、BH-COMMANDLOG、APIS-ACCESS</p>
        # @type LogType: String
        # @param Status: <p>任务状态， 0创建中 1创建完成 2 删除中</p>
        # @type Status: Integer
        # @param TopicTags: <p>投递任务关联topic的标签信息</p>
        # @type TopicTags: Array
        # @param LogsetTags: <p>投递任务关联logset的标签信息</p>
        # @type LogsetTags: Array
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String

        attr_accessor :ClsRegion, :InstanceId, :LogsetId, :TopicId, :Extend, :LogType, :Status, :TopicTags, :LogsetTags, :ApplicationId

        def initialize(clsregion=nil, instanceid=nil, logsetid=nil, topicid=nil, extend=nil, logtype=nil, status=nil, topictags=nil, logsettags=nil, applicationid=nil)
          @ClsRegion = clsregion
          @InstanceId = instanceid
          @LogsetId = logsetid
          @TopicId = topicid
          @Extend = extend
          @LogType = logtype
          @Status = status
          @TopicTags = topictags
          @LogsetTags = logsettags
          @ApplicationId = applicationid
        end

        def deserialize(params)
          @ClsRegion = params['ClsRegion']
          @InstanceId = params['InstanceId']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @Extend = params['Extend']
          @LogType = params['LogType']
          @Status = params['Status']
          unless params['TopicTags'].nil?
            @TopicTags = []
            params['TopicTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TopicTags << tag_tmp
            end
          end
          unless params['LogsetTags'].nil?
            @LogsetTags = []
            params['LogsetTags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @LogsetTags << tag_tmp
            end
          end
          @ApplicationId = params['ApplicationId']
        end
      end

      # 云产品投递任务topic配置信息
      class CloudProductTopicConfig < TencentCloud::Common::AbstractModel
        # @param Encryption: <p>加密相关参数。 支持加密地域并且开白用户可以传此参数，其他场景不能传递该参数。</p><p>枚举值：</p><ul><li>0： 不加密</li><li>1： kms-cls 云产品密钥加密</li></ul><p>默认值：0</p>
        # @type Encryption: Integer
        # @param PartitionCount: <p>主题分区个数。默认创建1个，最大支持创建10个分区。</p>
        # @type PartitionCount: Integer
        # @param AutoSplit: <p>是否开启自动分裂，默认值为true</p>
        # @type AutoSplit: Boolean
        # @param MaxSplitPartitions: <p>开启自动分裂后，每个主题能够允许的最大分区数</p><p>默认值：50</p>
        # @type MaxSplitPartitions: Integer
        # @param StorageType: <p>日志主题的存储类型，可选值 hot（标准存储），cold（低频存储）。指标主题不支持该配置。</p><p>默认值：hot</p>
        # @type StorageType: String
        # @param Period: <p>存储时间，单位天。</p><ul><li>日志主题：日志接入标准存储时，支持1至3600天，值为3640时代表永久保存。</li><li>日志主题：日志接入低频存储时，支持7至3600天，值为3640时代表永久保存。</li><li>指标主题：支持1至3600天，值为3640时代表永久保存。</li></ul>
        # @type Period: Integer
        # @param HotPeriod: <p>0：日志主题关闭日志沉降。<br>非0：日志主题开启日志沉降后标准存储的天数，HotPeriod需要大于等于7，且小于Period。<br>仅在StorageType为 hot 时生效，指标主题不支持该配置。</p>
        # @type HotPeriod: Integer
        # @param BillingMode: <p>计费模式</p><p>枚举值：</p><ul><li>0： 按使用功能计费</li><li>1： 按原始日志量计费（目前仅面向少部分客户支持）</li></ul>
        # @type BillingMode: Integer
        # @param Describes: <p>主题描述</p>
        # @type Describes: String
        # @param IsSourceFrom: <p>开启记录公网来源ip和服务端接收时间</p>
        # @type IsSourceFrom: Boolean
        # @param IsWebTracking: <p>免鉴权开关。 false：关闭； true：开启。默认为false。 开启后将支持指定操作匿名访问该日志主题。</p>
        # @type IsWebTracking: Boolean
        # @param CustomKmsInfo: <p>用户自定义 KMS 密钥信息；为空则使用默认密钥（别名 KMS-CLS）<br>当参数 Encryption为 1 时有效。</p>
        # @type CustomKmsInfo: :class:`Tencentcloud::Cls.v20201016.models.CustomKmsInfo`
        # @param TopicId: <p>主题自定义ID，格式为：用户自定义部分-用户APPID。未填写该参数时将自动生成ID。</p><ul><li>用户自定义部分仅支持小写字母、数字和-，且不能以-开头和结尾，长度为3至40字符</li><li>尾部需要使用-拼接用户APPID，APPID可在https://console.cloud.tencent.com/developer页面查询。</li><li>如果指定该字段，需保证全地域唯一</li></ul>
        # @type TopicId: String
        # @param Extends: <p>主题扩展信息</p>
        # @type Extends: :class:`Tencentcloud::Cls.v20201016.models.TopicExtendInfo`

        attr_accessor :Encryption, :PartitionCount, :AutoSplit, :MaxSplitPartitions, :StorageType, :Period, :HotPeriod, :BillingMode, :Describes, :IsSourceFrom, :IsWebTracking, :CustomKmsInfo, :TopicId, :Extends

        def initialize(encryption=nil, partitioncount=nil, autosplit=nil, maxsplitpartitions=nil, storagetype=nil, period=nil, hotperiod=nil, billingmode=nil, describes=nil, issourcefrom=nil, iswebtracking=nil, customkmsinfo=nil, topicid=nil, extends=nil)
          @Encryption = encryption
          @PartitionCount = partitioncount
          @AutoSplit = autosplit
          @MaxSplitPartitions = maxsplitpartitions
          @StorageType = storagetype
          @Period = period
          @HotPeriod = hotperiod
          @BillingMode = billingmode
          @Describes = describes
          @IsSourceFrom = issourcefrom
          @IsWebTracking = iswebtracking
          @CustomKmsInfo = customkmsinfo
          @TopicId = topicid
          @Extends = extends
        end

        def deserialize(params)
          @Encryption = params['Encryption']
          @PartitionCount = params['PartitionCount']
          @AutoSplit = params['AutoSplit']
          @MaxSplitPartitions = params['MaxSplitPartitions']
          @StorageType = params['StorageType']
          @Period = params['Period']
          @HotPeriod = params['HotPeriod']
          @BillingMode = params['BillingMode']
          @Describes = params['Describes']
          @IsSourceFrom = params['IsSourceFrom']
          @IsWebTracking = params['IsWebTracking']
          unless params['CustomKmsInfo'].nil?
            @CustomKmsInfo = CustomKmsInfo.new
            @CustomKmsInfo.deserialize(params['CustomKmsInfo'])
          end
          @TopicId = params['TopicId']
          unless params['Extends'].nil?
            @Extends = TopicExtendInfo.new
            @Extends.deserialize(params['Extends'])
          end
        end
      end

      # 采集配置信息
      class CollectConfig < TencentCloud::Common::AbstractModel
        # @param Name: 采集项名称，不能为空。
        # - Type=0：Pod 元数据名称，如 container_id、container_name、image_name、namespace、pod_uid、pod_name、pod_ip、cluster_id。
        # - Type=1：Pod Label Key。
        # - Type=2：节点元数据名称，仅支持 node_zone（可用区）、node_region（地域）、node_instance_type（实例机型）。
        # - Type=3：Node Label Key，例如 topology.kubernetes.io/zone。格式为 name 或 prefix/name；可选的 DNS 子域名前缀最长 253 个字符，名称为 1～63 个字符。
        # @type Name: String

        attr_accessor :Name

        def initialize(name=nil)
          @Name = name
        end

        def deserialize(params)
          @Name = params['Name']
        end
      end

      # 采集配置信息
      class CollectInfo < TencentCloud::Common::AbstractModel
        # @param Type: 采集类型，必填。同一采集配置中每种类型最多出现一次。0：Pod 元数据；1：Pod Label；2：节点元数据；3：指定 Node Label。2 和 3 仅适用于容器标准输出（container_stdout）和容器文件（container_file）采集，不支持主机文件（host_file）采集。
        # @type Type: Integer
        # @param CollectConfigs: 该类型要采集的配置项，同一类型中的 Name 不可重复。
        # - Type=0：指定 Pod 元数据，列表不能为空。
        # - Type=1：空列表表示选择所有 Pod Label；按名称指定时最多 10 个。
        # - Type=2：选择 1～3 项节点元数据。
        # - Type=3：指定 1～30 个 Node Label Key，不支持以空列表表示选择全部。
        # @type CollectConfigs: Array

        attr_accessor :Type, :CollectConfigs

        def initialize(type=nil, collectconfigs=nil)
          @Type = type
          @CollectConfigs = collectconfigs
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['CollectConfigs'].nil?
            @CollectConfigs = []
            params['CollectConfigs'].each do |i|
              collectconfig_tmp = CollectConfig.new
              collectconfig_tmp.deserialize(i)
              @CollectConfigs << collectconfig_tmp
            end
          end
        end
      end

      # 日志分析的列属性
      class Column < TencentCloud::Common::AbstractModel
        # @param Name: 列的名字
        # @type Name: String
        # @param Type: 列的属性
        # @type Type: String

        attr_accessor :Name, :Type

        def initialize(name=nil, type=nil)
          @Name = name
          @Type = type
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
        end
      end

      # CommitConsumerOffsets请求参数结构体
      class CommitConsumerOffsetsRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 消费组标识
        # @type ConsumerGroup: String
        # @param Consumer: 消费机器名称
        # @type Consumer: String
        # @param LogsetId: 日志集id
        # @type LogsetId: String
        # @param TopicPartitionOffsetsInfo: topic分区点位信息
        # @type TopicPartitionOffsetsInfo: Array

        attr_accessor :ConsumerGroup, :Consumer, :LogsetId, :TopicPartitionOffsetsInfo

        def initialize(consumergroup=nil, consumer=nil, logsetid=nil, topicpartitionoffsetsinfo=nil)
          @ConsumerGroup = consumergroup
          @Consumer = consumer
          @LogsetId = logsetid
          @TopicPartitionOffsetsInfo = topicpartitionoffsetsinfo
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @Consumer = params['Consumer']
          @LogsetId = params['LogsetId']
          unless params['TopicPartitionOffsetsInfo'].nil?
            @TopicPartitionOffsetsInfo = []
            params['TopicPartitionOffsetsInfo'].each do |i|
              topicpartitionoffsetinfo_tmp = TopicPartitionOffsetInfo.new
              topicpartitionoffsetinfo_tmp.deserialize(i)
              @TopicPartitionOffsetsInfo << topicpartitionoffsetinfo_tmp
            end
          end
        end
      end

      # CommitConsumerOffsets返回参数结构体
      class CommitConsumerOffsetsResponse < TencentCloud::Common::AbstractModel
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

      # 投递日志的压缩配置
      class CompressInfo < TencentCloud::Common::AbstractModel
        # @param Format: 压缩格式，支持gzip、lzop、snappy和none不压缩
        # @type Format: String

        attr_accessor :Format

        def initialize(format=nil)
          @Format = format
        end

        def deserialize(params)
          @Format = params['Format']
        end
      end

      # 免鉴权条件信息
      class ConditionInfo < TencentCloud::Common::AbstractModel
        # @param Attributes: 条件属性，目前只支持VpcID
        # @type Attributes: String
        # @param Rule: 条件规则，1:等于，2:不等于
        # @type Rule: Integer
        # @param ConditionValue: 对应条件属性的值
        # @type ConditionValue: String

        attr_accessor :Attributes, :Rule, :ConditionValue

        def initialize(attributes=nil, rule=nil, conditionvalue=nil)
          @Attributes = attributes
          @Rule = rule
          @ConditionValue = conditionvalue
        end

        def deserialize(params)
          @Attributes = params['Attributes']
          @Rule = params['Rule']
          @ConditionValue = params['ConditionValue']
        end
      end

      # 特殊采集规则配置信息
      class ConfigExtraInfo < TencentCloud::Common::AbstractModel
        # @param ConfigExtraId: 采集规则扩展配置ID
        # @type ConfigExtraId: String
        # @param Name: 采集规则名称
        # @type Name: String
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param Type: 自建k8s集群日志采集类型，支持
        # - container_stdout 标准输出
        # - container_file 标准文件
        # - host_file 节点文件
        # @type Type: String
        # @param HostFile: 节点文件配置信息
        # @type HostFile: :class:`Tencentcloud::Cls.v20201016.models.HostFileInfo`
        # @param ContainerFile: 容器文件路径信息
        # @type ContainerFile: :class:`Tencentcloud::Cls.v20201016.models.ContainerFileInfo`
        # @param ContainerStdout: 容器标准输出信息
        # @type ContainerStdout: :class:`Tencentcloud::Cls.v20201016.models.ContainerStdoutInfo`
        # @param LogFormat: 日志格式化方式
        # @type LogFormat: String
        # @param LogType: 采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表极简日志，multiline_log代表多行日志，fullregex_log代表完整正则，默认为minimalist_log
        # @type LogType: String
        # @param ExtractRule: 提取规则，如果设置了ExtractRule，则必须设置LogType
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: 采集黑名单路径列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludePaths: Array
        # @param UpdateTime: 更新时间
        # - 时间格式：yyyy-MM-dd HH:mm:ss
        # @type UpdateTime: String
        # @param CreateTime: 创建时间
        # - 时间格式：yyyy-MM-dd HH:mm:ss
        # @type CreateTime: String
        # @param UserDefineRule: 用户自定义解析字符串
        # @type UserDefineRule: String
        # @param GroupId: 机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param ConfigFlag: 自建采集配置标
        # @type ConfigFlag: String
        # @param LogsetId: 日志集ID
        # - 通过[获取日志集列表](https://cloud.tencent.com/document/api/614/58624)获取日志集Id。
        # @type LogsetId: String
        # @param LogsetName: 日志集name
        # @type LogsetName: String
        # @param TopicName: 日志主题name
        # @type TopicName: String
        # @param CollectInfos: 采集相关配置信息。详情见 CollectInfo复杂类型配置。
        # @type CollectInfos: Array
        # @param AdvancedConfig: 高级采集配置。 Json字符串， Key/Value定义为如下：
        # - ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时
        # - ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数
        # - ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false
        # 样例：{"ClsAgentFileTimeout":0,"ClsAgentMaxDepth":10,"ClsAgentParseFailMerge":true}
        # @type AdvancedConfig: String

        attr_accessor :ConfigExtraId, :Name, :TopicId, :Type, :HostFile, :ContainerFile, :ContainerStdout, :LogFormat, :LogType, :ExtractRule, :ExcludePaths, :UpdateTime, :CreateTime, :UserDefineRule, :GroupId, :ConfigFlag, :LogsetId, :LogsetName, :TopicName, :CollectInfos, :AdvancedConfig

        def initialize(configextraid=nil, name=nil, topicid=nil, type=nil, hostfile=nil, containerfile=nil, containerstdout=nil, logformat=nil, logtype=nil, extractrule=nil, excludepaths=nil, updatetime=nil, createtime=nil, userdefinerule=nil, groupid=nil, configflag=nil, logsetid=nil, logsetname=nil, topicname=nil, collectinfos=nil, advancedconfig=nil)
          @ConfigExtraId = configextraid
          @Name = name
          @TopicId = topicid
          @Type = type
          @HostFile = hostfile
          @ContainerFile = containerfile
          @ContainerStdout = containerstdout
          @LogFormat = logformat
          @LogType = logtype
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @UpdateTime = updatetime
          @CreateTime = createtime
          @UserDefineRule = userdefinerule
          @GroupId = groupid
          @ConfigFlag = configflag
          @LogsetId = logsetid
          @LogsetName = logsetname
          @TopicName = topicname
          @CollectInfos = collectinfos
          @AdvancedConfig = advancedconfig
        end

        def deserialize(params)
          @ConfigExtraId = params['ConfigExtraId']
          @Name = params['Name']
          @TopicId = params['TopicId']
          @Type = params['Type']
          unless params['HostFile'].nil?
            @HostFile = HostFileInfo.new
            @HostFile.deserialize(params['HostFile'])
          end
          unless params['ContainerFile'].nil?
            @ContainerFile = ContainerFileInfo.new
            @ContainerFile.deserialize(params['ContainerFile'])
          end
          unless params['ContainerStdout'].nil?
            @ContainerStdout = ContainerStdoutInfo.new
            @ContainerStdout.deserialize(params['ContainerStdout'])
          end
          @LogFormat = params['LogFormat']
          @LogType = params['LogType']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @UserDefineRule = params['UserDefineRule']
          @GroupId = params['GroupId']
          @ConfigFlag = params['ConfigFlag']
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @TopicName = params['TopicName']
          unless params['CollectInfos'].nil?
            @CollectInfos = []
            params['CollectInfos'].each do |i|
              collectinfo_tmp = CollectInfo.new
              collectinfo_tmp.deserialize(i)
              @CollectInfos << collectinfo_tmp
            end
          end
          @AdvancedConfig = params['AdvancedConfig']
        end
      end

      # 采集规则配置信息
      class ConfigInfo < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集规则配置ID
        # @type ConfigId: String
        # @param Name: 采集规则配置名称
        # @type Name: String
        # @param LogFormat: 日志格式化方式
        # @type LogFormat: String
        # @param Path: 日志采集路径
        # @type Path: String
        # @param LogType: 采集的日志类型。
        # - json_log代表：JSON-文件日志（详见[使用 JSON 提取模式采集日志](https://cloud.tencent.com/document/product/614/17419)）；
        # - delimiter_log代表：分隔符-文件日志（详见[使用分隔符提取模式采集日志](https://cloud.tencent.com/document/product/614/17420)）；
        # - minimalist_log代表：单行全文-文件日志（详见[使用单行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17421)）；
        # - fullregex_log代表：单行完全正则-文件日志（详见[使用单行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52365)）；
        # - multiline_log代表：多行全文-文件日志（详见[使用多行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17422)）；
        # - multiline_fullregex_log代表：多行完全正则-文件日志（详见[使用多行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52366)）；
        # - user_define_log代表：组合解析（适用于多格式嵌套的日志，详见[使用组合解析提取模式采集日志](https://cloud.tencent.com/document/product/614/61310)）；
        # - service_syslog代表：syslog 采集（详见[采集 Syslog](https://cloud.tencent.com/document/product/614/81454)）；
        # - windows_event_log代表：Windows事件日志（详见[采集 Windows 事件日志](https://cloud.tencent.com/document/product/614/96678)）。
        # @type LogType: String
        # @param ExtractRule: 提取规则，如果设置了ExtractRule，则必须设置LogType
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: 采集黑名单路径列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludePaths: Array
        # @param Output: 采集配置所属日志主题ID即TopicId
        # @type Output: String
        # @param UpdateTime: 更新时间
        # - 时间格式：yyyy-MM-dd HH:mm:ss
        # @type UpdateTime: String
        # @param CreateTime: 创建时间
        # - 时间格式：yyyy-MM-dd HH:mm:ss
        # @type CreateTime: String
        # @param UserDefineRule: 用户自定义解析字符串，详见[使用组合解析提取模式采集日志](https://cloud.tencent.com/document/product/614/61310)。
        # @type UserDefineRule: String
        # @param AdvancedConfig: 高级采集配置。 Json字符串， Key/Value定义为如下：
        # - ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时
        # - ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数
        # - ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false
        # 样例：
        # `{\"ClsAgentFileTimeout\":0,\"ClsAgentMaxDepth\":10,\"ClsAgentParseFailMerge\":true}`

        # 控制台默认占位值：`{\"ClsAgentDefault\":0}`
        # @type AdvancedConfig: String
        # @param InputType: 日志输入类型（<span style="color:red; font-weight:bold">注：windows场景必填且仅支持file和windows_event类型</span>）
        # - file: 文件类型采集
        # - windows_event：windows事件采集
        # - syslog：系统日志采集
        # @type InputType: String

        attr_accessor :ConfigId, :Name, :LogFormat, :Path, :LogType, :ExtractRule, :ExcludePaths, :Output, :UpdateTime, :CreateTime, :UserDefineRule, :AdvancedConfig, :InputType

        def initialize(configid=nil, name=nil, logformat=nil, path=nil, logtype=nil, extractrule=nil, excludepaths=nil, output=nil, updatetime=nil, createtime=nil, userdefinerule=nil, advancedconfig=nil, inputtype=nil)
          @ConfigId = configid
          @Name = name
          @LogFormat = logformat
          @Path = path
          @LogType = logtype
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @Output = output
          @UpdateTime = updatetime
          @CreateTime = createtime
          @UserDefineRule = userdefinerule
          @AdvancedConfig = advancedconfig
          @InputType = inputtype
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @LogFormat = params['LogFormat']
          @Path = params['Path']
          @LogType = params['LogType']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @Output = params['Output']
          @UpdateTime = params['UpdateTime']
          @CreateTime = params['CreateTime']
          @UserDefineRule = params['UserDefineRule']
          @AdvancedConfig = params['AdvancedConfig']
          @InputType = params['InputType']
        end
      end

      # DataSight控制台实例
      class Console < TencentCloud::Common::AbstractModel
        # @param ConsoleId: <p>DataSight控制台Id</p>
        # @type ConsoleId: String
        # @param AccessMode: <p>访问方式：public-公网，internal-内网</p>
        # @type AccessMode: Array
        # @param LoginMode: <p>登录方式：0-账号密码鉴权，1-匿名登录，2-第三方认证登录</p>
        # @type LoginMode: Integer
        # @param DomainPrefix: <p>自定义域名前缀</p>
        # @type DomainPrefix: String
        # @param Accounts: <p>用户账号信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Accounts: Array
        # @param IntranetType: <p>内网类型，默认为0</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntranetType: Integer
        # @param IntranetRegion: <p>内网地域</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IntranetRegion: String
        # @param VpcId: <p>内网私有网络VpcId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: <p>内网子网SubnetId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param AnonymousLogin: <p>匿名登录账号信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnonymousLogin: :class:`Tencentcloud::Cls.v20201016.models.AnonymousLoginInfo`
        # @param AuthRoles: <p>auth用户角色信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthRoles: Array
        # @param Tags: <p>绑定的标签信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: Array
        # @param HideParams: <p>自定义隐藏参数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HideParams: Array
        # @param AccessControlRules: <p>访问控制规则</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AccessControlRules: Array
        # @param Remarks: <p>备注</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remarks: String
        # @param Menus: <p>自定义显示菜单</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Menus: Array
        # @param Domain: <p>公网访问域名</p>
        # @type Domain: String
        # @param IntranetDomain: <p>内网访问域名</p>
        # @type IntranetDomain: String

        attr_accessor :ConsoleId, :AccessMode, :LoginMode, :DomainPrefix, :Accounts, :IntranetType, :IntranetRegion, :VpcId, :SubnetId, :AnonymousLogin, :AuthRoles, :Tags, :HideParams, :AccessControlRules, :Remarks, :Menus, :Domain, :IntranetDomain

        def initialize(consoleid=nil, accessmode=nil, loginmode=nil, domainprefix=nil, accounts=nil, intranettype=nil, intranetregion=nil, vpcid=nil, subnetid=nil, anonymouslogin=nil, authroles=nil, tags=nil, hideparams=nil, accesscontrolrules=nil, remarks=nil, menus=nil, domain=nil, intranetdomain=nil)
          @ConsoleId = consoleid
          @AccessMode = accessmode
          @LoginMode = loginmode
          @DomainPrefix = domainprefix
          @Accounts = accounts
          @IntranetType = intranettype
          @IntranetRegion = intranetregion
          @VpcId = vpcid
          @SubnetId = subnetid
          @AnonymousLogin = anonymouslogin
          @AuthRoles = authroles
          @Tags = tags
          @HideParams = hideparams
          @AccessControlRules = accesscontrolrules
          @Remarks = remarks
          @Menus = menus
          @Domain = domain
          @IntranetDomain = intranetdomain
        end

        def deserialize(params)
          @ConsoleId = params['ConsoleId']
          @AccessMode = params['AccessMode']
          @LoginMode = params['LoginMode']
          @DomainPrefix = params['DomainPrefix']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              consoleaccount_tmp = ConsoleAccount.new
              consoleaccount_tmp.deserialize(i)
              @Accounts << consoleaccount_tmp
            end
          end
          @IntranetType = params['IntranetType']
          @IntranetRegion = params['IntranetRegion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['AnonymousLogin'].nil?
            @AnonymousLogin = AnonymousLoginInfo.new
            @AnonymousLogin.deserialize(params['AnonymousLogin'])
          end
          unless params['AuthRoles'].nil?
            @AuthRoles = []
            params['AuthRoles'].each do |i|
              authroleinfo_tmp = AuthRoleInfo.new
              authroleinfo_tmp.deserialize(i)
              @AuthRoles << authroleinfo_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @HideParams = params['HideParams']
          unless params['AccessControlRules'].nil?
            @AccessControlRules = []
            params['AccessControlRules'].each do |i|
              accesscontrolrule_tmp = AccessControlRule.new
              accesscontrolrule_tmp.deserialize(i)
              @AccessControlRules << accesscontrolrule_tmp
            end
          end
          @Remarks = params['Remarks']
          @Menus = params['Menus']
          @Domain = params['Domain']
          @IntranetDomain = params['IntranetDomain']
        end
      end

      # DataSight控制台用户账号信息
      class ConsoleAccount < TencentCloud::Common::AbstractModel
        # @param UserName: <p>用户名</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserName: String
        # @param Password: <p>用户密码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Password: String
        # @param SecretId: <p>腾讯云账号SecretId</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretId: String
        # @param SecretKey: <p>腾讯云账号SecretKey</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SecretKey: String
        # @param Email: <p>电子邮箱，用于发送验证码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Email: String
        # @param RoleArn: <p>角色的资源描述，可在<a href="https://console.cloud.tencent.com/cam/role">访问管理</a>，点击角色名获取。<br>普通角色：<br>qcs::cam::uin/12345678:role/4611686018427397919、qcs::cam::uin/12345678:roleName/testRoleName<br>服务角色：<br>qcs::cam::uin/12345678:role/tencentcloudServiceRole/4611686018427397920、qcs::cam::uin/12345678:role/tencentcloudServiceRoleName/testServiceRoleName</p><p>DataSight将扮演此角色，使用此角色的临时密钥来发起API请求。</p>
        # @type RoleArn: String

        attr_accessor :UserName, :Password, :SecretId, :SecretKey, :Email, :RoleArn

        def initialize(username=nil, password=nil, secretid=nil, secretkey=nil, email=nil, rolearn=nil)
          @UserName = username
          @Password = password
          @SecretId = secretid
          @SecretKey = secretkey
          @Email = email
          @RoleArn = rolearn
        end

        def deserialize(params)
          @UserName = params['UserName']
          @Password = params['Password']
          @SecretId = params['SecretId']
          @SecretKey = params['SecretKey']
          @Email = params['Email']
          @RoleArn = params['RoleArn']
        end
      end

      # 控制台分享配置
      class ConsoleSharingConfig < TencentCloud::Common::AbstractModel
        # @param Name: 分享链接名称
        # @type Name: String
        # @param Type: 仪表盘: 1; 检索页:2
        # @type Type: Integer
        # @param DurationMilliseconds: 分享链接有效期，单位：毫秒，最长支持30天
        # @type DurationMilliseconds: Integer
        # @param Resources: 允许访问的资源列表，目前仅支持一个Resource
        # @type Resources: Array
        # @param Domain: 分享链接域名，可选范围
        # - 公网匿名分享：填写clsshare.com
        # - datasight内网匿名分享(若开启)：datasight内网域名
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Domain: String
        # @param VerifyCode: 分享链接加密访问验证码。支持0-9和a-z(不区分大小写)在内的6个字符，可为空，代表免验证码访问
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VerifyCode: String
        # @param StartTime: 默认查询范围的开始时间点，支持绝对时间(13位Unix时间戳)或相对时间表达式
        # @type StartTime: String
        # @param EndTime: 默认查询范围的结束时间点，支持绝对时间(13位Unix时间戳)或相对时间表达式。注意，结束时间点要大于开始时间点
        # @type EndTime: String
        # @param NowTime: 仅当StartTime/EndTime为相对时间时使用，基于NowTime计算绝对时间，默认为创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NowTime: Integer
        # @param Params: 默认的检索分析语句，仅当Type为2时使用
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Params: Array
        # @param IsLockTimeRange: 是否允许访问者自行修改检索分析时间范围。默认不锁定（false）
        # @type IsLockTimeRange: Boolean
        # @param IsLockQuery: 是否允许访问者自行修改日志检索语句。在检索页分享中表示检索语句锁定状态；在仪表盘中表示过滤变量锁定状态。默认不锁定（false）
        # @type IsLockQuery: Boolean
        # @param IsSupportLogExport: 检索页分享是否允许访问者下载日志，默认不允许（false）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsSupportLogExport: Boolean

        attr_accessor :Name, :Type, :DurationMilliseconds, :Resources, :Domain, :VerifyCode, :StartTime, :EndTime, :NowTime, :Params, :IsLockTimeRange, :IsLockQuery, :IsSupportLogExport

        def initialize(name=nil, type=nil, durationmilliseconds=nil, resources=nil, domain=nil, verifycode=nil, starttime=nil, endtime=nil, nowtime=nil, params=nil, islocktimerange=nil, islockquery=nil, issupportlogexport=nil)
          @Name = name
          @Type = type
          @DurationMilliseconds = durationmilliseconds
          @Resources = resources
          @Domain = domain
          @VerifyCode = verifycode
          @StartTime = starttime
          @EndTime = endtime
          @NowTime = nowtime
          @Params = params
          @IsLockTimeRange = islocktimerange
          @IsLockQuery = islockquery
          @IsSupportLogExport = issupportlogexport
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @DurationMilliseconds = params['DurationMilliseconds']
          @Resources = params['Resources']
          @Domain = params['Domain']
          @VerifyCode = params['VerifyCode']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @NowTime = params['NowTime']
          unless params['Params'].nil?
            @Params = []
            params['Params'].each do |i|
              consolesharingparam_tmp = ConsoleSharingParam.new
              consolesharingparam_tmp.deserialize(i)
              @Params << consolesharingparam_tmp
            end
          end
          @IsLockTimeRange = params['IsLockTimeRange']
          @IsLockQuery = params['IsLockQuery']
          @IsSupportLogExport = params['IsSupportLogExport']
        end
      end

      # 控制台分享信息
      class ConsoleSharingInfo < TencentCloud::Common::AbstractModel
        # @param SharingId: 分享ID
        # @type SharingId: String
        # @param SharingUrl: 分享链接
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SharingUrl: String
        # @param SharingConfig: 匿名分享配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SharingConfig: :class:`Tencentcloud::Cls.v20201016.models.ConsoleSharingConfig`
        # @param ExpiredTime: 过期时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiredTime: Integer
        # @param CreateTime: 创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param UpdateTime: 修改时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer
        # @param Status: 分享链接状态
        # 1: 正常
        # -1: 因内容安全审查异常导致被封禁(存在于使用公网域名分享时)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param ContentSafetyCode: 10001-广告 20001-政治 20002-色情 20004-社会事件 20011-暴力 20012-低俗 20006-违法犯罪 20007-谩骂 20008-欺诈 20013-版权 20104-谣言 21000-其他, 10086-聚合, 24001-暴恐（天御独有恶意类型），20472-违法，
        # 24005-社会
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentSafetyCode: Integer

        attr_accessor :SharingId, :SharingUrl, :SharingConfig, :ExpiredTime, :CreateTime, :UpdateTime, :Status, :ContentSafetyCode

        def initialize(sharingid=nil, sharingurl=nil, sharingconfig=nil, expiredtime=nil, createtime=nil, updatetime=nil, status=nil, contentsafetycode=nil)
          @SharingId = sharingid
          @SharingUrl = sharingurl
          @SharingConfig = sharingconfig
          @ExpiredTime = expiredtime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @ContentSafetyCode = contentsafetycode
        end

        def deserialize(params)
          @SharingId = params['SharingId']
          @SharingUrl = params['SharingUrl']
          unless params['SharingConfig'].nil?
            @SharingConfig = ConsoleSharingConfig.new
            @SharingConfig.deserialize(params['SharingConfig'])
          end
          @ExpiredTime = params['ExpiredTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @ContentSafetyCode = params['ContentSafetyCode']
        end
      end

      # 控制台分享链接params参数
      class ConsoleSharingParam < TencentCloud::Common::AbstractModel
        # @param Name: 名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: 值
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

      # 投递任务出入参 Content
      class ConsumerContent < TencentCloud::Common::AbstractModel
        # @param EnableTag: <p>是否投递 TAG 信息。<br>当EnableTag为true时，表示投递TAG元信息。</p>
        # @type EnableTag: Boolean
        # @param MetaFields: <p>需要投递的元数据列表，目前仅支持：__SOURCE__，__FILENAME__，__TIMESTAMP__，__HOSTNAME__和__PKGID__</p>
        # @type MetaFields: Array
        # @param TagJsonNotTiled: <p>当EnableTag为true时，必须填写TagJsonNotTiled字段。<br>TagJsonNotTiled用于标识tag信息是否json平铺。</p><p>TagJsonNotTiled为true时不平铺，示例：<br>TAG信息：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code><br>不平铺：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code></p><p>TagJsonNotTiled为false时平铺，示例：<br>TAG信息：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code><br>平铺：<code>{&quot;__TAG__.fieldA&quot;:200,&quot;__TAG__.fieldB&quot;:&quot;text&quot;}</code></p>
        # @type TagJsonNotTiled: Boolean
        # @param TimestampAccuracy: <p>投递时间戳精度，可选项 [1：秒；2：毫秒] ，默认是1。</p>
        # @type TimestampAccuracy: Integer
        # @param JsonType: <p>投递Json格式。</p><p>枚举值：</p><ul><li>0： 转义。示例：<br>日志原文：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code><br>投递到Ckafka：<code>{&quot;a&quot;:&quot;aa&quot;,&quot;b&quot;:&quot;{\&quot;b1\&quot;:\&quot;b1b1\&quot;, \&quot;c1\&quot;:\&quot;c1c1\&quot;}&quot;}</code></li><li>1： 和原始日志一致，不转义。示例：<br>日志原文：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code><br>投递到Ckafka：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code></li></ul>
        # @type JsonType: Integer
        # @param AutoConvertNumber: <p>数值类型自动转换开关</p><p>枚举值：</p><ul><li>true： JSON 结构中第一层级的 value 中的数字字符串（如 &quot;123&quot; ）会被自动转换为数值类型（int / float）。</li><li>false： JSON 结构中第一层级的 value 中的数字字符串（如 &quot;123&quot; ）为字符串。</li></ul><p>默认值：false</p>
        # @type AutoConvertNumber: Boolean

        attr_accessor :EnableTag, :MetaFields, :TagJsonNotTiled, :TimestampAccuracy, :JsonType, :AutoConvertNumber

        def initialize(enabletag=nil, metafields=nil, tagjsonnottiled=nil, timestampaccuracy=nil, jsontype=nil, autoconvertnumber=nil)
          @EnableTag = enabletag
          @MetaFields = metafields
          @TagJsonNotTiled = tagjsonnottiled
          @TimestampAccuracy = timestampaccuracy
          @JsonType = jsontype
          @AutoConvertNumber = autoconvertnumber
        end

        def deserialize(params)
          @EnableTag = params['EnableTag']
          @MetaFields = params['MetaFields']
          @TagJsonNotTiled = params['TagJsonNotTiled']
          @TimestampAccuracy = params['TimestampAccuracy']
          @JsonType = params['JsonType']
          @AutoConvertNumber = params['AutoConvertNumber']
        end
      end

      # kafka协议消费组信息
      class ConsumerGroup < TencentCloud::Common::AbstractModel
        # @param Group: 消费组名称
        # @type Group: String
        # @param State: 状态。

        # - Empty：组内没有成员，但存在已提交的偏移量。所有消费者都离开但保留了偏移量
        # - Dead：组内没有成员，且没有已提交的偏移量。组被删除或长时间无活动
        # - Stable：组内成员正常消费，分区分配平衡。正常运行状态
        # - PreparingRebalance：组正在准备重新平衡。有新成员加入或现有成员离开
        # - CompletingRebalance：组正在准备重新平衡。有新成员加入或现有成员离开
        # @type State: String
        # @param ProtocolName: 分区分配策略均衡算法名称。

        # - 常见均衡算法如下：
        #     - range:按分区范围分配
        #     - roundrobin:轮询式分配
        #     - sticky:粘性分配（避免不必要的重平衡）
        # @type ProtocolName: String

        attr_accessor :Group, :State, :ProtocolName

        def initialize(group=nil, state=nil, protocolname=nil)
          @Group = group
          @State = state
          @ProtocolName = protocolname
        end

        def deserialize(params)
          @Group = params['Group']
          @State = params['State']
          @ProtocolName = params['ProtocolName']
        end
      end

      # 消费组信息
      class ConsumerGroupInfo < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 消费组标识
        # @type ConsumerGroup: String
        # @param Timeout: 消费者心跳超时时间（秒）
        # @type Timeout: Integer
        # @param Topics: topic列表
        # @type Topics: Array

        attr_accessor :ConsumerGroup, :Timeout, :Topics

        def initialize(consumergroup=nil, timeout=nil, topics=nil)
          @ConsumerGroup = consumergroup
          @Timeout = timeout
          @Topics = topics
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @Timeout = params['Timeout']
          @Topics = params['Topics']
        end
      end

      # 投递规则
      class ConsumerInfo < TencentCloud::Common::AbstractModel
        # @param ConsumerId: <p>投递规则ID</p>
        # @type ConsumerId: String
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param Effective: <p>投递任务是否生效</p>
        # @type Effective: Boolean
        # @param Ckafka: <p>CKafka的描述</p>
        # @type Ckafka: :class:`Tencentcloud::Cls.v20201016.models.Ckafka`
        # @param NeedContent: <p>是否投递日志的元数据信息</p>
        # @type NeedContent: Boolean
        # @param Content: <p>如果需要投递元数据信息，元数据信息的描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ConsumerContent`
        # @param Compression: <p>压缩方式[0:NONE；2:SNAPPY；3:LZ4]</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Compression: Integer
        # @param CreateTime: <p>投递任务创建毫秒时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExternalId: String
        # @param TaskStatus: <p>任务运行状态。支持<code>0</code>,<code>1</code>,<code>2</code> - <code>0</code>: 停止 - <code>1</code>: 运行中 - <code>2</code>: 异常</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: Integer
        # @param AdvancedConfig: <p>高级配置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Cls.v20201016.models.AdvancedConsumerConfiguration`
        # @param DSLFilter: <p>日志预过滤-数据写入 ckafka 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :ConsumerId, :TopicId, :Effective, :Ckafka, :NeedContent, :Content, :Compression, :CreateTime, :RoleArn, :ExternalId, :TaskStatus, :AdvancedConfig, :DSLFilter

        def initialize(consumerid=nil, topicid=nil, effective=nil, ckafka=nil, needcontent=nil, content=nil, compression=nil, createtime=nil, rolearn=nil, externalid=nil, taskstatus=nil, advancedconfig=nil, dslfilter=nil)
          @ConsumerId = consumerid
          @TopicId = topicid
          @Effective = effective
          @Ckafka = ckafka
          @NeedContent = needcontent
          @Content = content
          @Compression = compression
          @CreateTime = createtime
          @RoleArn = rolearn
          @ExternalId = externalid
          @TaskStatus = taskstatus
          @AdvancedConfig = advancedconfig
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @ConsumerId = params['ConsumerId']
          @TopicId = params['TopicId']
          @Effective = params['Effective']
          unless params['Ckafka'].nil?
            @Ckafka = Ckafka.new
            @Ckafka.deserialize(params['Ckafka'])
          end
          @NeedContent = params['NeedContent']
          unless params['Content'].nil?
            @Content = ConsumerContent.new
            @Content.deserialize(params['Content'])
          end
          @Compression = params['Compression']
          @CreateTime = params['CreateTime']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          @TaskStatus = params['TaskStatus']
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AdvancedConsumerConfiguration.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # 自建k8s-容器文件路径信息
      class ContainerFileInfo < TencentCloud::Common::AbstractModel
        # @param Namespace: namespace可以多个，用分隔号分割,例如A,B
        # @type Namespace: String
        # @param Container: 容器名称
        # @type Container: String
        # @param LogPath: 日志文件夹
        # @type LogPath: String
        # @param FilePattern: 日志名称
        # @type FilePattern: String
        # @param FilePaths: 日志文件信息
        # @type FilePaths: Array
        # @param IncludeLabels: pod标签信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IncludeLabels: Array
        # @param WorkLoad: 工作负载信息
        # @type WorkLoad: :class:`Tencentcloud::Cls.v20201016.models.ContainerWorkLoadInfo`
        # @param ExcludeNamespace: 需要排除的namespace可以多个，用分隔号分割,例如A,B
        # @type ExcludeNamespace: String
        # @param ExcludeLabels: 需要排除的pod标签信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludeLabels: Array
        # @param CustomLabels: metadata信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomLabels: Array

        attr_accessor :Namespace, :Container, :LogPath, :FilePattern, :FilePaths, :IncludeLabels, :WorkLoad, :ExcludeNamespace, :ExcludeLabels, :CustomLabels

        def initialize(namespace=nil, container=nil, logpath=nil, filepattern=nil, filepaths=nil, includelabels=nil, workload=nil, excludenamespace=nil, excludelabels=nil, customlabels=nil)
          @Namespace = namespace
          @Container = container
          @LogPath = logpath
          @FilePattern = filepattern
          @FilePaths = filepaths
          @IncludeLabels = includelabels
          @WorkLoad = workload
          @ExcludeNamespace = excludenamespace
          @ExcludeLabels = excludelabels
          @CustomLabels = customlabels
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          @Container = params['Container']
          @LogPath = params['LogPath']
          @FilePattern = params['FilePattern']
          unless params['FilePaths'].nil?
            @FilePaths = []
            params['FilePaths'].each do |i|
              filepathinfo_tmp = FilePathInfo.new
              filepathinfo_tmp.deserialize(i)
              @FilePaths << filepathinfo_tmp
            end
          end
          @IncludeLabels = params['IncludeLabels']
          unless params['WorkLoad'].nil?
            @WorkLoad = ContainerWorkLoadInfo.new
            @WorkLoad.deserialize(params['WorkLoad'])
          end
          @ExcludeNamespace = params['ExcludeNamespace']
          @ExcludeLabels = params['ExcludeLabels']
          @CustomLabels = params['CustomLabels']
        end
      end

      # 自建k8s-容器标准输出信息
      class ContainerStdoutInfo < TencentCloud::Common::AbstractModel
        # @param AllContainers: 是否所有容器
        # @type AllContainers: Boolean
        # @param ContainerSource: 选择采集的容器标准流，仅在采集配置 Type 为 container_stdout 时可设置。all：同时采集标准输出和标准错误；stdout：仅采集标准输出；stderr：仅采集标准错误。未配置时按 all 采集，查询时不返回此字段。
        # @type ContainerSource: String
        # @param Container: container为空表所有的，不为空采集指定的容器
        # @type Container: String
        # @param Namespace: namespace可以多个，用分隔号分割,例如A,B；为空或者没有这个字段，表示所有namespace
        # @type Namespace: String
        # @param IncludeLabels: pod标签信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IncludeLabels: Array
        # @param WorkLoads: 工作负载信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type WorkLoads: Array
        # @param ExcludeNamespace: 需要排除的namespace可以多个，用分隔号分割,例如A,B
        # @type ExcludeNamespace: String
        # @param ExcludeLabels: 需要排除的pod标签信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludeLabels: Array
        # @param CustomLabels: metadata信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomLabels: Array

        attr_accessor :AllContainers, :ContainerSource, :Container, :Namespace, :IncludeLabels, :WorkLoads, :ExcludeNamespace, :ExcludeLabels, :CustomLabels

        def initialize(allcontainers=nil, containersource=nil, container=nil, namespace=nil, includelabels=nil, workloads=nil, excludenamespace=nil, excludelabels=nil, customlabels=nil)
          @AllContainers = allcontainers
          @ContainerSource = containersource
          @Container = container
          @Namespace = namespace
          @IncludeLabels = includelabels
          @WorkLoads = workloads
          @ExcludeNamespace = excludenamespace
          @ExcludeLabels = excludelabels
          @CustomLabels = customlabels
        end

        def deserialize(params)
          @AllContainers = params['AllContainers']
          @ContainerSource = params['ContainerSource']
          @Container = params['Container']
          @Namespace = params['Namespace']
          @IncludeLabels = params['IncludeLabels']
          unless params['WorkLoads'].nil?
            @WorkLoads = []
            params['WorkLoads'].each do |i|
              containerworkloadinfo_tmp = ContainerWorkLoadInfo.new
              containerworkloadinfo_tmp.deserialize(i)
              @WorkLoads << containerworkloadinfo_tmp
            end
          end
          @ExcludeNamespace = params['ExcludeNamespace']
          @ExcludeLabels = params['ExcludeLabels']
          @CustomLabels = params['CustomLabels']
        end
      end

      # 自建k8s-工作负载信息
      class ContainerWorkLoadInfo < TencentCloud::Common::AbstractModel
        # @param Kind: 工作负载的类型，支持的取值如下：
        # - deployment：无状态应用部署控制器。可管理无状态应用的多副本 Pod；支持滚动更新和回滚，实现无缝发布；通过 ReplicaSet 确保指定数量的 Pod 副本持续运行。适合 Web 服务、API 服务、微服务等不需要持久化存储或唯一标识的应用。

        # - statefulset：用于管理有状态应用的控制器。可以为每个 Pod 提供稳定的、唯一的标识（有序的主机名和网络标识）；能提供稳定的持久化存储（PVC 随 Pod 的迁移而保留）；Pod 的创建、扩展、删除和更新都遵循确定的顺序。适合数据库（MySQL、MongoDB）、消息队列（Kafka、RabbitMQ）、集群应用等需要稳定网络标识和持久化存储的应用。

        # - daemonset：确保所有（或特定）节点上都运行一个 Pod 副本的控制器。会在每个符合条件的 Node 上自动部署并运行一个 Pod；当新节点加入集群时，会自动在新节点上创建 Pod；适合运行节点级别的后台任务或服务，例如日志收集（Fluentd、Filebeat）、节点监控（Node Exporter）、网络插件（Calico、Weave Net）等场景。

        # - job：用于运行一次性任务的控制器。可创建一个或多个 Pod 来执行任务，直到成功完成；当任务完成后，Pod 不会重启（除非配置了重启策略）；可以指定任务的并行度和重试次数。适合数据处理、批量任务、数据库迁移、离线计算等一次性执行完成后就退出的任务。

        # - cronjob：基于时间调度的 Job 控制器。类似于 Linux 的 cron，按照预定的时间表周期性地创建并运行 Job。每个调度周期都会创建一个新的 Job 来执行任务。适合定期备份、发送报告、数据清理、定时同步等需要周期性执行的任务。
        # @type Kind: String
        # @param Name: 工作负载的名称
        # @type Name: String
        # @param Container: 容器名
        # @type Container: String
        # @param Namespace: 命名空间
        # @type Namespace: String

        attr_accessor :Kind, :Name, :Container, :Namespace

        def initialize(kind=nil, name=nil, container=nil, namespace=nil)
          @Kind = kind
          @Name = name
          @Container = container
          @Namespace = namespace
        end

        def deserialize(params)
          @Kind = params['Kind']
          @Name = params['Name']
          @Container = params['Container']
          @Namespace = params['Namespace']
        end
      end

      # 投递日志的内容格式配置
      class ContentInfo < TencentCloud::Common::AbstractModel
        # @param Format: 内容格式，支持json，csv，parquet
        # @type Format: String
        # @param Csv: csv格式内容描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Csv: :class:`Tencentcloud::Cls.v20201016.models.CsvInfo`
        # @param Json: json格式内容描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Json: :class:`Tencentcloud::Cls.v20201016.models.JsonInfo`
        # @param Parquet: parquet格式内容描述
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Parquet: :class:`Tencentcloud::Cls.v20201016.models.ParquetInfo`

        attr_accessor :Format, :Csv, :Json, :Parquet

        def initialize(format=nil, csv=nil, json=nil, parquet=nil)
          @Format = format
          @Csv = csv
          @Json = json
          @Parquet = parquet
        end

        def deserialize(params)
          @Format = params['Format']
          unless params['Csv'].nil?
            @Csv = CsvInfo.new
            @Csv.deserialize(params['Csv'])
          end
          unless params['Json'].nil?
            @Json = JsonInfo.new
            @Json.deserialize(params['Json'])
          end
          unless params['Parquet'].nil?
            @Parquet = ParquetInfo.new
            @Parquet.deserialize(params['Parquet'])
          end
        end
      end

      # cos导入配置信息
      class CosRechargeInfo < TencentCloud::Common::AbstractModel
        # @param Id: COS导入配置ID
        # @type Id: String
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param LogsetId: 日志集ID
        # @type LogsetId: String
        # @param Name: COS导入任务名称
        # @type Name: String
        # @param Bucket: COS存储桶
        # @type Bucket: String
        # @param BucketRegion: COS存储桶所在地域。

        # - 通过[地域和访问域名](https://cloud.tencent.com/document/product/436/6224)获取地域信息。
        # @type BucketRegion: String
        # @param Prefix: COS文件所在文件夹的前缀
        # @type Prefix: String
        # @param LogType: 采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文；
        # 默认为minimalist_log
        # @type LogType: String
        # @param Status: 状态   status 0: 已创建, 1: 运行中, 2: 已停止, 3: 已完成, 4: 运行失败。
        # @type Status: Integer
        # @param Enable: 是否启用:   0： 未启用  ， 1：启用
        # @type Enable: Integer
        # @param CreateTime: 创建时间。时间格式：YYYY-MM-DD HH:mm:ss
        # @type CreateTime: String
        # @param UpdateTime: 更新时间。时间格式：YYYY-MM-DD HH:mm:ss
        # @type UpdateTime: String
        # @param Progress: 进度条百分值
        # @type Progress: Integer
        # @param Compress: 压缩方式supported: "", "gzip", "lzop", "snappy”;  默认空不压缩
        # @type Compress: String
        # @param ExtractRuleInfo: 见： ExtractRuleInfo 结构描述
        # @type ExtractRuleInfo: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param TaskType: COS导入任务类型。1：一次性导入任务；2：持续性导入任务。
        # @type TaskType: Integer
        # @param Metadata: 元数据。支持 bucket，object。
        # @type Metadata: Array

        attr_accessor :Id, :TopicId, :LogsetId, :Name, :Bucket, :BucketRegion, :Prefix, :LogType, :Status, :Enable, :CreateTime, :UpdateTime, :Progress, :Compress, :ExtractRuleInfo, :TaskType, :Metadata

        def initialize(id=nil, topicid=nil, logsetid=nil, name=nil, bucket=nil, bucketregion=nil, prefix=nil, logtype=nil, status=nil, enable=nil, createtime=nil, updatetime=nil, progress=nil, compress=nil, extractruleinfo=nil, tasktype=nil, metadata=nil)
          @Id = id
          @TopicId = topicid
          @LogsetId = logsetid
          @Name = name
          @Bucket = bucket
          @BucketRegion = bucketregion
          @Prefix = prefix
          @LogType = logtype
          @Status = status
          @Enable = enable
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Progress = progress
          @Compress = compress
          @ExtractRuleInfo = extractruleinfo
          @TaskType = tasktype
          @Metadata = metadata
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @BucketRegion = params['BucketRegion']
          @Prefix = params['Prefix']
          @LogType = params['LogType']
          @Status = params['Status']
          @Enable = params['Enable']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Progress = params['Progress']
          @Compress = params['Compress']
          unless params['ExtractRuleInfo'].nil?
            @ExtractRuleInfo = ExtractRuleInfo.new
            @ExtractRuleInfo.deserialize(params['ExtractRuleInfo'])
          end
          @TaskType = params['TaskType']
          @Metadata = params['Metadata']
        end
      end

      # CreateAgentApplication请求参数结构体
      class CreateAgentApplicationRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationName: <p>应用名称</p><p>入参限制：</p><ul><li>不能为空字符串</li><li>不能包含字符<code>|</code></li><li>不能超过64字符</li></ul>
        # @type ApplicationName: String
        # @param AccessType: <p>接入类型</p><p>枚举值：</p><ul><li>Langfuse： Langfuse 是一款开源的 LLM（大语言模型）工程与可观测性平台（LLMOps Tool）</li><li>Agent： 用户创建 Agent 应用时，系统按统一规范自动创建对应的 CLS 主题（Topic），并为主题打上统一标签，便于后续在 Agent 可观测场景下做统一管理与检索。</li></ul>
        # @type AccessType: String
        # @param LogsetId: <p>日志集Id。通过 <a href="https://cloud.tencent.com/document/product/614/58624">获取日志集列表</a>获取日志集Id。</p>
        # @type LogsetId: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到应用创建的主题和日志集。</p>
        # @type Tags: Array

        attr_accessor :ApplicationName, :AccessType, :LogsetId, :Tags

        def initialize(applicationname=nil, accesstype=nil, logsetid=nil, tags=nil)
          @ApplicationName = applicationname
          @AccessType = accesstype
          @LogsetId = logsetid
          @Tags = tags
        end

        def deserialize(params)
          @ApplicationName = params['ApplicationName']
          @AccessType = params['AccessType']
          @LogsetId = params['LogsetId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateAgentApplication返回参数结构体
      class CreateAgentApplicationResponse < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String
        # @param LogTopics: <p>日志主题列表</p>
        # @type LogTopics: Array
        # @param MetricsTopics: <p>指标主题列表</p>
        # @type MetricsTopics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApplicationId, :LogTopics, :MetricsTopics, :RequestId

        def initialize(applicationid=nil, logtopics=nil, metricstopics=nil, requestid=nil)
          @ApplicationId = applicationid
          @LogTopics = logtopics
          @MetricsTopics = metricstopics
          @RequestId = requestid
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          unless params['LogTopics'].nil?
            @LogTopics = []
            params['LogTopics'].each do |i|
              agenttopicinfo_tmp = AgentTopicInfo.new
              agenttopicinfo_tmp.deserialize(i)
              @LogTopics << agenttopicinfo_tmp
            end
          end
          unless params['MetricsTopics'].nil?
            @MetricsTopics = []
            params['MetricsTopics'].each do |i|
              agenttopicinfo_tmp = AgentTopicInfo.new
              agenttopicinfo_tmp.deserialize(i)
              @MetricsTopics << agenttopicinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateAlarmNotice请求参数结构体
      class CreateAlarmNoticeRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>通知渠道组名称。最大支持255个字节。 不支持 &#39;|&#39;。</p>
        # @type Name: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的通知渠道组。最大支持50个标签键值对，并且不能有重复的键值对。</p>
        # @type Tags: Array
        # @param Type: <p>【简易模式】（简易模式/告警模式二选一，分别配置相应参数）<br>需要发送通知的告警类型。可选值：</p><ul><li>Trigger - 告警触发</li><li>Recovery - 告警恢复</li><li>All - 告警触发和告警恢复</li></ul>
        # @type Type: String
        # @param NoticeReceivers: <p>【简易模式】（简易模式/告警模式二选一，分别配置相应参数）<br>通知接收对象。</p>
        # @type NoticeReceivers: Array
        # @param WebCallbacks: <p>【简易模式】（简易模式/告警模式二选一，分别配置相应参数）<br>接口回调信息（包括企业微信、钉钉、飞书）。</p>
        # @type WebCallbacks: Array
        # @param NoticeRules: <p>【高级模式】（简易模式/告警模式二选一，分别配置相应参数）<br>通知规则。</p>
        # @type NoticeRules: Array
        # @param JumpDomain: <p>查询数据链接。http:// 或者 https:// 开头，不能/结尾</p>
        # @type JumpDomain: String
        # @param DeliverStatus: <p>投递日志开关。可取值如下：<br>1：关闭（默认值）；<br>2：开启<br>投递日志开关开启时， DeliverConfig参数必填。</p>
        # @type DeliverStatus: Integer
        # @param DeliverConfig: <p>投递日志配置参数。当DeliverStatus开启时，必填。</p>
        # @type DeliverConfig: :class:`Tencentcloud::Cls.v20201016.models.DeliverConfig`
        # @param AlarmShieldStatus: <p>免登录操作告警开关。可取值如下：</p><ul><li>1：关闭</li><li>2：开启（默认值）</li></ul>
        # @type AlarmShieldStatus: Integer
        # @param SecureDetailStatus: <p>告警详情安全认证跳转开关，未传时默认&quot;关闭&quot;</p><p>枚举值：</p><ul><li>1： 关闭（默认值）</li><li>2： 开启</li></ul>
        # @type SecureDetailStatus: Integer
        # @param CallbackPrioritize: <p>统一设定自定义回调参数。</p><ul><li>true: 使用通知内容模板中的自定义回调参数覆盖告警策略中单独配置的请求头及请求内容。</li><li>false:优先使用告警策略中单独配置的请求头及请求内容。</li></ul>
        # @type CallbackPrioritize: Boolean

        attr_accessor :Name, :Tags, :Type, :NoticeReceivers, :WebCallbacks, :NoticeRules, :JumpDomain, :DeliverStatus, :DeliverConfig, :AlarmShieldStatus, :SecureDetailStatus, :CallbackPrioritize

        def initialize(name=nil, tags=nil, type=nil, noticereceivers=nil, webcallbacks=nil, noticerules=nil, jumpdomain=nil, deliverstatus=nil, deliverconfig=nil, alarmshieldstatus=nil, securedetailstatus=nil, callbackprioritize=nil)
          @Name = name
          @Tags = tags
          @Type = type
          @NoticeReceivers = noticereceivers
          @WebCallbacks = webcallbacks
          @NoticeRules = noticerules
          @JumpDomain = jumpdomain
          @DeliverStatus = deliverstatus
          @DeliverConfig = deliverconfig
          @AlarmShieldStatus = alarmshieldstatus
          @SecureDetailStatus = securedetailstatus
          @CallbackPrioritize = callbackprioritize
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Type = params['Type']
          unless params['NoticeReceivers'].nil?
            @NoticeReceivers = []
            params['NoticeReceivers'].each do |i|
              noticereceiver_tmp = NoticeReceiver.new
              noticereceiver_tmp.deserialize(i)
              @NoticeReceivers << noticereceiver_tmp
            end
          end
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallback_tmp = WebCallback.new
              webcallback_tmp.deserialize(i)
              @WebCallbacks << webcallback_tmp
            end
          end
          unless params['NoticeRules'].nil?
            @NoticeRules = []
            params['NoticeRules'].each do |i|
              noticerule_tmp = NoticeRule.new
              noticerule_tmp.deserialize(i)
              @NoticeRules << noticerule_tmp
            end
          end
          @JumpDomain = params['JumpDomain']
          @DeliverStatus = params['DeliverStatus']
          unless params['DeliverConfig'].nil?
            @DeliverConfig = DeliverConfig.new
            @DeliverConfig.deserialize(params['DeliverConfig'])
          end
          @AlarmShieldStatus = params['AlarmShieldStatus']
          @SecureDetailStatus = params['SecureDetailStatus']
          @CallbackPrioritize = params['CallbackPrioritize']
        end
      end

      # CreateAlarmNotice返回参数结构体
      class CreateAlarmNoticeResponse < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: <p>告警模板ID</p>
        # @type AlarmNoticeId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AlarmNoticeId, :RequestId

        def initialize(alarmnoticeid=nil, requestid=nil)
          @AlarmNoticeId = alarmnoticeid
          @RequestId = requestid
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlarm请求参数结构体
      class CreateAlarmRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>告警策略名称。最大支持255个字节。 不支持 &#39;|&#39;。</p>
        # @type Name: String
        # @param AlarmTargets: <p>监控对象列表。</p>
        # @type AlarmTargets: Array
        # @param MonitorTime: <p>监控任务运行时间点。</p>
        # @type MonitorTime: :class:`Tencentcloud::Cls.v20201016.models.MonitorTime`
        # @param TriggerCount: <p>持续周期。持续满足触发条件TriggerCount个周期后，再进行告警；最小值为1，最大值为2000。</p>
        # @type TriggerCount: Integer
        # @param AlarmPeriod: <p>告警重复的周期，单位是分钟。取值范围是0~1440。</p>
        # @type AlarmPeriod: Integer
        # @param Condition: <p>告警发送通知的触发条件<br> 注意:  </p><ul><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type Condition: String
        # @param AlarmLevel: <p>告警级别<br>0:警告(Warn); 1:提醒(Info); 2:紧急 (Critical)。<br>注意:  </p><ul><li>不填则默认为0。</li><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type AlarmLevel: Integer
        # @param MultiConditions: <p>多触发条件<br> 注意:  </p><ul><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type MultiConditions: Array
        # @param Status: <p>是否开启告警策略。<br>默认值为true</p>
        # @type Status: Boolean
        # @param Enable: <p>请使用Status参数控制是否开启告警策略。</p>
        # @type Enable: Boolean
        # @param MessageTemplate: <p>用户自定义告警内容</p>
        # @type MessageTemplate: String
        # @param CallBack: <p>用户自定义回调</p>
        # @type CallBack: :class:`Tencentcloud::Cls.v20201016.models.CallBackInfo`
        # @param Analysis: <p>多维分析</p>
        # @type Analysis: Array
        # @param GroupTriggerStatus: <p>分组触发状态。<br>默认值false</p>
        # @type GroupTriggerStatus: Boolean
        # @param GroupTriggerCondition: <p>分组触发条件。</p>
        # @type GroupTriggerCondition: Array
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的告警策略。</p><p>最大支持10个标签键值对，并且不能有重复的键值对。</p>
        # @type Tags: Array
        # @param MonitorObjectType: <p>监控对象类型。0:执行语句共用监控对象; 1:每个执行语句单独选择监控对象。<br>不填则默认为0。<br>当值为1时，AlarmTargets元素个数不能超过10个，AlarmTargets中的Number必须是从1开始的连续正整数，不能重复。</p>
        # @type MonitorObjectType: Integer
        # @param Classifications: <p>告警附加分类信息列表。<br>Classifications元素个数不能超过20个。<br>Classifications元素的Key不能为空，不能重复，长度不能超过50个字符，符合正则 <code>^[a-z]([a-z0-9_]{0,49})$</code>。<br>Classifications元素的Value长度不能超过200个字符。</p>
        # @type Classifications: Array
        # @param AlarmNoticeIds: <p>关联的日志服务告警通知渠道组列表。-通过<a href="https://cloud.tencent.com/document/product/614/56462">获取通知渠道组列表</a>获取关联的告警通知渠道组列表，和MonitorNotice互斥</p>
        # @type AlarmNoticeIds: Array
        # @param MonitorNotice: <p>关联的可观测平台通知模板，与 AlarmNoticeIds 参数互斥，不能同时使用</p>
        # @type MonitorNotice: :class:`Tencentcloud::Cls.v20201016.models.MonitorNotice`

        attr_accessor :Name, :AlarmTargets, :MonitorTime, :TriggerCount, :AlarmPeriod, :Condition, :AlarmLevel, :MultiConditions, :Status, :Enable, :MessageTemplate, :CallBack, :Analysis, :GroupTriggerStatus, :GroupTriggerCondition, :Tags, :MonitorObjectType, :Classifications, :AlarmNoticeIds, :MonitorNotice
        extend Gem::Deprecate
        deprecate :Enable, :none, 2026, 12
        deprecate :Enable=, :none, 2026, 12

        def initialize(name=nil, alarmtargets=nil, monitortime=nil, triggercount=nil, alarmperiod=nil, condition=nil, alarmlevel=nil, multiconditions=nil, status=nil, enable=nil, messagetemplate=nil, callback=nil, analysis=nil, grouptriggerstatus=nil, grouptriggercondition=nil, tags=nil, monitorobjecttype=nil, classifications=nil, alarmnoticeids=nil, monitornotice=nil)
          @Name = name
          @AlarmTargets = alarmtargets
          @MonitorTime = monitortime
          @TriggerCount = triggercount
          @AlarmPeriod = alarmperiod
          @Condition = condition
          @AlarmLevel = alarmlevel
          @MultiConditions = multiconditions
          @Status = status
          @Enable = enable
          @MessageTemplate = messagetemplate
          @CallBack = callback
          @Analysis = analysis
          @GroupTriggerStatus = grouptriggerstatus
          @GroupTriggerCondition = grouptriggercondition
          @Tags = tags
          @MonitorObjectType = monitorobjecttype
          @Classifications = classifications
          @AlarmNoticeIds = alarmnoticeids
          @MonitorNotice = monitornotice
        end

        def deserialize(params)
          @Name = params['Name']
          unless params['AlarmTargets'].nil?
            @AlarmTargets = []
            params['AlarmTargets'].each do |i|
              alarmtarget_tmp = AlarmTarget.new
              alarmtarget_tmp.deserialize(i)
              @AlarmTargets << alarmtarget_tmp
            end
          end
          unless params['MonitorTime'].nil?
            @MonitorTime = MonitorTime.new
            @MonitorTime.deserialize(params['MonitorTime'])
          end
          @TriggerCount = params['TriggerCount']
          @AlarmPeriod = params['AlarmPeriod']
          @Condition = params['Condition']
          @AlarmLevel = params['AlarmLevel']
          unless params['MultiConditions'].nil?
            @MultiConditions = []
            params['MultiConditions'].each do |i|
              multicondition_tmp = MultiCondition.new
              multicondition_tmp.deserialize(i)
              @MultiConditions << multicondition_tmp
            end
          end
          @Status = params['Status']
          @Enable = params['Enable']
          @MessageTemplate = params['MessageTemplate']
          unless params['CallBack'].nil?
            @CallBack = CallBackInfo.new
            @CallBack.deserialize(params['CallBack'])
          end
          unless params['Analysis'].nil?
            @Analysis = []
            params['Analysis'].each do |i|
              analysisdimensional_tmp = AnalysisDimensional.new
              analysisdimensional_tmp.deserialize(i)
              @Analysis << analysisdimensional_tmp
            end
          end
          @GroupTriggerStatus = params['GroupTriggerStatus']
          @GroupTriggerCondition = params['GroupTriggerCondition']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @MonitorObjectType = params['MonitorObjectType']
          unless params['Classifications'].nil?
            @Classifications = []
            params['Classifications'].each do |i|
              alarmclassification_tmp = AlarmClassification.new
              alarmclassification_tmp.deserialize(i)
              @Classifications << alarmclassification_tmp
            end
          end
          @AlarmNoticeIds = params['AlarmNoticeIds']
          unless params['MonitorNotice'].nil?
            @MonitorNotice = MonitorNotice.new
            @MonitorNotice.deserialize(params['MonitorNotice'])
          end
        end
      end

      # CreateAlarm返回参数结构体
      class CreateAlarmResponse < TencentCloud::Common::AbstractModel
        # @param AlarmId: <p>告警策略ID。</p>
        # @type AlarmId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AlarmId, :RequestId

        def initialize(alarmid=nil, requestid=nil)
          @AlarmId = alarmid
          @RequestId = requestid
        end

        def deserialize(params)
          @AlarmId = params['AlarmId']
          @RequestId = params['RequestId']
        end
      end

      # CreateAlarmShield请求参数结构体
      class CreateAlarmShieldRequest < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: 通知渠道组id。-通过[获取通知渠道组列表](https://cloud.tencent.com/document/product/614/56462)获取通知渠道组id
        # @type AlarmNoticeId: String
        # @param StartTime: 屏蔽规则开始时间，秒级(s)时间戳。
        # @type StartTime: Integer
        # @param EndTime: 屏蔽规则结束时间，秒级(s)时间戳。结束时间需要大于当前时间
        # @type EndTime: Integer
        # @param Type: 屏蔽类型。1：屏蔽所有通知，2：按照Rule参数屏蔽匹配规则的通知。
        # @type Type: Integer
        # @param Reason: 屏蔽原因。
        # @type Reason: String
        # @param Rule: 屏蔽规则，当Type为2时必填。规则填写方式详见[产品文档](https://cloud.tencent.com/document/product/614/103178#rule)。
        # @type Rule: String

        attr_accessor :AlarmNoticeId, :StartTime, :EndTime, :Type, :Reason, :Rule

        def initialize(alarmnoticeid=nil, starttime=nil, endtime=nil, type=nil, reason=nil, rule=nil)
          @AlarmNoticeId = alarmnoticeid
          @StartTime = starttime
          @EndTime = endtime
          @Type = type
          @Reason = reason
          @Rule = rule
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Type = params['Type']
          @Reason = params['Reason']
          @Rule = params['Rule']
        end
      end

      # CreateAlarmShield返回参数结构体
      class CreateAlarmShieldResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 屏蔽规则ID。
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

      # CreateApiKey请求参数结构体
      class CreateApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ApiKeyName: <p>API Key名称，可选，最长128字符</p>
        # @type ApiKeyName: String

        attr_accessor :ApplicationId, :ApiKeyName

        def initialize(applicationid=nil, apikeyname=nil)
          @ApplicationId = applicationid
          @ApiKeyName = apikeyname
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApiKeyName = params['ApiKeyName']
        end
      end

      # CreateApiKey返回参数结构体
      class CreateApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param ApiKey: <p>创建的API Key值</p>
        # @type ApiKey: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKey, :RequestId

        def initialize(apikey=nil, requestid=nil)
          @ApiKey = apikey
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKey = params['ApiKey']
          @RequestId = params['RequestId']
        end
      end

      # CreateCLSDeliverTask请求参数结构体
      class CreateCLSDeliverTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskName: <p>任务名称</p><p>参数格式：<code>^[a-zA-Z0-9_-]{1,64}$</code></p>
        # @type TaskName: String
        # @param SourceTopicConfig: <p>源主题信息</p>
        # @type SourceTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.SourceTopicConfig`
        # @param TargetTopicConfig: <p>目标主题信息</p>
        # @type TargetTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.TargetTopicConfig`
        # @param DeliverRule: <p>投递规则</p>
        # @type DeliverRule: :class:`Tencentcloud::Cls.v20201016.models.DeliverRule`
        # @param Compliance: <p>合规承诺。</p><p>枚举值：</p><ul><li>1： 同意数据跨域传输条款</li></ul>
        # @type Compliance: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。</p><p>枚举值：</p><ul><li>1： 关闭</li><li>2： 开启</li></ul><p>默认值：2</p>
        # @type HasServicesLog: Integer
        # @param AppendFieldConfig: <p>日志附加信息配置</p>
        # @type AppendFieldConfig: :class:`Tencentcloud::Cls.v20201016.models.AppendFieldConfigInfo`

        attr_accessor :TaskName, :SourceTopicConfig, :TargetTopicConfig, :DeliverRule, :Compliance, :HasServicesLog, :AppendFieldConfig

        def initialize(taskname=nil, sourcetopicconfig=nil, targettopicconfig=nil, deliverrule=nil, compliance=nil, hasserviceslog=nil, appendfieldconfig=nil)
          @TaskName = taskname
          @SourceTopicConfig = sourcetopicconfig
          @TargetTopicConfig = targettopicconfig
          @DeliverRule = deliverrule
          @Compliance = compliance
          @HasServicesLog = hasserviceslog
          @AppendFieldConfig = appendfieldconfig
        end

        def deserialize(params)
          @TaskName = params['TaskName']
          unless params['SourceTopicConfig'].nil?
            @SourceTopicConfig = SourceTopicConfig.new
            @SourceTopicConfig.deserialize(params['SourceTopicConfig'])
          end
          unless params['TargetTopicConfig'].nil?
            @TargetTopicConfig = TargetTopicConfig.new
            @TargetTopicConfig.deserialize(params['TargetTopicConfig'])
          end
          unless params['DeliverRule'].nil?
            @DeliverRule = DeliverRule.new
            @DeliverRule.deserialize(params['DeliverRule'])
          end
          @Compliance = params['Compliance']
          @HasServicesLog = params['HasServicesLog']
          unless params['AppendFieldConfig'].nil?
            @AppendFieldConfig = AppendFieldConfigInfo.new
            @AppendFieldConfig.deserialize(params['AppendFieldConfig'])
          end
        end
      end

      # CreateCLSDeliverTask返回参数结构体
      class CreateCLSDeliverTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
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

      # CreateCloudProductLogCollection请求参数结构体
      class CreateCloudProductLogCollectionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p><ul><li>通过各个接入云产品官方文档获取</li></ul>
        # @type InstanceId: String
        # @param AssumerName: <p>云产品标识。支持以下产品</p><ul><li>APIS</li><li>BH</li><li>CDB</li><li>CDS</li><li>CFS</li><li>CLB</li><li>CSIP</li><li>CWP</li><li>DCDB</li><li>DNSPod</li><li>EMR</li><li>HTTPDNS</li><li>KHL</li><li>llmsgw</li><li>MariaDB</li><li>MDP</li><li>MongoDB</li><li>PostgreSQL</li><li>TCSS</li><li>TDSQL-C</li><li>TDStore</li><li>TencentDB-Redis</li><li>TEO</li><li>TokenHub</li><li>TSE</li></ul>
        # @type AssumerName: String
        # @param LogType: <p>各云产品支持的日志类型如下：</p><table><thead><tr><th>assumer_name</th><th>支持的 log_type</th></tr></thead><tbody><tr><td>APIS</td><td>APIS-ACCESS</td></tr><tr><td>BH</td><td>BH-COMMANDLOG, BH-FILELOG</td></tr><tr><td>CDB</td><td>CDB-AUDIT</td></tr><tr><td>CDS</td><td>CDS-AUDIT, CDS-RISK</td></tr><tr><td>CFS</td><td>CFS-AUDIT</td></tr><tr><td>CLB</td><td>CMR-SPEND</td></tr><tr><td>CSIP</td><td>CSIP</td></tr><tr><td>CWP</td><td>CWP</td></tr><tr><td>DCDB</td><td>DCDB-AUDIT, DCDB-ERROR, DCDB-SLOW</td></tr><tr><td>DNSPod</td><td>DNSPod-RESOLVELOG</td></tr><tr><td>EMR</td><td>EMR-OPERATION</td></tr><tr><td>HTTPDNS</td><td>HTTPDNS-RESOLVELOG</td></tr><tr><td>MariaDB</td><td>MariaDB-AUDIT, MariaDB-ERROR, MariaDB-SLOW</td></tr><tr><td>MDP</td><td>MDP-SSAI</td></tr><tr><td>MongoDB</td><td>MongoDB-AUDIT, MongoDB-ErrorLog, MongoDB-OperationLog, MongoDB-SlowLog</td></tr><tr><td>PostgreSQL</td><td>PostgreSQL-AUDIT, PostgreSQL-ERROR, PostgreSQL-SLOW</td></tr><tr><td>TCSS</td><td>TCSS</td></tr><tr><td>TDSQL-C</td><td>TDSQL-C-AUDIT</td></tr><tr><td>TDStore</td><td>TDMYSQL-SLOW</td></tr><tr><td>TencentDB-Redis</td><td>Redis-AUDIT, Redis-ERROR, Redis-SLOW</td></tr><tr><td>TEO</td><td>TEO-INEFERENCE</td></tr><tr><td>llmsgw</td><td>llmsgw-mcp-security-alarm</td></tr></tbody></table>
        # @type LogType: String
        # @param CloudProductRegion: <p>云产品地域。不同 LogType 入参格式存在差异：</p><p><strong>格式 A：短 region 码</strong>（gz / sh / bj …）</p><ul><li>APIS 全部日志类型：如 <code>gz</code></li><li>CDB-AUDIT</li><li>TDSQL-C-AUDIT</li><li>TDMYSQL-SLOW</li><li>DCDB 全部日志类型</li><li>MariaDB 全部日志类型</li><li>PostgreSQL 全部日志类型</li><li>MongoDB-AUDIT（<strong>注意与 SlowLog/ErrorLog/OperationLog 不同</strong>）</li><li>TencentDB-Redis 全部日志类型</li><li>EMR-OPERATION</li></ul><p><strong>格式 B：长 region 码</strong>（ap-guangzhou / ap-shanghai / ap-singapore …）</p><ul><li>CDS 全部日志类型：如 <code>ap-guangzhou</code></li><li>MongoDB-SlowLog / MongoDB-ErrorLog / MongoDB-OperationLog</li><li>DNSPod-RESOLVELOG</li><li>HTTPDNS-RESOLVELOG</li><li>MDP-SSAI</li><li>CFS-AUDIT</li><li>TEO-INEFERENCE</li><li>TokenHub-ActivityLog / TokenHub-AuditLog</li><li>llmsgw-mcp-security-alarm</li><li>CSIP / TCSS / TSE / CWP / KHL 等</li></ul><p><strong>格式 C：BH 专用 Polaris 名</strong></p><ul><li>BH 全部日志类型：<code>overseas-polaris</code>（中国香港及其他海外）/ <code>fsi-polaris</code>（金融区）/ <code>general-polaris</code>（普通区）/ <code>intl-sg-prod</code>（国际站）</li></ul>
        # @type CloudProductRegion: String
        # @param ClsRegion: <p>CLS目标地域</p><ul><li>支持地域参考  <a href="https://cloud.tencent.com/document/api/614/56474#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">地域列表</a> 文档</li></ul>
        # @type ClsRegion: String
        # @param LogsetName: <p>日志集名称，未填LogsetId时必填。若日志集不存在, 将自动创建</p>
        # @type LogsetName: String
        # @param TopicName: <p>日志主题名称，在未填TopicId时必填。 若日志主题不存在，将自动创建</p>
        # @type TopicName: String
        # @param Extend: <p>日志配置扩展信息， 一般用于存储额外的日志投递配置</p>
        # @type Extend: String
        # @param LogsetId: <p>日志集id</p><ul><li>通过<a href="https://cloud.tencent.com/document/api/614/58624">获取日志集列表</a>获取日志集Id。</li></ul>
        # @type LogsetId: String
        # @param TopicId: <p>日志主题id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array
        # @param TopicConfig: <p>日志主题信息。当创建云产品投递任务并传递TopicName时，会创建具备这些属性的日志主题。</p>
        # @type TopicConfig: :class:`Tencentcloud::Cls.v20201016.models.CloudProductTopicConfig`

        attr_accessor :InstanceId, :AssumerName, :LogType, :CloudProductRegion, :ClsRegion, :LogsetName, :TopicName, :Extend, :LogsetId, :TopicId, :Tags, :TopicConfig

        def initialize(instanceid=nil, assumername=nil, logtype=nil, cloudproductregion=nil, clsregion=nil, logsetname=nil, topicname=nil, extend=nil, logsetid=nil, topicid=nil, tags=nil, topicconfig=nil)
          @InstanceId = instanceid
          @AssumerName = assumername
          @LogType = logtype
          @CloudProductRegion = cloudproductregion
          @ClsRegion = clsregion
          @LogsetName = logsetname
          @TopicName = topicname
          @Extend = extend
          @LogsetId = logsetid
          @TopicId = topicid
          @Tags = tags
          @TopicConfig = topicconfig
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AssumerName = params['AssumerName']
          @LogType = params['LogType']
          @CloudProductRegion = params['CloudProductRegion']
          @ClsRegion = params['ClsRegion']
          @LogsetName = params['LogsetName']
          @TopicName = params['TopicName']
          @Extend = params['Extend']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['TopicConfig'].nil?
            @TopicConfig = CloudProductTopicConfig.new
            @TopicConfig.deserialize(params['TopicConfig'])
          end
        end
      end

      # CreateCloudProductLogCollection返回参数结构体
      class CreateCloudProductLogCollectionResponse < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param TopicName: <p>日志主题名称</p>
        # @type TopicName: String
        # @param LogsetId: <p>日志集ID</p>
        # @type LogsetId: String
        # @param LogsetName: <p>日志集名称</p>
        # @type LogsetName: String
        # @param Status: <p>-1 创建中，1创建完成</p>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopicId, :TopicName, :LogsetId, :LogsetName, :Status, :RequestId

        def initialize(topicid=nil, topicname=nil, logsetid=nil, logsetname=nil, status=nil, requestid=nil)
          @TopicId = topicid
          @TopicName = topicname
          @LogsetId = logsetid
          @LogsetName = logsetname
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateConfigExtra请求参数结构体
      class CreateConfigExtraRequest < TencentCloud::Common::AbstractModel
        # @param Name: 采集配置规程名称，最长63个字符，只能包含小写字符、数字及分隔符（“-”），且必须以小写字符开头，数字或小写字符结尾
        # @type Name: String
        # @param TopicId: 日志主题id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Type: 日志源类型。支持 container_stdout：容器标准输出；container_file：容器文件路径；host_file：节点文件路径。
        # @type Type: String
        # @param LogType: 采集的日志类型，默认为minimalist_log。支持以下类型：
        # - json_log代表：JSON-文件日志（详见[使用 JSON 提取模式采集日志](https://cloud.tencent.com/document/product/614/17419)）；
        # - delimiter_log代表：分隔符-文件日志（详见[使用分隔符提取模式采集日志](https://cloud.tencent.com/document/product/614/17420)）；
        # - minimalist_log代表：单行全文-文件日志（详见[使用单行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17421)）；
        # - fullregex_log代表：单行完全正则-文件日志（详见[使用单行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52365)）；
        # - multiline_log代表：多行全文-文件日志（详见[使用多行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17422)）；
        # - multiline_fullregex_log代表：多行完全正则-文件日志（详见[使用多行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52366)）；
        # - user_define_log代表：组合解析（适用于多格式嵌套的日志，详见[使用组合解析提取模式采集日志](https://cloud.tencent.com/document/product/614/61310)）。
        # @type LogType: String
        # @param ConfigFlag: 采集配置标记。
        # - 目前只支持label_k8s，用于标记自建k8s集群使用的采集配置
        # @type ConfigFlag: String
        # @param LogsetId: 日志集id
        # - 通过[获取日志集列表](https://cloud.tencent.com/document/api/614/58624)获取日志集Id。
        # @type LogsetId: String
        # @param LogsetName: 日志集名称
        # - 通过[获取日志集列表](https://cloud.tencent.com/document/api/614/58624)获取日志集名称。
        # @type LogsetName: String
        # @param TopicName: 日志主题名称
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题名称。
        # @type TopicName: String
        # @param HostFile: 自建k8s-节点文件配置信息,包括文件路径、名称及元数据相关信息。

        # - 详细参考 [HostFileInfo](https://cloud.tencent.com/document/api/614/56471#HostFileInfo) 信息。
        # @type HostFile: :class:`Tencentcloud::Cls.v20201016.models.HostFileInfo`
        # @param ContainerFile: 容器文件路径类型配置。
        # @type ContainerFile: :class:`Tencentcloud::Cls.v20201016.models.ContainerFileInfo`
        # @param ContainerStdout: 自建k8s-容器标准输出信息，包括容器、命名空间等。

        # - 详细参考 [ContainerStdoutInfo](https://cloud.tencent.com/document/api/614/56471#ContainerStdoutInfo) 信息。
        # @type ContainerStdout: :class:`Tencentcloud::Cls.v20201016.models.ContainerStdoutInfo`
        # @param LogFormat: 日志格式化方式，用于容器采集场景。
        # - stdout-docker-json：用于docker容器采集场景
        # - stdout-containerd：用于containerd容器采集场景
        # @type LogFormat: String
        # @param ExtractRule: 提取规则，如果设置了ExtractRule，则必须设置LogType
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: 采集黑名单路径列表
        # @type ExcludePaths: Array
        # @param UserDefineRule: 组合解析采集规则，用于复杂场景下的日志采集。
        # - 取值参考：[使用组合解析提取模式采集日志
        # ](https://cloud.tencent.com/document/product/614/61310)
        # @type UserDefineRule: String
        # @param GroupId: 绑定的机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # - GroupId 与 GroupIds 选择其一即可，不可同时为空。
        # @type GroupId: String
        # @param GroupIds: 绑定的机器组ID列表
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id信息。
        # - GroupId 与 GroupIds 选择其一即可，不可同时为空。
        # @type GroupIds: Array
        # @param CollectInfos: 采集相关配置信息。详细参考 [CollectInfo](https://cloud.tencent.com/document/api/614/56471#CollectInfo) 信息。
        # @type CollectInfos: Array
        # @param AdvancedConfig: 高级采集配置。 Json字符串， Key/Value定义为如下：
        # - ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时
        # - ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数
        # - ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false
        # - ClsAgentDefault(自定义默认值，无特殊含义，用于清空其他选项)，建议取值0
        # @type AdvancedConfig: String

        attr_accessor :Name, :TopicId, :Type, :LogType, :ConfigFlag, :LogsetId, :LogsetName, :TopicName, :HostFile, :ContainerFile, :ContainerStdout, :LogFormat, :ExtractRule, :ExcludePaths, :UserDefineRule, :GroupId, :GroupIds, :CollectInfos, :AdvancedConfig
        extend Gem::Deprecate
        deprecate :LogFormat, :none, 2026, 12
        deprecate :LogFormat=, :none, 2026, 12

        def initialize(name=nil, topicid=nil, type=nil, logtype=nil, configflag=nil, logsetid=nil, logsetname=nil, topicname=nil, hostfile=nil, containerfile=nil, containerstdout=nil, logformat=nil, extractrule=nil, excludepaths=nil, userdefinerule=nil, groupid=nil, groupids=nil, collectinfos=nil, advancedconfig=nil)
          @Name = name
          @TopicId = topicid
          @Type = type
          @LogType = logtype
          @ConfigFlag = configflag
          @LogsetId = logsetid
          @LogsetName = logsetname
          @TopicName = topicname
          @HostFile = hostfile
          @ContainerFile = containerfile
          @ContainerStdout = containerstdout
          @LogFormat = logformat
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @UserDefineRule = userdefinerule
          @GroupId = groupid
          @GroupIds = groupids
          @CollectInfos = collectinfos
          @AdvancedConfig = advancedconfig
        end

        def deserialize(params)
          @Name = params['Name']
          @TopicId = params['TopicId']
          @Type = params['Type']
          @LogType = params['LogType']
          @ConfigFlag = params['ConfigFlag']
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @TopicName = params['TopicName']
          unless params['HostFile'].nil?
            @HostFile = HostFileInfo.new
            @HostFile.deserialize(params['HostFile'])
          end
          unless params['ContainerFile'].nil?
            @ContainerFile = ContainerFileInfo.new
            @ContainerFile.deserialize(params['ContainerFile'])
          end
          unless params['ContainerStdout'].nil?
            @ContainerStdout = ContainerStdoutInfo.new
            @ContainerStdout.deserialize(params['ContainerStdout'])
          end
          @LogFormat = params['LogFormat']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @UserDefineRule = params['UserDefineRule']
          @GroupId = params['GroupId']
          @GroupIds = params['GroupIds']
          unless params['CollectInfos'].nil?
            @CollectInfos = []
            params['CollectInfos'].each do |i|
              collectinfo_tmp = CollectInfo.new
              collectinfo_tmp.deserialize(i)
              @CollectInfos << collectinfo_tmp
            end
          end
          @AdvancedConfig = params['AdvancedConfig']
        end
      end

      # CreateConfigExtra返回参数结构体
      class CreateConfigExtraResponse < TencentCloud::Common::AbstractModel
        # @param ConfigExtraId: 采集配置扩展信息ID
        # @type ConfigExtraId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigExtraId, :RequestId

        def initialize(configextraid=nil, requestid=nil)
          @ConfigExtraId = configextraid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConfigExtraId = params['ConfigExtraId']
          @RequestId = params['RequestId']
        end
      end

      # CreateConfig请求参数结构体
      class CreateConfigRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>采集配置名称- 名称中不得包含特殊字符&quot;|&quot;</p><p>名称最长255字符，超过截断</p>
        # @type Name: String
        # @param Output: <p>采集配置所属日志主题ID即TopicId</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type Output: String
        # @param Path: <p>日志采集路径，包含文件名，支持多个路径，多个路径之间英文逗号分隔，文件采集情况下必填</p>
        # @type Path: String
        # @param LogType: <p>采集的日志类型，默认为minimalist_log。支持以下类型：</p><ul><li>json_log代表：JSON-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17419">使用 JSON 提取模式采集日志</a>）；</li><li>delimiter_log代表：分隔符-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17420">使用分隔符提取模式采集日志</a>）；</li><li>minimalist_log代表：单行全文-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17421">使用单行全文提取模式采集日志</a>）；</li><li>fullregex_log代表：单行完全正则-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/52365">使用单行-完全正则提取模式采集日志</a>）；</li><li>multiline_log代表：多行全文-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17422">使用多行全文提取模式采集日志</a>）；</li><li>multiline_fullregex_log代表：多行完全正则-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/52366">使用多行-完全正则提取模式采集日志</a>）；</li><li>user_define_log代表：组合解析（适用于多格式嵌套的日志，详见<a href="https://cloud.tencent.com/document/product/614/61310">使用组合解析提取模式采集日志</a>）；</li><li>service_syslog代表：syslog 采集（详见<a href="https://cloud.tencent.com/document/product/614/81454">采集 Syslog</a>）；</li><li>windows_event_log代表：Windows事件日志（详见<a href="https://cloud.tencent.com/document/product/614/96678">采集 Windows 事件日志</a>）。</li><li>journal_log代表：journal日志采集</li></ul>
        # @type LogType: String
        # @param ExtractRule: <p>提取规则，如果设置了ExtractRule，则必须设置LogType</p>
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: <p>采集黑名单路径列表</p>
        # @type ExcludePaths: Array
        # @param UserDefineRule: <p>用户自定义采集规则，Json格式序列化的字符串。当LogType为user_define_log时，必填。</p>
        # @type UserDefineRule: String
        # @param AdvancedConfig: <p>高级采集配置。 Json字符串， Key/Value定义为如下：</p><ul><li>ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时</li><li>ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数</li><li>ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false<br>样例：<br><code>{\&quot;ClsAgentFileTimeout\&quot;:0,\&quot;ClsAgentMaxDepth\&quot;:10,\&quot;ClsAgentParseFailMerge\&quot;:true}</code></li></ul><p>控制台默认占位值：<code>{\&quot;ClsAgentDefault\&quot;:0}</code></p>
        # @type AdvancedConfig: String
        # @param InputType: <p>日志输入类型（<span style="color:red; font-weight:bold">注：windows场景必填且仅支持file和windows_event类型</span>）</p><ul><li>file: 文件类型采集</li><li>windows_event：windows事件采集</li><li>syslog：系统日志采集</li></ul>
        # @type InputType: String

        attr_accessor :Name, :Output, :Path, :LogType, :ExtractRule, :ExcludePaths, :UserDefineRule, :AdvancedConfig, :InputType

        def initialize(name=nil, output=nil, path=nil, logtype=nil, extractrule=nil, excludepaths=nil, userdefinerule=nil, advancedconfig=nil, inputtype=nil)
          @Name = name
          @Output = output
          @Path = path
          @LogType = logtype
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @UserDefineRule = userdefinerule
          @AdvancedConfig = advancedconfig
          @InputType = inputtype
        end

        def deserialize(params)
          @Name = params['Name']
          @Output = params['Output']
          @Path = params['Path']
          @LogType = params['LogType']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @UserDefineRule = params['UserDefineRule']
          @AdvancedConfig = params['AdvancedConfig']
          @InputType = params['InputType']
        end
      end

      # CreateConfig返回参数结构体
      class CreateConfigResponse < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>采集配置ID</p>
        # @type ConfigId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigId, :RequestId

        def initialize(configid=nil, requestid=nil)
          @ConfigId = configid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsole请求参数结构体
      class CreateConsoleRequest < TencentCloud::Common::AbstractModel
        # @param AccessMode: <p>访问方式：public - 公网，internal - 内网</p>
        # @type AccessMode: Array
        # @param LoginMode: <p>登录方式</p><p>枚举值：</p><ul><li>0： 账号密码鉴权</li><li>1： 匿名登录</li><li>2： 第三方认证登录</li></ul>
        # @type LoginMode: Integer
        # @param DomainPrefix: <p>自定义域名前缀</p>
        # @type DomainPrefix: String
        # @param Accounts: <p>用户账号信息</p><p>“账号密码鉴权”登录方式必传。<br>SecretId + SecretKey 或 RoleArn需要传其中一种。</p>
        # @type Accounts: Array
        # @param AnonymousLogin: <p>匿名登录账号信息</p><p>“匿名登录”登录方式必传。<br>SecretId + SecretKey 或 RoleArn需要传其中一种。</p>
        # @type AnonymousLogin: :class:`Tencentcloud::Cls.v20201016.models.AnonymousLoginInfo`
        # @param IntranetType: <p>内网类型，默认为0</p>
        # @type IntranetType: Integer
        # @param IntranetRegion: <p>内网地域</p>
        # @type IntranetRegion: String
        # @param VpcId: <p>内网私有网络VpcId</p>
        # @type VpcId: String
        # @param SubnetId: <p>内网子网SubnetId</p>
        # @type SubnetId: String
        # @param AuthRoles: <p>Auth角色信息</p><p>“第三方认证登录”登录方式必传。<br>SecretId + SecretKey 或 RoleArn需要传其中一种。</p>
        # @type AuthRoles: Array
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的日志主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array
        # @param HideParams: <p>自定义隐藏参数</p>
        # @type HideParams: Array
        # @param AccessControlRules: <p>访问控制规则</p><p>“第三方认证登录”登录方式必传 AccessMode: internal &amp;&amp; Action: ACCEPT 规则</p>
        # @type AccessControlRules: Array
        # @param Remarks: <p>备注</p>
        # @type Remarks: String
        # @param Menus: <p>自定义显示菜单</p>
        # @type Menus: Array

        attr_accessor :AccessMode, :LoginMode, :DomainPrefix, :Accounts, :AnonymousLogin, :IntranetType, :IntranetRegion, :VpcId, :SubnetId, :AuthRoles, :Tags, :HideParams, :AccessControlRules, :Remarks, :Menus

        def initialize(accessmode=nil, loginmode=nil, domainprefix=nil, accounts=nil, anonymouslogin=nil, intranettype=nil, intranetregion=nil, vpcid=nil, subnetid=nil, authroles=nil, tags=nil, hideparams=nil, accesscontrolrules=nil, remarks=nil, menus=nil)
          @AccessMode = accessmode
          @LoginMode = loginmode
          @DomainPrefix = domainprefix
          @Accounts = accounts
          @AnonymousLogin = anonymouslogin
          @IntranetType = intranettype
          @IntranetRegion = intranetregion
          @VpcId = vpcid
          @SubnetId = subnetid
          @AuthRoles = authroles
          @Tags = tags
          @HideParams = hideparams
          @AccessControlRules = accesscontrolrules
          @Remarks = remarks
          @Menus = menus
        end

        def deserialize(params)
          @AccessMode = params['AccessMode']
          @LoginMode = params['LoginMode']
          @DomainPrefix = params['DomainPrefix']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              consoleaccount_tmp = ConsoleAccount.new
              consoleaccount_tmp.deserialize(i)
              @Accounts << consoleaccount_tmp
            end
          end
          unless params['AnonymousLogin'].nil?
            @AnonymousLogin = AnonymousLoginInfo.new
            @AnonymousLogin.deserialize(params['AnonymousLogin'])
          end
          @IntranetType = params['IntranetType']
          @IntranetRegion = params['IntranetRegion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['AuthRoles'].nil?
            @AuthRoles = []
            params['AuthRoles'].each do |i|
              authroleinfo_tmp = AuthRoleInfo.new
              authroleinfo_tmp.deserialize(i)
              @AuthRoles << authroleinfo_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @HideParams = params['HideParams']
          unless params['AccessControlRules'].nil?
            @AccessControlRules = []
            params['AccessControlRules'].each do |i|
              accesscontrolrule_tmp = AccessControlRule.new
              accesscontrolrule_tmp.deserialize(i)
              @AccessControlRules << accesscontrolrule_tmp
            end
          end
          @Remarks = params['Remarks']
          @Menus = params['Menus']
        end
      end

      # CreateConsole返回参数结构体
      class CreateConsoleResponse < TencentCloud::Common::AbstractModel
        # @param ConsoleId: <p>DataSight控制台Id</p>
        # @type ConsoleId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsoleId, :RequestId

        def initialize(consoleid=nil, requestid=nil)
          @ConsoleId = consoleid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsoleId = params['ConsoleId']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsoleSharing请求参数结构体
      class CreateConsoleSharingRequest < TencentCloud::Common::AbstractModel
        # @param SharingConfig: 免密分享配置
        # @type SharingConfig: :class:`Tencentcloud::Cls.v20201016.models.ConsoleSharingConfig`

        attr_accessor :SharingConfig

        def initialize(sharingconfig=nil)
          @SharingConfig = sharingconfig
        end

        def deserialize(params)
          unless params['SharingConfig'].nil?
            @SharingConfig = ConsoleSharingConfig.new
            @SharingConfig.deserialize(params['SharingConfig'])
          end
        end
      end

      # CreateConsoleSharing返回参数结构体
      class CreateConsoleSharingResponse < TencentCloud::Common::AbstractModel
        # @param SharingUrl: 免密分享链接
        # @type SharingUrl: String
        # @param SharingId: 免密分享链接ID
        # @type SharingId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SharingUrl, :SharingId, :RequestId

        def initialize(sharingurl=nil, sharingid=nil, requestid=nil)
          @SharingUrl = sharingurl
          @SharingId = sharingid
          @RequestId = requestid
        end

        def deserialize(params)
          @SharingUrl = params['SharingUrl']
          @SharingId = params['SharingId']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsumerGroup请求参数结构体
      class CreateConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 创建的消费者组标识
        # 限制： 字母数字下划线，不允许数字开头，长度限制256
        # @type ConsumerGroup: String
        # @param Timeout: 消费者心跳超时时间（秒）
        # @type Timeout: Integer
        # @param Topics: 创建的消费者组包含的日志主题列表
        # @type Topics: Array
        # @param LogsetId: 日志集Id（日志主题所属的日志集）
        # @type LogsetId: String

        attr_accessor :ConsumerGroup, :Timeout, :Topics, :LogsetId

        def initialize(consumergroup=nil, timeout=nil, topics=nil, logsetid=nil)
          @ConsumerGroup = consumergroup
          @Timeout = timeout
          @Topics = topics
          @LogsetId = logsetid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @Timeout = params['Timeout']
          @Topics = params['Topics']
          @LogsetId = params['LogsetId']
        end
      end

      # CreateConsumerGroup返回参数结构体
      class CreateConsumerGroupResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 消费组标识
        # @type ConsumerGroup: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerGroup, :RequestId

        def initialize(consumergroup=nil, requestid=nil)
          @ConsumerGroup = consumergroup
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsumer请求参数结构体
      class CreateConsumerRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>投递任务绑定的日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param NeedContent: <p>是否投递日志的元数据信息，默认为 true。<br>当NeedContent为true时：字段Content有效。<br>当NeedContent为false时：字段Content无效。</p>
        # @type NeedContent: Boolean
        # @param Content: <p>如果需要投递元数据信息，元数据信息的描述</p>
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ConsumerContent`
        # @param Ckafka: <p>CKafka的描述</p>
        # @type Ckafka: :class:`Tencentcloud::Cls.v20201016.models.Ckafka`
        # @param Compression: <p>投递时压缩方式，取值0，2，3。[0：NONE；2：SNAPPY；3：LZ4]</p>
        # @type Compression: Integer
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param AdvancedConfig: <p>高级配置项</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Cls.v20201016.models.AdvancedConsumerConfiguration`
        # @param DSLFilter: <p>日志预过滤-数据写入 ckafka 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :NeedContent, :Content, :Ckafka, :Compression, :RoleArn, :ExternalId, :AdvancedConfig, :DSLFilter

        def initialize(topicid=nil, needcontent=nil, content=nil, ckafka=nil, compression=nil, rolearn=nil, externalid=nil, advancedconfig=nil, dslfilter=nil)
          @TopicId = topicid
          @NeedContent = needcontent
          @Content = content
          @Ckafka = ckafka
          @Compression = compression
          @RoleArn = rolearn
          @ExternalId = externalid
          @AdvancedConfig = advancedconfig
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @NeedContent = params['NeedContent']
          unless params['Content'].nil?
            @Content = ConsumerContent.new
            @Content.deserialize(params['Content'])
          end
          unless params['Ckafka'].nil?
            @Ckafka = Ckafka.new
            @Ckafka.deserialize(params['Ckafka'])
          end
          @Compression = params['Compression']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AdvancedConsumerConfiguration.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # CreateConsumer返回参数结构体
      class CreateConsumerResponse < TencentCloud::Common::AbstractModel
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

      # CreateCosRecharge请求参数结构体
      class CreateCosRechargeRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。

        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param LogsetId: 日志集Id。

        # - 通过[获取日志集列表](https://cloud.tencent.com/document/product/614/58624)获取日志集Id。
        # @type LogsetId: String
        # @param Name: COS导入任务名称,最大支持128个字节。
        # @type Name: String
        # @param Bucket: COS存储桶，详见产品支持的[存储桶命名规范](https://cloud.tencent.com/document/product/436/13312)。

        # - 通过[GET Service（List Buckets）](https://cloud.tencent.com/document/product/436/8291)获取COS存储桶。
        # @type Bucket: String
        # @param BucketRegion: COS存储桶所在地域，详见产品支持的[地域列表](https://cloud.tencent.com/document/product/436/6224)。
        # @type BucketRegion: String
        # @param LogType: 采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文；
        # 默认为minimalist_log
        # @type LogType: String
        # @param Prefix: COS文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。
        # @type Prefix: String
        # @param Compress: supported: "", "gzip", "lzop", "snappy"。默认空，不压缩。
        # @type Compress: String
        # @param ExtractRuleInfo: 提取规则，如果设置了ExtractRule，则必须设置LogType
        # @type ExtractRuleInfo: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param TaskType: COS导入任务类型。1：一次性导入任务；2：持续性导入任务。默认为1：一次性导入任务
        # @type TaskType: Integer
        # @param Metadata: 元数据。
        # @type Metadata: Array

        attr_accessor :TopicId, :LogsetId, :Name, :Bucket, :BucketRegion, :LogType, :Prefix, :Compress, :ExtractRuleInfo, :TaskType, :Metadata

        def initialize(topicid=nil, logsetid=nil, name=nil, bucket=nil, bucketregion=nil, logtype=nil, prefix=nil, compress=nil, extractruleinfo=nil, tasktype=nil, metadata=nil)
          @TopicId = topicid
          @LogsetId = logsetid
          @Name = name
          @Bucket = bucket
          @BucketRegion = bucketregion
          @LogType = logtype
          @Prefix = prefix
          @Compress = compress
          @ExtractRuleInfo = extractruleinfo
          @TaskType = tasktype
          @Metadata = metadata
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @BucketRegion = params['BucketRegion']
          @LogType = params['LogType']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
          unless params['ExtractRuleInfo'].nil?
            @ExtractRuleInfo = ExtractRuleInfo.new
            @ExtractRuleInfo.deserialize(params['ExtractRuleInfo'])
          end
          @TaskType = params['TaskType']
          @Metadata = params['Metadata']
        end
      end

      # CreateCosRecharge返回参数结构体
      class CreateCosRechargeResponse < TencentCloud::Common::AbstractModel
        # @param Id: COS导入任务id
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateDashboard请求参数结构体
      class CreateDashboardRequest < TencentCloud::Common::AbstractModel
        # @param DashboardName: 仪表盘名称
        # @type DashboardName: String
        # @param Data: 仪表盘配置数据
        # @type Data: String
        # @param Tags: 标签描述列表，通过指定该参数可以同时绑定标签到相应的日志主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。
        # @type Tags: Array

        attr_accessor :DashboardName, :Data, :Tags

        def initialize(dashboardname=nil, data=nil, tags=nil)
          @DashboardName = dashboardname
          @Data = data
          @Tags = tags
        end

        def deserialize(params)
          @DashboardName = params['DashboardName']
          @Data = params['Data']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateDashboard返回参数结构体
      class CreateDashboardResponse < TencentCloud::Common::AbstractModel
        # @param DashboardId: 仪表盘id
        # @type DashboardId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DashboardId, :RequestId

        def initialize(dashboardid=nil, requestid=nil)
          @DashboardId = dashboardid
          @RequestId = requestid
        end

        def deserialize(params)
          @DashboardId = params['DashboardId']
          @RequestId = params['RequestId']
        end
      end

      # CreateDashboardSubscribe请求参数结构体
      class CreateDashboardSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param Name: 仪表盘订阅名称。
        # 输入限制：
        # - 不能为空
        # - 长度不能超过128字节
        # - 不能包含字符'|'
        # @type Name: String
        # @param DashboardId: 仪表盘Id。
        # - 通过[获取仪表盘](https://cloud.tencent.com/document/product/614/95636)获取仪表盘Id。
        # @type DashboardId: String
        # @param Cron: 订阅时间cron表达式，格式为：{秒数} {分钟} {小时} {日期} {月份} {星期}；（有效数据为：{分钟} {小时} {日期} {月份} {星期}）。
        # - {秒数} 取值范围： 0 ~ 59
        # - {分钟} 取值范围： 0 ~ 59
        # - {小时} 取值范围： 0 ~ 23
        # - {日期} 取值范围： 1 ~ 31 AND (dayOfMonth最后一天： L)
        # - {月份} 取值范围： 1 ~ 12
        # - {星期} 取值范围： 0 ~ 6 【0:星期日， 6星期六】
        # @type Cron: String
        # @param SubscribeData: 仪表盘订阅数据。
        # @type SubscribeData: :class:`Tencentcloud::Cls.v20201016.models.DashboardSubscribeData`

        attr_accessor :Name, :DashboardId, :Cron, :SubscribeData

        def initialize(name=nil, dashboardid=nil, cron=nil, subscribedata=nil)
          @Name = name
          @DashboardId = dashboardid
          @Cron = cron
          @SubscribeData = subscribedata
        end

        def deserialize(params)
          @Name = params['Name']
          @DashboardId = params['DashboardId']
          @Cron = params['Cron']
          unless params['SubscribeData'].nil?
            @SubscribeData = DashboardSubscribeData.new
            @SubscribeData.deserialize(params['SubscribeData'])
          end
        end
      end

      # CreateDashboardSubscribe返回参数结构体
      class CreateDashboardSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # CreateDataTransform请求参数结构体
      class CreateDataTransformRequest < TencentCloud::Common::AbstractModel
        # @param FuncType: 任务类型. 1: 指定主题；2:动态创建。详情请参考[创建加工任务文档](https://cloud.tencent.com/document/product/614/63940)。
        # @type FuncType: Integer
        # @param SrcTopicId: 日志主题ID
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type SrcTopicId: String
        # @param Name: 加工任务名称
        # 名称限制
        # - 不能为空字符串
        # - 不能包含字符'|'
        # - 最长128 个字符
        # @type Name: String
        # @param EtlContent: 加工语句。 当FuncType为2时，EtlContent必须使用[log_auto_output](https://cloud.tencent.com/document/product/614/70733#b3c58797-4825-4807-bef4-68106e25024f)

        # 其他参考文档：

        # - [创建加工任务](https://cloud.tencent.com/document/product/614/63940)
        # -  [函数总览](https://cloud.tencent.com/document/product/614/70395)
        # @type EtlContent: String
        # @param TaskType: 加工类型。
        # 1：使用源日志主题中的随机数据，进行加工预览；2：使用用户自定义测试数据，进行加工预览；3：创建真实加工任务。
        # @type TaskType: Integer
        # @param DstResources: 加工任务目标topic_id以及别名,当FuncType=1时，该参数必填，当FuncType=2时，无需填写。
        # 目标topic_id，通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # 别名限制 1.不能为空字符串，2. 不能包含字符'|'。
        # @type DstResources: Array
        # @param EnableFlag: 任务启动状态.   默认为1:开启,  2:关闭
        # @type EnableFlag: Integer
        # @param PreviewLogStatistics: 用于预览加工结果的测试数据
        # 目标日志主题ID通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type PreviewLogStatistics: Array
        # @param BackupGiveUpData: 当FuncType为2时，动态创建的日志集、日志主题的个数超出产品规格限制是否丢弃数据， 默认为false。

        # false：创建兜底日志集、日志主题并将日志写入兜底主题；
        # true：丢弃日志数据。
        # @type BackupGiveUpData: Boolean
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。
        # @type HasServicesLog: Integer
        # @param DataTransformType: 数据加工类型。0：标准加工任务； 1：前置加工任务。前置加工任务将采集的日志处理完成后，再写入日志主题。
        # @type DataTransformType: Integer
        # @param KeepFailureLog: 保留失败日志状态，1:不保留(默认)，2:保留。
        # @type KeepFailureLog: Integer
        # @param FailureLogKey: 失败日志的字段名称
        # @type FailureLogKey: String
        # @param ProcessFromTimestamp: 指定加工数据的开始时间, 秒级时间戳。
        #  - 日志主题生命周期内的任意时间范围，如果超出了生命周期,只处理生命周期内有数据的部分。
        # @type ProcessFromTimestamp: Integer
        # @param ProcessToTimestamp: 指定加工数据的结束时间，秒级时间戳。

        # -  不可指定未来的时间
        # -  不填则表示持续执行
        # @type ProcessToTimestamp: Integer
        # @param TaskId: 对已经创建的并且使用了关联外部数据库能力的任务预览（TaskType 为 1 或 2）时，该值必传
        # 数据加工任务ID- 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务Id。
        # @type TaskId: String
        # @param DataTransformSqlDataSources: 关联的数据源信息
        # @type DataTransformSqlDataSources: Array
        # @param EnvInfos: 设置的环境变量
        # @type EnvInfos: Array

        attr_accessor :FuncType, :SrcTopicId, :Name, :EtlContent, :TaskType, :DstResources, :EnableFlag, :PreviewLogStatistics, :BackupGiveUpData, :HasServicesLog, :DataTransformType, :KeepFailureLog, :FailureLogKey, :ProcessFromTimestamp, :ProcessToTimestamp, :TaskId, :DataTransformSqlDataSources, :EnvInfos

        def initialize(functype=nil, srctopicid=nil, name=nil, etlcontent=nil, tasktype=nil, dstresources=nil, enableflag=nil, previewlogstatistics=nil, backupgiveupdata=nil, hasserviceslog=nil, datatransformtype=nil, keepfailurelog=nil, failurelogkey=nil, processfromtimestamp=nil, processtotimestamp=nil, taskid=nil, datatransformsqldatasources=nil, envinfos=nil)
          @FuncType = functype
          @SrcTopicId = srctopicid
          @Name = name
          @EtlContent = etlcontent
          @TaskType = tasktype
          @DstResources = dstresources
          @EnableFlag = enableflag
          @PreviewLogStatistics = previewlogstatistics
          @BackupGiveUpData = backupgiveupdata
          @HasServicesLog = hasserviceslog
          @DataTransformType = datatransformtype
          @KeepFailureLog = keepfailurelog
          @FailureLogKey = failurelogkey
          @ProcessFromTimestamp = processfromtimestamp
          @ProcessToTimestamp = processtotimestamp
          @TaskId = taskid
          @DataTransformSqlDataSources = datatransformsqldatasources
          @EnvInfos = envinfos
        end

        def deserialize(params)
          @FuncType = params['FuncType']
          @SrcTopicId = params['SrcTopicId']
          @Name = params['Name']
          @EtlContent = params['EtlContent']
          @TaskType = params['TaskType']
          unless params['DstResources'].nil?
            @DstResources = []
            params['DstResources'].each do |i|
              datatransformresouceinfo_tmp = DataTransformResouceInfo.new
              datatransformresouceinfo_tmp.deserialize(i)
              @DstResources << datatransformresouceinfo_tmp
            end
          end
          @EnableFlag = params['EnableFlag']
          unless params['PreviewLogStatistics'].nil?
            @PreviewLogStatistics = []
            params['PreviewLogStatistics'].each do |i|
              previewlogstatistic_tmp = PreviewLogStatistic.new
              previewlogstatistic_tmp.deserialize(i)
              @PreviewLogStatistics << previewlogstatistic_tmp
            end
          end
          @BackupGiveUpData = params['BackupGiveUpData']
          @HasServicesLog = params['HasServicesLog']
          @DataTransformType = params['DataTransformType']
          @KeepFailureLog = params['KeepFailureLog']
          @FailureLogKey = params['FailureLogKey']
          @ProcessFromTimestamp = params['ProcessFromTimestamp']
          @ProcessToTimestamp = params['ProcessToTimestamp']
          @TaskId = params['TaskId']
          unless params['DataTransformSqlDataSources'].nil?
            @DataTransformSqlDataSources = []
            params['DataTransformSqlDataSources'].each do |i|
              datatransformsqldatasource_tmp = DataTransformSqlDataSource.new
              datatransformsqldatasource_tmp.deserialize(i)
              @DataTransformSqlDataSources << datatransformsqldatasource_tmp
            end
          end
          unless params['EnvInfos'].nil?
            @EnvInfos = []
            params['EnvInfos'].each do |i|
              envinfo_tmp = EnvInfo.new
              envinfo_tmp.deserialize(i)
              @EnvInfos << envinfo_tmp
            end
          end
        end
      end

      # CreateDataTransform返回参数结构体
      class CreateDataTransformResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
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

      # CreateDeliverCloudFunction请求参数结构体
      class CreateDeliverCloudFunctionRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 投递规则属于的TopicId。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param FunctionName: 投递的云函数名字。仅支持[事件函数](https://cloud.tencent.com/document/product/583/9694#scf-.E4.BA.8B.E4.BB.B6.E5.87.BD.E6.95.B0) （[函数类型选型](https://cloud.tencent.com/document/product/583/73483)）
        # 通过 [获取函数列表](https://cloud.tencent.com/document/product/583/18582) 获取函数信息。
        # @type FunctionName: String
        # @param Namespace: 命名空间。参考 [命名空间管理](https://cloud.tencent.com/document/product/583/35913)
        # - 通过 [列出命名空间列表](https://cloud.tencent.com/document/product/583/37158) 获取Name。
        # @type Namespace: String
        # @param Qualifier: 函数版本。
        # - 通过 [查询函数版本 ](https://cloud.tencent.com/document/product/583/37162) 获取函数版本。
        # @type Qualifier: String
        # @param Timeout: 投递最长等待时间，单位：秒。 默认：60
        # @type Timeout: Integer
        # @param MaxMsgNum: 投递最大消息数。默认为100。支持范围[1,10000]
        # @type MaxMsgNum: Integer

        attr_accessor :TopicId, :FunctionName, :Namespace, :Qualifier, :Timeout, :MaxMsgNum

        def initialize(topicid=nil, functionname=nil, namespace=nil, qualifier=nil, timeout=nil, maxmsgnum=nil)
          @TopicId = topicid
          @FunctionName = functionname
          @Namespace = namespace
          @Qualifier = qualifier
          @Timeout = timeout
          @MaxMsgNum = maxmsgnum
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @FunctionName = params['FunctionName']
          @Namespace = params['Namespace']
          @Qualifier = params['Qualifier']
          @Timeout = params['Timeout']
          @MaxMsgNum = params['MaxMsgNum']
        end
      end

      # CreateDeliverCloudFunction返回参数结构体
      class CreateDeliverCloudFunctionResponse < TencentCloud::Common::AbstractModel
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

      # CreateDlcDeliver请求参数结构体
      class CreateDlcDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>名称：长度不超过64字符，以字母开头，接受0-9,a-z,A-Z, _,-,中文字符。</p>
        # @type Name: String
        # @param DeliverType: <p>投递类型。0:批投递,1:实时投递</p>
        # @type DeliverType: Integer
        # @param StartTime: <p>投递时间范围的开始时间</p>
        # @type StartTime: Integer
        # @param DlcInfo: <p>dlc配置信息</p>
        # @type DlcInfo: :class:`Tencentcloud::Cls.v20201016.models.DlcInfo`
        # @param MaxSize: <p>投递文件大小,单位MB。 DeliverType=0时必填，范围 5&lt;= MaxSize &lt;= 256。</p>
        # @type MaxSize: Integer
        # @param Interval: <p>投递间隔，单位秒。 DeliverType=0时必填，范围 300&lt;= Interval &lt;=900。</p>
        # @type Interval: Integer
        # @param EndTime: <p>投递时间范围的结束时间。 如果为空，则表示不限时。EndTime不为空时，需要大于StartTime。</p>
        # @type EndTime: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。1关闭，2开启。默认开启</p>
        # @type HasServicesLog: Integer
        # @param AutoCreateField: <p>自动创建dlc字段</p><p>默认值：false</p><p>当您的日志中有新增字段时，系统自动将其投递至DLC</p>
        # @type AutoCreateField: Boolean
        # @param DlcFailHandle: <p>将投递失败的日志存储至DLC表</p>
        # @type DlcFailHandle: :class:`Tencentcloud::Cls.v20201016.models.DlcFailHandle`
        # @param DSLFilter: <p>日志预过滤-数据写入 Splunk 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :Name, :DeliverType, :StartTime, :DlcInfo, :MaxSize, :Interval, :EndTime, :HasServicesLog, :AutoCreateField, :DlcFailHandle, :DSLFilter

        def initialize(topicid=nil, name=nil, delivertype=nil, starttime=nil, dlcinfo=nil, maxsize=nil, interval=nil, endtime=nil, hasserviceslog=nil, autocreatefield=nil, dlcfailhandle=nil, dslfilter=nil)
          @TopicId = topicid
          @Name = name
          @DeliverType = delivertype
          @StartTime = starttime
          @DlcInfo = dlcinfo
          @MaxSize = maxsize
          @Interval = interval
          @EndTime = endtime
          @HasServicesLog = hasserviceslog
          @AutoCreateField = autocreatefield
          @DlcFailHandle = dlcfailhandle
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @DeliverType = params['DeliverType']
          @StartTime = params['StartTime']
          unless params['DlcInfo'].nil?
            @DlcInfo = DlcInfo.new
            @DlcInfo.deserialize(params['DlcInfo'])
          end
          @MaxSize = params['MaxSize']
          @Interval = params['Interval']
          @EndTime = params['EndTime']
          @HasServicesLog = params['HasServicesLog']
          @AutoCreateField = params['AutoCreateField']
          unless params['DlcFailHandle'].nil?
            @DlcFailHandle = DlcFailHandle.new
            @DlcFailHandle.deserialize(params['DlcFailHandle'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # CreateDlcDeliver返回参数结构体
      class CreateDlcDeliverResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>配置id</p>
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

      # CreateEsRecharge请求参数结构体
      class CreateEsRechargeRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param Name: 名称：长度不超过64字符。
        # @type Name: String
        # @param Index: 索引信息。不同索引可以通过英文逗号分隔，支持*通配符
        # @type Index: String
        # @param Query: es查询语句。
        # @type Query: String
        # @param EsInfo: es集群配置信息。
        # @type EsInfo: :class:`Tencentcloud::Cls.v20201016.models.EsInfo`
        # @param ImportInfo: es导入信息。
        # @type ImportInfo: :class:`Tencentcloud::Cls.v20201016.models.EsImportInfo`
        # @param TimeInfo: es导入时间字段信息。
        # @type TimeInfo: :class:`Tencentcloud::Cls.v20201016.models.EsTimeInfo`
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。默认开启。
        # @type HasServicesLog: Integer

        attr_accessor :TopicId, :Name, :Index, :Query, :EsInfo, :ImportInfo, :TimeInfo, :HasServicesLog

        def initialize(topicid=nil, name=nil, index=nil, query=nil, esinfo=nil, importinfo=nil, timeinfo=nil, hasserviceslog=nil)
          @TopicId = topicid
          @Name = name
          @Index = index
          @Query = query
          @EsInfo = esinfo
          @ImportInfo = importinfo
          @TimeInfo = timeinfo
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Index = params['Index']
          @Query = params['Query']
          unless params['EsInfo'].nil?
            @EsInfo = EsInfo.new
            @EsInfo.deserialize(params['EsInfo'])
          end
          unless params['ImportInfo'].nil?
            @ImportInfo = EsImportInfo.new
            @ImportInfo.deserialize(params['ImportInfo'])
          end
          unless params['TimeInfo'].nil?
            @TimeInfo = EsTimeInfo.new
            @TimeInfo.deserialize(params['TimeInfo'])
          end
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # CreateEsRecharge返回参数结构体
      class CreateEsRechargeResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 配置id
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

      # CreateExport请求参数结构体
      class CreateExportRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Count: <p>日志导出数量,  最大值5000万</p>
        # @type Count: Integer
        # @param Query: <p>日志导出检索语句，不支持<a href="https://cloud.tencent.com/document/product/614/44061" target="_blank">[SQL语句]</a></p>
        # @type Query: String
        # @param From: <p>日志导出起始时间，毫秒时间戳</p>
        # @type From: Integer
        # @param To: <p>日志导出结束时间，毫秒时间戳</p>
        # @type To: Integer
        # @param Order: <p>日志导出时间排序。desc，asc，默认为desc</p>
        # @type Order: String
        # @param Format: <p>日志导出数据格式。json，csv，默认为json</p>
        # @type Format: String
        # @param SyntaxRule: <p>检索语法规则，默认值为1，推荐使用1 。</p><ul><li>0：Lucene语法</li><li>1：CQL语法（CLS Query Language，日志服务专用检索语法）</li></ul><p>详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>。</p>
        # @type SyntaxRule: Integer
        # @param DerivedFields: <p>导出字段</p>
        # @type DerivedFields: Array

        attr_accessor :TopicId, :Count, :Query, :From, :To, :Order, :Format, :SyntaxRule, :DerivedFields

        def initialize(topicid=nil, count=nil, query=nil, from=nil, to=nil, order=nil, format=nil, syntaxrule=nil, derivedfields=nil)
          @TopicId = topicid
          @Count = count
          @Query = query
          @From = from
          @To = to
          @Order = order
          @Format = format
          @SyntaxRule = syntaxrule
          @DerivedFields = derivedfields
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Count = params['Count']
          @Query = params['Query']
          @From = params['From']
          @To = params['To']
          @Order = params['Order']
          @Format = params['Format']
          @SyntaxRule = params['SyntaxRule']
          @DerivedFields = params['DerivedFields']
        end
      end

      # CreateExport返回参数结构体
      class CreateExportResponse < TencentCloud::Common::AbstractModel
        # @param ExportId: <p>日志导出ID。</p>
        # @type ExportId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ExportId, :RequestId

        def initialize(exportid=nil, requestid=nil)
          @ExportId = exportid
          @RequestId = requestid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
          @RequestId = params['RequestId']
        end
      end

      # CreateHostMetricConfig请求参数结构体
      class CreateHostMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param Name: 名称。

        # - 长度不超过 64字符。
        # @type Name: String
        # @param MachineGroupIds: 机器组id列表。最多支持100个机器组。
        # @type MachineGroupIds: Array
        # @param Interval: 采集频率。单位:ms。 最小支持5000ms
        # @type Interval: Integer
        # @param HostMetricItems: 采集项。支持"cpu"，"mem"，"net"，"disk"，"system"。**目前仅支持:所有采集项都需配置**。
        # - cpu：CPU
        # - mem：内存
        # - net：网络
        # - disk：磁盘
        # - system：系统
        # @type HostMetricItems: Array

        attr_accessor :TopicId, :Name, :MachineGroupIds, :Interval, :HostMetricItems

        def initialize(topicid=nil, name=nil, machinegroupids=nil, interval=nil, hostmetricitems=nil)
          @TopicId = topicid
          @Name = name
          @MachineGroupIds = machinegroupids
          @Interval = interval
          @HostMetricItems = hostmetricitems
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @MachineGroupIds = params['MachineGroupIds']
          @Interval = params['Interval']
          unless params['HostMetricItems'].nil?
            @HostMetricItems = []
            params['HostMetricItems'].each do |i|
              hostmetricitem_tmp = HostMetricItem.new
              hostmetricitem_tmp.deserialize(i)
              @HostMetricItems << hostmetricitem_tmp
            end
          end
        end
      end

      # CreateHostMetricConfig返回参数结构体
      class CreateHostMetricConfigResponse < TencentCloud::Common::AbstractModel
        # @param ConfigId: 主机指标采集配置id
        # @type ConfigId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigId, :RequestId

        def initialize(configid=nil, requestid=nil)
          @ConfigId = configid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @RequestId = params['RequestId']
        end
      end

      # CreateIndex请求参数结构体
      class CreateIndexRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Rule: 索引规则
        # @type Rule: :class:`Tencentcloud::Cls.v20201016.models.RuleInfo`
        # @param Status: 是否生效，默认为true
        # @type Status: Boolean
        # @param IncludeInternalFields: 内置保留字段（`__FILENAME__`，`__HOSTNAME__`及`__SOURCE__`）是否包含至全文索引，默认为false，推荐设置为true
        # * false:不包含
        # * true:包含
        # @type IncludeInternalFields: Boolean
        # @param MetadataFlag: 元数据字段（前缀为`__TAG__`的字段）是否包含至全文索引，默认为0，推荐设置为1
        # * 0:仅包含开启键值索引的元数据字段
        # * 1:包含所有元数据字段
        # * 2:不包含任何元数据字段
        # @type MetadataFlag: Integer
        # @param CoverageField: 自定义日志解析异常存储字段。
        # @type CoverageField: String

        attr_accessor :TopicId, :Rule, :Status, :IncludeInternalFields, :MetadataFlag, :CoverageField

        def initialize(topicid=nil, rule=nil, status=nil, includeinternalfields=nil, metadataflag=nil, coveragefield=nil)
          @TopicId = topicid
          @Rule = rule
          @Status = status
          @IncludeInternalFields = includeinternalfields
          @MetadataFlag = metadataflag
          @CoverageField = coveragefield
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          unless params['Rule'].nil?
            @Rule = RuleInfo.new
            @Rule.deserialize(params['Rule'])
          end
          @Status = params['Status']
          @IncludeInternalFields = params['IncludeInternalFields']
          @MetadataFlag = params['MetadataFlag']
          @CoverageField = params['CoverageField']
        end
      end

      # CreateIndex返回参数结构体
      class CreateIndexResponse < TencentCloud::Common::AbstractModel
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

      # CreateKafkaRecharge请求参数结构体
      class CreateKafkaRechargeRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>导入CLS目标TopicId。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>Kafka导入配置名称</p>
        # @type Name: String
        # @param KafkaType: <p>导入Kafka类型，0: 腾讯云CKafka，1: 用户自建Kafka</p>
        # @type KafkaType: Integer
        # @param UserKafkaTopics: <p>用户需要导入的Kafka相关topic列表，多个topic之间使用半角逗号隔开</p>
        # @type UserKafkaTopics: String
        # @param Offset: <p>导入数据位置，-2:最早（默认），-1：最晚</p>
        # @type Offset: Integer
        # @param LogRechargeRule: <p>日志导入规则。</p>
        # @type LogRechargeRule: :class:`Tencentcloud::Cls.v20201016.models.LogRechargeRuleInfo`
        # @param KafkaInstance: <p>腾讯云CKafka实例ID，KafkaType为0时必填。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/597/40835">获取实例列表信息</a> 获取实例id。</li></ul>
        # @type KafkaInstance: String
        # @param ServerAddr: <p>服务地址，KafkaType为1时必填。</p>
        # @type ServerAddr: String
        # @param IsEncryptionAddr: <p>ServerAddr是否为加密连接，KafkaType为1时必填。</p>
        # @type IsEncryptionAddr: Boolean
        # @param Protocol: <p>加密访问协议。<br>KafkaType为1并且IsEncryptionAddr为true时Protocol必填。</p>
        # @type Protocol: :class:`Tencentcloud::Cls.v20201016.models.KafkaProtocolInfo`
        # @param ConsumerGroupName: <p>用户Kafka消费组名称。</p><ul><li>消费组是 Kafka 提供的可扩展且具有容错性的消费者机制，一个消费组中存在多个消费者，组内的所有消费者共同消费订阅 Topic 中的消息。一个消费者可同时消费多个 Partition，但一个 Partition 只能被消费组内的一个消费者消费。</li></ul>
        # @type ConsumerGroupName: String
        # @param NetworkInfo: <p>网络信息参数</p>
        # @type NetworkInfo: :class:`Tencentcloud::Cls.v20201016.models.NetworkInfo`
        # @param UserKafkaMeta: <p>用户kafka拓展信息</p>
        # @type UserKafkaMeta: :class:`Tencentcloud::Cls.v20201016.models.UserKafkaMeta`

        attr_accessor :TopicId, :Name, :KafkaType, :UserKafkaTopics, :Offset, :LogRechargeRule, :KafkaInstance, :ServerAddr, :IsEncryptionAddr, :Protocol, :ConsumerGroupName, :NetworkInfo, :UserKafkaMeta

        def initialize(topicid=nil, name=nil, kafkatype=nil, userkafkatopics=nil, offset=nil, logrechargerule=nil, kafkainstance=nil, serveraddr=nil, isencryptionaddr=nil, protocol=nil, consumergroupname=nil, networkinfo=nil, userkafkameta=nil)
          @TopicId = topicid
          @Name = name
          @KafkaType = kafkatype
          @UserKafkaTopics = userkafkatopics
          @Offset = offset
          @LogRechargeRule = logrechargerule
          @KafkaInstance = kafkainstance
          @ServerAddr = serveraddr
          @IsEncryptionAddr = isencryptionaddr
          @Protocol = protocol
          @ConsumerGroupName = consumergroupname
          @NetworkInfo = networkinfo
          @UserKafkaMeta = userkafkameta
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @KafkaType = params['KafkaType']
          @UserKafkaTopics = params['UserKafkaTopics']
          @Offset = params['Offset']
          unless params['LogRechargeRule'].nil?
            @LogRechargeRule = LogRechargeRuleInfo.new
            @LogRechargeRule.deserialize(params['LogRechargeRule'])
          end
          @KafkaInstance = params['KafkaInstance']
          @ServerAddr = params['ServerAddr']
          @IsEncryptionAddr = params['IsEncryptionAddr']
          unless params['Protocol'].nil?
            @Protocol = KafkaProtocolInfo.new
            @Protocol.deserialize(params['Protocol'])
          end
          @ConsumerGroupName = params['ConsumerGroupName']
          unless params['NetworkInfo'].nil?
            @NetworkInfo = NetworkInfo.new
            @NetworkInfo.deserialize(params['NetworkInfo'])
          end
          unless params['UserKafkaMeta'].nil?
            @UserKafkaMeta = UserKafkaMeta.new
            @UserKafkaMeta.deserialize(params['UserKafkaMeta'])
          end
        end
      end

      # CreateKafkaRecharge返回参数结构体
      class CreateKafkaRechargeResponse < TencentCloud::Common::AbstractModel
        # @param Id: <p>Kafka导入配置ID</p>
        # @type Id: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Id, :RequestId

        def initialize(id=nil, requestid=nil)
          @Id = id
          @RequestId = requestid
        end

        def deserialize(params)
          @Id = params['Id']
          @RequestId = params['RequestId']
        end
      end

      # CreateLogset请求参数结构体
      class CreateLogsetRequest < TencentCloud::Common::AbstractModel
        # @param LogsetName: <p>日志集名字。</p><ul><li>最大支持255个字符。不支持<code>|</code>字符。</li></ul>
        # @type LogsetName: String
        # @param Tags: <p>标签描述列表。最大支持10个标签键值对，并且不能有重复的键值对</p>
        # @type Tags: Array
        # @param LogsetId: <p>日志集ID，格式为：用户自定义部分-用户APPID。未填写该参数时将自动生成ID。</p><ul><li>用户自定义部分仅支持小写字母、数字和-，且不能以-开头和结尾，长度为3至40字符。</li><li>尾部需要使用-拼接用户APPID，APPID可在https://console.cloud.tencent.com/developer页面查询。</li><li>如果指定该字段，需保证全地域唯一</li></ul>
        # @type LogsetId: String

        attr_accessor :LogsetName, :Tags, :LogsetId

        def initialize(logsetname=nil, tags=nil, logsetid=nil)
          @LogsetName = logsetname
          @Tags = tags
          @LogsetId = logsetid
        end

        def deserialize(params)
          @LogsetName = params['LogsetName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @LogsetId = params['LogsetId']
        end
      end

      # CreateLogset返回参数结构体
      class CreateLogsetResponse < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集ID</p>
        # @type LogsetId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogsetId, :RequestId

        def initialize(logsetid=nil, requestid=nil)
          @LogsetId = logsetid
          @RequestId = requestid
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @RequestId = params['RequestId']
        end
      end

      # CreateMachineGroup请求参数结构体
      class CreateMachineGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupName: 机器组名字。
        # 输入限制：
        # - 最大支持255个字符，不能为空字符串
        # - 不能包含字符'|'
        # @type GroupName: String
        # @param MachineGroupType: 创建机器组类型。取值如下：
        # - Type：ip，Values中为ip字符串列表创建机器组
        # - Type：label，Values中为标签字符串列表创建机器组
        # @type MachineGroupType: :class:`Tencentcloud::Cls.v20201016.models.MachineGroupTypeInfo`
        # @param Tags: 标签描述列表，通过指定该参数可以同时绑定标签到相应的机器组。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。
        # @type Tags: Array
        # @param AutoUpdate: 是否开启机器组自动更新。默认false
        # @type AutoUpdate: Boolean
        # @param UpdateStartTime: 升级开始时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateStartTime: String
        # @param UpdateEndTime: 升级结束时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateEndTime: String
        # @param ServiceLogging: 是否开启服务日志，用于记录因Loglistener 服务自身产生的log，开启后，会创建内部日志集cls_service_logging和日志主题loglistener_status,loglistener_alarm,loglistener_business，不产生计费。默认false
        # @type ServiceLogging: Boolean
        # @param DelayCleanupTime: 机器组中机器离线清理时间。单位：天

        # - 大于0时生效。
        # @type DelayCleanupTime: Integer
        # @param MetaTags: 机器组元数据信息列表
        # @type MetaTags: Array
        # @param OSType: 系统类型，取值如下：
        # - 0：Linux （默认值）
        # - 1：Windows
        # @type OSType: Integer

        attr_accessor :GroupName, :MachineGroupType, :Tags, :AutoUpdate, :UpdateStartTime, :UpdateEndTime, :ServiceLogging, :DelayCleanupTime, :MetaTags, :OSType

        def initialize(groupname=nil, machinegrouptype=nil, tags=nil, autoupdate=nil, updatestarttime=nil, updateendtime=nil, servicelogging=nil, delaycleanuptime=nil, metatags=nil, ostype=nil)
          @GroupName = groupname
          @MachineGroupType = machinegrouptype
          @Tags = tags
          @AutoUpdate = autoupdate
          @UpdateStartTime = updatestarttime
          @UpdateEndTime = updateendtime
          @ServiceLogging = servicelogging
          @DelayCleanupTime = delaycleanuptime
          @MetaTags = metatags
          @OSType = ostype
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          unless params['MachineGroupType'].nil?
            @MachineGroupType = MachineGroupTypeInfo.new
            @MachineGroupType.deserialize(params['MachineGroupType'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoUpdate = params['AutoUpdate']
          @UpdateStartTime = params['UpdateStartTime']
          @UpdateEndTime = params['UpdateEndTime']
          @ServiceLogging = params['ServiceLogging']
          @DelayCleanupTime = params['DelayCleanupTime']
          unless params['MetaTags'].nil?
            @MetaTags = []
            params['MetaTags'].each do |i|
              metataginfo_tmp = MetaTagInfo.new
              metataginfo_tmp.deserialize(i)
              @MetaTags << metataginfo_tmp
            end
          end
          @OSType = params['OSType']
        end
      end

      # CreateMachineGroup返回参数结构体
      class CreateMachineGroupResponse < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组ID
        # @type GroupId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :GroupId, :RequestId

        def initialize(groupid=nil, requestid=nil)
          @GroupId = groupid
          @RequestId = requestid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @RequestId = params['RequestId']
        end
      end

      # CreateMetricConfig请求参数结构体
      class CreateMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param Source: 采集配置来源。支持 ：`0`、`1`
        # - 0:自建k8s
        # - 1:TKE
        # @type Source: Integer
        # @param GroupIds: 机器组id。
        # @type GroupIds: Array
        # @param Type: 监控类型。支持 ：`0`、`1`，不支持修改
        # - 0:基础监控
        # - 1:自定义监控,
        # @type Type: Integer
        # @param Flag: 采集配置方式。支持 ：`0`、`1`，不支持修改
        # - 0:普通配置方式，Type字段只能为：``1`
        # - 1:YAML导入方式， Type 可以是：`0`或者`1`
        # @type Flag: Integer
        # @param Name: 名称：长度不超过253字符，校验格式  ` [a-z0-9]([-a-z0-9]*[a-z0-9])?(\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*`。
        # @type Name: String
        # @param Spec: 采集对象, Flag=0时生效
        # @type Spec: :class:`Tencentcloud::Cls.v20201016.models.MetricSpec`
        # @param MetricRelabels: 标签处理, Flag=0时生效
        # @type MetricRelabels: Array
        # @param MetricLabel: 自定义元数据, Flag=0时生效
        # @type MetricLabel: :class:`Tencentcloud::Cls.v20201016.models.MetricConfigLabel`
        # @param Scheme: 通信协议 http、https; Flag=0时生效
        # @type Scheme: String
        # @param ScrapeInterval: 采集频率,  Flag=0时生效
        # - 校验格式：`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`
        # - 默认：60s
        # @type ScrapeInterval: String
        # @param ScrapeTimeout: 采集超时时间， Flag=0时生效
        # - 校验格式：`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`
        # - 默认：30s
        # @type ScrapeTimeout: String
        # @param HonorLabels: Prometheus如何处理标签之间的冲突。当Flag=0时生效，支持`true`,`false`
        # - `false`:配置数据中冲突的标签重命名
        # - `true`:忽略冲突的服务器端标签
        # @type HonorLabels: Boolean
        # @param YamlSpec: 采集配置yaml格式字符串, Flag=1时必填
        # @type YamlSpec: :class:`Tencentcloud::Cls.v20201016.models.MetricYamlSpec`

        attr_accessor :TopicId, :Source, :GroupIds, :Type, :Flag, :Name, :Spec, :MetricRelabels, :MetricLabel, :Scheme, :ScrapeInterval, :ScrapeTimeout, :HonorLabels, :YamlSpec

        def initialize(topicid=nil, source=nil, groupids=nil, type=nil, flag=nil, name=nil, spec=nil, metricrelabels=nil, metriclabel=nil, scheme=nil, scrapeinterval=nil, scrapetimeout=nil, honorlabels=nil, yamlspec=nil)
          @TopicId = topicid
          @Source = source
          @GroupIds = groupids
          @Type = type
          @Flag = flag
          @Name = name
          @Spec = spec
          @MetricRelabels = metricrelabels
          @MetricLabel = metriclabel
          @Scheme = scheme
          @ScrapeInterval = scrapeinterval
          @ScrapeTimeout = scrapetimeout
          @HonorLabels = honorlabels
          @YamlSpec = yamlspec
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Source = params['Source']
          @GroupIds = params['GroupIds']
          @Type = params['Type']
          @Flag = params['Flag']
          @Name = params['Name']
          unless params['Spec'].nil?
            @Spec = MetricSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['MetricRelabels'].nil?
            @MetricRelabels = []
            params['MetricRelabels'].each do |i|
              relabeling_tmp = Relabeling.new
              relabeling_tmp.deserialize(i)
              @MetricRelabels << relabeling_tmp
            end
          end
          unless params['MetricLabel'].nil?
            @MetricLabel = MetricConfigLabel.new
            @MetricLabel.deserialize(params['MetricLabel'])
          end
          @Scheme = params['Scheme']
          @ScrapeInterval = params['ScrapeInterval']
          @ScrapeTimeout = params['ScrapeTimeout']
          @HonorLabels = params['HonorLabels']
          unless params['YamlSpec'].nil?
            @YamlSpec = MetricYamlSpec.new
            @YamlSpec.deserialize(params['YamlSpec'])
          end
        end
      end

      # CreateMetricConfig返回参数结构体
      class CreateMetricConfigResponse < TencentCloud::Common::AbstractModel
        # @param ConfigIds: 指标采集配置id列表。
        # @type ConfigIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConfigIds, :RequestId

        def initialize(configids=nil, requestid=nil)
          @ConfigIds = configids
          @RequestId = requestid
        end

        def deserialize(params)
          @ConfigIds = params['ConfigIds']
          @RequestId = params['RequestId']
        end
      end

      # CreateMetricSubscribe请求参数结构体
      class CreateMetricSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param Name: 名称：长度不超过64字符，以字母开头，接受0-9,a-z,A-Z, _,-,中文字符。
        # @type Name: String
        # @param TopicId: 日志主题id。
        # @type TopicId: String
        # @param Namespace: 云产品命名空间。
        # @type Namespace: String
        # @param Metrics: 数据库配置信息。
        # @type Metrics: Array
        # @param InstanceInfo: 实例配置配置。
        # @type InstanceInfo: :class:`Tencentcloud::Cls.v20201016.models.InstanceConfig`

        attr_accessor :Name, :TopicId, :Namespace, :Metrics, :InstanceInfo

        def initialize(name=nil, topicid=nil, namespace=nil, metrics=nil, instanceinfo=nil)
          @Name = name
          @TopicId = topicid
          @Namespace = namespace
          @Metrics = metrics
          @InstanceInfo = instanceinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @TopicId = params['TopicId']
          @Namespace = params['Namespace']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              metricconfig_tmp = MetricConfig.new
              metricconfig_tmp.deserialize(i)
              @Metrics << metricconfig_tmp
            end
          end
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceConfig.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
        end
      end

      # CreateMetricSubscribe返回参数结构体
      class CreateMetricSubscribeResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 配置id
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

      # CreateNetworkApplication请求参数结构体
      class CreateNetworkApplicationRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>网络应用名称：长度不超过64字符，名称不能重复。</p><ul><li>只能包含以下字符：<ul><li>英文字母（大小写）</li><li>数字</li><li>下划线</li><li>连字符（减号）</li><li>汉字</li></ul></li><li>至少包含一个字符</li><li>不能包含空格</li><li>不能包含其他特殊字符（如 @、#、$、% 等）</li></ul>
        # @type Name: String
        # @param LogsetId: <p>日志集ID</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/58624">获取日志集列表</a>获取日志集Id。</li></ul>
        # @type LogsetId: String
        # @param TopicName: <p>主题名称。名称限制如下：</p><ul><li>不能为空字符串</li><li>不能包含字符&#39;|&#39;</li><li>不能使用以下名称[&quot;cls_service_log&quot;,&quot;loglistener_status&quot;,&quot;loglistener_alarm&quot;,&quot;loglistener_business&quot;,&quot;cls_service_metric&quot;]</li></ul>
        # @type TopicName: String

        attr_accessor :Name, :LogsetId, :TopicName

        def initialize(name=nil, logsetid=nil, topicname=nil)
          @Name = name
          @LogsetId = logsetid
          @TopicName = topicname
        end

        def deserialize(params)
          @Name = params['Name']
          @LogsetId = params['LogsetId']
          @TopicName = params['TopicName']
        end
      end

      # CreateNetworkApplication返回参数结构体
      class CreateNetworkApplicationResponse < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: <p>网络应用id</p>
        # @type NetworkAppId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NetworkAppId, :RequestId

        def initialize(networkappid=nil, requestid=nil)
          @NetworkAppId = networkappid
          @RequestId = requestid
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
          @RequestId = params['RequestId']
        end
      end

      # CreateNoticeContent请求参数结构体
      class CreateNoticeContentRequest < TencentCloud::Common::AbstractModel
        # @param Name: 模板名称。最大支持255个字节
        # @type Name: String
        # @param Type: 模板内容语言。0：中文1：英文
        # @type Type: Integer
        # @param NoticeContents: 模板详细配置。
        # @type NoticeContents: Array

        attr_accessor :Name, :Type, :NoticeContents

        def initialize(name=nil, type=nil, noticecontents=nil)
          @Name = name
          @Type = type
          @NoticeContents = noticecontents
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          unless params['NoticeContents'].nil?
            @NoticeContents = []
            params['NoticeContents'].each do |i|
              noticecontent_tmp = NoticeContent.new
              noticecontent_tmp.deserialize(i)
              @NoticeContents << noticecontent_tmp
            end
          end
        end
      end

      # CreateNoticeContent返回参数结构体
      class CreateNoticeContentResponse < TencentCloud::Common::AbstractModel
        # @param NoticeContentId: 通知内容配置ID
        # @type NoticeContentId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NoticeContentId, :RequestId

        def initialize(noticecontentid=nil, requestid=nil)
          @NoticeContentId = noticecontentid
          @RequestId = requestid
        end

        def deserialize(params)
          @NoticeContentId = params['NoticeContentId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRebuildIndexTask请求参数结构体
      class CreateRebuildIndexTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param StartTime: 重建起始时间戳，毫秒
        # 起始时间不允许超过日志生命周期
        # @type StartTime: Integer
        # @param EndTime: 重建结束时间戳，毫秒
        # 结束时间不晚于当前时间往前推15分钟
        # 注意：建议提前使用“预估重建索引任务(EstimateRebuildIndexTask)”接口评估该时间范围重建索引涉及到的数据量及耗时，避免因数据量过大导致费用成本过高或耗时过长
        # @type EndTime: Integer

        attr_accessor :TopicId, :StartTime, :EndTime

        def initialize(topicid=nil, starttime=nil, endtime=nil)
          @TopicId = topicid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # CreateRebuildIndexTask返回参数结构体
      class CreateRebuildIndexTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: 索引重建任务ID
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

      # CreateRecordingRuleTask请求参数结构体
      class CreateRecordingRuleTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>源指标主题id</p><p>取值参考：</p><ul><li><a href="https://cloud.tencent.com/document/api/614/56454">DescribeTopics</a></li><li><a href="https://console.cloud.tencent.com/cls/metric">指标主题</a></li></ul>
        # @type TopicId: String
        # @param DstTopicId: <p>目标指标主题id，可与 TopicId 相同</p>
        # @type DstTopicId: String
        # @param Name: <p>预聚合任务名称</p><p>入参限制：仅支持字母、数字、及下划线，不允许下划线开头，小于256个字符</p>
        # @type Name: String
        # @param EnableFlag: <p>任务状态； 1:开启；2:关闭</p>
        # @type EnableFlag: Integer
        # @param ProcessStartTime: <p>任务执行开始时间 ,Unix时间戳</p><p>单位：ms</p>
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: <p>调度周期(分钟)，支持范围(0,1440]分钟。</p>
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: <p>执行延迟，建议设置为30秒，避免指标上报延迟导致预聚合任务计算结果不精确</p><p>单位：秒</p>
        # @type ProcessDelay: Integer
        # @param RecordingRuleContent: <p>执行语句(PromQL)</p>
        # @type RecordingRuleContent: String
        # @param MetricName: <p>指标名称</p>
        # @type MetricName: String
        # @param CustomMetricLabels: <p>指标自定义维度</p>
        # @type CustomMetricLabels: Array
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer

        attr_accessor :TopicId, :DstTopicId, :Name, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :RecordingRuleContent, :MetricName, :CustomMetricLabels, :HasServicesLog

        def initialize(topicid=nil, dsttopicid=nil, name=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, recordingrulecontent=nil, metricname=nil, custommetriclabels=nil, hasserviceslog=nil)
          @TopicId = topicid
          @DstTopicId = dsttopicid
          @Name = name
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @RecordingRuleContent = recordingrulecontent
          @MetricName = metricname
          @CustomMetricLabels = custommetriclabels
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @DstTopicId = params['DstTopicId']
          @Name = params['Name']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @RecordingRuleContent = params['RecordingRuleContent']
          @MetricName = params['MetricName']
          unless params['CustomMetricLabels'].nil?
            @CustomMetricLabels = []
            params['CustomMetricLabels'].each do |i|
              metriclabel_tmp = MetricLabel.new
              metriclabel_tmp.deserialize(i)
              @CustomMetricLabels << metriclabel_tmp
            end
          end
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # CreateRecordingRuleTask返回参数结构体
      class CreateRecordingRuleTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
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

      # CreateRecordingRuleYamlTask请求参数结构体
      class CreateRecordingRuleYamlTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>源指标主题id</p><p>取值参考：</p><ul><li><a href="https://cloud.tencent.com/document/api/614/56454">DescribeTopics</a></li><li><a href="https://console.cloud.tencent.com/cls/metric">指标主题</a></li></ul>
        # @type TopicId: String
        # @param DstTopicId: <p>目标指标主题id，可与 TopicId 相同</p>
        # @type DstTopicId: String
        # @param EnableFlag: <p>任务状态； 1:开启；2:关闭</p>
        # @type EnableFlag: Integer
        # @param ProcessStartTime: <p>任务执行开始时间 ,Unix时间戳</p><p>单位：ms</p>
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: <p>调度周期(分钟)，支持范围(0,1440]分钟。</p><p>单位：分钟</p><p>也可在YAML中使用 interval: duration 为每个group单独设置执行间隔</p>
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: <p>执行延迟，建议设置为30秒，避免指标上报延迟导致预聚合任务计算结果不精确</p><p>单位：秒</p>
        # @type ProcessDelay: Integer
        # @param YamlConfigName: <p>yaml配置名称</p>
        # @type YamlConfigName: String
        # @param YamlContent: <p>yaml配置内容</p><p>兼容 Prometheus Recording Rules 配置文件，API调用时请注意字符串中的换行与缩进。</p>
        # @type YamlContent: String
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer

        attr_accessor :TopicId, :DstTopicId, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :YamlConfigName, :YamlContent, :HasServicesLog

        def initialize(topicid=nil, dsttopicid=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, yamlconfigname=nil, yamlcontent=nil, hasserviceslog=nil)
          @TopicId = topicid
          @DstTopicId = dsttopicid
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @YamlConfigName = yamlconfigname
          @YamlContent = yamlcontent
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @DstTopicId = params['DstTopicId']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @YamlConfigName = params['YamlConfigName']
          @YamlContent = params['YamlContent']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # CreateRecordingRuleYamlTask返回参数结构体
      class CreateRecordingRuleYamlTaskResponse < TencentCloud::Common::AbstractModel
        # @param YamlId: <p>Yaml配置id， 可以关联多子任务</p>
        # @type YamlId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :YamlId, :RequestId

        def initialize(yamlid=nil, requestid=nil)
          @YamlId = yamlid
          @RequestId = requestid
        end

        def deserialize(params)
          @YamlId = params['YamlId']
          @RequestId = params['RequestId']
        end
      end

      # CreateRemoteWriteTask请求参数结构体
      class CreateRemoteWriteTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题 ID</p>
        # @type TopicId: String
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param Target: <p>目标服务名称</p>
        # @type Target: String
        # @param RemoteWriteURL: <p>目标地址</p>
        # @type RemoteWriteURL: String
        # @param AuthType: <p>鉴权类型<br>0: 无鉴权<br>1: basic_auth<br>2: token</p>
        # @type AuthType: Integer
        # @param NetType: <p>网络类型： 1 内网 2外网</p>
        # @type NetType: Integer
        # @param VpcId: <p>私有网络id</p>
        # @type VpcId: String
        # @param AuthInfo: <p>鉴权信息</p>
        # @type AuthInfo: :class:`Tencentcloud::Cls.v20201016.models.RemoteWriteAuthInfo`
        # @param VirtualGatewayType: <p>后端服务类型<br>0 CVM<br>1025 CLB</p>
        # @type VirtualGatewayType: Integer
        # @param InstanceId: <p>云时序数据库实例ID</p>
        # @type InstanceId: String
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。 默认值：2</p>
        # @type HasServicesLog: Integer

        attr_accessor :TopicId, :Name, :Target, :RemoteWriteURL, :AuthType, :NetType, :VpcId, :AuthInfo, :VirtualGatewayType, :InstanceId, :HasServicesLog

        def initialize(topicid=nil, name=nil, target=nil, remotewriteurl=nil, authtype=nil, nettype=nil, vpcid=nil, authinfo=nil, virtualgatewaytype=nil, instanceid=nil, hasserviceslog=nil)
          @TopicId = topicid
          @Name = name
          @Target = target
          @RemoteWriteURL = remotewriteurl
          @AuthType = authtype
          @NetType = nettype
          @VpcId = vpcid
          @AuthInfo = authinfo
          @VirtualGatewayType = virtualgatewaytype
          @InstanceId = instanceid
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Target = params['Target']
          @RemoteWriteURL = params['RemoteWriteURL']
          @AuthType = params['AuthType']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          unless params['AuthInfo'].nil?
            @AuthInfo = RemoteWriteAuthInfo.new
            @AuthInfo.deserialize(params['AuthInfo'])
          end
          @VirtualGatewayType = params['VirtualGatewayType']
          @InstanceId = params['InstanceId']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # CreateRemoteWriteTask返回参数结构体
      class CreateRemoteWriteTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>remoteWrite任务id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # CreateResourceGraphProductIngestTask请求参数结构体
      class CreateResourceGraphProductIngestTaskRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Name: <p>接入任务名称</p>
        # @type Name: String
        # @param CloudProduct: <p>待接入的云产品；支持tke、cdb、mongodb、redis</p>
        # @type CloudProduct: String
        # @param SelectionMode: <p>实例选择方案</p><p>枚举值：</p><ul><li>0： 所有示例</li><li>1： 按标签选择</li><li>2： 手动选择</li></ul>
        # @type SelectionMode: Integer
        # @param InstanceIds: <p>实例id。当选择方式使用“指定实例”时，需要填写</p>
        # @type InstanceIds: Array
        # @param EBPFCollectRule: <p>eBPF 采集规则</p>
        # @type EBPFCollectRule: :class:`Tencentcloud::Cls.v20201016.models.EBPFCollectRule`
        # @param Tags: <p>标签。当实例选择方案使用“按标签选择”时，需要填写</p>
        # @type Tags: Array

        attr_accessor :ResourceGraphId, :Name, :CloudProduct, :SelectionMode, :InstanceIds, :EBPFCollectRule, :Tags

        def initialize(resourcegraphid=nil, name=nil, cloudproduct=nil, selectionmode=nil, instanceids=nil, ebpfcollectrule=nil, tags=nil)
          @ResourceGraphId = resourcegraphid
          @Name = name
          @CloudProduct = cloudproduct
          @SelectionMode = selectionmode
          @InstanceIds = instanceids
          @EBPFCollectRule = ebpfcollectrule
          @Tags = tags
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @Name = params['Name']
          @CloudProduct = params['CloudProduct']
          @SelectionMode = params['SelectionMode']
          @InstanceIds = params['InstanceIds']
          unless params['EBPFCollectRule'].nil?
            @EBPFCollectRule = EBPFCollectRule.new
            @EBPFCollectRule.deserialize(params['EBPFCollectRule'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateResourceGraphProductIngestTask返回参数结构体
      class CreateResourceGraphProductIngestTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String
        # @param Status: <p>接入任务状态</p><p>枚举值：</p><ul><li>0： 初始化中</li><li>1： 正常</li><li>2： 接入失败</li><li>3： 删除中</li><li>4： 已删除</li><li>5： 删除失败</li><li>6： 修改中</li><li>7： 修改失败</li></ul>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TaskId, :Status, :RequestId

        def initialize(taskid=nil, status=nil, requestid=nil)
          @TaskId = taskid
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # CreateResourceGraph请求参数结构体
      class CreateResourceGraphRequest < TencentCloud::Common::AbstractModel
        # @param Name: <p>资源图谱名称</p>
        # @type Name: String
        # @param Description: <p>资源图谱描述</p>
        # @type Description: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array

        attr_accessor :Name, :Description, :Tags

        def initialize(name=nil, description=nil, tags=nil)
          @Name = name
          @Description = description
          @Tags = tags
        end

        def deserialize(params)
          @Name = params['Name']
          @Description = params['Description']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # CreateResourceGraph返回参数结构体
      class CreateResourceGraphResponse < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceGraphId, :RequestId

        def initialize(resourcegraphid=nil, requestid=nil)
          @ResourceGraphId = resourcegraphid
          @RequestId = requestid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @RequestId = params['RequestId']
        end
      end

      # CreateS3Recharge请求参数结构体
      class CreateS3RechargeRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>s3导入任务名称,最大支持128个字节。</p><p>同一个TopicId下的s3任务Name必须唯一</p>
        # @type Name: String
        # @param Bucket: <p>s3存储桶</p>
        # @type Bucket: String
        # @param S3Region: <p>地域</p>
        # @type S3Region: String
        # @param AccessKeyId: <p>访问密钥 ID（Access Key ID）</p>
        # @type AccessKeyId: String
        # @param SecretAccessKey: <p>访问密钥Key（Secret Access Key）</p>
        # @type SecretAccessKey: String
        # @param LogType: <p>采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文；<br>默认为minimalist_log</p>
        # @type LogType: String
        # @param Endpoint: <p>自定义端点</p>
        # @type Endpoint: String
        # @param Prefix: <p>s3文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。</p>
        # @type Prefix: String
        # @param Compress: <p>压缩模式。支持: &quot;&quot;, &quot;gzip&quot;, &quot;lzop&quot;, &quot;snappy&quot;。</p><p>默认值：不压缩</p>
        # @type Compress: String
        # @param ExtractRuleInfo: <p>提取规则，如果设置了ExtractRule，则必须设置LogType</p>
        # @type ExtractRuleInfo: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param TaskType: <p>s3导入任务类型.</p><p>枚举值：</p><ul><li>1： 一次性导入任务</li><li>2： 持续性导入任务</li></ul><p>默认值：1</p>
        # @type TaskType: Integer
        # @param SQSEnabled: <p>是否启用SQS。</p><p>默认值：false</p><p>仅允许 TaskType=2是为true。</p>
        # @type SQSEnabled: Boolean
        # @param SQSUrl: <p>SQS队列URL。SqsEnabled=true 时必填非空标准队列 URL；默认空字符串，不隐式开启 SQS，关闭时不生效。</p>
        # @type SQSUrl: String

        attr_accessor :TopicId, :Name, :Bucket, :S3Region, :AccessKeyId, :SecretAccessKey, :LogType, :Endpoint, :Prefix, :Compress, :ExtractRuleInfo, :TaskType, :SQSEnabled, :SQSUrl

        def initialize(topicid=nil, name=nil, bucket=nil, s3region=nil, accesskeyid=nil, secretaccesskey=nil, logtype=nil, endpoint=nil, prefix=nil, compress=nil, extractruleinfo=nil, tasktype=nil, sqsenabled=nil, sqsurl=nil)
          @TopicId = topicid
          @Name = name
          @Bucket = bucket
          @S3Region = s3region
          @AccessKeyId = accesskeyid
          @SecretAccessKey = secretaccesskey
          @LogType = logtype
          @Endpoint = endpoint
          @Prefix = prefix
          @Compress = compress
          @ExtractRuleInfo = extractruleinfo
          @TaskType = tasktype
          @SQSEnabled = sqsenabled
          @SQSUrl = sqsurl
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @S3Region = params['S3Region']
          @AccessKeyId = params['AccessKeyId']
          @SecretAccessKey = params['SecretAccessKey']
          @LogType = params['LogType']
          @Endpoint = params['Endpoint']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
          unless params['ExtractRuleInfo'].nil?
            @ExtractRuleInfo = ExtractRuleInfo.new
            @ExtractRuleInfo.deserialize(params['ExtractRuleInfo'])
          end
          @TaskType = params['TaskType']
          @SQSEnabled = params['SQSEnabled']
          @SQSUrl = params['SQSUrl']
        end
      end

      # CreateS3Recharge返回参数结构体
      class CreateS3RechargeResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>导入任务Id</p>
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

      # CreateScheduledSql请求参数结构体
      class CreateScheduledSqlRequest < TencentCloud::Common::AbstractModel
        # @param SrcTopicId: <p>源日志主题ID- 通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</p>
        # @type SrcTopicId: String
        # @param Name: <p>任务名称，0~255字符</p>
        # @type Name: String
        # @param EnableFlag: <p>任务启动状态.  1开启,  2关闭</p>
        # @type EnableFlag: Integer
        # @param DstResource: <p>定时SQL分析目标日志主题</p>
        # @type DstResource: :class:`Tencentcloud::Cls.v20201016.models.ScheduledSqlResouceInfo`
        # @param ScheduledSqlContent: <p>查询语句</p>
        # @type ScheduledSqlContent: String
        # @param ProcessStartTime: <p>调度开始时间,Unix时间戳，单位ms</p>
        # @type ProcessStartTime: Integer
        # @param ProcessType: <p>调度类型，1:持续运行 2:指定时间范围</p>
        # @type ProcessType: Integer
        # @param ProcessPeriod: <p>调度周期(分钟)，1~1440分钟</p>
        # @type ProcessPeriod: Integer
        # @param ProcessTimeWindow: <p>单次查询的时间窗口,如果您的目标主题为指标主题，建议该参数的大小不超过30分钟，否则可能转指标失败。</p>
        # @type ProcessTimeWindow: String
        # @param ProcessDelay: <p>执行延迟(秒)，0~120秒，默认60秒</p>
        # @type ProcessDelay: Integer
        # @param SrcTopicRegion: <p>源topicId的地域信息,支持地域见 <a href="https://cloud.tencent.com/document/api/614/56474#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">地域列表</a> 文档</p>
        # @type SrcTopicRegion: String
        # @param ProcessPeriodUnit: <p>调度时间单位</p><p>取值范围：[1, 2]</p><p>默认值：1</p><p>默认值为1（分钟），其他值2（秒）</p>
        # @type ProcessPeriodUnit: Integer
        # @param ProcessEndTime: <p>调度结束时间，当ProcessType=2时为必传字段, Unix时间戳，单位ms</p>
        # @type ProcessEndTime: Integer
        # @param SyntaxRule: <p>查询语法规则。 默认值为0。0：Lucene语法，1：CQL语法</p>
        # @type SyntaxRule: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer
        # @param FullQuery: <p>全文检索标记。1：关闭，2：打开。默认：1</p>
        # @type FullQuery: Integer

        attr_accessor :SrcTopicId, :Name, :EnableFlag, :DstResource, :ScheduledSqlContent, :ProcessStartTime, :ProcessType, :ProcessPeriod, :ProcessTimeWindow, :ProcessDelay, :SrcTopicRegion, :ProcessPeriodUnit, :ProcessEndTime, :SyntaxRule, :HasServicesLog, :FullQuery

        def initialize(srctopicid=nil, name=nil, enableflag=nil, dstresource=nil, scheduledsqlcontent=nil, processstarttime=nil, processtype=nil, processperiod=nil, processtimewindow=nil, processdelay=nil, srctopicregion=nil, processperiodunit=nil, processendtime=nil, syntaxrule=nil, hasserviceslog=nil, fullquery=nil)
          @SrcTopicId = srctopicid
          @Name = name
          @EnableFlag = enableflag
          @DstResource = dstresource
          @ScheduledSqlContent = scheduledsqlcontent
          @ProcessStartTime = processstarttime
          @ProcessType = processtype
          @ProcessPeriod = processperiod
          @ProcessTimeWindow = processtimewindow
          @ProcessDelay = processdelay
          @SrcTopicRegion = srctopicregion
          @ProcessPeriodUnit = processperiodunit
          @ProcessEndTime = processendtime
          @SyntaxRule = syntaxrule
          @HasServicesLog = hasserviceslog
          @FullQuery = fullquery
        end

        def deserialize(params)
          @SrcTopicId = params['SrcTopicId']
          @Name = params['Name']
          @EnableFlag = params['EnableFlag']
          unless params['DstResource'].nil?
            @DstResource = ScheduledSqlResouceInfo.new
            @DstResource.deserialize(params['DstResource'])
          end
          @ScheduledSqlContent = params['ScheduledSqlContent']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessType = params['ProcessType']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessTimeWindow = params['ProcessTimeWindow']
          @ProcessDelay = params['ProcessDelay']
          @SrcTopicRegion = params['SrcTopicRegion']
          @ProcessPeriodUnit = params['ProcessPeriodUnit']
          @ProcessEndTime = params['ProcessEndTime']
          @SyntaxRule = params['SyntaxRule']
          @HasServicesLog = params['HasServicesLog']
          @FullQuery = params['FullQuery']
        end
      end

      # CreateScheduledSql返回参数结构体
      class CreateScheduledSqlResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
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

      # CreateSearchView请求参数结构体
      class CreateSearchViewRequest < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集id</p><p>查询视图所属的日志集，仅用于管理查询视图，查询视图中包含的主题可与该日志集无关</p>
        # @type LogsetId: String
        # @param LogsetRegion: <p>日志集所属地域</p><p>参数格式：ap-guangzhou</p>
        # @type LogsetRegion: String
        # @param ViewName: <p>视图名称</p><p>入参限制：最大支持255字符，不能包含&quot;|&quot;字符。</p>
        # @type ViewName: String
        # @param ViewType: <p>视图类型</p><p>枚举值：</p><ul><li>log： 日志主题</li><li>metric： 指标主题</li></ul><p>Topics字段中配置的主题类型应该与ViewType类型匹配</p>
        # @type ViewType: String
        # @param Topics: <p>查询视图中包含的主题，最大可包含10个主题</p><p>Topics字段中配置的主题信息应该与ViewType类型匹配</p>
        # @type Topics: Array
        # @param ViewIdPrefix: <p>自定义查询视图id前缀</p><p>参数格式：<code>^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$</code></p><p>创建成功的查询视图 ViewId 格式为 ${ViewIdPrefix}-view</p>
        # @type ViewIdPrefix: String
        # @param Description: <p>描述信息</p>
        # @type Description: String

        attr_accessor :LogsetId, :LogsetRegion, :ViewName, :ViewType, :Topics, :ViewIdPrefix, :Description

        def initialize(logsetid=nil, logsetregion=nil, viewname=nil, viewtype=nil, topics=nil, viewidprefix=nil, description=nil)
          @LogsetId = logsetid
          @LogsetRegion = logsetregion
          @ViewName = viewname
          @ViewType = viewtype
          @Topics = topics
          @ViewIdPrefix = viewidprefix
          @Description = description
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetRegion = params['LogsetRegion']
          @ViewName = params['ViewName']
          @ViewType = params['ViewType']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              viewsearchtopic_tmp = ViewSearchTopic.new
              viewsearchtopic_tmp.deserialize(i)
              @Topics << viewsearchtopic_tmp
            end
          end
          @ViewIdPrefix = params['ViewIdPrefix']
          @Description = params['Description']
        end
      end

      # CreateSearchView返回参数结构体
      class CreateSearchViewResponse < TencentCloud::Common::AbstractModel
        # @param ViewId: <p>视图ID</p>
        # @type ViewId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ViewId, :RequestId

        def initialize(viewid=nil, requestid=nil)
          @ViewId = viewid
          @RequestId = requestid
        end

        def deserialize(params)
          @ViewId = params['ViewId']
          @RequestId = params['RequestId']
        end
      end

      # CreateShipper请求参数结构体
      class CreateShipperRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>创建的投递规则所属的日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Bucket: <p>COS存储桶，详见产品支持的<a href="https://cloud.tencent.com/document/product/436/13312">存储桶命名规范</a>。    </p><ul><li>通过<a href="https://cloud.tencent.com/document/product/436/8291">GET Service（List Buckets）</a>获取COS存储桶。</li></ul>
        # @type Bucket: String
        # @param Prefix: <p>投递规则投递的新的目录前缀。</p><ul><li>仅支持0-9A-Za-z-_/</li><li>最大支持256个字符</li></ul>
        # @type Prefix: String
        # @param ShipperName: <p>投递规则的名字。最大支持255个字符</p>
        # @type ShipperName: String
        # @param Interval: <p>投递的时间间隔，单位 秒，默认300，范围 300-900</p>
        # @type Interval: Integer
        # @param MaxSize: <p>投递的文件的最大值，单位 MB，默认256，范围 5-256</p>
        # @type MaxSize: Integer
        # @param FilterRules: <p>投递日志的过滤规则，匹配的日志进行投递，各rule之间是and关系，最多5个，数组为空则表示不过滤而全部投递</p>
        # @type FilterRules: Array
        # @param Partition: <p>投递日志的分区规则，支持strftime的时间格式表示</p>
        # @type Partition: String
        # @param Compress: <p>投递日志的压缩配置</p>
        # @type Compress: :class:`Tencentcloud::Cls.v20201016.models.CompressInfo`
        # @param Content: <p>投递日志的内容格式配置</p>
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ContentInfo`
        # @param FilenameMode: <p>投递文件命名配置，0：随机数命名，1：投递时间命名，默认0（随机数命名）</p>
        # @type FilenameMode: Integer
        # @param StartTime: <p>投递数据范围的开始时间点（秒级时间戳），不能超出日志主题的生命周期起点。<br>如果用户不填写，默认为用户新建投递任务的时间。</p>
        # @type StartTime: Integer
        # @param EndTime: <p>投递数据范围的结束时间点（秒级时间戳），不能填写未来时间。<br>如果用户不填写，默认为持续投递，即无限。</p>
        # @type EndTime: Integer
        # @param StorageType: <p>对象存储类型，默认值为 STANDARD。枚举值请参见<a href="https://cloud.tencent.com/document/product/436/33417"> 存储类型概述</a> 文档。<br>参考值有：</p><ul><li>STANDARD：标准存储</li><li>STANDARD_IA：低频存储</li><li>ARCHIVE：归档存储</li><li>DEEP_ARCHIVE：深度归档存储</li><li>MAZ_STANDARD：标准存储（多 AZ）</li><li>MAZ_STANDARD_IA：低频存储（多 AZ）</li><li>INTELLIGENT_TIERING：智能分层存储</li><li>MAZ_INTELLIGENT_TIERING：智能分层存储（多 AZ）</li></ul>
        # @type StorageType: String
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param TimeZone: <p>用于生成投递到COS 的文件路径中的时间变量</p><p>入参限制：支持下面时区列表</p><ul><li>GMT-12:00</li><li>GMT-11:00</li><li>GMT-10:00</li><li>GMT-09:30</li><li>GMT-09:00</li><li>GMT-08:00</li><li>GMT-07:00</li><li>GMT-06:00</li><li>GMT-05:00</li><li>GMT-04:00</li><li>GMT-03:30</li><li>GMT-03:00</li><li>GMT-02:00</li><li>GMT-01:00</li><li>GMT+00:00</li><li>GMT+01:00</li><li>GMT+02:00</li><li>GMT+03:30</li><li>GMT+04:00</li><li>GMT+04:30</li><li>GMT+05:00</li><li>GMT+05:30</li><li>GMT+05:45</li><li>GMT+06:00</li><li>GMT+06:30</li><li>GMT+07:00</li><li>GMT+08:00</li><li>GMT+09:00</li><li>GMT+09:30</li><li>GMT+10:00</li><li>GMT+10:30</li><li>GMT+11:00</li><li>GMT+11:30</li><li>GMT+12:00</li><li>GMT+12:45</li><li>GMT+13:00</li><li>GMT+14:00</li><li>UTC-11:00</li><li>UTC-10:00</li><li>UTC-09:00</li><li>UTC-08:00</li><li>UTC-12:00</li><li>UTC-07:00</li><li>UTC-06:00</li><li>UTC-05:00</li><li>UTC-04:30</li><li>UTC-04:00</li><li>UTC-03:30</li><li>UTC-03:00</li><li>UTC-02:00</li><li>UTC-01:00</li><li>UTC+00:00</li><li>UTC+01:00</li><li>UTC+02:00</li><li>UTC+03:00</li><li>UTC+03:30</li><li>UTC+04:00</li><li>UTC+04:30</li><li>UTC+05:00</li><li>UTC+05:45</li><li>UTC+06:00</li><li>UTC+06:30</li><li>UTC+07:00</li><li>UTC+08:00</li><li>UTC+09:00</li><li>UTC+09:30</li><li>UTC+10:00</li><li>UTC+11:00</li><li>UTC+12:00</li><li>UTC+13:00</li></ul>
        # @type TimeZone: String
        # @param DSLFilter: <p>预过滤处理-对写入COS原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :Bucket, :Prefix, :ShipperName, :Interval, :MaxSize, :FilterRules, :Partition, :Compress, :Content, :FilenameMode, :StartTime, :EndTime, :StorageType, :RoleArn, :ExternalId, :TimeZone, :DSLFilter

        def initialize(topicid=nil, bucket=nil, prefix=nil, shippername=nil, interval=nil, maxsize=nil, filterrules=nil, partition=nil, compress=nil, content=nil, filenamemode=nil, starttime=nil, endtime=nil, storagetype=nil, rolearn=nil, externalid=nil, timezone=nil, dslfilter=nil)
          @TopicId = topicid
          @Bucket = bucket
          @Prefix = prefix
          @ShipperName = shippername
          @Interval = interval
          @MaxSize = maxsize
          @FilterRules = filterrules
          @Partition = partition
          @Compress = compress
          @Content = content
          @FilenameMode = filenamemode
          @StartTime = starttime
          @EndTime = endtime
          @StorageType = storagetype
          @RoleArn = rolearn
          @ExternalId = externalid
          @TimeZone = timezone
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Bucket = params['Bucket']
          @Prefix = params['Prefix']
          @ShipperName = params['ShipperName']
          @Interval = params['Interval']
          @MaxSize = params['MaxSize']
          unless params['FilterRules'].nil?
            @FilterRules = []
            params['FilterRules'].each do |i|
              filterruleinfo_tmp = FilterRuleInfo.new
              filterruleinfo_tmp.deserialize(i)
              @FilterRules << filterruleinfo_tmp
            end
          end
          @Partition = params['Partition']
          unless params['Compress'].nil?
            @Compress = CompressInfo.new
            @Compress.deserialize(params['Compress'])
          end
          unless params['Content'].nil?
            @Content = ContentInfo.new
            @Content.deserialize(params['Content'])
          end
          @FilenameMode = params['FilenameMode']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @StorageType = params['StorageType']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          @TimeZone = params['TimeZone']
          @DSLFilter = params['DSLFilter']
        end
      end

      # CreateShipper返回参数结构体
      class CreateShipperResponse < TencentCloud::Common::AbstractModel
        # @param ShipperId: <p>投递任务ID</p>
        # @type ShipperId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ShipperId, :RequestId

        def initialize(shipperid=nil, requestid=nil)
          @ShipperId = shipperid
          @RequestId = requestid
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
          @RequestId = params['RequestId']
        end
      end

      # CreateSplunkDeliver请求参数结构体
      class CreateSplunkDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>splunk投递任务名称；name有如下限制：- 不能为空- 长度不大于256- 只能包含aA-zZ、下划线、-、0-9</p>
        # @type Name: String
        # @param NetInfo: <p>Splunk投递任务-目标配置-网络信息</p>
        # @type NetInfo: :class:`Tencentcloud::Cls.v20201016.models.NetInfo`
        # @param MetadataInfo: <p>Splunk投递任务元信息</p>
        # @type MetadataInfo: :class:`Tencentcloud::Cls.v20201016.models.MetadataInfo`
        # @param HasServiceLog: <p>是否开启服务日志 1:关闭；2:开启 ;默认开启</p>
        # @type HasServiceLog: Integer
        # @param IndexAck: <p>高级配置-是否启用索引器；1-不启用；2-启用；<br>默认：1</p>
        # @type IndexAck: Integer
        # @param Source: <p>高级配置-数据来源；不超过64个字符</p>
        # @type Source: String
        # @param SourceType: <p>高级配置-数据来源类型；不超过64个字符</p>
        # @type SourceType: String
        # @param Index: <p>高级配置-Splunk写入的索引；不超过64个字符</p>
        # @type Index: String
        # @param Channel: <p>高级配置-通道<br>需满足限制：如果启用索引器，那么Channel必填</p>
        # @type Channel: String
        # @param DSLFilter: <p>日志预过滤-数据写入 Splunk 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String
        # @param ExternalRole: <p>高级配置-跨账户投递用户角色授权信息</p><p>取值参考：<a href="https://console.cloud.tencent.com/cam/role/create?payloadType=account">新建自定义角色</a></p>
        # @type ExternalRole: :class:`Tencentcloud::Cls.v20201016.models.ExternalRole`

        attr_accessor :TopicId, :Name, :NetInfo, :MetadataInfo, :HasServiceLog, :IndexAck, :Source, :SourceType, :Index, :Channel, :DSLFilter, :ExternalRole

        def initialize(topicid=nil, name=nil, netinfo=nil, metadatainfo=nil, hasservicelog=nil, indexack=nil, source=nil, sourcetype=nil, index=nil, channel=nil, dslfilter=nil, externalrole=nil)
          @TopicId = topicid
          @Name = name
          @NetInfo = netinfo
          @MetadataInfo = metadatainfo
          @HasServiceLog = hasservicelog
          @IndexAck = indexack
          @Source = source
          @SourceType = sourcetype
          @Index = index
          @Channel = channel
          @DSLFilter = dslfilter
          @ExternalRole = externalrole
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          unless params['NetInfo'].nil?
            @NetInfo = NetInfo.new
            @NetInfo.deserialize(params['NetInfo'])
          end
          unless params['MetadataInfo'].nil?
            @MetadataInfo = MetadataInfo.new
            @MetadataInfo.deserialize(params['MetadataInfo'])
          end
          @HasServiceLog = params['HasServiceLog']
          @IndexAck = params['IndexAck']
          @Source = params['Source']
          @SourceType = params['SourceType']
          @Index = params['Index']
          @Channel = params['Channel']
          @DSLFilter = params['DSLFilter']
          unless params['ExternalRole'].nil?
            @ExternalRole = ExternalRole.new
            @ExternalRole.deserialize(params['ExternalRole'])
          end
        end
      end

      # CreateSplunkDeliver返回参数结构体
      class CreateSplunkDeliverResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>splunk投递任务id</p>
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

      # CreateTopic请求参数结构体
      class CreateTopicRequest < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集ID</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/58624">获取日志集列表</a>获取日志集Id。</li></ul>
        # @type LogsetId: String
        # @param TopicName: <p>主题名称<br>名称限制</p><ul><li>不能为空字符串</li><li>不能包含字符&#39;|&#39;</li><li>不能使用以下名称[&quot;cls_service_log&quot;,&quot;loglistener_status&quot;,&quot;loglistener_alarm&quot;,&quot;loglistener_business&quot;,&quot;cls_service_metric&quot;]</li></ul>
        # @type TopicName: String
        # @param PartitionCount: <p>主题分区个数。默认创建1个，最大支持创建10个分区。</p>
        # @type PartitionCount: Integer
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array
        # @param AutoSplit: <p>是否开启自动分裂，默认值为true</p>
        # @type AutoSplit: Boolean
        # @param MaxSplitPartitions: <p>开启自动分裂后，每个主题能够允许的最大分区数，默认值为50</p>
        # @type MaxSplitPartitions: Integer
        # @param StorageType: <p>日志主题的存储类型，可选值 hot（标准存储），cold（低频存储）；默认为hot。指标主题不支持该配置。</p>
        # @type StorageType: String
        # @param Period: <p>存储时间，单位天。</p><ul><li>日志主题：日志接入标准存储时，支持1至3600天，值为3640时代表永久保存。</li><li>日志主题：日志接入低频存储时，支持7至3600天，值为3640时代表永久保存。</li><li>指标主题：支持1至3600天，值为3640时代表永久保存。</li></ul>
        # @type Period: Integer
        # @param Describes: <p>主题描述</p>
        # @type Describes: String
        # @param HotPeriod: <p>0：日志主题关闭日志沉降。<br>非0：日志主题开启日志沉降后标准存储的天数，HotPeriod需要大于等于7，且小于Period。<br>仅在StorageType为 hot 时生效，指标主题不支持该配置。</p>
        # @type HotPeriod: Integer
        # @param Encryption: <p>加密相关参数。 支持加密地域并且开白用户可以传此参数，其他场景不能传递该参数。<br>0或者不传： 不加密<br>1：kms-cls 云产品密钥加密</p>
        # @type Encryption: Integer
        # @param CustomKmsInfo: <p>用户自定义 KMS 密钥信息；为空则使用默认密钥（别名 KMS-CLS）</p><p>当参数 Encryption为 1 时有效。</p>
        # @type CustomKmsInfo: :class:`Tencentcloud::Cls.v20201016.models.CustomKmsInfo`
        # @param BizType: <p>主题类型</p><ul><li>0:日志主题，默认值</li><li>1:指标主题</li></ul>
        # @type BizType: Integer
        # @param TopicId: <p>主题自定义ID，格式为：用户自定义部分-用户APPID。未填写该参数时将自动生成ID。</p><ul><li>用户自定义部分仅支持小写字母、数字和-，且不能以-开头和结尾，长度为3至40字符</li><li>尾部需要使用-拼接用户APPID，APPID可在https://console.cloud.tencent.com/developer页面查询。</li><li>如果指定该字段，需保证全地域唯一</li></ul>
        # @type TopicId: String
        # @param IsWebTracking: <p>免鉴权开关。 false：关闭； true：开启。默认为false。<br>开启后将支持指定操作匿名访问该日志主题。详情请参见<a href="https://cloud.tencent.com/document/product/614/41035">日志主题</a>。指标主题不支持该配置。</p>
        # @type IsWebTracking: Boolean
        # @param Extends: <p>主题扩展信息</p>
        # @type Extends: :class:`Tencentcloud::Cls.v20201016.models.TopicExtendInfo`
        # @param IsSourceFrom: <p>开启记录公网来源ip和服务端接收时间</p>
        # @type IsSourceFrom: Boolean
        # @param BillingMode: <p>计费模式</p><p>枚举值：</p><ul><li>0： 按使用功能计费</li><li>1： 按原始日志量计费（目前仅面向少部分客户支持）</li></ul><p>默认值：0</p>
        # @type BillingMode: Integer

        attr_accessor :LogsetId, :TopicName, :PartitionCount, :Tags, :AutoSplit, :MaxSplitPartitions, :StorageType, :Period, :Describes, :HotPeriod, :Encryption, :CustomKmsInfo, :BizType, :TopicId, :IsWebTracking, :Extends, :IsSourceFrom, :BillingMode

        def initialize(logsetid=nil, topicname=nil, partitioncount=nil, tags=nil, autosplit=nil, maxsplitpartitions=nil, storagetype=nil, period=nil, describes=nil, hotperiod=nil, encryption=nil, customkmsinfo=nil, biztype=nil, topicid=nil, iswebtracking=nil, extends=nil, issourcefrom=nil, billingmode=nil)
          @LogsetId = logsetid
          @TopicName = topicname
          @PartitionCount = partitioncount
          @Tags = tags
          @AutoSplit = autosplit
          @MaxSplitPartitions = maxsplitpartitions
          @StorageType = storagetype
          @Period = period
          @Describes = describes
          @HotPeriod = hotperiod
          @Encryption = encryption
          @CustomKmsInfo = customkmsinfo
          @BizType = biztype
          @TopicId = topicid
          @IsWebTracking = iswebtracking
          @Extends = extends
          @IsSourceFrom = issourcefrom
          @BillingMode = billingmode
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @TopicName = params['TopicName']
          @PartitionCount = params['PartitionCount']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoSplit = params['AutoSplit']
          @MaxSplitPartitions = params['MaxSplitPartitions']
          @StorageType = params['StorageType']
          @Period = params['Period']
          @Describes = params['Describes']
          @HotPeriod = params['HotPeriod']
          @Encryption = params['Encryption']
          unless params['CustomKmsInfo'].nil?
            @CustomKmsInfo = CustomKmsInfo.new
            @CustomKmsInfo.deserialize(params['CustomKmsInfo'])
          end
          @BizType = params['BizType']
          @TopicId = params['TopicId']
          @IsWebTracking = params['IsWebTracking']
          unless params['Extends'].nil?
            @Extends = TopicExtendInfo.new
            @Extends.deserialize(params['Extends'])
          end
          @IsSourceFrom = params['IsSourceFrom']
          @BillingMode = params['BillingMode']
        end
      end

      # CreateTopic返回参数结构体
      class CreateTopicResponse < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>主题ID</p>
        # @type TopicId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopicId, :RequestId

        def initialize(topicid=nil, requestid=nil)
          @TopicId = topicid
          @RequestId = requestid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @RequestId = params['RequestId']
        end
      end

      # CreateWebCallback请求参数结构体
      class CreateWebCallbackRequest < TencentCloud::Common::AbstractModel
        # @param Name: 通知内容名称。最大支持255个字节
        # @type Name: String
        # @param Type: 渠道类型。

        # WeCom:企业微信;DingTalk:钉钉;Lark:飞书;Http:自定义回调。
        # @type Type: String
        # @param Webhook: Webhook地址。
        # @type Webhook: String
        # @param Method: 请求方式。 支持POST、PUT。

        # 当Type为Http时，必填。
        # @type Method: String
        # @param Key: 秘钥。最大支持1024个字节
        # @type Key: String

        attr_accessor :Name, :Type, :Webhook, :Method, :Key

        def initialize(name=nil, type=nil, webhook=nil, method=nil, key=nil)
          @Name = name
          @Type = type
          @Webhook = webhook
          @Method = method
          @Key = key
        end

        def deserialize(params)
          @Name = params['Name']
          @Type = params['Type']
          @Webhook = params['Webhook']
          @Method = params['Method']
          @Key = params['Key']
        end
      end

      # CreateWebCallback返回参数结构体
      class CreateWebCallbackResponse < TencentCloud::Common::AbstractModel
        # @param WebCallbackId: 回调配置ID。
        # @type WebCallbackId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WebCallbackId, :RequestId

        def initialize(webcallbackid=nil, requestid=nil)
          @WebCallbackId = webcallbackid
          @RequestId = requestid
        end

        def deserialize(params)
          @WebCallbackId = params['WebCallbackId']
          @RequestId = params['RequestId']
        end
      end

      # csv内容描述
      class CsvInfo < TencentCloud::Common::AbstractModel
        # @param PrintKey: csv首行是否打印key
        # @type PrintKey: Boolean
        # @param Keys: 每列key的名字
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: Array
        # @param Delimiter: 各字段间的分隔符
        # @type Delimiter: String
        # @param EscapeChar: 若字段内容中包含分隔符，则使用该转义符包裹改字段，只能填写单引号、双引号、空字符串
        # @type EscapeChar: String
        # @param NonExistingField: 对于上面指定的不存在字段使用该内容填充
        # @type NonExistingField: String

        attr_accessor :PrintKey, :Keys, :Delimiter, :EscapeChar, :NonExistingField

        def initialize(printkey=nil, keys=nil, delimiter=nil, escapechar=nil, nonexistingfield=nil)
          @PrintKey = printkey
          @Keys = keys
          @Delimiter = delimiter
          @EscapeChar = escapechar
          @NonExistingField = nonexistingfield
        end

        def deserialize(params)
          @PrintKey = params['PrintKey']
          @Keys = params['Keys']
          @Delimiter = params['Delimiter']
          @EscapeChar = params['EscapeChar']
          @NonExistingField = params['NonExistingField']
        end
      end

      # 自定义字段键值对
      class CustomField < TencentCloud::Common::AbstractModel
        # @param Key: <p>自定义字段键</p><p>入参限制：不能以“source_”开头；不能为空字符串；长度最多为64</p>
        # @type Key: String
        # @param Value: <p>自定义字段值</p><p>入参限制：长度最多为128；不能为空字符串</p>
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

      # 自定义 KMS 密钥
      class CustomKmsInfo < TencentCloud::Common::AbstractModel
        # @param KmsRegion: <p>KMS支持的地域，详见 腾讯云-密钥管理系统 官方文档</p><p>参数格式：ap-guangzhou</p>
        # @type KmsRegion: String
        # @param KmsKeyId: <p>KMS秘钥ID</p>
        # @type KmsKeyId: String

        attr_accessor :KmsRegion, :KmsKeyId

        def initialize(kmsregion=nil, kmskeyid=nil)
          @KmsRegion = kmsregion
          @KmsKeyId = kmskeyid
        end

        def deserialize(params)
          @KmsRegion = params['KmsRegion']
          @KmsKeyId = params['KmsKeyId']
        end
      end

      # 自定义标签结构体
      class CustomLabel < TencentCloud::Common::AbstractModel
        # @param Key: 标签的键。
        # - 必须以字母或下划线开头，但不可以双下划线（__）开头，后面可以跟任意字母，数字或下划线。
        # - 最大支持256个字符。
        # - key不能重复
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Value: 标签的值。
        # - 最大支持256个字符。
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

      # 自定义指标采集对象
      class CustomMetricSpec < TencentCloud::Common::AbstractModel
        # @param Port: 端口。取值范围 [1,65535]
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Port: String
        # @param Path: Metric地址。校验格式：`^/[a-zA-Z0-9-_./]*$`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Path: String
        # @param Namespaces: 命名空间列表。
        # - 最大支持100个
        # - namespace 校验格式 `[a-z0-9]([-a-z0-9]*[a-z0-9])?` ， 长度不能超过63
        # - namespace 不能重复
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespaces: Array
        # @param PodLabel: Pod标签。
        # - 最大支持100个

        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PodLabel: Array

        attr_accessor :Port, :Path, :Namespaces, :PodLabel

        def initialize(port=nil, path=nil, namespaces=nil, podlabel=nil)
          @Port = port
          @Path = path
          @Namespaces = namespaces
          @PodLabel = podlabel
        end

        def deserialize(params)
          @Port = params['Port']
          @Path = params['Path']
          @Namespaces = params['Namespaces']
          unless params['PodLabel'].nil?
            @PodLabel = []
            params['PodLabel'].each do |i|
              label_tmp = Label.new
              label_tmp.deserialize(i)
              @PodLabel << label_tmp
            end
          end
        end
      end

      # 仪表盘信息
      class DashboardInfo < TencentCloud::Common::AbstractModel
        # @param DashboardId: 仪表盘id
        # @type DashboardId: String
        # @param DashboardName: 仪表盘名字
        # @type DashboardName: String
        # @param Data: 仪表盘数据
        # @type Data: String
        # @param CreateTime: 创建仪表盘的时间。格式：YYYY-MM-DD HH:MM:SS
        # @type CreateTime: String
        # @param AssumerUin: AssumerUin非空则表示创建该日志主题的服务方Uin
        # @type AssumerUin: Integer
        # @param RoleName: RoleName非空则表示创建该日志主题的服务方使用的角色
        # @type RoleName: String
        # @param AssumerName: AssumerName非空则表示创建该日志主题的服务方名称
        # @type AssumerName: String
        # @param Tags: 日志主题绑定的标签信息
        # @type Tags: Array
        # @param DashboardRegion: 仪表盘所在地域： 为了兼容老的地域。
        # @type DashboardRegion: String
        # @param UpdateTime: 修改仪表盘的时间。格式：YYYY-MM-DD HH:MM:SS
        # @type UpdateTime: String
        # @param DashboardTopicInfos: 仪表盘对应的topic相关信息
        # @type DashboardTopicInfos: Array

        attr_accessor :DashboardId, :DashboardName, :Data, :CreateTime, :AssumerUin, :RoleName, :AssumerName, :Tags, :DashboardRegion, :UpdateTime, :DashboardTopicInfos

        def initialize(dashboardid=nil, dashboardname=nil, data=nil, createtime=nil, assumeruin=nil, rolename=nil, assumername=nil, tags=nil, dashboardregion=nil, updatetime=nil, dashboardtopicinfos=nil)
          @DashboardId = dashboardid
          @DashboardName = dashboardname
          @Data = data
          @CreateTime = createtime
          @AssumerUin = assumeruin
          @RoleName = rolename
          @AssumerName = assumername
          @Tags = tags
          @DashboardRegion = dashboardregion
          @UpdateTime = updatetime
          @DashboardTopicInfos = dashboardtopicinfos
        end

        def deserialize(params)
          @DashboardId = params['DashboardId']
          @DashboardName = params['DashboardName']
          @Data = params['Data']
          @CreateTime = params['CreateTime']
          @AssumerUin = params['AssumerUin']
          @RoleName = params['RoleName']
          @AssumerName = params['AssumerName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @DashboardRegion = params['DashboardRegion']
          @UpdateTime = params['UpdateTime']
          unless params['DashboardTopicInfos'].nil?
            @DashboardTopicInfos = []
            params['DashboardTopicInfos'].each do |i|
              dashboardtopicinfo_tmp = DashboardTopicInfo.new
              dashboardtopicinfo_tmp.deserialize(i)
              @DashboardTopicInfos << dashboardtopicinfo_tmp
            end
          end
        end
      end

      # 仪表盘订阅通知方式
      class DashboardNoticeMode < TencentCloud::Common::AbstractModel
        # @param ReceiverType: 仪表盘通知方式。

        # - Uin：腾讯云用户
        # - Group：腾讯云用户组
        # - WeCom：企业微信回调
        # - Email：自定义邮件
        # - DingTalk：钉钉
        # - Lark：飞书
        # @type ReceiverType: String
        # @param Values: 知方式对应的值。
        # - 当ReceiverType为：`WeCom`、`DingTalk`、`Lark` 时，Values必须为空，且Url字段必填。
        # - 当ReceiverType为：`Uin`、`Group`、`Email` 时，Values必填，且Url字段必须为空。
        # - 当ReceiverType为：`Uin ` 时，Values为用户id，通过 [拉取子用户](https://cloud.tencent.com/document/product/598/34587) 获取子用户 UID 。
        # - 当ReceiverType为：`Group` 时，Values为用户组id，通过 [查询用户组列表](https://cloud.tencent.com/document/product/598/34589) 获取用户组 ID 。
        # - 当ReceiverType为：`Email` 时，Values为用户邮箱信息。
        # @type Values: Array
        # @param ReceiverChannels: 仪表盘通知渠道。

        # -  支持：["Email","Sms","WeChat","Phone"]。
        # -  当ReceiverType为 `Email` 或 `WeCom` 时，ReceiverChannels无效。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReceiverChannels: Array
        # @param Url: 订阅方式	- 回调地址。
        # - 当ReceiverType为：`WeCom`、`DingTalk`、`Lark` 时，Url字段必填为各渠道的回调地址。
        #     - 为：`WeCom` 时，Url为 企业微信回调地址。
        #     - 为：`DingTalk` 时，Url为 钉钉机器人Webhook地址。
        #     - 为：`Lark` 时，Url为 飞书机器人Webhook地址。
        # - 当ReceiverType为：`Uin`、`Group`、`Email` 时，Url字段必须为空。
        # @type Url: String

        attr_accessor :ReceiverType, :Values, :ReceiverChannels, :Url

        def initialize(receivertype=nil, values=nil, receiverchannels=nil, url=nil)
          @ReceiverType = receivertype
          @Values = values
          @ReceiverChannels = receiverchannels
          @Url = url
        end

        def deserialize(params)
          @ReceiverType = params['ReceiverType']
          @Values = params['Values']
          @ReceiverChannels = params['ReceiverChannels']
          @Url = params['Url']
        end
      end

      # 仪表盘订阅相关数据
      class DashboardSubscribeData < TencentCloud::Common::AbstractModel
        # @param NoticeModes: 仪表盘订阅通知方式。
        # @type NoticeModes: Array
        # @param DashboardTime: 仪表盘订阅时间，为空标识取仪表盘默认的时间。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DashboardTime: Array
        # @param TemplateVariables: 仪表盘订阅模板变量。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TemplateVariables: Array
        # @param Timezone: 时区。参考：https://en.wikipedia.org/wiki/List_of_tz_database_time_zones#SHANGHAI
        # @type Timezone: String
        # @param SubscribeLanguage: 语言。 zh 中文、en`英文。
        # @type SubscribeLanguage: String
        # @param JumpDomain: 调用链接域名。http:// 或者 https:// 开头，不能/结尾
        # @type JumpDomain: String
        # @param JumpUrl: 自定义跳转链接。
        # @type JumpUrl: String

        attr_accessor :NoticeModes, :DashboardTime, :TemplateVariables, :Timezone, :SubscribeLanguage, :JumpDomain, :JumpUrl

        def initialize(noticemodes=nil, dashboardtime=nil, templatevariables=nil, timezone=nil, subscribelanguage=nil, jumpdomain=nil, jumpurl=nil)
          @NoticeModes = noticemodes
          @DashboardTime = dashboardtime
          @TemplateVariables = templatevariables
          @Timezone = timezone
          @SubscribeLanguage = subscribelanguage
          @JumpDomain = jumpdomain
          @JumpUrl = jumpurl
        end

        def deserialize(params)
          unless params['NoticeModes'].nil?
            @NoticeModes = []
            params['NoticeModes'].each do |i|
              dashboardnoticemode_tmp = DashboardNoticeMode.new
              dashboardnoticemode_tmp.deserialize(i)
              @NoticeModes << dashboardnoticemode_tmp
            end
          end
          @DashboardTime = params['DashboardTime']
          unless params['TemplateVariables'].nil?
            @TemplateVariables = []
            params['TemplateVariables'].each do |i|
              dashboardtemplatevariable_tmp = DashboardTemplateVariable.new
              dashboardtemplatevariable_tmp.deserialize(i)
              @TemplateVariables << dashboardtemplatevariable_tmp
            end
          end
          @Timezone = params['Timezone']
          @SubscribeLanguage = params['SubscribeLanguage']
          @JumpDomain = params['JumpDomain']
          @JumpUrl = params['JumpUrl']
        end
      end

      # 仪表盘订阅信息
      class DashboardSubscribeInfo < TencentCloud::Common::AbstractModel
        # @param Id: 仪表盘订阅id。
        # @type Id: Integer
        # @param Name: 仪表盘订阅名称。
        # @type Name: String
        # @param DashboardId: 仪表盘id。
        # @type DashboardId: String
        # @param Cron: 仪表盘订阅时间。
        # @type Cron: String
        # @param SubscribeData: 仪表盘订阅数据。
        # @type SubscribeData: :class:`Tencentcloud::Cls.v20201016.models.DashboardSubscribeData`
        # @param CreateTime: 仪表盘订阅记录创建时间。格式：`YYYY-MM-DD HH:MM:SS`
        # @type CreateTime: String
        # @param UpdateTime: 仪表盘订阅记录更新时间。格式：`YYYY-MM-DD HH:MM:SS`
        # @type UpdateTime: String
        # @param LastTime: 仪表盘订阅记录最后一次发送成功时间。格式：`YYYY-MM-DD HH:MM:SS`
        # @type LastTime: String
        # @param Uin: 腾讯云主账号Id。
        # @type Uin: Integer
        # @param SubUin: 腾讯云主账号下的子账号Id。
        # @type SubUin: Integer
        # @param LastStatus: 仪表盘订阅记录最后一次发送的状态。success：全部发送成功，fail：未发送， partialSuccess：部分发送成功。
        # @type LastStatus: String

        attr_accessor :Id, :Name, :DashboardId, :Cron, :SubscribeData, :CreateTime, :UpdateTime, :LastTime, :Uin, :SubUin, :LastStatus

        def initialize(id=nil, name=nil, dashboardid=nil, cron=nil, subscribedata=nil, createtime=nil, updatetime=nil, lasttime=nil, uin=nil, subuin=nil, laststatus=nil)
          @Id = id
          @Name = name
          @DashboardId = dashboardid
          @Cron = cron
          @SubscribeData = subscribedata
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LastTime = lasttime
          @Uin = uin
          @SubUin = subuin
          @LastStatus = laststatus
        end

        def deserialize(params)
          @Id = params['Id']
          @Name = params['Name']
          @DashboardId = params['DashboardId']
          @Cron = params['Cron']
          unless params['SubscribeData'].nil?
            @SubscribeData = DashboardSubscribeData.new
            @SubscribeData.deserialize(params['SubscribeData'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LastTime = params['LastTime']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @LastStatus = params['LastStatus']
        end
      end

      # 仪表盘订阅模板变量
      class DashboardTemplateVariable < TencentCloud::Common::AbstractModel
        # @param Key: key的值
        # @type Key: String
        # @param Values: key对应的values取值values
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

      # 仪表盘关联的topic信息
      class DashboardTopicInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: 主题id
        # @type TopicId: String
        # @param Region: topic所在的地域。
        # - 1:广州
        # - 4:上海
        # - 5:中国香港
        # - 7:上海金融
        # - 8:北京
        # - 9:新加坡
        # - 11:深圳金融
        # - 15:硅谷
        # - 16:成都
        # - 17:法兰克福
        # - 18:首尔
        # - 19:重庆
        # - 22:弗吉尼亚
        # - 23:曼谷
        # - 25:东京
        # - 33:南京
        # - 36:天津
        # - 39:台北
        # - 46:北京金融
        # - 72:雅加达
        # - 74:圣保罗
        # - 78:上海自动驾驶云
        # @type Region: String

        attr_accessor :TopicId, :Region

        def initialize(topicid=nil, region=nil)
          @TopicId = topicid
          @Region = region
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Region = params['Region']
        end
      end

      # 数据加工的资源信息
      class DataTransformResouceInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Alias: <p>别名<br>限制：不能包含字符 |。</p>
        # @type Alias: String
        # @param IsCrossAccount: <p>是否是跨账号主题，false不是跨账号主题，true是跨账号主题</p><p>默认值：false</p>
        # @type IsCrossAccount: Boolean
        # @param RoleARN: <p>跨账号场景下，被投递账号给投递账号创建的角色ARN值，在被投递账号的角色里查找</p>
        # @type RoleARN: String
        # @param ExternalId: <p>外部ID值，可以在被投递账号的角色-载体里找到该值</p>
        # @type ExternalId: String
        # @param TopicName: <p>目标日志主题的名称,当DataTransformType=1(前置加工任务)时, 该值和源日志主题名称的值相同.</p>
        # @type TopicName: String
        # @param LogsetName: <p>日志集的名称</p>
        # @type LogsetName: String

        attr_accessor :TopicId, :Alias, :IsCrossAccount, :RoleARN, :ExternalId, :TopicName, :LogsetName

        def initialize(topicid=nil, _alias=nil, iscrossaccount=nil, rolearn=nil, externalid=nil, topicname=nil, logsetname=nil)
          @TopicId = topicid
          @Alias = _alias
          @IsCrossAccount = iscrossaccount
          @RoleARN = rolearn
          @ExternalId = externalid
          @TopicName = topicname
          @LogsetName = logsetname
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Alias = params['Alias']
          @IsCrossAccount = params['IsCrossAccount']
          @RoleARN = params['RoleARN']
          @ExternalId = params['ExternalId']
          @TopicName = params['TopicName']
          @LogsetName = params['LogsetName']
        end
      end

      # 外部表SQL信息
      class DataTransformSqlDataSource < TencentCloud::Common::AbstractModel
        # @param DataSource: 数据源类型 1:MySql;2:自建mysql;3:pgsql
        # @type DataSource: Integer
        # @param Region: InstanceId所属地域。例如：ap-guangzhou
        # @type Region: String
        # @param InstanceId: 实例Id。
        # - 当DataSource为1时，表示云数据库Mysql 实例id，如：cdb-zxcvbnm
        # @type InstanceId: String
        # @param User: mysql访问用户名
        # @type User: String
        # @param AliasName: 别名。数据加工语句中使用
        # @type AliasName: String
        # @param Password: mysql访问密码。
        # @type Password: String

        attr_accessor :DataSource, :Region, :InstanceId, :User, :AliasName, :Password

        def initialize(datasource=nil, region=nil, instanceid=nil, user=nil, aliasname=nil, password=nil)
          @DataSource = datasource
          @Region = region
          @InstanceId = instanceid
          @User = user
          @AliasName = aliasname
          @Password = password
        end

        def deserialize(params)
          @DataSource = params['DataSource']
          @Region = params['Region']
          @InstanceId = params['InstanceId']
          @User = params['User']
          @AliasName = params['AliasName']
          @Password = params['Password']
        end
      end

      # 数据加工任务基本详情
      class DataTransformTaskInfo < TencentCloud::Common::AbstractModel
        # @param Name: <p>数据加工任务名称</p>
        # @type Name: String
        # @param TaskId: <p>数据加工任务id</p>
        # @type TaskId: String
        # @param EnableFlag: <p>任务启用状态，默认为1，正常开启,  2关闭</p>
        # @type EnableFlag: Integer
        # @param Type: <p>加工任务类型，1： DSL(使用自定义加工语言的加工任务)， 2：SQL(使用sql的加工任务)</p>
        # @type Type: Integer
        # @param SrcTopicId: <p>源日志主题ID,当DataTransformType=1,代表当前任务的类型是前置加工任务,该值和目标日志主题的ID值相同.</p>
        # @type SrcTopicId: String
        # @param Status: <p>当前加工任务状态（1准备中/2运行中/3停止中/4已停止）</p>
        # @type Status: Integer
        # @param CreateTime: <p>创建时间<br>时间格式：yyyy-MM-dd HH:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>最近修改时间<br>时间格式：yyyy-MM-dd HH:mm:ss</p>
        # @type UpdateTime: String
        # @param LastEnableTime: <p>最后启用时间，如果需要重建集群，修改该时间<br>时间格式：yyyy-MM-dd HH:mm:ss</p>
        # @type LastEnableTime: String
        # @param SrcTopicName: <p>源日志主题名称,当DataTransformType=1,代表当前任务的类型是前置加工任务,该值和目标日志主题名称的值相同.</p>
        # @type SrcTopicName: String
        # @param LogsetId: <p>日志集id</p>
        # @type LogsetId: String
        # @param DstResources: <p>加工任务目的topic_id以及别名</p>
        # @type DstResources: Array
        # @param EtlContent: <p>加工逻辑函数。</p>
        # @type EtlContent: String
        # @param BackupTopicID: <p>兜底topic_id</p>
        # @type BackupTopicID: String
        # @param BackupGiveUpData: <p>超限之后是否丢弃日志数据</p>
        # @type BackupGiveUpData: Boolean
        # @param HasServicesLog: <p>是否开启投递服务日志。 1关闭,2开启</p>
        # @type HasServicesLog: Integer
        # @param TaskDstCount: <p>任务目标日志主题数量</p>
        # @type TaskDstCount: Integer
        # @param DataTransformType: <p>数据加工类型。0：标准加工任务；1：前置加工任务。当该值=1时, 源日志主题和目标日志主题的名称和ID相同.</p><p>枚举值：</p><ul><li>1： 前置加工任务</li><li>0： 标准加工任务</li></ul>
        # @type DataTransformType: Integer
        # @param KeepFailureLog: <p>保留失败日志状态。 1:不保留，2:保留</p>
        # @type KeepFailureLog: Integer
        # @param FailureLogKey: <p>失败日志的字段名称</p>
        # @type FailureLogKey: String
        # @param ProcessFromTimestamp: <p>指定加工数据的开始时间，秒级时间戳。</p><ul><li>日志主题生命周期内的任意时间范围，如果超出了生命周期,只处理生命周期内有数据的部分。</li></ul>
        # @type ProcessFromTimestamp: Integer
        # @param ProcessToTimestamp: <p>指定加工数据的结束时间，秒级时间戳。</p><ol><li>不可指定未来的时间</li><li>不填则表示持续执行</li></ol>
        # @type ProcessToTimestamp: Integer
        # @param DataTransformSqlDataSources: <p>sql数据源信息</p>
        # @type DataTransformSqlDataSources: Array
        # @param EnvInfos: <p>环境变量</p>
        # @type EnvInfos: Array
        # @param Describe: <p>前置加工任务源主题、目标主题说明</p>
        # @type Describe: String

        attr_accessor :Name, :TaskId, :EnableFlag, :Type, :SrcTopicId, :Status, :CreateTime, :UpdateTime, :LastEnableTime, :SrcTopicName, :LogsetId, :DstResources, :EtlContent, :BackupTopicID, :BackupGiveUpData, :HasServicesLog, :TaskDstCount, :DataTransformType, :KeepFailureLog, :FailureLogKey, :ProcessFromTimestamp, :ProcessToTimestamp, :DataTransformSqlDataSources, :EnvInfos, :Describe

        def initialize(name=nil, taskid=nil, enableflag=nil, type=nil, srctopicid=nil, status=nil, createtime=nil, updatetime=nil, lastenabletime=nil, srctopicname=nil, logsetid=nil, dstresources=nil, etlcontent=nil, backuptopicid=nil, backupgiveupdata=nil, hasserviceslog=nil, taskdstcount=nil, datatransformtype=nil, keepfailurelog=nil, failurelogkey=nil, processfromtimestamp=nil, processtotimestamp=nil, datatransformsqldatasources=nil, envinfos=nil, describe=nil)
          @Name = name
          @TaskId = taskid
          @EnableFlag = enableflag
          @Type = type
          @SrcTopicId = srctopicid
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LastEnableTime = lastenabletime
          @SrcTopicName = srctopicname
          @LogsetId = logsetid
          @DstResources = dstresources
          @EtlContent = etlcontent
          @BackupTopicID = backuptopicid
          @BackupGiveUpData = backupgiveupdata
          @HasServicesLog = hasserviceslog
          @TaskDstCount = taskdstcount
          @DataTransformType = datatransformtype
          @KeepFailureLog = keepfailurelog
          @FailureLogKey = failurelogkey
          @ProcessFromTimestamp = processfromtimestamp
          @ProcessToTimestamp = processtotimestamp
          @DataTransformSqlDataSources = datatransformsqldatasources
          @EnvInfos = envinfos
          @Describe = describe
        end

        def deserialize(params)
          @Name = params['Name']
          @TaskId = params['TaskId']
          @EnableFlag = params['EnableFlag']
          @Type = params['Type']
          @SrcTopicId = params['SrcTopicId']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @LastEnableTime = params['LastEnableTime']
          @SrcTopicName = params['SrcTopicName']
          @LogsetId = params['LogsetId']
          unless params['DstResources'].nil?
            @DstResources = []
            params['DstResources'].each do |i|
              datatransformresouceinfo_tmp = DataTransformResouceInfo.new
              datatransformresouceinfo_tmp.deserialize(i)
              @DstResources << datatransformresouceinfo_tmp
            end
          end
          @EtlContent = params['EtlContent']
          @BackupTopicID = params['BackupTopicID']
          @BackupGiveUpData = params['BackupGiveUpData']
          @HasServicesLog = params['HasServicesLog']
          @TaskDstCount = params['TaskDstCount']
          @DataTransformType = params['DataTransformType']
          @KeepFailureLog = params['KeepFailureLog']
          @FailureLogKey = params['FailureLogKey']
          @ProcessFromTimestamp = params['ProcessFromTimestamp']
          @ProcessToTimestamp = params['ProcessToTimestamp']
          unless params['DataTransformSqlDataSources'].nil?
            @DataTransformSqlDataSources = []
            params['DataTransformSqlDataSources'].each do |i|
              datatransformsqldatasource_tmp = DataTransformSqlDataSource.new
              datatransformsqldatasource_tmp.deserialize(i)
              @DataTransformSqlDataSources << datatransformsqldatasource_tmp
            end
          end
          unless params['EnvInfos'].nil?
            @EnvInfos = []
            params['EnvInfos'].each do |i|
              envinfo_tmp = EnvInfo.new
              envinfo_tmp.deserialize(i)
              @EnvInfos << envinfo_tmp
            end
          end
          @Describe = params['Describe']
        end
      end

      # DeleteAgentApplication请求参数结构体
      class DeleteAgentApplicationRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String
        # @param DeleteTopics: <p>是否删除agent应用关联的主题</p><p>枚举值：</p><ul><li>false： 不删除agent应用关联的主题</li><li>true： 删除agent应用关联的主题</li></ul><p>默认值：false</p>
        # @type DeleteTopics: Boolean

        attr_accessor :ApplicationId, :DeleteTopics

        def initialize(applicationid=nil, deletetopics=nil)
          @ApplicationId = applicationid
          @DeleteTopics = deletetopics
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @DeleteTopics = params['DeleteTopics']
        end
      end

      # DeleteAgentApplication返回参数结构体
      class DeleteAgentApplicationResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAlarmNotice请求参数结构体
      class DeleteAlarmNoticeRequest < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: 通知渠道组ID。-通过[获取通知渠道组列表](https://cloud.tencent.com/document/api/614/56462)获取通知渠道组ID
        # @type AlarmNoticeId: String

        attr_accessor :AlarmNoticeId

        def initialize(alarmnoticeid=nil)
          @AlarmNoticeId = alarmnoticeid
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
        end
      end

      # DeleteAlarmNotice返回参数结构体
      class DeleteAlarmNoticeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAlarm请求参数结构体
      class DeleteAlarmRequest < TencentCloud::Common::AbstractModel
        # @param AlarmId: 告警策略ID。
        # @type AlarmId: String

        attr_accessor :AlarmId

        def initialize(alarmid=nil)
          @AlarmId = alarmid
        end

        def deserialize(params)
          @AlarmId = params['AlarmId']
        end
      end

      # DeleteAlarm返回参数结构体
      class DeleteAlarmResponse < TencentCloud::Common::AbstractModel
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

      # DeleteAlarmShield请求参数结构体
      class DeleteAlarmShieldRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 屏蔽规则id。通过[获取告警屏蔽配置规则](https://cloud.tencent.com/document/api/614/103650)获取屏蔽规则ID
        # @type TaskId: String
        # @param AlarmNoticeId: 通知渠道组id。通过[获取告警屏蔽配置规则](https://cloud.tencent.com/document/api/614/103650)获取通知渠道组id
        # @type AlarmNoticeId: String

        attr_accessor :TaskId, :AlarmNoticeId

        def initialize(taskid=nil, alarmnoticeid=nil)
          @TaskId = taskid
          @AlarmNoticeId = alarmnoticeid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @AlarmNoticeId = params['AlarmNoticeId']
        end
      end

      # DeleteAlarmShield返回参数结构体
      class DeleteAlarmShieldResponse < TencentCloud::Common::AbstractModel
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

      # DeleteApiKey请求参数结构体
      class DeleteApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ApiKeyId: <p>API Key ID</p>
        # @type ApiKeyId: String

        attr_accessor :ApplicationId, :ApiKeyId

        def initialize(applicationid=nil, apikeyid=nil)
          @ApplicationId = applicationid
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # DeleteApiKey返回参数结构体
      class DeleteApiKeyResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCLSDeliverTask请求参数结构体
      class DeleteCLSDeliverTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteCLSDeliverTask返回参数结构体
      class DeleteCLSDeliverTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCloudProductLogCollection请求参数结构体
      class DeleteCloudProductLogCollectionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param AssumerName: <p>云产品标识，支持枚举：CDS、CWP、CDB、TDSQL-C、MongoDB、TDStore、DCDB、MariaDB、PostgreSQL、BH、APIS</p>
        # @type AssumerName: String
        # @param LogType: <p>日志类型，支持枚举：CDS-AUDIT、CDS-RISK、CDB-AUDIT、TDSQL-C-AUDIT、MongoDB-AUDIT、MongoDB-SlowLog、MongoDB-ErrorLog、TDMYSQL-SLOW、DCDB-AUDIT、DCDB-SLOW、DCDB-ERROR、MariaDB-AUDIT、MariaDB-SLOW、MariaDB-ERROR、PostgreSQL-SLOW、PostgreSQL-ERROR、PostgreSQL-AUDIT、BH-FILELOG、BH-COMMANDLOG、APIS-ACCESS</p>
        # @type LogType: String
        # @param CloudProductRegion: <p>云产品地域。 不同日志类型(LogType)地域入参格式存在差异， 请参考如下示例：</p><ul><li>CDS所有日志类型：ap-guangzhou</li><li>CDB-AUDIT: gz</li><li>TDSQL-C-AUDIT: gz</li><li>MongoDB-AUDIT: gz</li><li>MongoDB-SlowLog：ap-guangzhou</li><li>MongoDB-ErrorLog：ap-guangzhou</li><li>TDMYSQL-SLOW：gz</li><li>DCDB所有日志类型：gz</li><li>MariaDB所有日志类型：gz</li><li>PostgreSQL所有日志类型：gz</li><li>BH所有日志类型：overseas-polaris(中国香港地区和其他)/fsi-polaris(金融区)/general-polaris(普通区)/intl-sg-prod(国际站)</li><li>APIS所有日志类型：gz</li></ul>
        # @type CloudProductRegion: String
        # @param IsDeleteTopic: <p>是否删除关联的topic</p>
        # @type IsDeleteTopic: Boolean
        # @param IsDeleteLogset: <p>是否删除关联的logset。如果logset下还有topic的话，不会进行删除</p>
        # @type IsDeleteLogset: Boolean

        attr_accessor :InstanceId, :AssumerName, :LogType, :CloudProductRegion, :IsDeleteTopic, :IsDeleteLogset

        def initialize(instanceid=nil, assumername=nil, logtype=nil, cloudproductregion=nil, isdeletetopic=nil, isdeletelogset=nil)
          @InstanceId = instanceid
          @AssumerName = assumername
          @LogType = logtype
          @CloudProductRegion = cloudproductregion
          @IsDeleteTopic = isdeletetopic
          @IsDeleteLogset = isdeletelogset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AssumerName = params['AssumerName']
          @LogType = params['LogType']
          @CloudProductRegion = params['CloudProductRegion']
          @IsDeleteTopic = params['IsDeleteTopic']
          @IsDeleteLogset = params['IsDeleteLogset']
        end
      end

      # DeleteCloudProductLogCollection返回参数结构体
      class DeleteCloudProductLogCollectionResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>枚举值，0创建中 1创建完成 2删除中 3删除完成</p>
        # @type Status: Integer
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

      # DeleteConfigExtra请求参数结构体
      class DeleteConfigExtraRequest < TencentCloud::Common::AbstractModel
        # @param ConfigExtraId: 特殊采集规则扩展配置ID
        # - 通过[获取特殊采集配置](https://cloud.tencent.com/document/api/614/71164)特殊采集规则扩展配置ID。
        # @type ConfigExtraId: String

        attr_accessor :ConfigExtraId

        def initialize(configextraid=nil)
          @ConfigExtraId = configextraid
        end

        def deserialize(params)
          @ConfigExtraId = params['ConfigExtraId']
        end
      end

      # DeleteConfigExtra返回参数结构体
      class DeleteConfigExtraResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConfigFromMachineGroup请求参数结构体
      class DeleteConfigFromMachineGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param ConfigId: 采集配置ID
        #  - 通过[获取采集规则配置](https://cloud.tencent.com/document/product/614/58616)获取采集配置Id。
        # @type ConfigId: String

        attr_accessor :GroupId, :ConfigId

        def initialize(groupid=nil, configid=nil)
          @GroupId = groupid
          @ConfigId = configid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @ConfigId = params['ConfigId']
        end
      end

      # DeleteConfigFromMachineGroup返回参数结构体
      class DeleteConfigFromMachineGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConfig请求参数结构体
      class DeleteConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集配置ID
        #  - 通过[获取采集规则配置](https://cloud.tencent.com/document/product/614/58616)获取采集配置Id。
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DeleteConfig返回参数结构体
      class DeleteConfigResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsole请求参数结构体
      class DeleteConsoleRequest < TencentCloud::Common::AbstractModel
        # @param ConsoleId: <p>DataSight控制台Id</p>
        # @type ConsoleId: String

        attr_accessor :ConsoleId

        def initialize(consoleid=nil)
          @ConsoleId = consoleid
        end

        def deserialize(params)
          @ConsoleId = params['ConsoleId']
        end
      end

      # DeleteConsole返回参数结构体
      class DeleteConsoleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsoleSharing请求参数结构体
      class DeleteConsoleSharingRequest < TencentCloud::Common::AbstractModel
        # @param SharingId: 免密分享Id。
        # - 通过 [获取免密分享列表](https://cloud.tencent.com/document/product/614/109798) 获取免密分享Id。
        # - 通过 [创建免密分享](https://cloud.tencent.com/document/product/614/109800) 获取免密分享Id。
        # @type SharingId: String

        attr_accessor :SharingId

        def initialize(sharingid=nil)
          @SharingId = sharingid
        end

        def deserialize(params)
          @SharingId = params['SharingId']
        end
      end

      # DeleteConsoleSharing返回参数结构体
      class DeleteConsoleSharingResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsumerGroup请求参数结构体
      class DeleteConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 需要删除的消费者组标识
        # @type ConsumerGroup: String
        # @param LogsetId: 日志集id
        # @type LogsetId: String

        attr_accessor :ConsumerGroup, :LogsetId

        def initialize(consumergroup=nil, logsetid=nil)
          @ConsumerGroup = consumergroup
          @LogsetId = logsetid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @LogsetId = params['LogsetId']
        end
      end

      # DeleteConsumerGroup返回参数结构体
      class DeleteConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsumer请求参数结构体
      class DeleteConsumerRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 投递任务绑定的日志主题Id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DeleteConsumer返回参数结构体
      class DeleteConsumerResponse < TencentCloud::Common::AbstractModel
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

      # DeleteCosRecharge请求参数结构体
      class DeleteCosRechargeRequest < TencentCloud::Common::AbstractModel
        # @param Id: COS导入配置Id。
        # - 通过 [获取cos导入配置](https://cloud.tencent.com/document/product/614/88099) 获取COS导入配置Id。
        # @type Id: String
        # @param TopicId: 日志主题Id。
        # -  通过[获取日志主题列表](https://cloud.tencent.com/document/api/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :Id, :TopicId

        def initialize(id=nil, topicid=nil)
          @Id = id
          @TopicId = topicid
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
        end
      end

      # DeleteCosRecharge返回参数结构体
      class DeleteCosRechargeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDashboard请求参数结构体
      class DeleteDashboardRequest < TencentCloud::Common::AbstractModel
        # @param DashboardId: 仪表盘id
        # @type DashboardId: String

        attr_accessor :DashboardId

        def initialize(dashboardid=nil)
          @DashboardId = dashboardid
        end

        def deserialize(params)
          @DashboardId = params['DashboardId']
        end
      end

      # DeleteDashboard返回参数结构体
      class DeleteDashboardResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDashboardSubscribe请求参数结构体
      class DeleteDashboardSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param Id: 仪表盘订阅记录id。通过 [获取仪表盘订阅列表](https://cloud.tencent.com/document/api/614/105779)接口获取Id。
        # @type Id: Integer

        attr_accessor :Id

        def initialize(id=nil)
          @Id = id
        end

        def deserialize(params)
          @Id = params['Id']
        end
      end

      # DeleteDashboardSubscribe返回参数结构体
      class DeleteDashboardSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDataTransform请求参数结构体
      class DeleteDataTransformRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 数据加工任务ID- 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务Id。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteDataTransform返回参数结构体
      class DeleteDataTransformResponse < TencentCloud::Common::AbstractModel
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

      # DeleteDlcDeliver请求参数结构体
      class DeleteDlcDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param TaskId: 任务id。
        # @type TaskId: String

        attr_accessor :TopicId, :TaskId

        def initialize(topicid=nil, taskid=nil)
          @TopicId = topicid
          @TaskId = taskid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TaskId = params['TaskId']
        end
      end

      # DeleteDlcDeliver返回参数结构体
      class DeleteDlcDeliverResponse < TencentCloud::Common::AbstractModel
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

      # DeleteEsRecharge请求参数结构体
      class DeleteEsRechargeRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
        # @type TaskId: String
        # @param TopicId: 任务配置的日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteEsRecharge返回参数结构体
      class DeleteEsRechargeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteExport请求参数结构体
      class DeleteExportRequest < TencentCloud::Common::AbstractModel
        # @param ExportId: 日志导出任务Id
        # - 通过[获取日志下载任务列表](https://cloud.tencent.com/document/product/614/56449)获取日志导出任务Id。
        # @type ExportId: String

        attr_accessor :ExportId

        def initialize(exportid=nil)
          @ExportId = exportid
        end

        def deserialize(params)
          @ExportId = params['ExportId']
        end
      end

      # DeleteExport返回参数结构体
      class DeleteExportResponse < TencentCloud::Common::AbstractModel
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

      # DeleteHostMetricConfig请求参数结构体
      class DeleteHostMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param ConfigId: 采集配置id。
        # @type ConfigId: String

        attr_accessor :TopicId, :ConfigId

        def initialize(topicid=nil, configid=nil)
          @TopicId = topicid
          @ConfigId = configid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ConfigId = params['ConfigId']
        end
      end

      # DeleteHostMetricConfig返回参数结构体
      class DeleteHostMetricConfigResponse < TencentCloud::Common::AbstractModel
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

      # DeleteIndex请求参数结构体
      class DeleteIndexRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DeleteIndex返回参数结构体
      class DeleteIndexResponse < TencentCloud::Common::AbstractModel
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

      # DeleteKafkaRecharge请求参数结构体
      class DeleteKafkaRechargeRequest < TencentCloud::Common::AbstractModel
        # @param Id: Kafka导入配置Id。

        # - 通过 [创建Kafka数据订阅任务](https://cloud.tencent.com/document/product/614/94448)获取Kafka导入配置Id。
        # - 通过 [获取Kafka数据订阅任务列表](https://cloud.tencent.com/document/product/614/94446)获取Kafka导入配置Id。
        # @type Id: String
        # @param TopicId: 导入CLS目标日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :Id, :TopicId

        def initialize(id=nil, topicid=nil)
          @Id = id
          @TopicId = topicid
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
        end
      end

      # DeleteKafkaRecharge返回参数结构体
      class DeleteKafkaRechargeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteLog请求参数结构体
      class DeleteLogRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p><p>仅在创建日志主题时，开启了日志修改/删除开关的主题，支持日志修改/删除。该功能暂时仅面向白名单内客户使用。</p>
        # @type TopicId: String
        # @param From: <p>检索时间范围-开始时间</p><p>单位：ms</p>
        # @type From: Integer
        # @param To: <p>检索时间范围-结束时间</p><p>单位：ms</p>
        # @type To: Integer
        # @param QueryString: <p>日志检索条件，仅支持 CQL 语法，不支持 Lucene 语法</p><p>对符合检索条件的日志进行删除</p>
        # @type QueryString: String

        attr_accessor :TopicId, :From, :To, :QueryString

        def initialize(topicid=nil, from=nil, to=nil, querystring=nil)
          @TopicId = topicid
          @From = from
          @To = to
          @QueryString = querystring
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @From = params['From']
          @To = params['To']
          @QueryString = params['QueryString']
        end
      end

      # DeleteLog返回参数结构体
      class DeleteLogResponse < TencentCloud::Common::AbstractModel
        # @param AffectedRows: <p>影响日志条数</p>
        # @type AffectedRows: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AffectedRows, :RequestId

        def initialize(affectedrows=nil, requestid=nil)
          @AffectedRows = affectedrows
          @RequestId = requestid
        end

        def deserialize(params)
          @AffectedRows = params['AffectedRows']
          @RequestId = params['RequestId']
        end
      end

      # DeleteLogset请求参数结构体
      class DeleteLogsetRequest < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志集Id。通过 [获取日志集列表](https://cloud.tencent.com/document/product/614/58624)获取日志集Id。
        # @type LogsetId: String

        attr_accessor :LogsetId

        def initialize(logsetid=nil)
          @LogsetId = logsetid
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
        end
      end

      # DeleteLogset返回参数结构体
      class DeleteLogsetResponse < TencentCloud::Common::AbstractModel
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

      # DeleteMachineGroupInfo请求参数结构体
      class DeleteMachineGroupInfoRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组Id
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/product/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param MachineGroupType: 机器组类型
        # 目前type支持 ip 和 label
        # @type MachineGroupType: :class:`Tencentcloud::Cls.v20201016.models.MachineGroupTypeInfo`

        attr_accessor :GroupId, :MachineGroupType

        def initialize(groupid=nil, machinegrouptype=nil)
          @GroupId = groupid
          @MachineGroupType = machinegrouptype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          unless params['MachineGroupType'].nil?
            @MachineGroupType = MachineGroupTypeInfo.new
            @MachineGroupType.deserialize(params['MachineGroupType'])
          end
        end
      end

      # DeleteMachineGroupInfo返回参数结构体
      class DeleteMachineGroupInfoResponse < TencentCloud::Common::AbstractModel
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

      # DeleteMachineGroup请求参数结构体
      class DeleteMachineGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组Id
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/product/614/56438)获取机器组Id。
        # @type GroupId: String

        attr_accessor :GroupId

        def initialize(groupid=nil)
          @GroupId = groupid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
        end
      end

      # DeleteMachineGroup返回参数结构体
      class DeleteMachineGroupResponse < TencentCloud::Common::AbstractModel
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

      # DeleteMetricConfig请求参数结构体
      class DeleteMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param ConfigId: 指标采集配置id。
        # @type ConfigId: String

        attr_accessor :TopicId, :ConfigId

        def initialize(topicid=nil, configid=nil)
          @TopicId = topicid
          @ConfigId = configid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ConfigId = params['ConfigId']
        end
      end

      # DeleteMetricConfig返回参数结构体
      class DeleteMetricConfigResponse < TencentCloud::Common::AbstractModel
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

      # DeleteMetricSubscribe请求参数结构体
      class DeleteMetricSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 指标采集任务id
        # @type TaskId: String
        # @param TopicId: 指标采集任务配置的日志主题id。
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteMetricSubscribe返回参数结构体
      class DeleteMetricSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteNetworkApplication请求参数结构体
      class DeleteNetworkApplicationRequest < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: <p>网络应用id。</p>
        # @type NetworkAppId: String

        attr_accessor :NetworkAppId

        def initialize(networkappid=nil)
          @NetworkAppId = networkappid
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
        end
      end

      # DeleteNetworkApplication返回参数结构体
      class DeleteNetworkApplicationResponse < TencentCloud::Common::AbstractModel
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

      # DeleteNoticeContent请求参数结构体
      class DeleteNoticeContentRequest < TencentCloud::Common::AbstractModel
        # @param NoticeContentId: 通知内容模板ID。-通过[获取通知内容模板](https://cloud.tencent.com/document/api/614/111714)获取通知内容模版ID
        # @type NoticeContentId: String

        attr_accessor :NoticeContentId

        def initialize(noticecontentid=nil)
          @NoticeContentId = noticecontentid
        end

        def deserialize(params)
          @NoticeContentId = params['NoticeContentId']
        end
      end

      # DeleteNoticeContent返回参数结构体
      class DeleteNoticeContentResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRecordingRuleTask请求参数结构体
      class DeleteRecordingRuleTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteRecordingRuleTask返回参数结构体
      class DeleteRecordingRuleTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRecordingRuleYamlTask请求参数结构体
      class DeleteRecordingRuleYamlTaskRequest < TencentCloud::Common::AbstractModel
        # @param YamlId: <p>任务ID</p>
        # @type YamlId: String
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String

        attr_accessor :YamlId, :TopicId

        def initialize(yamlid=nil, topicid=nil)
          @YamlId = yamlid
          @TopicId = topicid
        end

        def deserialize(params)
          @YamlId = params['YamlId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteRecordingRuleYamlTask返回参数结构体
      class DeleteRecordingRuleYamlTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRemoteWriteTask请求参数结构体
      class DeleteRemoteWriteTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: RemoteWrite导入任务ID
        # @type TaskId: String
        # @param TopicId: 日志主题ID
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteRemoteWriteTask返回参数结构体
      class DeleteRemoteWriteTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteResourceGraphProductIngestTask请求参数结构体
      class DeleteResourceGraphProductIngestTaskRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String

        attr_accessor :ResourceGraphId, :TaskId

        def initialize(resourcegraphid=nil, taskid=nil)
          @ResourceGraphId = resourcegraphid
          @TaskId = taskid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @TaskId = params['TaskId']
        end
      end

      # DeleteResourceGraphProductIngestTask返回参数结构体
      class DeleteResourceGraphProductIngestTaskResponse < TencentCloud::Common::AbstractModel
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

      # DeleteResourceGraph请求参数结构体
      class DeleteResourceGraphRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>待删除的资源图谱id</p>
        # @type ResourceGraphId: String

        attr_accessor :ResourceGraphId

        def initialize(resourcegraphid=nil)
          @ResourceGraphId = resourcegraphid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
        end
      end

      # DeleteResourceGraph返回参数结构体
      class DeleteResourceGraphResponse < TencentCloud::Common::AbstractModel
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

      # DeleteS3Recharge请求参数结构体
      class DeleteS3RechargeRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>导入任务Id</p>
        # @type TaskId: String
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/api/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteS3Recharge返回参数结构体
      class DeleteS3RechargeResponse < TencentCloud::Common::AbstractModel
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

      # DeleteScheduledSql请求参数结构体
      class DeleteScheduledSqlRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，通过[获取定时SQL分析任务列表](https://cloud.tencent.com/document/product/614/95519)获取
        # @type TaskId: String
        # @param SrcTopicId: 源日志主题ID，通过[获取定时SQL分析任务列表](https://cloud.tencent.com/document/product/614/95519)获取
        # @type SrcTopicId: String

        attr_accessor :TaskId, :SrcTopicId

        def initialize(taskid=nil, srctopicid=nil)
          @TaskId = taskid
          @SrcTopicId = srctopicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SrcTopicId = params['SrcTopicId']
        end
      end

      # DeleteScheduledSql返回参数结构体
      class DeleteScheduledSqlResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSearchView请求参数结构体
      class DeleteSearchViewRequest < TencentCloud::Common::AbstractModel
        # @param ViewId: <p>视图ID</p>
        # @type ViewId: String

        attr_accessor :ViewId

        def initialize(viewid=nil)
          @ViewId = viewid
        end

        def deserialize(params)
          @ViewId = params['ViewId']
        end
      end

      # DeleteSearchView返回参数结构体
      class DeleteSearchViewResponse < TencentCloud::Common::AbstractModel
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

      # DeleteShipper请求参数结构体
      class DeleteShipperRequest < TencentCloud::Common::AbstractModel
        # @param ShipperId: 投递规则Id。
        # - 通过 [获取投递任务列表](https://cloud.tencent.com/document/product/614/58745)获取ShipperId。
        # @type ShipperId: String

        attr_accessor :ShipperId

        def initialize(shipperid=nil)
          @ShipperId = shipperid
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
        end
      end

      # DeleteShipper返回参数结构体
      class DeleteShipperResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSplunkDeliver请求参数结构体
      class DeleteSplunkDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id
        # @type TaskId: String
        # @param TopicId: 日志主题id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TaskId, :TopicId

        def initialize(taskid=nil, topicid=nil)
          @TaskId = taskid
          @TopicId = topicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
        end
      end

      # DeleteSplunkDeliver返回参数结构体
      class DeleteSplunkDeliverResponse < TencentCloud::Common::AbstractModel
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

      # DeleteTopic请求参数结构体
      class DeleteTopicRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 主题ID- 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DeleteTopic返回参数结构体
      class DeleteTopicResponse < TencentCloud::Common::AbstractModel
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

      # DeleteWebCallback请求参数结构体
      class DeleteWebCallbackRequest < TencentCloud::Common::AbstractModel
        # @param WebCallbackId: 告警渠道回调配置ID。-通过[获取告警渠道回调配置列表](https://cloud.tencent.com/document/api/614/115229)获取告警渠道回调配置ID
        # @type WebCallbackId: String

        attr_accessor :WebCallbackId

        def initialize(webcallbackid=nil)
          @WebCallbackId = webcallbackid
        end

        def deserialize(params)
          @WebCallbackId = params['WebCallbackId']
        end
      end

      # DeleteWebCallback返回参数结构体
      class DeleteWebCallbackResponse < TencentCloud::Common::AbstractModel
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

      # 投递配置入参
      class DeliverConfig < TencentCloud::Common::AbstractModel
        # @param Region: 地域信息。

        # 示例：
        #  ap-guangzhou  广州地域；
        # ap-nanjing 南京地域。

        # 详细信息请查看官网[地域和访问域名](https://cloud.tencent.com/document/product/614/18940)

        # @type Region: String
        # @param TopicId: 日志主题ID。-通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题ID
        # @type TopicId: String
        # @param Scope: 投递数据范围。

        # 0: 全部日志, 包括告警策略日常周期执行的所有日志，也包括告警策略变更产生的日志，默认值

        # 1:仅告警触发及恢复日志
        # @type Scope: Integer

        attr_accessor :Region, :TopicId, :Scope

        def initialize(region=nil, topicid=nil, scope=nil)
          @Region = region
          @TopicId = topicid
          @Scope = scope
        end

        def deserialize(params)
          @Region = params['Region']
          @TopicId = params['TopicId']
          @Scope = params['Scope']
        end
      end

      # 投递规则
      class DeliverRule < TencentCloud::Common::AbstractModel
        # @param DataScope: <p>数据投递范围。</p><p>枚举值：</p><ul><li>1： 历史+新增数据</li><li>2： 自定义时间范围</li><li>3： 仅新增</li></ul>
        # @type DataScope: Integer
        # @param StartTime: <p>开始时间</p><p>单位：秒级时间戳</p><p>DataScope为1、2时必填；DataScope为3时不填写</p>
        # @type StartTime: Integer
        # @param EndTime: <p>结束时间，不填则持续投递</p><p>单位：秒级时间戳</p><p>DataScope为2时必填；DataScope为1、3时不填写</p>
        # @type EndTime: Integer

        attr_accessor :DataScope, :StartTime, :EndTime

        def initialize(datascope=nil, starttime=nil, endtime=nil)
          @DataScope = datascope
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @DataScope = params['DataScope']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # 返回的内容
      class Delta < TencentCloud::Common::AbstractModel
        # @param Role: <p>角色</p><p>枚举值：</p><ul><li>user： 用户</li><li>assistant： AI助手</li></ul>
        # @type Role: String
        # @param Content: <p>内容详情</p>
        # @type Content: String
        # @param ReasoningContent: <p>思维链内容。<br>用于展示模型思考过程，仅深度思考模式可用。仅作为输出参数返回，在进行多轮对话时，无需传入输入参数中。</p>
        # @type ReasoningContent: String
        # @param ToolCalls: <p>模型生成的工具调用。仅支持输出参数返回。<br>对于每一次的输出值应该以Id为标识对Type、Name、Arguments字段进行合并。</p>
        # @type ToolCalls: Array

        attr_accessor :Role, :Content, :ReasoningContent, :ToolCalls

        def initialize(role=nil, content=nil, reasoningcontent=nil, toolcalls=nil)
          @Role = role
          @Content = content
          @ReasoningContent = reasoningcontent
          @ToolCalls = toolcalls
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
          @ReasoningContent = params['ReasoningContent']
          unless params['ToolCalls'].nil?
            @ToolCalls = []
            params['ToolCalls'].each do |i|
              toolcall_tmp = ToolCall.new
              toolcall_tmp.deserialize(i)
              @ToolCalls << toolcall_tmp
            end
          end
        end
      end

      # 拓扑图（节点 + 边）
      class DependencyTopology < TencentCloud::Common::AbstractModel
        # @param Nodes: 节点列表
        # @type Nodes: Array
        # @param Edges: 边列表
        # @type Edges: Array

        attr_accessor :Nodes, :Edges

        def initialize(nodes=nil, edges=nil)
          @Nodes = nodes
          @Edges = edges
        end

        def deserialize(params)
          unless params['Nodes'].nil?
            @Nodes = []
            params['Nodes'].each do |i|
              topologynode_tmp = TopologyNode.new
              topologynode_tmp.deserialize(i)
              @Nodes << topologynode_tmp
            end
          end
          unless params['Edges'].nil?
            @Edges = []
            params['Edges'].each do |i|
              topologyedge_tmp = TopologyEdge.new
              topologyedge_tmp.deserialize(i)
              @Edges << topologyedge_tmp
            end
          end
        end
      end

      # DescribeAgentApplications请求参数结构体
      class DescribeAgentApplicationsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>过滤项</p><ul><li><p>applicationName<br>按照【应用名称】进行过滤。模糊匹配方式查询。<br>类型：String<br>必选：否</p></li><li><p>applicationId<br>按照【应用id】进行过滤。<br>类型：String<br>必选：否</p></li><li><p>accessType<br>按照【接入类型】进行过滤。<br>类型：String<br>支持：<code>Langfuse</code><br>必选：否</p></li></ul><p>每次请求的Filters的上限为10，Filter.Values的上限为10。</p>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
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

      # DescribeAgentApplications返回参数结构体
      class DescribeAgentApplicationsResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>符合查询条件的大模型性能剖析任务列表</p>
        # @type Infos: Array
        # @param Total: <p>符合查询条件的任务总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              agentapplicationinfo_tmp = AgentApplicationInfo.new
              agentapplicationinfo_tmp.deserialize(i)
              @Infos << agentapplicationinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAgentConfigs请求参数结构体
      class DescribeAgentConfigsRequest < TencentCloud::Common::AbstractModel
        # @param AgentVersion: <p>agent的版本号</p>
        # @type AgentVersion: String
        # @param AgentIp: <p>agent的IP地址</p>
        # @type AgentIp: String
        # @param Labels: <p>机器组标签列表</p>
        # @type Labels: Array
        # @param InstanceId: <p>agent的instance id</p>
        # @type InstanceId: String

        attr_accessor :AgentVersion, :AgentIp, :Labels, :InstanceId

        def initialize(agentversion=nil, agentip=nil, labels=nil, instanceid=nil)
          @AgentVersion = agentversion
          @AgentIp = agentip
          @Labels = labels
          @InstanceId = instanceid
        end

        def deserialize(params)
          @AgentVersion = params['AgentVersion']
          @AgentIp = params['AgentIp']
          @Labels = params['Labels']
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeAgentConfigs返回参数结构体
      class DescribeAgentConfigsResponse < TencentCloud::Common::AbstractModel
        # @param LogConfigs: <p>采集配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogConfigs: Array
        # @param ServiceLogConfigs: <p>服务日志的配置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ServiceLogConfigs: Array
        # @param LastVersion: <p>弃用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastVersion: String
        # @param NeedUpdate: <p>弃用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NeedUpdate: Boolean
        # @param URL: <p>弃用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type URL: String
        # @param FileMd5: <p>弃用</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FileMd5: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogConfigs, :ServiceLogConfigs, :LastVersion, :NeedUpdate, :URL, :FileMd5, :RequestId

        def initialize(logconfigs=nil, servicelogconfigs=nil, lastversion=nil, needupdate=nil, url=nil, filemd5=nil, requestid=nil)
          @LogConfigs = logconfigs
          @ServiceLogConfigs = servicelogconfigs
          @LastVersion = lastversion
          @NeedUpdate = needupdate
          @URL = url
          @FileMd5 = filemd5
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LogConfigs'].nil?
            @LogConfigs = []
            params['LogConfigs'].each do |i|
              logconfiginfo_tmp = LogConfigInfo.new
              logconfiginfo_tmp.deserialize(i)
              @LogConfigs << logconfiginfo_tmp
            end
          end
          unless params['ServiceLogConfigs'].nil?
            @ServiceLogConfigs = []
            params['ServiceLogConfigs'].each do |i|
              servicelogconfiginfo_tmp = ServiceLogConfigInfo.new
              servicelogconfiginfo_tmp.deserialize(i)
              @ServiceLogConfigs << servicelogconfiginfo_tmp
            end
          end
          @LastVersion = params['LastVersion']
          @NeedUpdate = params['NeedUpdate']
          @URL = params['URL']
          @FileMd5 = params['FileMd5']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAlarmNotices请求参数结构体
      class DescribeAlarmNoticesRequest < TencentCloud::Common::AbstractModel
        # @param Filters: name
        # 按照【通知渠道组名称】进行过滤。
        # 类型：String
        # 示例："Filters":[{"Key":"name","Values":["test-notice"]}]
        # 必选：否
        # alarmNoticeId
        # 按照【通知渠道组ID】进行过滤。
        # 类型：String
        # 示例："Filters": [{Key: "alarmNoticeId", Values: ["notice-5281f1d2-6275-4e56-9ec3-a1eb19d8bc2f"]}]
        # 必选：否
        # uid
        # 按照【接收用户ID】进行过滤。
        # 类型：String
        # 示例："Filters": [{Key: "uid", Values: ["1137546"]}]
        # 必选：否
        # groupId
        # 按照【接收用户组ID】进行过滤。
        # 类型：String
        # 示例："Filters": [{Key: "groupId", Values: ["344098"]}]
        # 必选：否

        # deliverFlag
        # 按照【投递状态】进行过滤。
        # 类型：String
        # 必选：否
        # 可选值： "1":未启用,  "2": 已启用, "3":投递异常
        # 示例："Filters":[{"Key":"deliverFlag","Values":["2"]}]
        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer
        # @param HasAlarmShieldCount: 是否需要返回通知渠道组配置的告警屏蔽统计状态数量信息。
        # - true：需要返回；
        # - false：不返回（默认false）。
        # @type HasAlarmShieldCount: Boolean

        attr_accessor :Filters, :Offset, :Limit, :HasAlarmShieldCount

        def initialize(filters=nil, offset=nil, limit=nil, hasalarmshieldcount=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @HasAlarmShieldCount = hasalarmshieldcount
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
          @HasAlarmShieldCount = params['HasAlarmShieldCount']
        end
      end

      # DescribeAlarmNotices返回参数结构体
      class DescribeAlarmNoticesResponse < TencentCloud::Common::AbstractModel
        # @param AlarmNotices: 告警通知模板列表。
        # @type AlarmNotices: Array
        # @param TotalCount: 符合条件的告警通知模板总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AlarmNotices, :TotalCount, :RequestId

        def initialize(alarmnotices=nil, totalcount=nil, requestid=nil)
          @AlarmNotices = alarmnotices
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['AlarmNotices'].nil?
            @AlarmNotices = []
            params['AlarmNotices'].each do |i|
              alarmnotice_tmp = AlarmNotice.new
              alarmnotice_tmp.deserialize(i)
              @AlarmNotices << alarmnotice_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAlarmShields请求参数结构体
      class DescribeAlarmShieldsRequest < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: 通知渠道组id。-通过[获取通知渠道组列表](https://cloud.tencent.com/document/api/614/56462)获取通知渠道组id
        # @type AlarmNoticeId: String
        # @param Filters: - taskId:按照【规则id】进行过滤。类型：String  必选：否
        # - status:按照【规则状态】进行过滤。类型：String。 支持 0:暂未生效，1:生效中，2:已失效。 必选：否
        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :AlarmNoticeId, :Filters, :Offset, :Limit

        def initialize(alarmnoticeid=nil, filters=nil, offset=nil, limit=nil)
          @AlarmNoticeId = alarmnoticeid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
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

      # DescribeAlarmShields返回参数结构体
      class DescribeAlarmShieldsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 符合条件的规则总数目
        # @type TotalCount: Integer
        # @param AlarmShields: 告警屏蔽规则详情
        # @type AlarmShields: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :AlarmShields, :RequestId

        def initialize(totalcount=nil, alarmshields=nil, requestid=nil)
          @TotalCount = totalcount
          @AlarmShields = alarmshields
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['AlarmShields'].nil?
            @AlarmShields = []
            params['AlarmShields'].each do |i|
              alarmshieldinfo_tmp = AlarmShieldInfo.new
              alarmshieldinfo_tmp.deserialize(i)
              @AlarmShields << alarmshieldinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeAlarms请求参数结构体
      class DescribeAlarmsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: name
        # - 按照【告警策略名称】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：test-alarm

        # alarmId
        # - 按照【告警策略ID】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：alarm-b60cf034-c3d6-4b01-xxxx-4e877ebb4751

        # topicId
        # - 按照【监控对象的日志主题ID】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：6766f83d-659e-xxxx-a8f7-9104a1012743

        # enable
        # - 按照【启用状态】进行过滤。
        # - 类型：String
        # - 备注：enable参数值范围: 1, t, T, TRUE, true, True, 0, f, F, FALSE, false, False。 其它值将返回参数错误信息.
        # - 必选：否
        # - 示例：true

        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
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

      # DescribeAlarms返回参数结构体
      class DescribeAlarmsResponse < TencentCloud::Common::AbstractModel
        # @param Alarms: 告警策略列表。
        # @type Alarms: Array
        # @param TotalCount: 符合查询条件的告警策略数目。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Alarms, :TotalCount, :RequestId

        def initialize(alarms=nil, totalcount=nil, requestid=nil)
          @Alarms = alarms
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Alarms'].nil?
            @Alarms = []
            params['Alarms'].each do |i|
              alarminfo_tmp = AlarmInfo.new
              alarminfo_tmp.deserialize(i)
              @Alarms << alarminfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeAlertRecordHistory请求参数结构体
      class DescribeAlertRecordHistoryRequest < TencentCloud::Common::AbstractModel
        # @param From: 查询时间范围启始时间，毫秒级unix时间戳(ms)
        # @type From: Integer
        # @param To: 查询时间范围结束时间，毫秒级unix时间戳(ms)
        # @type To: Integer
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，最大值100。
        # @type Limit: Integer
        # @param Filters: - alertId：按照告警策略ID进行过滤。类型：String 必选：否
        # - topicId：按照监控对象ID进行过滤。类型：String 必选：否
        # - status：按照告警状态进行过滤。类型：String 必选：否，0代表未恢复，1代表已恢复，2代表已失效
        # - alarmLevel：按照告警等级进行过滤。类型：String 必选：否，0代表警告，1代表提醒，2代表紧急

        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array

        attr_accessor :From, :To, :Offset, :Limit, :Filters

        def initialize(from=nil, to=nil, offset=nil, limit=nil, filters=nil)
          @From = from
          @To = to
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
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

      # DescribeAlertRecordHistory返回参数结构体
      class DescribeAlertRecordHistoryResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 告警历史总数
        # @type TotalCount: Integer
        # @param Records: 告警历史详情
        # @type Records: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Records, :RequestId

        def initialize(totalcount=nil, records=nil, requestid=nil)
          @TotalCount = totalcount
          @Records = records
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Records'].nil?
            @Records = []
            params['Records'].each do |i|
              alerthistoryrecord_tmp = AlertHistoryRecord.new
              alerthistoryrecord_tmp.deserialize(i)
              @Records << alerthistoryrecord_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiKey请求参数结构体
      class DescribeApiKeyRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ApiKeyId: <p>API Key ID</p>
        # @type ApiKeyId: String

        attr_accessor :ApplicationId, :ApiKeyId

        def initialize(applicationid=nil, apikeyid=nil)
          @ApplicationId = applicationid
          @ApiKeyId = apikeyid
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApiKeyId = params['ApiKeyId']
        end
      end

      # DescribeApiKey返回参数结构体
      class DescribeApiKeyResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeyId: <p>API Key ID</p>
        # @type ApiKeyId: String
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String
        # @param ApiKeyName: <p>API Key名称</p>
        # @type ApiKeyName: String
        # @param Status: <p>状态：1启用，0禁用</p>
        # @type Status: Integer
        # @param ApiKey: <p>API Key值</p>
        # @type ApiKey: String
        # @param SubUin: <p>创建者子账号Uin</p>
        # @type SubUin: Integer
        # @param Region: <p>地域</p>
        # @type Region: String
        # @param LastUsedTime: <p>最近使用时间（Unix时间戳）</p>
        # @type LastUsedTime: Integer
        # @param CreateTime: <p>创建时间（Unix时间戳）</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间（Unix时间戳）</p>
        # @type UpdateTime: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeyId, :ApplicationId, :ApiKeyName, :Status, :ApiKey, :SubUin, :Region, :LastUsedTime, :CreateTime, :UpdateTime, :RequestId

        def initialize(apikeyid=nil, applicationid=nil, apikeyname=nil, status=nil, apikey=nil, subuin=nil, region=nil, lastusedtime=nil, createtime=nil, updatetime=nil, requestid=nil)
          @ApiKeyId = apikeyid
          @ApplicationId = applicationid
          @ApiKeyName = apikeyname
          @Status = status
          @ApiKey = apikey
          @SubUin = subuin
          @Region = region
          @LastUsedTime = lastusedtime
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RequestId = requestid
        end

        def deserialize(params)
          @ApiKeyId = params['ApiKeyId']
          @ApplicationId = params['ApplicationId']
          @ApiKeyName = params['ApiKeyName']
          @Status = params['Status']
          @ApiKey = params['ApiKey']
          @SubUin = params['SubUin']
          @Region = params['Region']
          @LastUsedTime = params['LastUsedTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeApiKeys请求参数结构体
      class DescribeApiKeysRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param Offset: <p>分页偏移量，默认0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页大小，默认20，最大100</p>
        # @type Limit: Integer

        attr_accessor :ApplicationId, :Offset, :Limit

        def initialize(applicationid=nil, offset=nil, limit=nil)
          @ApplicationId = applicationid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeApiKeys返回参数结构体
      class DescribeApiKeysResponse < TencentCloud::Common::AbstractModel
        # @param ApiKeys: <p>API Key列表，其中ApiKey为掩码</p>
        # @type ApiKeys: Array
        # @param TotalCount: <p>API Key总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ApiKeys, :TotalCount, :RequestId

        def initialize(apikeys=nil, totalcount=nil, requestid=nil)
          @ApiKeys = apikeys
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ApiKeys'].nil?
            @ApiKeys = []
            params['ApiKeys'].each do |i|
              apikeylistitem_tmp = ApiKeyListItem.new
              apikeylistitem_tmp.deserialize(i)
              @ApiKeys << apikeylistitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCLSDeliverTasks请求参数结构体
      class DescribeCLSDeliverTasksRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <ul><li>taskId 按照【任务id】进行过滤。 类型：String 必选：否  </li><li>taskName 按照【任务名称】进行过滤。 类型：String 必选：否  </li><li>sourceLogsetId 按照【源日志集】进行过滤。 类型：String 必选：否  </li><li>targetLogsetId 按照【目标日志集】进行过滤。 类型：String 必选：否<br>每次请求的Filters的上限为10，Filter.Values的上限为10。</li></ul>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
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

      # DescribeCLSDeliverTasks返回参数结构体
      class DescribeCLSDeliverTasksResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>投递任务信息列表</p>
        # @type Infos: Array
        # @param Total: <p>符合条件的任务总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              clsdelivertaskinfo_tmp = CLSDeliverTaskInfo.new
              clsdelivertaskinfo_tmp.deserialize(i)
              @Infos << clsdelivertaskinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCloudProductLogTasks请求参数结构体
      class DescribeCloudProductLogTasksRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer
        # @param Filters: <ul><li>assumerName<ul><li>按照【云产品标识】进行过滤。</li><li>类型：String</li><li>必选：否</li><li>枚举：CDS、CWP、CDB、TDSQL-C、MongoDB、TDStore、DCDB、MariaDB、PostgreSQL、BH、APIS</li></ul></li><li>logType<ul><li>按照【日志类型】进行过滤。</li><li>类型：String</li><li>必选：否</li><li>枚举：CDS-AUDIT、CDS-RISK、CDB-AUDIT、TDSQL-C-AUDIT、MongoDB-AUDIT、MongoDB-SlowLog、MongoDB-ErrorLog、TDMYSQL-SLOW、DCDB-AUDIT、DCDB-SLOW、DCDB-ERROR、MariaDB-AUDIT、MariaDB-SLOW、MariaDB-ERROR、PostgreSQL-SLOW、PostgreSQL-ERROR、PostgreSQL-AUDIT、BH-FILELOG、BH-COMMANDLOG、APIS-ACCESS</li></ul></li><li>instanceId<ul><li>按照【实例ID】进行过滤。</li><li>类型：String</li><li>必选：否</li></ul></li></ul>
        # @type Filters: Array
        # @param WithTags: <p>是否携带topic和logset的标签信息</p>
        # @type WithTags: Boolean

        attr_accessor :Offset, :Limit, :Filters, :WithTags

        def initialize(offset=nil, limit=nil, filters=nil, withtags=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @WithTags = withtags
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
          @WithTags = params['WithTags']
        end
      end

      # DescribeCloudProductLogTasks返回参数结构体
      class DescribeCloudProductLogTasksResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: <p>日志配置详情列表</p>
        # @type Tasks: Array
        # @param TotalCount: <p>日志配置总数</p>
        # @type TotalCount: Integer
        # @param Message: <p>额外信息。如查询topic、logset标签信息错误</p>
        # @type Message: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :TotalCount, :Message, :RequestId

        def initialize(tasks=nil, totalcount=nil, message=nil, requestid=nil)
          @Tasks = tasks
          @TotalCount = totalcount
          @Message = message
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              cloudproductlogtaskinfo_tmp = CloudProductLogTaskInfo.new
              cloudproductlogtaskinfo_tmp.deserialize(i)
              @Tasks << cloudproductlogtaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @Message = params['Message']
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterBaseMetricConfigs请求参数结构体
      class DescribeClusterBaseMetricConfigsRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组id
        # @type GroupId: String
        # @param Filters: <li> topicId按照【指标主题id】进行过滤。类型：String  必选：否</li>
        # <li> 每次请求的Filters的上限为10，所有Filter.Values总和上限为100。</li>
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :GroupId, :Filters, :Offset, :Limit

        def initialize(groupid=nil, filters=nil, offset=nil, limit=nil)
          @GroupId = groupid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GroupId = params['GroupId']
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

      # DescribeClusterBaseMetricConfigs返回参数结构体
      class DescribeClusterBaseMetricConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Datas: 指标采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Datas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Datas, :RequestId

        def initialize(totalcount=nil, datas=nil, requestid=nil)
          @TotalCount = totalcount
          @Datas = datas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Datas'].nil?
            @Datas = []
            params['Datas'].each do |i|
              basemetriccollectconfig_tmp = BaseMetricCollectConfig.new
              basemetriccollectconfig_tmp.deserialize(i)
              @Datas << basemetriccollectconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeClusterMetricConfigs请求参数结构体
      class DescribeClusterMetricConfigsRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组id
        # @type GroupId: String
        # @param Filters: <li> configId按照【指标采集配置id】进行过滤。类型：String  必选：否</li>
        # <li> name按照【配置名称】进行过滤。类型：String 必选：否</li>
        # <li> 每次请求的Filters的上限为10，所有Filter.Values总和上限为100。</li>
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :GroupId, :Filters, :Offset, :Limit

        def initialize(groupid=nil, filters=nil, offset=nil, limit=nil)
          @GroupId = groupid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GroupId = params['GroupId']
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

      # DescribeClusterMetricConfigs返回参数结构体
      class DescribeClusterMetricConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Datas: 指标采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Datas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Datas, :RequestId

        def initialize(totalcount=nil, datas=nil, requestid=nil)
          @TotalCount = totalcount
          @Datas = datas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Datas'].nil?
            @Datas = []
            params['Datas'].each do |i|
              metriccollectconfig_tmp = MetricCollectConfig.new
              metriccollectconfig_tmp.deserialize(i)
              @Datas << metriccollectconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigExtras请求参数结构体
      class DescribeConfigExtrasRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤器，支持如下选项：
        # name
        # - 按照【特殊采集配置名称】进行模糊匹配过滤。
        # - 类型：String
        # - 示例：test-config

        # configExtraId
        # - 按照【特殊采集配置ID】进行过滤。
        # - 类型：String
        # - 示例：3b83f9d6-3a4d-47f9-9b7f-285c868b2f9a

        # topicId
        # - 按照【日志主题】进行过滤。
        # - 类型：String
        # - 示例：3581a3be-aa41-423b-995a-54ec84da6264

        # machineGroupId
        # - 按照【机器组ID】进行过滤。
        # - 类型：String
        # - 示例：f948972f-a063-408c-a59f-8c3230bddaf6

        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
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

      # DescribeConfigExtras返回参数结构体
      class DescribeConfigExtrasResponse < TencentCloud::Common::AbstractModel
        # @param Configs: 采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configs: Array
        # @param TotalCount: 过滤到的总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Configs, :TotalCount, :RequestId

        def initialize(configs=nil, totalcount=nil, requestid=nil)
          @Configs = configs
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              configextrainfo_tmp = ConfigExtraInfo.new
              configextrainfo_tmp.deserialize(i)
              @Configs << configextrainfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigMachineGroups请求参数结构体
      class DescribeConfigMachineGroupsRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集配置ID
        # - 通过[获取采集规则配置](https://cloud.tencent.com/document/product/614/58616)获取采集配置Id。
        # @type ConfigId: String

        attr_accessor :ConfigId

        def initialize(configid=nil)
          @ConfigId = configid
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
        end
      end

      # DescribeConfigMachineGroups返回参数结构体
      class DescribeConfigMachineGroupsResponse < TencentCloud::Common::AbstractModel
        # @param MachineGroups: 采集规则配置绑定的机器组列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MachineGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MachineGroups, :RequestId

        def initialize(machinegroups=nil, requestid=nil)
          @MachineGroups = machinegroups
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MachineGroups'].nil?
            @MachineGroups = []
            params['MachineGroups'].each do |i|
              machinegroupinfo_tmp = MachineGroupInfo.new
              machinegroupinfo_tmp.deserialize(i)
              @MachineGroups << machinegroupinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConfigs请求参数结构体
      class DescribeConfigsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: configName
        # - 按照【采集配置名称】进行模糊匹配过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：test-config

        # configId
        # - 按照【采集配置ID】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：3581a3be-aa41-423b-995a-54ec84da6264

        # topicId
        # - 按照【日志主题】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 示例：3b83f9d6-3a4d-47f9-9b7f-285c868b2f9a
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。

        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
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

      # DescribeConfigs返回参数结构体
      class DescribeConfigsResponse < TencentCloud::Common::AbstractModel
        # @param Configs: 采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configs: Array
        # @param TotalCount: 过滤到的总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Configs, :TotalCount, :RequestId

        def initialize(configs=nil, totalcount=nil, requestid=nil)
          @Configs = configs
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              configinfo_tmp = ConfigInfo.new
              configinfo_tmp.deserialize(i)
              @Configs << configinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsoleSharingList请求参数结构体
      class DescribeConsoleSharingListRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeConsoleSharingList返回参数结构体
      class DescribeConsoleSharingListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 分页的总数目
        # @type TotalCount: Integer
        # @param ConsoleSharingInfos: 控制台免密分享列表
        # @type ConsoleSharingInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ConsoleSharingInfos, :RequestId

        def initialize(totalcount=nil, consolesharinginfos=nil, requestid=nil)
          @TotalCount = totalcount
          @ConsoleSharingInfos = consolesharinginfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ConsoleSharingInfos'].nil?
            @ConsoleSharingInfos = []
            params['ConsoleSharingInfos'].each do |i|
              consolesharinginfo_tmp = ConsoleSharingInfo.new
              consolesharinginfo_tmp.deserialize(i)
              @ConsoleSharingInfos << consolesharinginfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsoles请求参数结构体
      class DescribeConsolesRequest < TencentCloud::Common::AbstractModel
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为100，最大值100。</p>
        # @type Limit: Integer
        # @param Filters: <li> DomainPrefix按照【域名前缀】进行过滤。类型：String必选：否</li><li> ConsoleId按照【DataSight实例ID】进行过滤。类型：String必选：否</li><li> tagKey按照【标签键】进行过滤。类型：String必选：否</li><li> tag:tagKey按照【标签键值对】进行过滤。tagKey使用具体的标签键进行替换，例如tag:exampleKey。类型：String必选：否</li>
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

      # DescribeConsoles返回参数结构体
      class DescribeConsolesResponse < TencentCloud::Common::AbstractModel
        # @param Consoles: <p>DataSight控制台实例列表</p>
        # @type Consoles: Array
        # @param TotalCount: <p>实例总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Consoles, :TotalCount, :RequestId

        def initialize(consoles=nil, totalcount=nil, requestid=nil)
          @Consoles = consoles
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Consoles'].nil?
            @Consoles = []
            params['Consoles'].each do |i|
              console_tmp = Console.new
              console_tmp.deserialize(i)
              @Consoles << console_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerGroups请求参数结构体
      class DescribeConsumerGroupsRequest < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志集Id（日志主题所属的日志集）
        # @type LogsetId: String
        # @param Topics: topic列表
        # @type Topics: Array

        attr_accessor :LogsetId, :Topics

        def initialize(logsetid=nil, topics=nil)
          @LogsetId = logsetid
          @Topics = topics
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @Topics = params['Topics']
        end
      end

      # DescribeConsumerGroups返回参数结构体
      class DescribeConsumerGroupsResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerGroupsInfo: 消费组详情列表
        # @type ConsumerGroupsInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerGroupsInfo, :RequestId

        def initialize(consumergroupsinfo=nil, requestid=nil)
          @ConsumerGroupsInfo = consumergroupsinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConsumerGroupsInfo'].nil?
            @ConsumerGroupsInfo = []
            params['ConsumerGroupsInfo'].each do |i|
              consumergroupinfo_tmp = ConsumerGroupInfo.new
              consumergroupinfo_tmp.deserialize(i)
              @ConsumerGroupsInfo << consumergroupinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerOffsets请求参数结构体
      class DescribeConsumerOffsetsRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 日志主题对应的消费组标识
        # @type ConsumerGroup: String
        # @param From: 时间戳(秒级时间戳)
        # @type From: String
        # @param LogsetId: 日志集id(日志主题对应的id)
        # @type LogsetId: String
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param PartitionId: 分区id
        # @type PartitionId: String
        # @param OffsetType: 获取offset方式。 0 表示 fetch_offset，1 表示 list_offset
        # @type OffsetType: Integer

        attr_accessor :ConsumerGroup, :From, :LogsetId, :TopicId, :PartitionId, :OffsetType

        def initialize(consumergroup=nil, from=nil, logsetid=nil, topicid=nil, partitionid=nil, offsettype=nil)
          @ConsumerGroup = consumergroup
          @From = from
          @LogsetId = logsetid
          @TopicId = topicid
          @PartitionId = partitionid
          @OffsetType = offsettype
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @From = params['From']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @PartitionId = params['PartitionId']
          @OffsetType = params['OffsetType']
        end
      end

      # DescribeConsumerOffsets返回参数结构体
      class DescribeConsumerOffsetsResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 消费者组标识
        # @type ConsumerGroup: String
        # @param TopicPartitionOffsetsInfo: 消费点位信息
        # @type TopicPartitionOffsetsInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerGroup, :TopicPartitionOffsetsInfo, :RequestId

        def initialize(consumergroup=nil, topicpartitionoffsetsinfo=nil, requestid=nil)
          @ConsumerGroup = consumergroup
          @TopicPartitionOffsetsInfo = topicpartitionoffsetsinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          unless params['TopicPartitionOffsetsInfo'].nil?
            @TopicPartitionOffsetsInfo = []
            params['TopicPartitionOffsetsInfo'].each do |i|
              topicpartitionoffsetinfo_tmp = TopicPartitionOffsetInfo.new
              topicpartitionoffsetinfo_tmp.deserialize(i)
              @TopicPartitionOffsetsInfo << topicpartitionoffsetinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerPreview请求参数结构体
      class DescribeConsumerPreviewRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeConsumerPreview返回参数结构体
      class DescribeConsumerPreviewResponse < TencentCloud::Common::AbstractModel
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

      # DescribeConsumer请求参数结构体
      class DescribeConsumerRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>投递任务绑定的日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DescribeConsumer返回参数结构体
      class DescribeConsumerResponse < TencentCloud::Common::AbstractModel
        # @param Effective: <p>投递任务是否生效</p>
        # @type Effective: Boolean
        # @param NeedContent: <p>是否投递日志的元数据信息</p>
        # @type NeedContent: Boolean
        # @param Content: <p>如果需要投递元数据信息，元数据信息的描述</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ConsumerContent`
        # @param Ckafka: <p>CKafka的描述</p>
        # @type Ckafka: :class:`Tencentcloud::Cls.v20201016.models.Ckafka`
        # @param Compression: <p>压缩方式[0:NONE；2:SNAPPY；3:LZ4]</p>
        # @type Compression: Integer
        # @param CreateTime: <p>任务创建时间</p>
        # @type CreateTime: Integer
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param TaskStatus: <p>任务运行状态。支持<code>0</code>,<code>1</code>,<code>2</code>  - <code>0</code>: 停止 - <code>1</code>: 运行中 - <code>2</code>: 异常</p>
        # @type TaskStatus: Integer
        # @param AdvancedConfig: <p>高级配置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Cls.v20201016.models.AdvancedConsumerConfiguration`
        # @param DSLFilter: <p>日志预过滤-数据写入 ckafka 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Effective, :NeedContent, :Content, :Ckafka, :Compression, :CreateTime, :RoleArn, :ExternalId, :TaskStatus, :AdvancedConfig, :DSLFilter, :RequestId

        def initialize(effective=nil, needcontent=nil, content=nil, ckafka=nil, compression=nil, createtime=nil, rolearn=nil, externalid=nil, taskstatus=nil, advancedconfig=nil, dslfilter=nil, requestid=nil)
          @Effective = effective
          @NeedContent = needcontent
          @Content = content
          @Ckafka = ckafka
          @Compression = compression
          @CreateTime = createtime
          @RoleArn = rolearn
          @ExternalId = externalid
          @TaskStatus = taskstatus
          @AdvancedConfig = advancedconfig
          @DSLFilter = dslfilter
          @RequestId = requestid
        end

        def deserialize(params)
          @Effective = params['Effective']
          @NeedContent = params['NeedContent']
          unless params['Content'].nil?
            @Content = ConsumerContent.new
            @Content.deserialize(params['Content'])
          end
          unless params['Ckafka'].nil?
            @Ckafka = Ckafka.new
            @Ckafka.deserialize(params['Ckafka'])
          end
          @Compression = params['Compression']
          @CreateTime = params['CreateTime']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          @TaskStatus = params['TaskStatus']
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AdvancedConsumerConfiguration.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          @DSLFilter = params['DSLFilter']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumers请求参数结构体
      class DescribeConsumersRequest < TencentCloud::Common::AbstractModel
        # @param Filters: - consumerId
        # 按照【投递规则ID】进行过滤。
        # 类型：String
        # 必选：否

        # - topicId
        # 按照【日志主题】进行过滤。
        # 类型：String
        # 必选：否

        # - taskStatus
        # 按照【任务运行状态】进行过滤。 支持`0`：停止，`1`：运行中，`2`：异常
        # 类型：String
        # 必选：否


        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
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

      # DescribeConsumers返回参数结构体
      class DescribeConsumersResponse < TencentCloud::Common::AbstractModel
        # @param Consumers: 投递规则列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Consumers: Array
        # @param TotalCount: 本次查询获取到的总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Consumers, :TotalCount, :RequestId

        def initialize(consumers=nil, totalcount=nil, requestid=nil)
          @Consumers = consumers
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Consumers'].nil?
            @Consumers = []
            params['Consumers'].each do |i|
              consumerinfo_tmp = ConsumerInfo.new
              consumerinfo_tmp.deserialize(i)
              @Consumers << consumerinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeCosRecharges请求参数结构体
      class DescribeCosRechargesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # -  通过[获取日志主题列表](https://cloud.tencent.com/document/api/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Status: 状态   status 0: 已创建, 1: 运行中, 2: 已停止, 3: 已完成, 4: 运行失败。
        # @type Status: Integer
        # @param Enable: 是否启用:   0： 未启用  ， 1：启用
        # @type Enable: Integer

        attr_accessor :TopicId, :Status, :Enable

        def initialize(topicid=nil, status=nil, enable=nil)
          @TopicId = topicid
          @Status = status
          @Enable = enable
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Status = params['Status']
          @Enable = params['Enable']
        end
      end

      # DescribeCosRecharges返回参数结构体
      class DescribeCosRechargesResponse < TencentCloud::Common::AbstractModel
        # @param Data: 见: CosRechargeInfo 结构描述
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              cosrechargeinfo_tmp = CosRechargeInfo.new
              cosrechargeinfo_tmp.deserialize(i)
              @Data << cosrechargeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDashboardSubscribes请求参数结构体
      class DescribeDashboardSubscribesRequest < TencentCloud::Common::AbstractModel
        # @param Filters: dashboardId：按照【仪表盘id】进行过滤。类型：String必选：否

        # - 仪表盘id。通过 [获取仪表盘](https://cloud.tencent.com/document/api/614/95636)接口获取DashboardId。
        # - 入参示例：dashboard-522a5609-1f41-4b11-8086-5afd1d7574f5

        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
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

      # DescribeDashboardSubscribes返回参数结构体
      class DescribeDashboardSubscribesResponse < TencentCloud::Common::AbstractModel
        # @param DashboardSubscribeInfos: 仪表盘订阅列表
        # @type DashboardSubscribeInfos: Array
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DashboardSubscribeInfos, :TotalCount, :RequestId

        def initialize(dashboardsubscribeinfos=nil, totalcount=nil, requestid=nil)
          @DashboardSubscribeInfos = dashboardsubscribeinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DashboardSubscribeInfos'].nil?
            @DashboardSubscribeInfos = []
            params['DashboardSubscribeInfos'].each do |i|
              dashboardsubscribeinfo_tmp = DashboardSubscribeInfo.new
              dashboardsubscribeinfo_tmp.deserialize(i)
              @DashboardSubscribeInfos << dashboardsubscribeinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDashboards请求参数结构体
      class DescribeDashboardsRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer
        # @param Filters: - dashboardId 按照【仪表盘id】进行过滤，类型：String， 必选：否。
        #     - 示例值：dashboard-522a5609-1f41-4b11-8086-5afd1d7574f5
        # - dashboardName 按照【仪表盘名字】进行模糊搜索过滤，类型：String，必选：否。
        #     - 示例值：业务大盘
        # - dashboardRegion 按照【仪表盘地域】进行过滤（兼容老的仪表盘），通过云API创建的仪表盘该属性，类型：String，必选：否。
        #     - 参考  [地域和访问域名](https://cloud.tencent.com/document/product/614/18940)
        #     - 示例：ap-guangzhou
        # - tagKey 按照【标签键】进行过滤，类型：String，必选：否。
        #     - 示例值：
        #     ```
        #     "Filters":[
        #         {
        #             "Key": "tagKey",
        #             "Values": [
        #                 "tag-key-test"
        #             ]
        #         }
        #     ]
        #     ```

        # - tag:tagKey 按照【标签键值对】进行过滤。tagKey使用具体的标签键进行替换，类型：String，必选：否，
        #     - 参考 [示例1](https://cloud.tencent.com/document/api/614/95636#4.-.E7.A4.BA.E4.BE.8B) 使用。
        #     ```
        #     "Filters": [
        #         {
        #             "Key": "tag:tag-key-test",
        #             "Values": [
        #                 "12"
        #             ]
        #         }
        #     ]
        #     ```

        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param TopicIdRegionFilter: 按照topicId和regionId过滤。
        # - topicId:日志主题Id。
        #     -  通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        #     - 示例值：439a5304-08f9-484b-9c4d-46ff57133816
        # - regionId
        #     - 1:广州
        #     - 4:上海
        #     - 5:中国香港
        #     - 7:上海金融
        #     - 8:北京
        #     - 9:新加坡
        #     - 11:深圳金融
        #     - 15:硅谷
        #     - 16:成都
        #     - 17:法兰克福
        #     - 18:首尔
        #     - 19:重庆
        #     - 22:弗吉尼亚
        #     - 23:曼谷
        #     - 25:东京
        #     - 33:南京
        #     - 36:天津
        #     - 39:台北
        #     - 46:北京金融
        #     - 72:雅加达
        #     - 74:圣保罗
        #     - 78:上海自动驾驶云
        # @type TopicIdRegionFilter: Array

        attr_accessor :Offset, :Limit, :Filters, :TopicIdRegionFilter

        def initialize(offset=nil, limit=nil, filters=nil, topicidregionfilter=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @TopicIdRegionFilter = topicidregionfilter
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
          unless params['TopicIdRegionFilter'].nil?
            @TopicIdRegionFilter = []
            params['TopicIdRegionFilter'].each do |i|
              topicidandregion_tmp = TopicIdAndRegion.new
              topicidandregion_tmp.deserialize(i)
              @TopicIdRegionFilter << topicidandregion_tmp
            end
          end
        end
      end

      # DescribeDashboards返回参数结构体
      class DescribeDashboardsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 仪表盘的数量
        # @type TotalCount: Integer
        # @param DashboardInfos: 仪表盘详细明细
        # @type DashboardInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :DashboardInfos, :RequestId

        def initialize(totalcount=nil, dashboardinfos=nil, requestid=nil)
          @TotalCount = totalcount
          @DashboardInfos = dashboardinfos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['DashboardInfos'].nil?
            @DashboardInfos = []
            params['DashboardInfos'].each do |i|
              dashboardinfo_tmp = DashboardInfo.new
              dashboardinfo_tmp.deserialize(i)
              @DashboardInfos << dashboardinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeDataTransformInfo请求参数结构体
      class DescribeDataTransformInfoRequest < TencentCloud::Common::AbstractModel
        # @param Filters: - taskName
        # 按照【加工任务名称】进行过滤。
        # 类型：String
        # 必选：否
        # 示例：test-task

        # - taskId
        # 按照【加工任务id】进行过滤。
        # 类型：String
        # 必选：否
        # 示例：a3622556-6402-4942-b4ff-5ae32ec29810
        # 数据加工任务ID- 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务Id。

        # - topicId
        # 按照【源topicId】进行过滤。
        # 类型：String
        # 必选：否
        # 示例：756cec3e-a0a5-44c3-85a8-090870582000
        # 日志主题ID
        # 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。

        # - status
        # 按照【 任务运行状态】进行过滤。 1：准备中，2：运行中，3：停止中，4：已停止
        # 类型：String
        # 必选：否
        # 示例：1

        # - hasServiceLog
        # 按照【是否开启服务日志】进行过滤。 1：未开启，2：已开启
        # 类型：String
        # 必选：否
        # 示例：1

        # - dstTopicType
        # 按照【目标topic类型】进行过滤。  1：固定，2：动态
        # 类型：String
        # 必选：否
        # 示例：1

        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer
        # @param Type: 默认值为2.   1: 获取单个任务的详细信息 2：获取任务列表
        # @type Type: Integer
        # @param TaskId: Type为1， 此参数必填
        # 数据加工任务ID- 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务Id。
        # @type TaskId: String

        attr_accessor :Filters, :Offset, :Limit, :Type, :TaskId

        def initialize(filters=nil, offset=nil, limit=nil, type=nil, taskid=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @Type = type
          @TaskId = taskid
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
          @Type = params['Type']
          @TaskId = params['TaskId']
        end
      end

      # DescribeDataTransformInfo返回参数结构体
      class DescribeDataTransformInfoResponse < TencentCloud::Common::AbstractModel
        # @param DataTransformTaskInfos: 数据加工任务列表信息
        # @type DataTransformTaskInfos: Array
        # @param TotalCount: 任务总次数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :DataTransformTaskInfos, :TotalCount, :RequestId

        def initialize(datatransformtaskinfos=nil, totalcount=nil, requestid=nil)
          @DataTransformTaskInfos = datatransformtaskinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['DataTransformTaskInfos'].nil?
            @DataTransformTaskInfos = []
            params['DataTransformTaskInfos'].each do |i|
              datatransformtaskinfo_tmp = DataTransformTaskInfo.new
              datatransformtaskinfo_tmp.deserialize(i)
              @DataTransformTaskInfos << datatransformtaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeDlcDelivers请求参数结构体
      class DescribeDlcDeliversRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Filters: - taskId
        # 按照【任务id】进行过滤。
        # 类型：String
        # 必选：否

        # - name
        # 按照【任务名称】进行过滤。
        # 类型：String
        # 必选：否

        # - tableName
        # 按照【数据表】进行过滤。
        # 类型：String
        # 必选：否

        # - statusFlag
        # 按照【状态】进行过滤。支持："1","2","3","4"。含义：1：RUNNING，2：STOPPED，3：FINISHED，4：FAILED
        # 类型：String
        # 必选：否

        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeDlcDelivers返回参数结构体
      class DescribeDlcDeliversResponse < TencentCloud::Common::AbstractModel
        # @param Infos: 告警渠道回调配置列表。
        # @type Infos: Array
        # @param Total: 符合条件的通知内容配置总数。
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              dlcdeliverinfo_tmp = DlcDeliverInfo.new
              dlcdeliverinfo_tmp.deserialize(i)
              @Infos << dlcdeliverinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEsRechargePreview请求参数结构体
      class DescribeEsRechargePreviewRequest < TencentCloud::Common::AbstractModel
        # @param Name: 名称：长度不超过64字符。
        # @type Name: String
        # @param TopicId: 日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param Index: 索引信息。不同索引可以通过英文逗号分隔，支持*通配符
        # @type Index: String
        # @param Query: es查询语句。
        # @type Query: String
        # @param EsInfo: es集群配置信息。
        # @type EsInfo: :class:`Tencentcloud::Cls.v20201016.models.EsInfo`
        # @param ImportInfo: es导入信息。
        # @type ImportInfo: :class:`Tencentcloud::Cls.v20201016.models.EsImportInfo`
        # @param TimeInfo: es导入时间字段信息。
        # @type TimeInfo: :class:`Tencentcloud::Cls.v20201016.models.EsTimeInfo`

        attr_accessor :Name, :TopicId, :Index, :Query, :EsInfo, :ImportInfo, :TimeInfo

        def initialize(name=nil, topicid=nil, index=nil, query=nil, esinfo=nil, importinfo=nil, timeinfo=nil)
          @Name = name
          @TopicId = topicid
          @Index = index
          @Query = query
          @EsInfo = esinfo
          @ImportInfo = importinfo
          @TimeInfo = timeinfo
        end

        def deserialize(params)
          @Name = params['Name']
          @TopicId = params['TopicId']
          @Index = params['Index']
          @Query = params['Query']
          unless params['EsInfo'].nil?
            @EsInfo = EsInfo.new
            @EsInfo.deserialize(params['EsInfo'])
          end
          unless params['ImportInfo'].nil?
            @ImportInfo = EsImportInfo.new
            @ImportInfo.deserialize(params['ImportInfo'])
          end
          unless params['TimeInfo'].nil?
            @TimeInfo = EsTimeInfo.new
            @TimeInfo.deserialize(params['TimeInfo'])
          end
        end
      end

      # DescribeEsRechargePreview返回参数结构体
      class DescribeEsRechargePreviewResponse < TencentCloud::Common::AbstractModel
        # @param Data: 预览数据信息
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :RequestId

        def initialize(data=nil, requestid=nil)
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @RequestId = params['RequestId']
        end
      end

      # DescribeEsRecharges请求参数结构体
      class DescribeEsRechargesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param Filters: -  taskId按照【配置id】进行过滤。类型：String  必选：否
        # -  name按照【配置名称】进行过滤。类型：String 必选：否
        # -  statusFlag按照【配置状态标记】进行过滤。类型：String 必选：否
        # -  每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeEsRecharges返回参数结构体
      class DescribeEsRechargesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Infos: es导入配置信息
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Infos, :RequestId

        def initialize(totalcount=nil, infos=nil, requestid=nil)
          @TotalCount = totalcount
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              esrechargeinfo_tmp = EsRechargeInfo.new
              esrechargeinfo_tmp.deserialize(i)
              @Infos << esrechargeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeExports请求参数结构体
      class DescribeExportsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100
        # @type Limit: Integer

        attr_accessor :TopicId, :Offset, :Limit

        def initialize(topicid=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeExports返回参数结构体
      class DescribeExportsResponse < TencentCloud::Common::AbstractModel
        # @param Exports: 日志导出列表
        # @type Exports: Array
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Exports, :TotalCount, :RequestId

        def initialize(exports=nil, totalcount=nil, requestid=nil)
          @Exports = exports
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Exports'].nil?
            @Exports = []
            params['Exports'].each do |i|
              exportinfo_tmp = ExportInfo.new
              exportinfo_tmp.deserialize(i)
              @Exports << exportinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeHostMetricConfigs请求参数结构体
      class DescribeHostMetricConfigsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param Filters: - configId按照【配置id】进行过滤。类型：String  必选：否
        # - name按照【配置名称】进行过滤。类型：String 必选：否

        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeHostMetricConfigs返回参数结构体
      class DescribeHostMetricConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Infos: 指标订阅配置信息
        # @type Infos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Infos, :RequestId

        def initialize(totalcount=nil, infos=nil, requestid=nil)
          @TotalCount = totalcount
          @Infos = infos
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              hostmetricconfig_tmp = HostMetricConfig.new
              hostmetricconfig_tmp.deserialize(i)
              @Infos << hostmetricconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeIndex请求参数结构体
      class DescribeIndexRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DescribeIndex返回参数结构体
      class DescribeIndexResponse < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id</p>
        # @type TopicId: String
        # @param Status: <p>索引状态。true：开启状态，false：关闭状态<br>开启后可对日志进行检索分析，将产生索引流量、索引存储及相应费用。<a href="https://cloud.tencent.com/document/product/614/45802#.E8.AE.A1.E8.B4.B9.E9.A1.B9">费用详情</a></p>
        # @type Status: Boolean
        # @param Rule: <p>索引配置信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rule: :class:`Tencentcloud::Cls.v20201016.models.RuleInfo`
        # @param ModifyTime: <p>索引修改时间，初始值为索引创建时间。格式 <code>YYYY-MM-DD HH:MM:SS</code></p>
        # @type ModifyTime: String
        # @param IncludeInternalFields: <p>内置保留字段（<code>__FILENAME__</code>，<code>__HOSTNAME__</code>及<code>__SOURCE__</code>）是否包含至全文索引</p><ul><li>false:不包含</li><li>true:包含</li></ul>
        # @type IncludeInternalFields: Boolean
        # @param MetadataFlag: <p>元数据字段（前缀为<code>__TAG__</code>的字段）是否包含至全文索引</p><ul><li>0:仅包含开启键值索引的元数据字段</li><li>1:包含所有元数据字段</li><li>2:不包含任何元数据字段</li></ul>
        # @type MetadataFlag: Integer
        # @param CoverageField: <p>自定义日志解析异常存储字段。</p>
        # @type CoverageField: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopicId, :Status, :Rule, :ModifyTime, :IncludeInternalFields, :MetadataFlag, :CoverageField, :RequestId

        def initialize(topicid=nil, status=nil, rule=nil, modifytime=nil, includeinternalfields=nil, metadataflag=nil, coveragefield=nil, requestid=nil)
          @TopicId = topicid
          @Status = status
          @Rule = rule
          @ModifyTime = modifytime
          @IncludeInternalFields = includeinternalfields
          @MetadataFlag = metadataflag
          @CoverageField = coveragefield
          @RequestId = requestid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Status = params['Status']
          unless params['Rule'].nil?
            @Rule = RuleInfo.new
            @Rule.deserialize(params['Rule'])
          end
          @ModifyTime = params['ModifyTime']
          @IncludeInternalFields = params['IncludeInternalFields']
          @MetadataFlag = params['MetadataFlag']
          @CoverageField = params['CoverageField']
          @RequestId = params['RequestId']
        end
      end

      # DescribeKafkaConsumerGroupDetail请求参数结构体
      class DescribeKafkaConsumerGroupDetailRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Group: 消费组名称
        # @type Group: String

        attr_accessor :TopicId, :Group

        def initialize(topicid=nil, group=nil)
          @TopicId = topicid
          @Group = group
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Group = params['Group']
        end
      end

      # DescribeKafkaConsumerGroupDetail返回参数结构体
      class DescribeKafkaConsumerGroupDetailResponse < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志集id
        # @type LogsetId: String
        # @param Group: 消费组名称
        # @type Group: String
        # @param PartitionInfos: 消费组信息列表
        # @type PartitionInfos: Array
        # @param State: Empty：组内没有成员，但存在已提交的偏移量。所有消费者都离开但保留了偏移量
        # Dead：组内没有成员，且没有已提交的偏移量。组被删除或长时间无活动
        # Stable：组内成员正常消费，分区分配平衡。正常运行状态
        # PreparingRebalance：组正在准备重新平衡。有新成员加入或现有成员离开
        # CompletingRebalance：组正在准备重新平衡。有新成员加入或现有成员离开
        # @type State: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogsetId, :Group, :PartitionInfos, :State, :RequestId

        def initialize(logsetid=nil, group=nil, partitioninfos=nil, state=nil, requestid=nil)
          @LogsetId = logsetid
          @Group = group
          @PartitionInfos = partitioninfos
          @State = state
          @RequestId = requestid
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @Group = params['Group']
          unless params['PartitionInfos'].nil?
            @PartitionInfos = []
            params['PartitionInfos'].each do |i|
              grouppartitioninfo_tmp = GroupPartitionInfo.new
              grouppartitioninfo_tmp.deserialize(i)
              @PartitionInfos << grouppartitioninfo_tmp
            end
          end
          @State = params['State']
          @RequestId = params['RequestId']
        end
      end

      # DescribeKafkaConsumerGroupList请求参数结构体
      class DescribeKafkaConsumerGroupListRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Filters: - group
        # 按照【消费组名称】进行过滤。
        # 类型：String
        # 必选：否
        # 示例：消费组1

        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeKafkaConsumerGroupList返回参数结构体
      class DescribeKafkaConsumerGroupListResponse < TencentCloud::Common::AbstractModel
        # @param TopicName: 日志主题名称
        # @type TopicName: String
        # @param LogsetId: 日志集id
        # @type LogsetId: String
        # @param Total: 总个数
        # @type Total: Integer
        # @param Groups: 消费组信息列表
        # @type Groups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopicName, :LogsetId, :Total, :Groups, :RequestId

        def initialize(topicname=nil, logsetid=nil, total=nil, groups=nil, requestid=nil)
          @TopicName = topicname
          @LogsetId = logsetid
          @Total = total
          @Groups = groups
          @RequestId = requestid
        end

        def deserialize(params)
          @TopicName = params['TopicName']
          @LogsetId = params['LogsetId']
          @Total = params['Total']
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              consumergroup_tmp = ConsumerGroup.new
              consumergroup_tmp.deserialize(i)
              @Groups << consumergroup_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeKafkaConsumerPreview请求参数结构体
      class DescribeKafkaConsumerPreviewRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeKafkaConsumerPreview返回参数结构体
      class DescribeKafkaConsumerPreviewResponse < TencentCloud::Common::AbstractModel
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

      # DescribeKafkaConsumer请求参数结构体
      class DescribeKafkaConsumerRequest < TencentCloud::Common::AbstractModel
        # @param FromTopicId: <p>日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type FromTopicId: String

        attr_accessor :FromTopicId

        def initialize(fromtopicid=nil)
          @FromTopicId = fromtopicid
        end

        def deserialize(params)
          @FromTopicId = params['FromTopicId']
        end
      end

      # DescribeKafkaConsumer返回参数结构体
      class DescribeKafkaConsumerResponse < TencentCloud::Common::AbstractModel
        # @param Status: <p>Kafka协议消费是否打开</p>
        # @type Status: Boolean
        # @param TopicID: <p>KafkaConsumer 消费时使用的Topic参数</p>
        # @type TopicID: String
        # @param Compression: <p>压缩方式[0:NONE；2:SNAPPY；3:LZ4]</p>
        # @type Compression: Integer
        # @param ConsumerContent: <p>kafka协议消费数据格式</p>
        # @type ConsumerContent: :class:`Tencentcloud::Cls.v20201016.models.KafkaConsumerContent`
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer
        # @param EnableInternetConsume: <p>外网消费开关。</p>
        # @type EnableInternetConsume: Boolean
        # @param EnableIntranetConsume: <p>内网消费开关。</p>
        # @type EnableIntranetConsume: Boolean
        # @param ScopeType: <p>消费范围类型，0:最新，1:历史+最新</p>
        # @type ScopeType: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Status, :TopicID, :Compression, :ConsumerContent, :HasServicesLog, :EnableInternetConsume, :EnableIntranetConsume, :ScopeType, :RequestId

        def initialize(status=nil, topicid=nil, compression=nil, consumercontent=nil, hasserviceslog=nil, enableinternetconsume=nil, enableintranetconsume=nil, scopetype=nil, requestid=nil)
          @Status = status
          @TopicID = topicid
          @Compression = compression
          @ConsumerContent = consumercontent
          @HasServicesLog = hasserviceslog
          @EnableInternetConsume = enableinternetconsume
          @EnableIntranetConsume = enableintranetconsume
          @ScopeType = scopetype
          @RequestId = requestid
        end

        def deserialize(params)
          @Status = params['Status']
          @TopicID = params['TopicID']
          @Compression = params['Compression']
          unless params['ConsumerContent'].nil?
            @ConsumerContent = KafkaConsumerContent.new
            @ConsumerContent.deserialize(params['ConsumerContent'])
          end
          @HasServicesLog = params['HasServicesLog']
          @EnableInternetConsume = params['EnableInternetConsume']
          @EnableIntranetConsume = params['EnableIntranetConsume']
          @ScopeType = params['ScopeType']
          @RequestId = params['RequestId']
        end
      end

      # DescribeKafkaConsumerTopics请求参数结构体
      class DescribeKafkaConsumerTopicsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeKafkaConsumerTopics返回参数结构体
      class DescribeKafkaConsumerTopicsResponse < TencentCloud::Common::AbstractModel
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

      # DescribeKafkaRecharges请求参数结构体
      class DescribeKafkaRechargesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Id: 导入配置Id。
        # - 通过 [创建Kafka数据订阅任务](https://cloud.tencent.com/document/product/614/94448)获取Kafka导入配置Id。
        # - 通过 [获取Kafka数据订阅任务列表](https://cloud.tencent.com/document/product/614/94446)获取Kafka导入配置Id。
        # @type Id: String
        # @param Status: 状态。1: 运行中，2: 暂停，3：错误
        # @type Status: Integer

        attr_accessor :TopicId, :Id, :Status

        def initialize(topicid=nil, id=nil, status=nil)
          @TopicId = topicid
          @Id = id
          @Status = status
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Id = params['Id']
          @Status = params['Status']
        end
      end

      # DescribeKafkaRecharges返回参数结构体
      class DescribeKafkaRechargesResponse < TencentCloud::Common::AbstractModel
        # @param Infos: KafkaRechargeInfo 信息列表
        # @type Infos: Array
        # @param TotalCount: Kafka导入信息总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :TotalCount, :RequestId

        def initialize(infos=nil, totalcount=nil, requestid=nil)
          @Infos = infos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              kafkarechargeinfo_tmp = KafkaRechargeInfo.new
              kafkarechargeinfo_tmp.deserialize(i)
              @Infos << kafkarechargeinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogContext请求参数结构体
      class DescribeLogContextRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>要查询的日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param BTime: <p>日志时间,  即 <a href="https://cloud.tencent.com/document/product/614/56447">检索分析日志</a> 接口返回信息中Results结构体中的Time，需按照 UTC+8 时区将该毫秒级Unix时间戳转换为 YYYY-mm-dd HH:MM:SS.FFF 格式的字符串。</p>
        # @type BTime: String
        # @param PkgId: <p>日志包序号，即 <a href="https://cloud.tencent.com/document/product/614/56447">检索分析日志</a> 接口返回信息中Results结构体中的PkgId。</p>
        # @type PkgId: String
        # @param PkgLogId: <p>日志包内一条日志的序号，即 <a href="https://cloud.tencent.com/document/product/614/56447">检索分析日志</a> 接口返回信息中Results结构中的PkgLogId。</p>
        # @type PkgLogId: Integer
        # @param PrevLogs: <p>前${PrevLogs}条日志，默认值10，最大100。</p>
        # @type PrevLogs: Integer
        # @param NextLogs: <p>后${NextLogs}条日志，默认值10，最大100。</p>
        # @type NextLogs: Integer
        # @param Query: <p>检索语句，对日志上下文进行过滤，最大长度为12KB<br>语句由 <a href="https://cloud.tencent.com/document/product/614/47044" target="_blank">[检索条件]</a>构成，不支持SQL语句</p>
        # @type Query: String
        # @param From: <p>上下文检索的开始时间，单位：毫秒级时间戳<br>注意：</p><ul><li>From为空时，表示上下文检索的开始时间不做限制</li><li>From和To非空时，From &lt; To</li></ul>
        # @type From: Integer
        # @param To: <p>上下文检索的结束时间，单位：毫秒级时间戳。<br>注意：</p><ul><li>To为空时，表示上下文检索的结束时间不做限制</li><li>From和To非空时，From &lt; To</li></ul>
        # @type To: Integer

        attr_accessor :TopicId, :BTime, :PkgId, :PkgLogId, :PrevLogs, :NextLogs, :Query, :From, :To

        def initialize(topicid=nil, btime=nil, pkgid=nil, pkglogid=nil, prevlogs=nil, nextlogs=nil, query=nil, from=nil, to=nil)
          @TopicId = topicid
          @BTime = btime
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @PrevLogs = prevlogs
          @NextLogs = nextlogs
          @Query = query
          @From = from
          @To = to
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @BTime = params['BTime']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @PrevLogs = params['PrevLogs']
          @NextLogs = params['NextLogs']
          @Query = params['Query']
          @From = params['From']
          @To = params['To']
        end
      end

      # DescribeLogContext返回参数结构体
      class DescribeLogContextResponse < TencentCloud::Common::AbstractModel
        # @param LogContextInfos: <p>日志上下文信息集合</p>
        # @type LogContextInfos: Array
        # @param PrevOver: <p>上文日志是否已经返回完成（当PrevOver为false，表示有上文日志还未全部返回）。</p>
        # @type PrevOver: Boolean
        # @param NextOver: <p>下文日志是否已经返回完成（当NextOver为false，表示有下文日志还未全部返回）。</p>
        # @type NextOver: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogContextInfos, :PrevOver, :NextOver, :RequestId

        def initialize(logcontextinfos=nil, prevover=nil, nextover=nil, requestid=nil)
          @LogContextInfos = logcontextinfos
          @PrevOver = prevover
          @NextOver = nextover
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['LogContextInfos'].nil?
            @LogContextInfos = []
            params['LogContextInfos'].each do |i|
              logcontextinfo_tmp = LogContextInfo.new
              logcontextinfo_tmp.deserialize(i)
              @LogContextInfos << logcontextinfo_tmp
            end
          end
          @PrevOver = params['PrevOver']
          @NextOver = params['NextOver']
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogHistogram请求参数结构体
      class DescribeLogHistogramRequest < TencentCloud::Common::AbstractModel
        # @param From: 要查询的日志的起始时间，Unix时间戳，单位ms
        # @type From: Integer
        # @param To: 要查询的日志的结束时间，Unix时间戳，单位ms
        # @type To: Integer
        # @param Query: 检索分析语句。
        # 语句由 [检索条件] | [SQL语句]构成，无需对日志进行统计分析时，可省略其中的管道符 | 及SQL语句。
        # 使用*或空字符串可查询所有日志。
        # @type Query: String
        # @param TopicId: 要查询的日志主题ID
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Interval: 时间间隔: 单位ms  限制性条件：(To-From) / interval <= 200
        # @type Interval: Integer
        # @param SyntaxRule: 检索语法规则，默认值为0。
        # 0：Lucene语法，1：CQL语法。
        # 详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>
        # @type SyntaxRule: Integer

        attr_accessor :From, :To, :Query, :TopicId, :Interval, :SyntaxRule

        def initialize(from=nil, to=nil, query=nil, topicid=nil, interval=nil, syntaxrule=nil)
          @From = from
          @To = to
          @Query = query
          @TopicId = topicid
          @Interval = interval
          @SyntaxRule = syntaxrule
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @TopicId = params['TopicId']
          @Interval = params['Interval']
          @SyntaxRule = params['SyntaxRule']
        end
      end

      # DescribeLogHistogram返回参数结构体
      class DescribeLogHistogramResponse < TencentCloud::Common::AbstractModel
        # @param Interval: 统计周期： 单位ms
        # @type Interval: Integer
        # @param TotalCount: 命中关键字的日志总条数
        # @type TotalCount: Integer
        # @param HistogramInfos: 周期内统计结果详情
        # @type HistogramInfos: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Interval, :TotalCount, :HistogramInfos, :RequestId

        def initialize(interval=nil, totalcount=nil, histograminfos=nil, requestid=nil)
          @Interval = interval
          @TotalCount = totalcount
          @HistogramInfos = histograminfos
          @RequestId = requestid
        end

        def deserialize(params)
          @Interval = params['Interval']
          @TotalCount = params['TotalCount']
          unless params['HistogramInfos'].nil?
            @HistogramInfos = []
            params['HistogramInfos'].each do |i|
              histograminfo_tmp = HistogramInfo.new
              histograminfo_tmp.deserialize(i)
              @HistogramInfos << histograminfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeLogsets请求参数结构体
      class DescribeLogsetsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: logsetName
        # - 按照【日志集名称】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 通过 [获取日志集列表](https://cloud.tencent.com/document/product/614/58624)获取日志集名称。
        # logsetId
        # - 按照【日志集ID】进行过滤。
        # - 类型：String
        # - 必选：否
        # - 通过 [获取日志集列表](https://cloud.tencent.com/document/product/614/58624)获取日志集Id。

        # tagKey
        # - 按照【标签键】进行过滤。
        # - 类型：String
        # - 必选：否

        # tag:tagKey
        # - 按照【标签键值对】进行过滤。tagKey使用具体的标签键进行替换。
        # - 类型：String
        # - 必选：否

        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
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

      # DescribeLogsets返回参数结构体
      class DescribeLogsetsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 分页的总数目
        # @type TotalCount: Integer
        # @param Logsets: 日志集列表
        # @type Logsets: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Logsets, :RequestId

        def initialize(totalcount=nil, logsets=nil, requestid=nil)
          @TotalCount = totalcount
          @Logsets = logsets
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Logsets'].nil?
            @Logsets = []
            params['Logsets'].each do |i|
              logsetinfo_tmp = LogsetInfo.new
              logsetinfo_tmp.deserialize(i)
              @Logsets << logsetinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMachineGroupConfigs请求参数结构体
      class DescribeMachineGroupConfigsRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # @type GroupId: String

        attr_accessor :GroupId

        def initialize(groupid=nil)
          @GroupId = groupid
        end

        def deserialize(params)
          @GroupId = params['GroupId']
        end
      end

      # DescribeMachineGroupConfigs返回参数结构体
      class DescribeMachineGroupConfigsResponse < TencentCloud::Common::AbstractModel
        # @param Configs: 采集规则配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Configs: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Configs, :RequestId

        def initialize(configs=nil, requestid=nil)
          @Configs = configs
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              configinfo_tmp = ConfigInfo.new
              configinfo_tmp.deserialize(i)
              @Configs << configinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMachineGroups请求参数结构体
      class DescribeMachineGroupsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤条件
        # machineGroupName
        # - 按照【机器组名称】进行过滤。
        # - 类型：String
        # - 必选：否

        # machineGroupId
        # - 按照【机器组ID】进行过滤。
        # - 类型：String
        # - 必选：否

        # osType
        # - 按照【操作系统类型】进行过滤。0： Linux；1： Windows
        # - 类型：Int
        # - 必选：否

        # tagKey
        # - 按照【标签键】进行过滤。
        # - 类型：String
        # - 必选：否

        # tag:tagKey
        # - 按照【标签键值对】进行过滤。tagKey使用具体的标签键进行替换。
        # - 类型：String
        # - 必选：否

        # 每次请求的Filters的上限为10，Filter.Values的上限为5。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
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

      # DescribeMachineGroups返回参数结构体
      class DescribeMachineGroupsResponse < TencentCloud::Common::AbstractModel
        # @param MachineGroups: 机器组信息列表
        # @type MachineGroups: Array
        # @param TotalCount: 分页的总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MachineGroups, :TotalCount, :RequestId

        def initialize(machinegroups=nil, totalcount=nil, requestid=nil)
          @MachineGroups = machinegroups
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['MachineGroups'].nil?
            @MachineGroups = []
            params['MachineGroups'].each do |i|
              machinegroupinfo_tmp = MachineGroupInfo.new
              machinegroupinfo_tmp.deserialize(i)
              @MachineGroups << machinegroupinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMachines请求参数结构体
      class DescribeMachinesRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 查询的机器组ID。

        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组ID。
        # @type GroupId: String
        # @param Filters: ip
        # - 按照ip进行过滤。
        # - 类型：String
        # - 必选：否

        # instance
        # - 按照实例id进行过滤。
        # - 类型：String
        # - 必选：否

        # version
        # - 按照LogListener版本进行过滤。
        # - 类型：String
        # - 必选：否

        # status
        # - 按照机器状态进行过滤。
        # - 类型：String
        # - 必选：否
        # - 可选值：0：离线，1：正常

        # offlineTime
        # - 按照机器离线时间进行过滤。
        # - 类型：String
        # - 必选：否
        # - -可选值：0：无离线时间，12：12小时内，24：一天内，48：两天内，99：两天前

        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目。最大支持100
        # @type Limit: Integer

        attr_accessor :GroupId, :Filters, :Offset, :Limit

        def initialize(groupid=nil, filters=nil, offset=nil, limit=nil)
          @GroupId = groupid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @GroupId = params['GroupId']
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

      # DescribeMachines返回参数结构体
      class DescribeMachinesResponse < TencentCloud::Common::AbstractModel
        # @param Machines: 机器状态信息组
        # @type Machines: Array
        # @param AutoUpdate: 机器组是否开启自动升级功能。 0：未开启自动升级；1：开启了自动升级。
        # @type AutoUpdate: Integer
        # @param UpdateStartTime: 机器组自动升级功能预设开始时间
        # @type UpdateStartTime: String
        # @param UpdateEndTime: 机器组自动升级功能预设结束时间
        # @type UpdateEndTime: String
        # @param LatestAgentVersion: 当前用户可用最新的Loglistener版本
        # @type LatestAgentVersion: String
        # @param ServiceLogging: 是否开启服务日志
        # @type ServiceLogging: Boolean
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Machines, :AutoUpdate, :UpdateStartTime, :UpdateEndTime, :LatestAgentVersion, :ServiceLogging, :TotalCount, :RequestId

        def initialize(machines=nil, autoupdate=nil, updatestarttime=nil, updateendtime=nil, latestagentversion=nil, servicelogging=nil, totalcount=nil, requestid=nil)
          @Machines = machines
          @AutoUpdate = autoupdate
          @UpdateStartTime = updatestarttime
          @UpdateEndTime = updateendtime
          @LatestAgentVersion = latestagentversion
          @ServiceLogging = servicelogging
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Machines'].nil?
            @Machines = []
            params['Machines'].each do |i|
              machineinfo_tmp = MachineInfo.new
              machineinfo_tmp.deserialize(i)
              @Machines << machineinfo_tmp
            end
          end
          @AutoUpdate = params['AutoUpdate']
          @UpdateStartTime = params['UpdateStartTime']
          @UpdateEndTime = params['UpdateEndTime']
          @LatestAgentVersion = params['LatestAgentVersion']
          @ServiceLogging = params['ServiceLogging']
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMetricCorrectDimension请求参数结构体
      class DescribeMetricCorrectDimensionRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeMetricCorrectDimension返回参数结构体
      class DescribeMetricCorrectDimensionResponse < TencentCloud::Common::AbstractModel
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

      # DescribeMetricSubscribePreview请求参数结构体
      class DescribeMetricSubscribePreviewRequest < TencentCloud::Common::AbstractModel
        # @param Namespace: 云产品命名空间。
        # @type Namespace: String
        # @param Metrics: 数据库配置信息。
        # @type Metrics: Array
        # @param InstanceInfo: 实例配置配置。
        # @type InstanceInfo: :class:`Tencentcloud::Cls.v20201016.models.InstanceConfig`

        attr_accessor :Namespace, :Metrics, :InstanceInfo

        def initialize(namespace=nil, metrics=nil, instanceinfo=nil)
          @Namespace = namespace
          @Metrics = metrics
          @InstanceInfo = instanceinfo
        end

        def deserialize(params)
          @Namespace = params['Namespace']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              metricconfig_tmp = MetricConfig.new
              metricconfig_tmp.deserialize(i)
              @Metrics << metricconfig_tmp
            end
          end
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceConfig.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
        end
      end

      # DescribeMetricSubscribePreview返回参数结构体
      class DescribeMetricSubscribePreviewResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数量
        # @type TotalCount: Integer
        # @param SuccessCount: 成功数量
        # @type SuccessCount: Integer
        # @param FailCount: 失败数量
        # @type FailCount: Integer
        # @param SuccessInstances: 成功实例数据
        # @type SuccessInstances: Array
        # @param FailInstances: 失败实例数据
        # @type FailInstances: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :SuccessCount, :FailCount, :SuccessInstances, :FailInstances, :RequestId

        def initialize(totalcount=nil, successcount=nil, failcount=nil, successinstances=nil, failinstances=nil, requestid=nil)
          @TotalCount = totalcount
          @SuccessCount = successcount
          @FailCount = failcount
          @SuccessInstances = successinstances
          @FailInstances = failinstances
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @SuccessCount = params['SuccessCount']
          @FailCount = params['FailCount']
          unless params['SuccessInstances'].nil?
            @SuccessInstances = []
            params['SuccessInstances'].each do |i|
              instancedata_tmp = InstanceData.new
              instancedata_tmp.deserialize(i)
              @SuccessInstances << instancedata_tmp
            end
          end
          unless params['FailInstances'].nil?
            @FailInstances = []
            params['FailInstances'].each do |i|
              instancedata_tmp = InstanceData.new
              instancedata_tmp.deserialize(i)
              @FailInstances << instancedata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMetricSubscribes请求参数结构体
      class DescribeMetricSubscribesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param Filters: <br><li> taskId按照【配置id】进行过滤。类型：String  必选：否</li>
        # <br><li> name按照【配置名称】进行过滤。类型：String 必选：否</li>
        # <br><li> status按照【配置状态标记】进行过滤。类型：String 必选：否</li>
        # <br><li> 每次请求的Filters的上限为10，Filter.Values的上限为100。</li>
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeMetricSubscribes返回参数结构体
      class DescribeMetricSubscribesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Datas: 指标订阅配置信息
        # @type Datas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Datas, :RequestId

        def initialize(totalcount=nil, datas=nil, requestid=nil)
          @TotalCount = totalcount
          @Datas = datas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Datas'].nil?
            @Datas = []
            params['Datas'].each do |i|
              metricsubscribeinfo_tmp = MetricSubscribeInfo.new
              metricsubscribeinfo_tmp.deserialize(i)
              @Datas << metricsubscribeinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNetworkApplicationDetail请求参数结构体
      class DescribeNetworkApplicationDetailRequest < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: <p>网络应用id</p>
        # @type NetworkAppId: String

        attr_accessor :NetworkAppId

        def initialize(networkappid=nil)
          @NetworkAppId = networkappid
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
        end
      end

      # DescribeNetworkApplicationDetail返回参数结构体
      class DescribeNetworkApplicationDetailResponse < TencentCloud::Common::AbstractModel
        # @param Info: <p>查询指定的网络应用详情</p>
        # @type Info: :class:`Tencentcloud::Cls.v20201016.models.NetworkApplicationDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Info, :RequestId

        def initialize(info=nil, requestid=nil)
          @Info = info
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Info'].nil?
            @Info = NetworkApplicationDetail.new
            @Info.deserialize(params['Info'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeNetworkApplications请求参数结构体
      class DescribeNetworkApplicationsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <p>过滤项</p><ul><li><p>name<br>按照【任务名称】进行过滤。模糊匹配方式查询。<br>类型：String<br>必选：否</p></li><li><p>networkAppId<br>按照【网络应用id】进行过滤。<br>类型：String<br>必选：否</p></li></ul><p>每次请求的Filters的上限为10，Filter.Values的上限为10。</p>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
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

      # DescribeNetworkApplications返回参数结构体
      class DescribeNetworkApplicationsResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>符合查询条件的大模型性能剖析任务列表</p>
        # @type Infos: Array
        # @param Total: <p>符合查询条件的任务总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              networkapplicationinfo_tmp = NetworkApplicationInfo.new
              networkapplicationinfo_tmp.deserialize(i)
              @Infos << networkapplicationinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeNoticeContents请求参数结构体
      class DescribeNoticeContentsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <li> name
        # 按照【通知内容模板名称】进行过滤。
        # 类型：String
        # 必选：否
        # </li>
        # <li> noticeContentId
        # 按照【通知内容模板ID】进行过滤。
        # 类型：String
        # 必选：否
        # </li>
        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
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

      # DescribeNoticeContents返回参数结构体
      class DescribeNoticeContentsResponse < TencentCloud::Common::AbstractModel
        # @param NoticeContents: 通知内容模板列表。
        # @type NoticeContents: Array
        # @param TotalCount: 符合条件的通知内容模板总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :NoticeContents, :TotalCount, :RequestId

        def initialize(noticecontents=nil, totalcount=nil, requestid=nil)
          @NoticeContents = noticecontents
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['NoticeContents'].nil?
            @NoticeContents = []
            params['NoticeContents'].each do |i|
              noticecontenttemplate_tmp = NoticeContentTemplate.new
              noticecontenttemplate_tmp.deserialize(i)
              @NoticeContents << noticecontenttemplate_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribePartitions请求参数结构体
      class DescribePartitionsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # DescribePartitions返回参数结构体
      class DescribePartitionsResponse < TencentCloud::Common::AbstractModel
        # @param Partitions: 分区列表
        # @type Partitions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Partitions, :RequestId

        def initialize(partitions=nil, requestid=nil)
          @Partitions = partitions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Partitions'].nil?
            @Partitions = []
            params['Partitions'].each do |i|
              partitioninfo_tmp = PartitionInfo.new
              partitioninfo_tmp.deserialize(i)
              @Partitions << partitioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRebuildIndexTasks请求参数结构体
      class DescribeRebuildIndexTasksRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param TaskId: <p>索引重建任务ID</p>
        # @type TaskId: String
        # @param Status: <p>索引重建任务状态，不填返回所有状态任务列表，多种状态之间用逗号分隔。</p><p>枚举值：</p><ul><li>0： 索引重建任务已创建</li><li>1： 正在创建索引重建资源</li><li>2： 已创建索引重建资源</li><li>3： 重建中</li><li>4： 暂停</li><li>5： 重建完成</li><li>6： 重建成功（可检索）</li><li>7： 重建失败</li><li>8： 任务取消</li><li>9： 元数据和索引已删除</li></ul>
        # @type Status: String
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为10，最大值20。</p>
        # @type Limit: Integer

        attr_accessor :TopicId, :TaskId, :Status, :Offset, :Limit

        def initialize(topicid=nil, taskid=nil, status=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @TaskId = taskid
          @Status = status
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TaskId = params['TaskId']
          @Status = params['Status']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeRebuildIndexTasks返回参数结构体
      class DescribeRebuildIndexTasksResponse < TencentCloud::Common::AbstractModel
        # @param RebuildTasks: <p>索引重建任务列表</p>
        # @type RebuildTasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RebuildTasks, :RequestId

        def initialize(rebuildtasks=nil, requestid=nil)
          @RebuildTasks = rebuildtasks
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RebuildTasks'].nil?
            @RebuildTasks = []
            params['RebuildTasks'].each do |i|
              rebuildindextaskinfo_tmp = RebuildIndexTaskInfo.new
              rebuildindextaskinfo_tmp.deserialize(i)
              @RebuildTasks << rebuildindextaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordingRuleTask请求参数结构体
      class DescribeRecordingRuleTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer
        # @param Filters: <li>yamlId【关联yaml配置ID】进行过滤，模糊匹配。类型：String。必选：否</li> <li>taskName按照【任务名称】进行过滤，模糊匹配。类型：String。必选：否</li> <li>taskId按照【任务ID】进行过滤，模糊匹配。类型：String。必选：否</li>
        # @type Filters: Array

        attr_accessor :TopicId, :Offset, :Limit, :Filters

        def initialize(topicid=nil, offset=nil, limit=nil, filters=nil)
          @TopicId = topicid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeRecordingRuleTask返回参数结构体
      class DescribeRecordingRuleTaskResponse < TencentCloud::Common::AbstractModel
        # @param RecordingRuleTaskInfos: <p>RecordingRule任务列表信息</p>
        # @type RecordingRuleTaskInfos: Array
        # @param TotalCount: <p>任务总条数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RecordingRuleTaskInfos, :TotalCount, :RequestId

        def initialize(recordingruletaskinfos=nil, totalcount=nil, requestid=nil)
          @RecordingRuleTaskInfos = recordingruletaskinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RecordingRuleTaskInfos'].nil?
            @RecordingRuleTaskInfos = []
            params['RecordingRuleTaskInfos'].each do |i|
              recordingruletaskinfo_tmp = RecordingRuleTaskInfo.new
              recordingruletaskinfo_tmp.deserialize(i)
              @RecordingRuleTaskInfos << recordingruletaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRecordingRuleYamlTask请求参数结构体
      class DescribeRecordingRuleYamlTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer
        # @param Filters: <li>yamlConfigName【配置文件名称】进行过滤，模糊匹配。类型：String。必选：否</li> <li>yamlId按照【yamlID】进行过滤，模糊匹配。类型：String。必选：否</li>
        # @type Filters: Array

        attr_accessor :TopicId, :Offset, :Limit, :Filters

        def initialize(topicid=nil, offset=nil, limit=nil, filters=nil)
          @TopicId = topicid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeRecordingRuleYamlTask返回参数结构体
      class DescribeRecordingRuleYamlTaskResponse < TencentCloud::Common::AbstractModel
        # @param RecordingRuleYamlTaskInfos: <p>RecordingRule任务列表信息</p>
        # @type RecordingRuleYamlTaskInfos: Array
        # @param TotalCount: <p>任务总条数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RecordingRuleYamlTaskInfos, :TotalCount, :RequestId

        def initialize(recordingruleyamltaskinfos=nil, totalcount=nil, requestid=nil)
          @RecordingRuleYamlTaskInfos = recordingruleyamltaskinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['RecordingRuleYamlTaskInfos'].nil?
            @RecordingRuleYamlTaskInfos = []
            params['RecordingRuleYamlTaskInfos'].each do |i|
              recordingruleyamltaskinfo_tmp = RecordingRuleYamlTaskInfo.new
              recordingruleyamltaskinfo_tmp.deserialize(i)
              @RecordingRuleYamlTaskInfos << recordingruleyamltaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeRemoteWriteTasks请求参数结构体
      class DescribeRemoteWriteTasksRequest < TencentCloud::Common::AbstractModel
        # @param Filters: - taskId
        # 按照【任务ID】进行过滤。
        # 类型：String
        # 必选：否

        # - topicId
        # 按照【日志主题】进行过滤。
        # 类型：String
        # 必选：否

        # - taskStatus
        # 按照【任务运行状态】进行过滤。 支持`1`：运行中，`2`：停止，`3`：异常
        # 类型：String
        # 必选：否

        # - name
        # 按照【任务名称】进行模糊过滤。
        # 类型：String
        # 必选：否


        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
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

      # DescribeRemoteWriteTasks返回参数结构体
      class DescribeRemoteWriteTasksResponse < TencentCloud::Common::AbstractModel
        # @param Infos: RemoteWrite 信息列表
        # @type Infos: Array
        # @param TotalCount: RemoteWrite信息总条数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :TotalCount, :RequestId

        def initialize(infos=nil, totalcount=nil, requestid=nil)
          @Infos = infos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              remotewriteinfo_tmp = RemoteWriteInfo.new
              remotewriteinfo_tmp.deserialize(i)
              @Infos << remotewriteinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphDetail请求参数结构体
      class DescribeResourceGraphDetailRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String

        attr_accessor :ResourceGraphId

        def initialize(resourcegraphid=nil)
          @ResourceGraphId = resourcegraphid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
        end
      end

      # DescribeResourceGraphDetail返回参数结构体
      class DescribeResourceGraphDetailResponse < TencentCloud::Common::AbstractModel
        # @param ResourceGraphDetailInfo: <p>资源图谱详情信息</p>
        # @type ResourceGraphDetailInfo: :class:`Tencentcloud::Cls.v20201016.models.ResourceGraphDetailInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceGraphDetailInfo, :RequestId

        def initialize(resourcegraphdetailinfo=nil, requestid=nil)
          @ResourceGraphDetailInfo = resourcegraphdetailinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceGraphDetailInfo'].nil?
            @ResourceGraphDetailInfo = ResourceGraphDetailInfo.new
            @ResourceGraphDetailInfo.deserialize(params['ResourceGraphDetailInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphEntities请求参数结构体
      class DescribeResourceGraphEntitiesRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Filters: <ul><li>Product 按【产品分组】精确匹配，可用参数：all / business_service / tke / cdb / redis / mongodb 。类型：String。必选：否</li><li>EntityClassName 按【实体类型】精确匹配，可用参数：all / app.service.application / tc.tke.cluster / tc.tkex.project / tc.cdb.instance / tc.redis.instance / tc.mongodb.instance / k8s.cluster / k8s.namespace / k8s.node / k8s.pod / k8s.ip / k8s.service / k8s.deployment / k8s.statefulset / k8s.statefulsetplus / k8s.daemonset / k8s.storageclass / k8s.persistentvolume / k8s.persistentvolumeclaim / k8s.secret。类型：String。必选：否</li><li>Name 按【实体名称】模糊匹配。类型：String。必选：否</li><li>ResourceId 按 【实体资源id】精确匹配。类型：String。必选：否</li></ul><p>注意：每次请求的 Filters 上限 10。</p>
        # @type Filters: Array
        # @param NextCursor: <p>查询偏移</p>
        # @type NextCursor: String
        # @param Limit: <p>分页单页数量，默认 20，最大 100</p>
        # @type Limit: Integer
        # @param FromTime: <p>查询开始时间</p><p>单位：毫秒</p>
        # @type FromTime: Integer
        # @param ToTime: <p>查询结束时间</p><p>单位：毫秒</p>
        # @type ToTime: Integer

        attr_accessor :ResourceGraphId, :Filters, :NextCursor, :Limit, :FromTime, :ToTime

        def initialize(resourcegraphid=nil, filters=nil, nextcursor=nil, limit=nil, fromtime=nil, totime=nil)
          @ResourceGraphId = resourcegraphid
          @Filters = filters
          @NextCursor = nextcursor
          @Limit = limit
          @FromTime = fromtime
          @ToTime = totime
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          unless params['Filters'].nil?
            @Filters = []
            params['Filters'].each do |i|
              filter_tmp = Filter.new
              filter_tmp.deserialize(i)
              @Filters << filter_tmp
            end
          end
          @NextCursor = params['NextCursor']
          @Limit = params['Limit']
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
        end
      end

      # DescribeResourceGraphEntities返回参数结构体
      class DescribeResourceGraphEntitiesResponse < TencentCloud::Common::AbstractModel
        # @param EntityInfos: <p>实体列表</p>
        # @type EntityInfos: Array
        # @param HasMore: <p>是否还有下一页</p><p>枚举值：</p><ul><li>0： 没有下一页</li><li>1： 还有下一页</li></ul>
        # @type HasMore: Integer
        # @param NextCursor: <p>分页的游标，有值则下次分页请求原样带上，无值则表示无下一页</p>
        # @type NextCursor: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EntityInfos, :HasMore, :NextCursor, :RequestId

        def initialize(entityinfos=nil, hasmore=nil, nextcursor=nil, requestid=nil)
          @EntityInfos = entityinfos
          @HasMore = hasmore
          @NextCursor = nextcursor
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EntityInfos'].nil?
            @EntityInfos = []
            params['EntityInfos'].each do |i|
              entityinfo_tmp = EntityInfo.new
              entityinfo_tmp.deserialize(i)
              @EntityInfos << entityinfo_tmp
            end
          end
          @HasMore = params['HasMore']
          @NextCursor = params['NextCursor']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphEntityDependency请求参数结构体
      class DescribeResourceGraphEntityDependencyRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param EntityId: <p>实体id</p>
        # @type EntityId: String
        # @param Depth: <p>距离Entity的深度</p>
        # @type Depth: Integer
        # @param Limit: <p>返回数量</p>
        # @type Limit: Integer
        # @param FromTime: <p>查询范围-开始时间</p><p>单位：毫秒</p>
        # @type FromTime: Integer
        # @param ToTime: <p>查询范围-结束时间</p><p>单位：毫秒</p>
        # @type ToTime: Integer

        attr_accessor :ResourceGraphId, :EntityId, :Depth, :Limit, :FromTime, :ToTime

        def initialize(resourcegraphid=nil, entityid=nil, depth=nil, limit=nil, fromtime=nil, totime=nil)
          @ResourceGraphId = resourcegraphid
          @EntityId = entityid
          @Depth = depth
          @Limit = limit
          @FromTime = fromtime
          @ToTime = totime
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @EntityId = params['EntityId']
          @Depth = params['Depth']
          @Limit = params['Limit']
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
        end
      end

      # DescribeResourceGraphEntityDependency返回参数结构体
      class DescribeResourceGraphEntityDependencyResponse < TencentCloud::Common::AbstractModel
        # @param Topology: <p>拓扑图（节点 + 边）</p>
        # @type Topology: :class:`Tencentcloud::Cls.v20201016.models.DependencyTopology`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Topology, :RequestId

        def initialize(topology=nil, requestid=nil)
          @Topology = topology
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Topology'].nil?
            @Topology = DependencyTopology.new
            @Topology.deserialize(params['Topology'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphEntityDetail请求参数结构体
      class DescribeResourceGraphEntityDetailRequest < TencentCloud::Common::AbstractModel
        # @param EntityId: <p>实体 ID</p>
        # @type EntityId: String
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param FromTime: <p>查询范围-开始时间</p><p>单位：毫秒</p>
        # @type FromTime: Integer
        # @param ToTime: <p>查询范围-结束时间</p><p>单位：毫秒</p>
        # @type ToTime: Integer

        attr_accessor :EntityId, :ResourceGraphId, :FromTime, :ToTime

        def initialize(entityid=nil, resourcegraphid=nil, fromtime=nil, totime=nil)
          @EntityId = entityid
          @ResourceGraphId = resourcegraphid
          @FromTime = fromtime
          @ToTime = totime
        end

        def deserialize(params)
          @EntityId = params['EntityId']
          @ResourceGraphId = params['ResourceGraphId']
          @FromTime = params['FromTime']
          @ToTime = params['ToTime']
        end
      end

      # DescribeResourceGraphEntityDetail返回参数结构体
      class DescribeResourceGraphEntityDetailResponse < TencentCloud::Common::AbstractModel
        # @param EntityInfo: <p>实体信息</p>
        # @type EntityInfo: :class:`Tencentcloud::Cls.v20201016.models.EntityInfo`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :EntityInfo, :RequestId

        def initialize(entityinfo=nil, requestid=nil)
          @EntityInfo = entityinfo
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['EntityInfo'].nil?
            @EntityInfo = EntityInfo.new
            @EntityInfo.deserialize(params['EntityInfo'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphFailureDetail请求参数结构体
      class DescribeResourceGraphFailureDetailRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String

        attr_accessor :ResourceGraphId

        def initialize(resourcegraphid=nil)
          @ResourceGraphId = resourcegraphid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
        end
      end

      # DescribeResourceGraphFailureDetail返回参数结构体
      class DescribeResourceGraphFailureDetailResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMessage: <p>失败详情信息</p>
        # @type ErrorMessage: String
        # @param LastFailedTime: <p>最近一次失败时间</p><p>单位：秒</p>
        # @type LastFailedTime: Integer
        # @param RetryCount: <p>重试次数</p>
        # @type RetryCount: Integer
        # @param FirstFailedAt: <p>首次失败时间</p><p>单位：秒</p>
        # @type FirstFailedAt: Integer
        # @param Operation: <p>引起失败的操作</p>
        # @type Operation: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMessage, :LastFailedTime, :RetryCount, :FirstFailedAt, :Operation, :RequestId

        def initialize(errormessage=nil, lastfailedtime=nil, retrycount=nil, firstfailedat=nil, operation=nil, requestid=nil)
          @ErrorMessage = errormessage
          @LastFailedTime = lastfailedtime
          @RetryCount = retrycount
          @FirstFailedAt = firstfailedat
          @Operation = operation
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMessage = params['ErrorMessage']
          @LastFailedTime = params['LastFailedTime']
          @RetryCount = params['RetryCount']
          @FirstFailedAt = params['FirstFailedAt']
          @Operation = params['Operation']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphIngestTaskFailureDetail请求参数结构体
      class DescribeResourceGraphIngestTaskFailureDetailRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String

        attr_accessor :ResourceGraphId, :TaskId

        def initialize(resourcegraphid=nil, taskid=nil)
          @ResourceGraphId = resourcegraphid
          @TaskId = taskid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @TaskId = params['TaskId']
        end
      end

      # DescribeResourceGraphIngestTaskFailureDetail返回参数结构体
      class DescribeResourceGraphIngestTaskFailureDetailResponse < TencentCloud::Common::AbstractModel
        # @param ErrorMessage: <p>接入任务报错信息详情</p>
        # @type ErrorMessage: String
        # @param LastFailedTime: <p>最近一次失败时间</p><p>单位：秒</p>
        # @type LastFailedTime: Integer
        # @param RetryCount: <p>重试次数</p>
        # @type RetryCount: Integer
        # @param FirstFailedAt: <p>第一次失败时间</p><p>单位：秒</p>
        # @type FirstFailedAt: Integer
        # @param Operation: <p>引起失败的操作</p>
        # @type Operation: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ErrorMessage, :LastFailedTime, :RetryCount, :FirstFailedAt, :Operation, :RequestId

        def initialize(errormessage=nil, lastfailedtime=nil, retrycount=nil, firstfailedat=nil, operation=nil, requestid=nil)
          @ErrorMessage = errormessage
          @LastFailedTime = lastfailedtime
          @RetryCount = retrycount
          @FirstFailedAt = firstfailedat
          @Operation = operation
          @RequestId = requestid
        end

        def deserialize(params)
          @ErrorMessage = params['ErrorMessage']
          @LastFailedTime = params['LastFailedTime']
          @RetryCount = params['RetryCount']
          @FirstFailedAt = params['FirstFailedAt']
          @Operation = params['Operation']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphProductIngestTaskDetail请求参数结构体
      class DescribeResourceGraphProductIngestTaskDetailRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String

        attr_accessor :ResourceGraphId, :TaskId

        def initialize(resourcegraphid=nil, taskid=nil)
          @ResourceGraphId = resourcegraphid
          @TaskId = taskid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @TaskId = params['TaskId']
        end
      end

      # DescribeResourceGraphProductIngestTaskDetail返回参数结构体
      class DescribeResourceGraphProductIngestTaskDetailResponse < TencentCloud::Common::AbstractModel
        # @param ProductIngestTaskDetail: <p>接入任务详情</p>
        # @type ProductIngestTaskDetail: :class:`Tencentcloud::Cls.v20201016.models.ProductIngestTaskDetail`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProductIngestTaskDetail, :RequestId

        def initialize(productingesttaskdetail=nil, requestid=nil)
          @ProductIngestTaskDetail = productingesttaskdetail
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProductIngestTaskDetail'].nil?
            @ProductIngestTaskDetail = ProductIngestTaskDetail.new
            @ProductIngestTaskDetail.deserialize(params['ProductIngestTaskDetail'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphProductIngestTaskList请求参数结构体
      class DescribeResourceGraphProductIngestTaskListRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Filters: <p>过滤条件</p><ul><li>taskId 按照【接入任务id】进行过滤，默认为模糊匹配。类型：String。必选：否 </li><li>product 按照【接入产品】进行过滤，默认为模糊匹配。类型：String。必选：否 </li><li>name 按照【接入任务名称】进行过滤，默认为模糊匹配。类型：String。必选：否 </li><li>status 按照【接入任务状态】进行过滤。类型：int。必选：否 ；0：初始化中；1：已接入；2：接入失败；3：删除中；5：删除失败<br>注意：每次请求的 Filters 的上限为10，Filter.Values 的上限为100。</li></ul>
        # @type Filters: Array
        # @param Offset: <p>分页偏移量，默认 0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页数量，默认 20，最大 100</p>
        # @type Limit: Integer

        attr_accessor :ResourceGraphId, :Filters, :Offset, :Limit

        def initialize(resourcegraphid=nil, filters=nil, offset=nil, limit=nil)
          @ResourceGraphId = resourcegraphid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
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

      # DescribeResourceGraphProductIngestTaskList返回参数结构体
      class DescribeResourceGraphProductIngestTaskListResponse < TencentCloud::Common::AbstractModel
        # @param ProductIngestTaskItems: <p>接入任务列表</p>
        # @type ProductIngestTaskItems: Array
        # @param TotalCount: <p>筛选后总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ProductIngestTaskItems, :TotalCount, :RequestId

        def initialize(productingesttaskitems=nil, totalcount=nil, requestid=nil)
          @ProductIngestTaskItems = productingesttaskitems
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ProductIngestTaskItems'].nil?
            @ProductIngestTaskItems = []
            params['ProductIngestTaskItems'].each do |i|
              productingesttaskitem_tmp = ProductIngestTaskItem.new
              productingesttaskitem_tmp.deserialize(i)
              @ProductIngestTaskItems << productingesttaskitem_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphTkeClusterStatus请求参数结构体
      class DescribeResourceGraphTkeClusterStatusRequest < TencentCloud::Common::AbstractModel
        # @param ClusterIds: <p>待检测的tke集群id</p>
        # @type ClusterIds: Array

        attr_accessor :ClusterIds

        def initialize(clusterids=nil)
          @ClusterIds = clusterids
        end

        def deserialize(params)
          @ClusterIds = params['ClusterIds']
        end
      end

      # DescribeResourceGraphTkeClusterStatus返回参数结构体
      class DescribeResourceGraphTkeClusterStatusResponse < TencentCloud::Common::AbstractModel
        # @param ConnectedClusterInfos: <p>已接入的tke集群信息</p>
        # @type ConnectedClusterInfos: Array
        # @param UnconnectedClusterIds: <p>未接入的tke集群id</p>
        # @type UnconnectedClusterIds: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConnectedClusterInfos, :UnconnectedClusterIds, :RequestId

        def initialize(connectedclusterinfos=nil, unconnectedclusterids=nil, requestid=nil)
          @ConnectedClusterInfos = connectedclusterinfos
          @UnconnectedClusterIds = unconnectedclusterids
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ConnectedClusterInfos'].nil?
            @ConnectedClusterInfos = []
            params['ConnectedClusterInfos'].each do |i|
              resourcegraphtkeclusterinfo_tmp = ResourceGraphTkeClusterInfo.new
              resourcegraphtkeclusterinfo_tmp.deserialize(i)
              @ConnectedClusterInfos << resourcegraphtkeclusterinfo_tmp
            end
          end
          @UnconnectedClusterIds = params['UnconnectedClusterIds']
          @RequestId = params['RequestId']
        end
      end

      # DescribeResourceGraphs请求参数结构体
      class DescribeResourceGraphsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <ul><li>ResourceGraphId 按【资源图谱 ID】精确匹配。类型：String。必选：否</li><li>Name 按【资源图谱名称】模糊匹配。类型：String。必选：否</li><li>Status 按【状态】模糊匹配。类型：int。必选：否；0：初始化中；1：就绪；2：创建失败；3：删除中；5：删除失败</li><li>tagKey 按照【标签键】进行过滤。类型：String。必选：否</li><li>tag:tagKey 按照【标签键值对】进行过滤。tagKey 使用具体的标签键进行替换，例如 tag:exampleKey。类型：String。必选：否</li></ul>注意：每次请求的 Filters 上限 10，Filter.Values 上限 100。
        # @type Filters: Array
        # @param Offset: <p>分页偏移量</p><p>默认值：0</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页数量</p><p>取值范围：[0, 100]</p><p>默认值：20</p>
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

      # DescribeResourceGraphs返回参数结构体
      class DescribeResourceGraphsResponse < TencentCloud::Common::AbstractModel
        # @param ResourceGraphInfos: <p>资源图谱信息</p>
        # @type ResourceGraphInfos: Array
        # @param TotalCount: <p>总数</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResourceGraphInfos, :TotalCount, :RequestId

        def initialize(resourcegraphinfos=nil, totalcount=nil, requestid=nil)
          @ResourceGraphInfos = resourcegraphinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ResourceGraphInfos'].nil?
            @ResourceGraphInfos = []
            params['ResourceGraphInfos'].each do |i|
              resourcegraphinfo_tmp = ResourceGraphInfo.new
              resourcegraphinfo_tmp.deserialize(i)
              @ResourceGraphInfos << resourcegraphinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeS3Recharges请求参数结构体
      class DescribeS3RechargesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/api/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Filters: <ul><li>name 按照【主题名称】进行过滤，默认为模糊匹配，可使用 PreciseSearch 参数设置为精确匹配。类型：String。必选：否</li><li>bucket 按照【S3 存储桶名称】进行过滤。类型：String。必选：否</li><li>status 按照【任务状态】进行过滤，支持0:已创建, 1:运行中, 2:已停止, 3:已完成, 4:运行失败。 类型：String。必选：否</li><li>enable 按照【启用状态】进行过滤，支持0:暂停，1:启用。类型：String。必选：否</li></ul><p>注意：每次请求的 Filters 的上限为10，Filter.Values 的上限为10。</p>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeS3Recharges返回参数结构体
      class DescribeS3RechargesResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>S3导入任务配置列表</p>
        # @type Infos: Array
        # @param Total: <p>任务总数</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              s3rechargeinfo_tmp = S3RechargeInfo.new
              s3rechargeinfo_tmp.deserialize(i)
              @Infos << s3rechargeinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeScheduledSqlInfo请求参数结构体
      class DescribeScheduledSqlInfoRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer
        # @param Name: 任务名称。
        # @type Name: String
        # @param TaskId: 任务id。
        # @type TaskId: String
        # @param Filters: - srcTopicName按照【源日志主题名称】进行过滤，模糊匹配。类型：String。必选：否。示例：业务日志主题1 ，通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题名称。
        # - dstTopicName按照【目标日志主题名称】进行过滤，模糊匹配。类型：String。必选：否。示例：业务日志主题 2，通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题名称。
        # - srcTopicId按照【源日志主题ID】进行过滤。类型：String。必选：否。示例：a4478687-2382-4486-9692-de7986350f6b ，通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题id。
        # - dstTopicId按照【目标日志主题ID】进行过滤。类型：String。必选：否。示例：bd4d3375-d72a-4cd2-988d-d8eda2bd62b0，通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题id。
        # - bizType按照【主题类型】进行过滤，0：日志主题；1：指标主题。类型：String。必选：否
        # - status按照【任务状态】进行过滤，1：运行；2：停止；3：异常。类型：String。必选：否
        # - taskName按照【任务名称】进行过滤，模糊匹配。类型：String。必选：否。示例：metricTask ，通过 [获取定时SQL分析任务列表](https://cloud.tencent.com/document/product/614/95519) 获取任务名称。
        # - taskId按照【任务ID】进行过滤，模糊匹配。类型：String。必选：否。示例：9c64f9c1-a14e-4b59-b074-5b73cac3dd66 ，通过 [获取定时SQL分析任务列表](https://cloud.tencent.com/document/product/614/95519) 获取任务id。
        # @type Filters: Array

        attr_accessor :Offset, :Limit, :Name, :TaskId, :Filters

        def initialize(offset=nil, limit=nil, name=nil, taskid=nil, filters=nil)
          @Offset = offset
          @Limit = limit
          @Name = name
          @TaskId = taskid
          @Filters = filters
        end

        def deserialize(params)
          @Offset = params['Offset']
          @Limit = params['Limit']
          @Name = params['Name']
          @TaskId = params['TaskId']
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

      # DescribeScheduledSqlInfo返回参数结构体
      class DescribeScheduledSqlInfoResponse < TencentCloud::Common::AbstractModel
        # @param ScheduledSqlTaskInfos: ScheduledSQL任务列表信息
        # @type ScheduledSqlTaskInfos: Array
        # @param TotalCount: 任务总次数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ScheduledSqlTaskInfos, :TotalCount, :RequestId

        def initialize(scheduledsqltaskinfos=nil, totalcount=nil, requestid=nil)
          @ScheduledSqlTaskInfos = scheduledsqltaskinfos
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['ScheduledSqlTaskInfos'].nil?
            @ScheduledSqlTaskInfos = []
            params['ScheduledSqlTaskInfos'].each do |i|
              scheduledsqltaskinfo_tmp = ScheduledSqlTaskInfo.new
              scheduledsqltaskinfo_tmp.deserialize(i)
              @ScheduledSqlTaskInfos << scheduledsqltaskinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSearchViews请求参数结构体
      class DescribeSearchViewsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <ul><li>viewId 按照【视图ID】进行过滤。 类型：String 必选：否  </li><li>viewName 按照【视图名称】进行过滤。 类型：String 必选：否  </li><li>logsetId 按照【日志集ID】进行过滤。 类型：String 必选：否<br>每次请求的Filters的上限为10，Filter.Values的上限为10。</li></ul>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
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

      # DescribeSearchViews返回参数结构体
      class DescribeSearchViewsResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>查询视图详细信息</p>
        # @type Infos: Array
        # @param Total: <p>符合条件的任务总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              searchviewinfo_tmp = SearchViewInfo.new
              searchviewinfo_tmp.deserialize(i)
              @Infos << searchviewinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeShipperTasks请求参数结构体
      class DescribeShipperTasksRequest < TencentCloud::Common::AbstractModel
        # @param ShipperId: 投递规则Id。

        # - 通过 [获取投递任务列表](https://cloud.tencent.com/document/product/614/58745)获取ShipperId。
        # @type ShipperId: String
        # @param StartTime: 查询的开始时间戳，支持最近3天的查询， 毫秒。
        # StartTime必须小于EndTime
        # @type StartTime: Integer
        # @param EndTime: 查询的结束时间戳， 毫秒。
        # StartTime必须小于EndTime
        # @type EndTime: Integer

        attr_accessor :ShipperId, :StartTime, :EndTime

        def initialize(shipperid=nil, starttime=nil, endtime=nil)
          @ShipperId = shipperid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # DescribeShipperTasks返回参数结构体
      class DescribeShipperTasksResponse < TencentCloud::Common::AbstractModel
        # @param Tasks: 投递任务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Tasks, :RequestId

        def initialize(tasks=nil, requestid=nil)
          @Tasks = tasks
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              shippertaskinfo_tmp = ShipperTaskInfo.new
              shippertaskinfo_tmp.deserialize(i)
              @Tasks << shippertaskinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeShippers请求参数结构体
      class DescribeShippersRequest < TencentCloud::Common::AbstractModel
        # @param Filters: - shipperName：按照【投递规则名称】进行过滤。
        #     类型：String。
        #     必选：否
        # - shipperId：按照【投递规则ID】进行过滤。
        #     类型：String。
        #     必选：否
        # - topicId：按照【日志主题】进行过滤。
        #     类型：String。
        #     必选：否
        # - taskStatus：按照【任务运行状态】进行过滤。 支持`0`：停止，`1`：运行中，`2`：异常
        #     类型：String
        #     必选：否

        # 每次请求的Filters的上限为10，Filter.Values的上限为10。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0
        # @type Offset: Integer
        # @param Limit: 分页单页的限制数目，默认值为20，最大值100
        # @type Limit: Integer
        # @param PreciseSearch: 控制Filters相关字段是否为精确匹配。  0: 默认值，shipperName模糊匹配 1: shipperName 精确匹配
        # @type PreciseSearch: Integer

        attr_accessor :Filters, :Offset, :Limit, :PreciseSearch

        def initialize(filters=nil, offset=nil, limit=nil, precisesearch=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @PreciseSearch = precisesearch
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
          @PreciseSearch = params['PreciseSearch']
        end
      end

      # DescribeShippers返回参数结构体
      class DescribeShippersResponse < TencentCloud::Common::AbstractModel
        # @param Shippers: 投递规则列表
        # @type Shippers: Array
        # @param TotalCount: 本次查询获取到的总数
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Shippers, :TotalCount, :RequestId

        def initialize(shippers=nil, totalcount=nil, requestid=nil)
          @Shippers = shippers
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Shippers'].nil?
            @Shippers = []
            params['Shippers'].each do |i|
              shipperinfo_tmp = ShipperInfo.new
              shipperinfo_tmp.deserialize(i)
              @Shippers << shipperinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSplunkDelivers请求参数结构体
      class DescribeSplunkDeliversRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Filters: <ul><li>taskId 按照【任务id】进行过滤。 类型：String 必选：否  </li><li>name 按照【任务名称】进行过滤。 类型：String 必选：否  </li><li>statusFlag 按照【状态】进行过滤。 类型：String 必选：否<br>每次请求的Filters的上限为10，Filter.Values的上限为10。</li></ul>
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeSplunkDelivers返回参数结构体
      class DescribeSplunkDeliversResponse < TencentCloud::Common::AbstractModel
        # @param Infos: <p>Splunk投递任务信息列表</p>
        # @type Infos: Array
        # @param Total: <p>符合条件的任务总数。</p>
        # @type Total: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Infos, :Total, :RequestId

        def initialize(infos=nil, total=nil, requestid=nil)
          @Infos = infos
          @Total = total
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              splunkdeliverinfo_tmp = SplunkDeliverInfo.new
              splunkdeliverinfo_tmp.deserialize(i)
              @Infos << splunkdeliverinfo_tmp
            end
          end
          @Total = params['Total']
          @RequestId = params['RequestId']
        end
      end

      # DescribeSplunkPreview请求参数结构体
      class DescribeSplunkPreviewRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id。- 通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</p>
        # @type TopicId: String
        # @param MetadataInfo: <p>splunk投递任务-元信息</p>
        # @type MetadataInfo: :class:`Tencentcloud::Cls.v20201016.models.MetadataInfo`
        # @param DSLFilter: <p>splunk投递任务-投递 splunk过滤原始日志语句</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :MetadataInfo, :DSLFilter

        def initialize(topicid=nil, metadatainfo=nil, dslfilter=nil)
          @TopicId = topicid
          @MetadataInfo = metadatainfo
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          unless params['MetadataInfo'].nil?
            @MetadataInfo = MetadataInfo.new
            @MetadataInfo.deserialize(params['MetadataInfo'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # DescribeSplunkPreview返回参数结构体
      class DescribeSplunkPreviewResponse < TencentCloud::Common::AbstractModel
        # @param PreviewInfos: <p>预览结果</p>
        # @type PreviewInfos: Array
        # @param FilterStats: <p>数据过滤结果</p>
        # @type FilterStats: :class:`Tencentcloud::Cls.v20201016.models.FilterStatistics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :PreviewInfos, :FilterStats, :RequestId

        def initialize(previewinfos=nil, filterstats=nil, requestid=nil)
          @PreviewInfos = previewinfos
          @FilterStats = filterstats
          @RequestId = requestid
        end

        def deserialize(params)
          @PreviewInfos = params['PreviewInfos']
          unless params['FilterStats'].nil?
            @FilterStats = FilterStatistics.new
            @FilterStats.deserialize(params['FilterStats'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopicBaseMetricConfigs请求参数结构体
      class DescribeTopicBaseMetricConfigsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param Filters: groupId按照【机器组id】进行过滤。类型：String  必选：否
        # 每次请求的Filters的上限为10，所有Filter.Values总和上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeTopicBaseMetricConfigs返回参数结构体
      class DescribeTopicBaseMetricConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Datas: 指标采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Datas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Datas, :RequestId

        def initialize(totalcount=nil, datas=nil, requestid=nil)
          @TotalCount = totalcount
          @Datas = datas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Datas'].nil?
            @Datas = []
            params['Datas'].each do |i|
              basemetriccollectconfig_tmp = BaseMetricCollectConfig.new
              basemetriccollectconfig_tmp.deserialize(i)
              @Datas << basemetriccollectconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopicMetricConfigs请求参数结构体
      class DescribeTopicMetricConfigsRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param Filters: configId按照【指标采集配置id】进行过滤。类型：String  必选：否
        # name按照【配置名称】进行过滤。类型：String 必选：否
        # 每次请求的Filters的上限为10，所有Filter.Values总和上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
        # @type Limit: Integer

        attr_accessor :TopicId, :Filters, :Offset, :Limit

        def initialize(topicid=nil, filters=nil, offset=nil, limit=nil)
          @TopicId = topicid
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @TopicId = params['TopicId']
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

      # DescribeTopicMetricConfigs返回参数结构体
      class DescribeTopicMetricConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 总数目
        # @type TotalCount: Integer
        # @param Datas: 指标采集配置列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Datas: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Datas, :RequestId

        def initialize(totalcount=nil, datas=nil, requestid=nil)
          @TotalCount = totalcount
          @Datas = datas
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Datas'].nil?
            @Datas = []
            params['Datas'].each do |i|
              metriccollectconfig_tmp = MetricCollectConfig.new
              metriccollectconfig_tmp.deserialize(i)
              @Datas << metriccollectconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopics请求参数结构体
      class DescribeTopicsRequest < TencentCloud::Common::AbstractModel
        # @param Filters: <ul><li>topicName 按照【主题名称】进行过滤，默认为模糊匹配，可使用 PreciseSearch 参数设置为精确匹配。类型：String。必选：否</li><li>logsetName 按照【日志集名称】进行过滤，默认为模糊匹配，可使用 PreciseSearch 参数设置为精确匹配。类型：String。必选：否</li><li>topicId 按照【主题ID】进行过滤。类型：String。必选：否</li><li>logsetId 按照【日志集ID】进行过滤，可通过调用 <a href="https://cloud.tencent.com/document/product/614/58624">DescribeLogsets</a> 查询已创建的日志集列表或登录控制台进行查看；也可以调用<a href="https://cloud.tencent.com/document/product/614/58626">CreateLogset</a> 创建新的日志集。类型：String。必选：否</li><li>tagKey 按照【标签键】进行过滤。类型：String。必选：否</li><li>tag:tagKey 按照【标签键值对】进行过滤。tagKey 使用具体的标签键进行替换，例如 tag:exampleKey。类型：String。必选：否</li><li>storageType 按照【主题的存储类型】进行过滤。可选值 hot（标准存储），cold（低频存储）类型：String。必选：否</li></ul>注意：每次请求的 Filters 的上限为10，Filter.Values 的上限为100。
        # @type Filters: Array
        # @param Offset: <p>分页的偏移量，默认值为0。</p>
        # @type Offset: Integer
        # @param Limit: <p>分页单页限制数目，默认值为20，最大值100。</p>
        # @type Limit: Integer
        # @param PreciseSearch: <p>控制Filters相关字段是否为精确匹配。</p><ul><li>0: 默认值，topicName 和 logsetName 模糊匹配</li><li>1: topicName   精确匹配</li><li>2: logsetName精确匹配</li><li>3: topicName 和logsetName 都精确匹配</li></ul>
        # @type PreciseSearch: Integer
        # @param BizType: <p>主题类型</p><ul><li>0:日志主题，默认值</li><li>1:指标主题</li></ul>
        # @type BizType: Integer

        attr_accessor :Filters, :Offset, :Limit, :PreciseSearch, :BizType

        def initialize(filters=nil, offset=nil, limit=nil, precisesearch=nil, biztype=nil)
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @PreciseSearch = precisesearch
          @BizType = biztype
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
          @PreciseSearch = params['PreciseSearch']
          @BizType = params['BizType']
        end
      end

      # DescribeTopics返回参数结构体
      class DescribeTopicsResponse < TencentCloud::Common::AbstractModel
        # @param Topics: <p>主题列表</p>
        # @type Topics: Array
        # @param TotalCount: <p>总数目</p>
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Topics, :TotalCount, :RequestId

        def initialize(topics=nil, totalcount=nil, requestid=nil)
          @Topics = topics
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              topicinfo_tmp = TopicInfo.new
              topicinfo_tmp.deserialize(i)
              @Topics << topicinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeWebCallbacks请求参数结构体
      class DescribeWebCallbacksRequest < TencentCloud::Common::AbstractModel
        # @param Filters: - name
        # 按照【告警渠道回调配置名称】进行过滤。
        # 类型：String
        # 必选：否

        # - webCallbackId
        # 按照【告警渠道回调配置ID】进行过滤。
        # 类型：String
        # 必选：否

        # - type
        # 按照【告警渠道回调配置渠道类型】进行过滤。
        # 类型：String
        # 必选：否
        # 枚举值：WeCom，DingTalk，Lark，Http
        # 每次请求的Filters的上限为10，Filter.Values的上限为100。
        # @type Filters: Array
        # @param Offset: 分页的偏移量，默认值为0。
        # @type Offset: Integer
        # @param Limit: 分页单页限制数目，默认值为20，最大值100。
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

      # DescribeWebCallbacks返回参数结构体
      class DescribeWebCallbacksResponse < TencentCloud::Common::AbstractModel
        # @param WebCallbacks: 告警渠道回调配置列表。
        # @type WebCallbacks: Array
        # @param TotalCount: 符合条件的通知内容配置总数。
        # @type TotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :WebCallbacks, :TotalCount, :RequestId

        def initialize(webcallbacks=nil, totalcount=nil, requestid=nil)
          @WebCallbacks = webcallbacks
          @TotalCount = totalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallbackinfo_tmp = WebCallbackInfo.new
              webcallbackinfo_tmp.deserialize(i)
              @WebCallbacks << webcallbackinfo_tmp
            end
          end
          @TotalCount = params['TotalCount']
          @RequestId = params['RequestId']
        end
      end

      # 云产品实例维度信息
      class Dimension < TencentCloud::Common::AbstractModel
        # @param Name: 实例维度名称,此字段可能返回 null，表示取不到有效值。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Value: 实例维度值,此字段可能返回 null，表示取不到有效值。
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

      # 投递DLC任务配置信息
      class DlcDeliverInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id。</p>
        # @type TaskId: String
        # @param Uin: <p>账号id。</p>
        # @type Uin: Integer
        # @param TopicId: <p>日志主题id。</p>
        # @type TopicId: String
        # @param Name: <p>任务名称。</p>
        # @type Name: String
        # @param DeliverType: <p>投递类型，0：实时投递，1：历史投递</p>
        # @type DeliverType: Integer
        # @param MaxSize: <p>投递文件大小，单位MB</p>
        # @type MaxSize: Integer
        # @param Interval: <p>投递间隔 单位秒</p>
        # @type Interval: Integer
        # @param StartTime: <p>投递时间范围的开始时间</p>
        # @type StartTime: Integer
        # @param EndTime: <p>投递时间范围的结束时间</p>
        # @type EndTime: Integer
        # @param DlcInfo: <p>dlc配置信息</p>
        # @type DlcInfo: :class:`Tencentcloud::Cls.v20201016.models.DlcInfo`
        # @param HasServicesLog: <p>是否开启投递服务日志。1关闭，2开启</p>
        # @type HasServicesLog: Integer
        # @param Status: <p>任务状态。</p>
        # @type Status: Integer
        # @param Progress: <p>任务进度。历史投递任务生效。</p>
        # @type Progress: Integer
        # @param BizType: <p>日志主题类型。0:标准主题，1:指标主题</p>
        # @type BizType: Integer
        # @param CreateTime: <p>任务创建时间。</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>任务修改时间。</p>
        # @type UpdateTime: Integer
        # @param AutoCreateField: <p>自动创建dlc字段</p><p>默认值：false</p><p>当您的日志中有新增字段时，系统自动将其投递至DLC</p>
        # @type AutoCreateField: Boolean
        # @param DlcFailHandle: <p>将投递失败的日志存储至DLC表</p>
        # @type DlcFailHandle: :class:`Tencentcloud::Cls.v20201016.models.DlcFailHandle`
        # @param DSLFilter: <p>日志预过滤-数据写入 Splunk 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TaskId, :Uin, :TopicId, :Name, :DeliverType, :MaxSize, :Interval, :StartTime, :EndTime, :DlcInfo, :HasServicesLog, :Status, :Progress, :BizType, :CreateTime, :UpdateTime, :AutoCreateField, :DlcFailHandle, :DSLFilter

        def initialize(taskid=nil, uin=nil, topicid=nil, name=nil, delivertype=nil, maxsize=nil, interval=nil, starttime=nil, endtime=nil, dlcinfo=nil, hasserviceslog=nil, status=nil, progress=nil, biztype=nil, createtime=nil, updatetime=nil, autocreatefield=nil, dlcfailhandle=nil, dslfilter=nil)
          @TaskId = taskid
          @Uin = uin
          @TopicId = topicid
          @Name = name
          @DeliverType = delivertype
          @MaxSize = maxsize
          @Interval = interval
          @StartTime = starttime
          @EndTime = endtime
          @DlcInfo = dlcinfo
          @HasServicesLog = hasserviceslog
          @Status = status
          @Progress = progress
          @BizType = biztype
          @CreateTime = createtime
          @UpdateTime = updatetime
          @AutoCreateField = autocreatefield
          @DlcFailHandle = dlcfailhandle
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Uin = params['Uin']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @DeliverType = params['DeliverType']
          @MaxSize = params['MaxSize']
          @Interval = params['Interval']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          unless params['DlcInfo'].nil?
            @DlcInfo = DlcInfo.new
            @DlcInfo.deserialize(params['DlcInfo'])
          end
          @HasServicesLog = params['HasServicesLog']
          @Status = params['Status']
          @Progress = params['Progress']
          @BizType = params['BizType']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @AutoCreateField = params['AutoCreateField']
          unless params['DlcFailHandle'].nil?
            @DlcFailHandle = DlcFailHandle.new
            @DlcFailHandle.deserialize(params['DlcFailHandle'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # dlc投递失败处理信息
      class DlcFailHandle < TencentCloud::Common::AbstractModel
        # @param StoreToDlc: <p>是否存储到DLC</p><p>默认值：false</p><p>用于控制是否开启投递失败的日志存储至DLC表</p>
        # @type StoreToDlc: Boolean
        # @param DlcFailTableInfo: <p>DLC表信息</p>
        # @type DlcFailTableInfo: :class:`Tencentcloud::Cls.v20201016.models.DlcFailTableInfo`

        attr_accessor :StoreToDlc, :DlcFailTableInfo

        def initialize(storetodlc=nil, dlcfailtableinfo=nil)
          @StoreToDlc = storetodlc
          @DlcFailTableInfo = dlcfailtableinfo
        end

        def deserialize(params)
          @StoreToDlc = params['StoreToDlc']
          unless params['DlcFailTableInfo'].nil?
            @DlcFailTableInfo = DlcFailTableInfo.new
            @DlcFailTableInfo.deserialize(params['DlcFailTableInfo'])
          end
        end
      end

      # dlc失败日志存储表信息
      class DlcFailTableInfo < TencentCloud::Common::AbstractModel
        # @param TableName: <p>DLC的表名称</p>
        # @type TableName: String
        # @param FieldName: <p>表中的字段名称</p><p>字段类型必须是String类型</p>
        # @type FieldName: String

        attr_accessor :TableName, :FieldName

        def initialize(tablename=nil, fieldname=nil)
          @TableName = tablename
          @FieldName = fieldname
        end

        def deserialize(params)
          @TableName = params['TableName']
          @FieldName = params['FieldName']
        end
      end

      # 数据湖计算服务（Data Lake Compute，简称DLC）数据字段配置信息
      class DlcFiledInfo < TencentCloud::Common::AbstractModel
        # @param ClsField: <p>cls日志中的字段名</p>
        # @type ClsField: String
        # @param DlcField: <p>数据湖计算服务表的列名</p>
        # @type DlcField: String
        # @param DlcFieldType: <p>数据湖计算服务字段类型</p><p>枚举值：</p><ul><li>int|string|struct等： 参考 <a href="https://cloud.tencent.com/document/product/1342/53778#Column">DLC  cloumn中的Type 定义 </a></li></ul>
        # @type DlcFieldType: String
        # @param FillField: <p>解析失败填充字段</p>
        # @type FillField: String
        # @param Disable: <p>是否禁用</p>
        # @type Disable: Boolean

        attr_accessor :ClsField, :DlcField, :DlcFieldType, :FillField, :Disable

        def initialize(clsfield=nil, dlcfield=nil, dlcfieldtype=nil, fillfield=nil, disable=nil)
          @ClsField = clsfield
          @DlcField = dlcfield
          @DlcFieldType = dlcfieldtype
          @FillField = fillfield
          @Disable = disable
        end

        def deserialize(params)
          @ClsField = params['ClsField']
          @DlcField = params['DlcField']
          @DlcFieldType = params['DlcFieldType']
          @FillField = params['FillField']
          @Disable = params['Disable']
        end
      end

      # 数据湖计算服务（Data Lake Compute，简称DLC）导入配置信息
      class DlcInfo < TencentCloud::Common::AbstractModel
        # @param TableInfo: dlc表信息
        # @type TableInfo: :class:`Tencentcloud::Cls.v20201016.models.DlcTableInfo`
        # @param FieldInfos: dlc数据字段信息
        # @type FieldInfos: Array
        # @param PartitionInfos: dlc分区信息
        # @type PartitionInfos: Array
        # @param PartitionExtra: dlc分区额外信息
        # @type PartitionExtra: :class:`Tencentcloud::Cls.v20201016.models.DlcPartitionExtra`

        attr_accessor :TableInfo, :FieldInfos, :PartitionInfos, :PartitionExtra

        def initialize(tableinfo=nil, fieldinfos=nil, partitioninfos=nil, partitionextra=nil)
          @TableInfo = tableinfo
          @FieldInfos = fieldinfos
          @PartitionInfos = partitioninfos
          @PartitionExtra = partitionextra
        end

        def deserialize(params)
          unless params['TableInfo'].nil?
            @TableInfo = DlcTableInfo.new
            @TableInfo.deserialize(params['TableInfo'])
          end
          unless params['FieldInfos'].nil?
            @FieldInfos = []
            params['FieldInfos'].each do |i|
              dlcfiledinfo_tmp = DlcFiledInfo.new
              dlcfiledinfo_tmp.deserialize(i)
              @FieldInfos << dlcfiledinfo_tmp
            end
          end
          unless params['PartitionInfos'].nil?
            @PartitionInfos = []
            params['PartitionInfos'].each do |i|
              dlcpartitioninfo_tmp = DlcPartitionInfo.new
              dlcpartitioninfo_tmp.deserialize(i)
              @PartitionInfos << dlcpartitioninfo_tmp
            end
          end
          unless params['PartitionExtra'].nil?
            @PartitionExtra = DlcPartitionExtra.new
            @PartitionExtra.deserialize(params['PartitionExtra'])
          end
        end
      end

      # 数据湖计算服务（Data Lake Compute，简称DLC）数据分区额外信息
      class DlcPartitionExtra < TencentCloud::Common::AbstractModel
        # @param TimeFormat: 时间格式	eg: %Y-%m-%d %H:%M:%S.%f
        # @type TimeFormat: String
        # @param TimeZone: 时间时区
        # @type TimeZone: String

        attr_accessor :TimeFormat, :TimeZone

        def initialize(timeformat=nil, timezone=nil)
          @TimeFormat = timeformat
          @TimeZone = timezone
        end

        def deserialize(params)
          @TimeFormat = params['TimeFormat']
          @TimeZone = params['TimeZone']
        end
      end

      # 数据湖计算服务（Data Lake Compute，简称DLC）数据分区配置
      class DlcPartitionInfo < TencentCloud::Common::AbstractModel
        # @param ClsField: <p>cls日志中的字段名</p>
        # @type ClsField: String
        # @param DlcField: <p>dlc表的列名</p>
        # @type DlcField: String
        # @param DlcFieldType: <p>请参考 <a href="https://cloud.tencent.com/document/product/1342/53778#Column">DLC  cloumn中的Type 定义 </a></p><p>枚举值：</p><ul><li>int|string|array等： 请参考 <a href="https://cloud.tencent.com/document/product/1342/53778#Column">DLC  cloumn中的Type 定义 </a></li></ul>
        # @type DlcFieldType: String

        attr_accessor :ClsField, :DlcField, :DlcFieldType

        def initialize(clsfield=nil, dlcfield=nil, dlcfieldtype=nil)
          @ClsField = clsfield
          @DlcField = dlcfield
          @DlcFieldType = dlcfieldtype
        end

        def deserialize(params)
          @ClsField = params['ClsField']
          @DlcField = params['DlcField']
          @DlcFieldType = params['DlcFieldType']
        end
      end

      # 数据湖计算服务（Data Lake Compute，简称DLC）数据表配置信息
      class DlcTableInfo < TencentCloud::Common::AbstractModel
        # @param DataDirectory: 数据目录
        # @type DataDirectory: String
        # @param DatabaseName: 数据库
        # @type DatabaseName: String
        # @param TableName: 数据表
        # @type TableName: String

        attr_accessor :DataDirectory, :DatabaseName, :TableName

        def initialize(datadirectory=nil, databasename=nil, tablename=nil)
          @DataDirectory = datadirectory
          @DatabaseName = databasename
          @TableName = tablename
        end

        def deserialize(params)
          @DataDirectory = params['DataDirectory']
          @DatabaseName = params['DatabaseName']
          @TableName = params['TableName']
        end
      end

      # 键值索引自动配置，启用后自动将日志内的字段添加到键值索引中，包括日志中后续新增的字段。
      class DynamicIndex < TencentCloud::Common::AbstractModel
        # @param Status: <p>键值索引自动配置开关</p>
        # @type Status: Boolean
        # @param Tokenizer: <p>索引的分词符，其中的每个字符代表一个分词符；<br>仅支持英文符号、\n\t\r及转义符\；<br>注意：\n\t\r本身已被转义，直接使用双引号包裹即可作为入参，无需再次转义。使用API Explorer进行调试时请使用JSON参数输入方式，以避免\n\t\r被重复转义</p>
        # @type Tokenizer: String

        attr_accessor :Status, :Tokenizer

        def initialize(status=nil, tokenizer=nil)
          @Status = status
          @Tokenizer = tokenizer
        end

        def deserialize(params)
          @Status = params['Status']
          @Tokenizer = params['Tokenizer']
        end
      end

      # eBPF 三维过滤器集合
      class EBPFCollectFilters < TencentCloud::Common::AbstractModel
        # @param ProcessName: 进程名过滤
        # @type ProcessName: :class:`Tencentcloud::Cls.v20201016.models.EBPFProcessNameFilter`
        # @param DestEndpoint: 目的端点过滤
        # @type DestEndpoint: :class:`Tencentcloud::Cls.v20201016.models.EBPFDestEndpointFilter`
        # @param DNS: DNS 过滤
        # @type DNS: :class:`Tencentcloud::Cls.v20201016.models.EBPFDNSFilter`

        attr_accessor :ProcessName, :DestEndpoint, :DNS

        def initialize(processname=nil, destendpoint=nil, dns=nil)
          @ProcessName = processname
          @DestEndpoint = destendpoint
          @DNS = dns
        end

        def deserialize(params)
          unless params['ProcessName'].nil?
            @ProcessName = EBPFProcessNameFilter.new
            @ProcessName.deserialize(params['ProcessName'])
          end
          unless params['DestEndpoint'].nil?
            @DestEndpoint = EBPFDestEndpointFilter.new
            @DestEndpoint.deserialize(params['DestEndpoint'])
          end
          unless params['DNS'].nil?
            @DNS = EBPFDNSFilter.new
            @DNS.deserialize(params['DNS'])
          end
        end
      end

      # eBPF 采集规则
      class EBPFCollectRule < TencentCloud::Common::AbstractModel
        # @param RuleName: <p>采集规则名称</p>
        # @type RuleName: String
        # @param TrackTarget: <p>采集对象</p><p>枚举值：</p><ul><li>1： 所有进程</li></ul>
        # @type TrackTarget: Integer
        # @param Filters: <p>三维过滤器</p>
        # @type Filters: :class:`Tencentcloud::Cls.v20201016.models.EBPFCollectFilters`

        attr_accessor :RuleName, :TrackTarget, :Filters

        def initialize(rulename=nil, tracktarget=nil, filters=nil)
          @RuleName = rulename
          @TrackTarget = tracktarget
          @Filters = filters
        end

        def deserialize(params)
          @RuleName = params['RuleName']
          @TrackTarget = params['TrackTarget']
          unless params['Filters'].nil?
            @Filters = EBPFCollectFilters.new
            @Filters.deserialize(params['Filters'])
          end
        end
      end

      # eBPF DNS 过滤器
      class EBPFDNSFilter < TencentCloud::Common::AbstractModel
        # @param Mode: <p>过滤模式</p><p>枚举值：</p><ul><li>0： 不过滤</li><li>1： 白名单</li><li>2： 黑名单</li></ul>
        # @type Mode: Integer
        # @param Domains: <p>域名列表，支持 *.example.com 通配</p>
        # @type Domains: Array

        attr_accessor :Mode, :Domains

        def initialize(mode=nil, domains=nil)
          @Mode = mode
          @Domains = domains
        end

        def deserialize(params)
          @Mode = params['Mode']
          @Domains = params['Domains']
        end
      end

      # eBPF 目的 IP/端口过滤器
      class EBPFDestEndpointFilter < TencentCloud::Common::AbstractModel
        # @param Mode: <p>过滤模式</p><p>枚举值：</p><ul><li>0： 不过滤</li><li>1： 白名单</li><li>2： 黑名单</li></ul>
        # @type Mode: Integer
        # @param Endpoints: <p>端点列表</p>
        # @type Endpoints: Array

        attr_accessor :Mode, :Endpoints

        def initialize(mode=nil, endpoints=nil)
          @Mode = mode
          @Endpoints = endpoints
        end

        def deserialize(params)
          @Mode = params['Mode']
          unless params['Endpoints'].nil?
            @Endpoints = []
            params['Endpoints'].each do |i|
              ebpfendpoint_tmp = EBPFEndpoint.new
              ebpfendpoint_tmp.deserialize(i)
              @Endpoints << ebpfendpoint_tmp
            end
          end
        end
      end

      # eBPF 目的端点（IP + 可选端口）
      class EBPFEndpoint < TencentCloud::Common::AbstractModel
        # @param IP: 目标 IP，支持 IPv4/IPv6
        # @type IP: String
        # @param Port: 目标端口（1-65535），为空表示仅按 IP 过滤
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Port: Integer

        attr_accessor :IP, :Port

        def initialize(ip=nil, port=nil)
          @IP = ip
          @Port = port
        end

        def deserialize(params)
          @IP = params['IP']
          @Port = params['Port']
        end
      end

      # eBPF 进程名过滤器
      class EBPFProcessNameFilter < TencentCloud::Common::AbstractModel
        # @param Mode: <p>过滤模式</p><p>枚举值：</p><ul><li>0： 不过滤</li><li>1： 白名单</li><li>2： 黑名单</li></ul>
        # @type Mode: Integer
        # @param ProcessNames: <p>进程名列表</p>
        # @type ProcessNames: Array

        attr_accessor :Mode, :ProcessNames

        def initialize(mode=nil, processnames=nil)
          @Mode = mode
          @ProcessNames = processnames
        end

        def deserialize(params)
          @Mode = params['Mode']
          @ProcessNames = params['ProcessNames']
        end
      end

      # 实体动态属性 KV
      class EntityAttribute < TencentCloud::Common::AbstractModel
        # @param Key: 属性 key
        # @type Key: String
        # @param Value: 属性 value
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

      # 实体详情
      class EntityInfo < TencentCloud::Common::AbstractModel
        # @param EntityId: <p>实体 ID</p>
        # @type EntityId: String
        # @param Domain: <p>实体所属域</p><p>默认值：实体所在域，如TC，App</p>
        # @type Domain: String
        # @param Product: <p>实体所属产品</p><p>参数格式：实体归属的产品，如CDB, Application</p>
        # @type Product: String
        # @param EntityName: <p>实体名称</p>
        # @type EntityName: String
        # @param EntityClassName: <p>实体类名称</p><p>参数格式：TC.CDB.Instance</p>
        # @type EntityClassName: String
        # @param Attributes: <p>动态属性（base 在前 + 字典序）</p>
        # @type Attributes: Array
        # @param Tags: <p>标签列表</p>
        # @type Tags: Array
        # @param RelatedLogTopics: <p>关联日志主题</p>
        # @type RelatedLogTopics: Array
        # @param ResourceId: <p> 实体资源ID </p>
        # @type ResourceId: String

        attr_accessor :EntityId, :Domain, :Product, :EntityName, :EntityClassName, :Attributes, :Tags, :RelatedLogTopics, :ResourceId

        def initialize(entityid=nil, domain=nil, product=nil, entityname=nil, entityclassname=nil, attributes=nil, tags=nil, relatedlogtopics=nil, resourceid=nil)
          @EntityId = entityid
          @Domain = domain
          @Product = product
          @EntityName = entityname
          @EntityClassName = entityclassname
          @Attributes = attributes
          @Tags = tags
          @RelatedLogTopics = relatedlogtopics
          @ResourceId = resourceid
        end

        def deserialize(params)
          @EntityId = params['EntityId']
          @Domain = params['Domain']
          @Product = params['Product']
          @EntityName = params['EntityName']
          @EntityClassName = params['EntityClassName']
          unless params['Attributes'].nil?
            @Attributes = []
            params['Attributes'].each do |i|
              entityattribute_tmp = EntityAttribute.new
              entityattribute_tmp.deserialize(i)
              @Attributes << entityattribute_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['RelatedLogTopics'].nil?
            @RelatedLogTopics = []
            params['RelatedLogTopics'].each do |i|
              relatedtopicitem_tmp = RelatedTopicItem.new
              relatedtopicitem_tmp.deserialize(i)
              @RelatedLogTopics << relatedtopicitem_tmp
            end
          end
          @ResourceId = params['ResourceId']
        end
      end

      # 数据加工-高级设置-环境变量
      class EnvInfo < TencentCloud::Common::AbstractModel
        # @param Key: 环境变量名
        # @type Key: String
        # @param Value: 环境变量值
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

      # Es导入信息
      class EsImportInfo < TencentCloud::Common::AbstractModel
        # @param Type: 导入模式。
        # 1. 导入历史数据
        # 2. 导入实时数据
        # @type Type: Integer
        # @param StartTime: 开始时间。 单位:秒级时间戳。
        # @type StartTime: Integer
        # @param EndTime: 结束时间。 单位：秒级时间戳。
        # @type EndTime: Integer
        # @param MaxDelay: 最大延迟时间。单位：s

        # 导入模式为 2: 导入实时数据时必填
        # @type MaxDelay: Integer
        # @param CheckInterval: 检查间隔。单位：s

        # 导入模式为 2: 导入实时数据时必填
        # @type CheckInterval: Integer

        attr_accessor :Type, :StartTime, :EndTime, :MaxDelay, :CheckInterval

        def initialize(type=nil, starttime=nil, endtime=nil, maxdelay=nil, checkinterval=nil)
          @Type = type
          @StartTime = starttime
          @EndTime = endtime
          @MaxDelay = maxdelay
          @CheckInterval = checkinterval
        end

        def deserialize(params)
          @Type = params['Type']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MaxDelay = params['MaxDelay']
          @CheckInterval = params['CheckInterval']
        end
      end

      # es集群配置信息
      class EsInfo < TencentCloud::Common::AbstractModel
        # @param EsType: es类型。 1:云es, 2:自建es
        # @type EsType: Integer
        # @param AccessMode: 访问方式 1:内网, 2:外网。自建es必填
        # @type AccessMode: Integer
        # @param InstanceId: 实例id。云es实例必填
        # @type InstanceId: String
        # @param User: 用户名。
        # @type User: String
        # @param Address: 访问地址。自建es必填
        # @type Address: String
        # @param Port: 访问端口。自建es必填
        # @type Port: Integer
        # @param VpcId: 所属网络。自建es且访问方式为内网访问时必填
        # @type VpcId: String
        # @param VirtualGatewayType: 网络服务类型。自建es且访问方式为内网访问时必填。
        # 负载均衡 CLB:1025 云服务器CVM:0
        # @type VirtualGatewayType: Integer
        # @param Password: 密码。
        # @type Password: String

        attr_accessor :EsType, :AccessMode, :InstanceId, :User, :Address, :Port, :VpcId, :VirtualGatewayType, :Password

        def initialize(estype=nil, accessmode=nil, instanceid=nil, user=nil, address=nil, port=nil, vpcid=nil, virtualgatewaytype=nil, password=nil)
          @EsType = estype
          @AccessMode = accessmode
          @InstanceId = instanceid
          @User = user
          @Address = address
          @Port = port
          @VpcId = vpcid
          @VirtualGatewayType = virtualgatewaytype
          @Password = password
        end

        def deserialize(params)
          @EsType = params['EsType']
          @AccessMode = params['AccessMode']
          @InstanceId = params['InstanceId']
          @User = params['User']
          @Address = params['Address']
          @Port = params['Port']
          @VpcId = params['VpcId']
          @VirtualGatewayType = params['VirtualGatewayType']
          @Password = params['Password']
        end
      end

      # es导入配置信息
      class EsRechargeInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务id。
        # @type TaskId: String
        # @param Uin: 主账号id。
        # @type Uin: Integer
        # @param TopicId: 日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param Name: 配置名称。
        # @type Name: String
        # @param Index: es索引。
        # @type Index: String
        # @param Query: es查询语句。
        # @type Query: String
        # @param EsInfo: es集群信息。
        # @type EsInfo: :class:`Tencentcloud::Cls.v20201016.models.EsInfo`
        # @param ImportInfo: es导入信息。
        # @type ImportInfo: :class:`Tencentcloud::Cls.v20201016.models.EsImportInfo`
        # @param TimeInfo: es导入时间配置信息。
        # @type TimeInfo: :class:`Tencentcloud::Cls.v20201016.models.EsTimeInfo`
        # @param Status: 任务状态。
        # 1. 运行中
        # 2. 暂停
        # 3. 完成
        # 4. 异常
        # @type Status: Integer
        # @param Progress: 任务进度 0~100 百分比。100：表示完成。
        # @type Progress: Integer
        # @param SubUin: 子账号id。
        # @type SubUin: Integer
        # @param CreateTime: 创建时间。
        # @type CreateTime: Integer
        # @param UpdateTime: 修改时间。
        # @type UpdateTime: Integer
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。
        # @type HasServicesLog: Integer

        attr_accessor :TaskId, :Uin, :TopicId, :Name, :Index, :Query, :EsInfo, :ImportInfo, :TimeInfo, :Status, :Progress, :SubUin, :CreateTime, :UpdateTime, :HasServicesLog

        def initialize(taskid=nil, uin=nil, topicid=nil, name=nil, index=nil, query=nil, esinfo=nil, importinfo=nil, timeinfo=nil, status=nil, progress=nil, subuin=nil, createtime=nil, updatetime=nil, hasserviceslog=nil)
          @TaskId = taskid
          @Uin = uin
          @TopicId = topicid
          @Name = name
          @Index = index
          @Query = query
          @EsInfo = esinfo
          @ImportInfo = importinfo
          @TimeInfo = timeinfo
          @Status = status
          @Progress = progress
          @SubUin = subuin
          @CreateTime = createtime
          @UpdateTime = updatetime
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Uin = params['Uin']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Index = params['Index']
          @Query = params['Query']
          unless params['EsInfo'].nil?
            @EsInfo = EsInfo.new
            @EsInfo.deserialize(params['EsInfo'])
          end
          unless params['ImportInfo'].nil?
            @ImportInfo = EsImportInfo.new
            @ImportInfo.deserialize(params['ImportInfo'])
          end
          unless params['TimeInfo'].nil?
            @TimeInfo = EsTimeInfo.new
            @TimeInfo.deserialize(params['TimeInfo'])
          end
          @Status = params['Status']
          @Progress = params['Progress']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # Es导入时间字段信息
      class EsTimeInfo < TencentCloud::Common::AbstractModel
        # @param Type: 时间类型 1: 日志采集时间 2: 指定日志字段
        # @type Type: Integer
        # @param TimeKey: 日志时间字段。

        # 时间类型为 2: 指定日志字段时必填
        # @type TimeKey: String
        # @param TimeFormat: 日志时间格式。

        # 时间类型为 2: 指定日志字段时必填
        # @type TimeFormat: String
        # @param TimeZone: 时间字段时区。

        # 时间类型为 2: 指定日志字段时必填
        # @type TimeZone: String

        attr_accessor :Type, :TimeKey, :TimeFormat, :TimeZone

        def initialize(type=nil, timekey=nil, timeformat=nil, timezone=nil)
          @Type = type
          @TimeKey = timekey
          @TimeFormat = timeformat
          @TimeZone = timezone
        end

        def deserialize(params)
          @Type = params['Type']
          @TimeKey = params['TimeKey']
          @TimeFormat = params['TimeFormat']
          @TimeZone = params['TimeZone']
        end
      end

      # 升级通知
      class EscalateNoticeInfo < TencentCloud::Common::AbstractModel
        # @param NoticeReceivers: 告警通知模板接收者信息。
        # @type NoticeReceivers: Array
        # @param WebCallbacks: 告警通知模板回调信息。
        # @type WebCallbacks: Array
        # @param Escalate: 告警升级开关。`true`：开启告警升级、`false`：关闭告警升级，默认：false
        # @type Escalate: Boolean
        # @param Interval: 告警升级间隔。单位：分钟，范围`[1，14400]`
        # @type Interval: Integer
        # @param Type: 升级条件。`1`：无人认领且未恢复、`2`：未恢复，默认为1
        # - 无人认领且未恢复：告警没有恢复并且没有人认领则升级
        # - 未恢复：当前告警持续未恢复则升级
        # @type Type: Integer
        # @param EscalateNotice: 告警升级后下一个环节的通知渠道配置，最多可配置5个环节。
        # @type EscalateNotice: :class:`Tencentcloud::Cls.v20201016.models.EscalateNoticeInfo`

        attr_accessor :NoticeReceivers, :WebCallbacks, :Escalate, :Interval, :Type, :EscalateNotice

        def initialize(noticereceivers=nil, webcallbacks=nil, escalate=nil, interval=nil, type=nil, escalatenotice=nil)
          @NoticeReceivers = noticereceivers
          @WebCallbacks = webcallbacks
          @Escalate = escalate
          @Interval = interval
          @Type = type
          @EscalateNotice = escalatenotice
        end

        def deserialize(params)
          unless params['NoticeReceivers'].nil?
            @NoticeReceivers = []
            params['NoticeReceivers'].each do |i|
              noticereceiver_tmp = NoticeReceiver.new
              noticereceiver_tmp.deserialize(i)
              @NoticeReceivers << noticereceiver_tmp
            end
          end
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallback_tmp = WebCallback.new
              webcallback_tmp.deserialize(i)
              @WebCallbacks << webcallback_tmp
            end
          end
          @Escalate = params['Escalate']
          @Interval = params['Interval']
          @Type = params['Type']
          unless params['EscalateNotice'].nil?
            @EscalateNotice = EscalateNoticeInfo.new
            @EscalateNotice.deserialize(params['EscalateNotice'])
          end
        end
      end

      # EstimateRebuildIndexTask请求参数结构体
      class EstimateRebuildIndexTaskRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param StartTime: 预估任务起始时间，毫秒
        # @type StartTime: Integer
        # @param EndTime: 预估任务结束时间，毫秒
        # @type EndTime: Integer

        attr_accessor :TopicId, :StartTime, :EndTime

        def initialize(topicid=nil, starttime=nil, endtime=nil)
          @TopicId = topicid
          @StartTime = starttime
          @EndTime = endtime
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
        end
      end

      # EstimateRebuildIndexTask返回参数结构体
      class EstimateRebuildIndexTaskResponse < TencentCloud::Common::AbstractModel
        # @param RemainTime: 预估索引重建需要时间，单位秒
        # @type RemainTime: Integer
        # @param WriteTraffic: 预估写流量大小，单位MB
        # @type WriteTraffic: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :RemainTime, :WriteTraffic, :RequestId

        def initialize(remaintime=nil, writetraffic=nil, requestid=nil)
          @RemainTime = remaintime
          @WriteTraffic = writetraffic
          @RequestId = requestid
        end

        def deserialize(params)
          @RemainTime = params['RemainTime']
          @WriteTraffic = params['WriteTraffic']
          @RequestId = params['RequestId']
        end
      end

      # Windows事件日志采集配置
      class EventLog < TencentCloud::Common::AbstractModel
        # @param EventChannel: 事件通道，支持
        # - Application 应用日志
        # - Security 安全日志
        # - Setup 启动日志
        # - System 系统日志
        # - ALL 所有日志
        # @type EventChannel: String
        # @param TimeType: 时间字段（Timestamp）支持的类型
        # - 1（用户自定义时间）
        # - 2（当前时间）
        # @type TimeType: Integer
        # @param Timestamp: 时间，用户选择自定义时间类型时，需要指定时间，单位秒
        # 格式：时间戳，1754897446
        # @type Timestamp: Integer
        # @param EventIDs: 事件ID过滤列表

        # 选填，为空表示不做过滤
        # 支持正向过滤单个值（例：20）或范围（例：0-20），也支持反向过滤单个值(例：-20)
        # 多个过滤项之间可由逗号隔开，例：1-200,-100表示采集1-200范围内除了100以外的事件日志
        # @type EventIDs: Array

        attr_accessor :EventChannel, :TimeType, :Timestamp, :EventIDs

        def initialize(eventchannel=nil, timetype=nil, timestamp=nil, eventids=nil)
          @EventChannel = eventchannel
          @TimeType = timetype
          @Timestamp = timestamp
          @EventIDs = eventids
        end

        def deserialize(params)
          @EventChannel = params['EventChannel']
          @TimeType = params['TimeType']
          @Timestamp = params['Timestamp']
          @EventIDs = params['EventIDs']
        end
      end

      # 黑名单path信息
      class ExcludePathInfo < TencentCloud::Common::AbstractModel
        # @param Type: 类型，选填File或Path
        # @type Type: String
        # @param Value: Type对应的具体内容
        # @type Value: String

        attr_accessor :Type, :Value

        def initialize(type=nil, value=nil)
          @Type = type
          @Value = value
        end

        def deserialize(params)
          @Type = params['Type']
          @Value = params['Value']
        end
      end

      # 日志导出信息
      class ExportInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param ExportId: <p>日志导出任务ID</p>
        # @type ExportId: String
        # @param Query: <p>日志导出查询语句</p>
        # @type Query: String
        # @param FileName: <p>日志导出文件名</p>
        # @type FileName: String
        # @param FileSize: <p>日志文件大小</p><p>单位：Byte</p>
        # @type FileSize: Integer
        # @param Order: <p>日志导出时间排序</p>
        # @type Order: String
        # @param Format: <p>日志导出格式</p>
        # @type Format: String
        # @param Count: <p>日志导出数量</p>
        # @type Count: Integer
        # @param Status: <p>日志下载状态。Processing:导出正在进行中，Completed:导出完成，Failed:导出失败，Expired:日志导出已过期(三天有效期), Queuing 排队中</p>
        # @type Status: String
        # @param From: <p>日志导出起始时间，毫秒时间戳</p>
        # @type From: Integer
        # @param To: <p>日志导出结束时间，毫秒时间戳</p>
        # @type To: Integer
        # @param CosPath: <p>日志导出路径,有效期一个小时，请尽快使用该路径下载。</p>
        # @type CosPath: String
        # @param CreateTime: <p>日志导出创建时间<br>时间格式：yyyy-MM-dd HH:mm:ss</p>
        # @type CreateTime: String
        # @param SyntaxRule: <p>语法规则。 默认值为0。<br>0：Lucene语法，1：CQL语法。</p>
        # @type SyntaxRule: Integer
        # @param DerivedFields: <p>导出字段</p>
        # @type DerivedFields: Array
        # @param CreateTimestamp: <p>日志导出创建时间，毫秒时间戳</p><p>单位：ms</p>
        # @type CreateTimestamp: Integer

        attr_accessor :TopicId, :ExportId, :Query, :FileName, :FileSize, :Order, :Format, :Count, :Status, :From, :To, :CosPath, :CreateTime, :SyntaxRule, :DerivedFields, :CreateTimestamp

        def initialize(topicid=nil, exportid=nil, query=nil, filename=nil, filesize=nil, order=nil, format=nil, count=nil, status=nil, from=nil, to=nil, cospath=nil, createtime=nil, syntaxrule=nil, derivedfields=nil, createtimestamp=nil)
          @TopicId = topicid
          @ExportId = exportid
          @Query = query
          @FileName = filename
          @FileSize = filesize
          @Order = order
          @Format = format
          @Count = count
          @Status = status
          @From = from
          @To = to
          @CosPath = cospath
          @CreateTime = createtime
          @SyntaxRule = syntaxrule
          @DerivedFields = derivedfields
          @CreateTimestamp = createtimestamp
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ExportId = params['ExportId']
          @Query = params['Query']
          @FileName = params['FileName']
          @FileSize = params['FileSize']
          @Order = params['Order']
          @Format = params['Format']
          @Count = params['Count']
          @Status = params['Status']
          @From = params['From']
          @To = params['To']
          @CosPath = params['CosPath']
          @CreateTime = params['CreateTime']
          @SyntaxRule = params['SyntaxRule']
          @DerivedFields = params['DerivedFields']
          @CreateTimestamp = params['CreateTimestamp']
        end
      end

      # 跨账户投递外部角色
      class ExternalRole < TencentCloud::Common::AbstractModel
        # @param RoleArn: <p>跨账户投递-用户角色RoleArn</p>
        # @type RoleArn: String
        # @param ExternalId: <p>跨账户投递-用户角色名称</p>
        # @type ExternalId: String

        attr_accessor :RoleArn, :ExternalId

        def initialize(rolearn=nil, externalid=nil)
          @RoleArn = rolearn
          @ExternalId = externalid
        end

        def deserialize(params)
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
        end
      end

      # 日志提取规则
      class ExtractRuleInfo < TencentCloud::Common::AbstractModel
        # @param TimeKey: <p>时间字段的key名字，TimeKey和TimeFormat必须成对出现</p>
        # @type TimeKey: String
        # @param TimeFormat: <p>时间字段的格式，参考c语言的strftime函数对于时间的格式说明输出参数</p><ul><li>参考 <a href="https://cloud.tencent.com/document/product/614/38614">配置时间格式</a> 文档</li></ul>
        # @type TimeFormat: String
        # @param Delimiter: <p>分隔符类型日志的分隔符，只有LogType为delimiter_log时有效</p>
        # @type Delimiter: String
        # @param LogRegex: <p>整条日志匹配规则，只有LogType为fullregex_log时有效</p>
        # @type LogRegex: String
        # @param BeginRegex: <p>行首匹配规则，只有LogType为multiline_log或fullregex_log时有效</p>
        # @type BeginRegex: String
        # @param Keys: <p>取的每个字段的key名字，为空的key代表丢弃这个字段，只有LogType为delimiter_log时有效，json_log的日志使用json本身的key。限制100个。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: Array
        # @param FilterKeyRegex: <p>日志过滤规则列表（旧版），需要过滤日志的key，及其对应的regex。<br> 注意：2.9.3及以上版本LogListener ，建议使用AdvanceFilterRules配置日志过滤规则。</p>
        # @type FilterKeyRegex: Array
        # @param UnMatchUpLoadSwitch: <p>解析失败日志是否上传，true表示上传，false表示不上传</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnMatchUpLoadSwitch: Boolean
        # @param UnMatchLogKey: <p>失败日志的key，当UnMatchUpLoadSwitch为true时必填</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UnMatchLogKey: String
        # @param Backtracking: <p>增量采集模式下的回溯数据量，默认：-1（全量采集）；其他非负数表示增量采集（从最新的位置，往前采集${Backtracking}字节（Byte）的日志）最大支持1073741824（1G）。<br>注意：</p><ul><li>COS导入不支持此字段。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Backtracking: Integer
        # @param IsGBK: <p>是否为Gbk编码。 0：否；1：是。<br>注意</p><ul><li>目前取0值时，表示UTF-8编码</li><li>COS导入不支持此字段。</li></ul>
        # @type IsGBK: Integer
        # @param JsonStandard: <p>是否为标准json。  0：否； 1：是。</p><ul><li>标准json指采集器使用业界标准开源解析器进行json解析，非标json指采集器使用CLS自研json解析器进行解析，两种解析器没有本质区别，建议客户使用标准json进行解析。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type JsonStandard: Integer
        # @param Protocol: <p>syslog传输协议，取值为tcp或者udp，只有在LogType为service_syslog时生效，其余类型无需填写。<br>注意：</p><ul><li>该字段适用于：创建采集规则配置、修改采集规则配置。</li><li>COS导入不支持此字段。</li></ul>
        # @type Protocol: String
        # @param Address: <p>syslog系统日志采集指定采集器监听的地址和端口 ，形式：[ip]:[port]，只有在LogType为service_syslog时生效，其余类型无需填写。<br>注意：</p><ul><li>该字段适用于：创建采集规则配置、修改采集规则配置。</li><li>COS导入不支持此字段。</li></ul>
        # @type Address: String
        # @param ParseProtocol: <p>rfc3164：指定系统日志采集使用RFC3164协议解析日志。<br>rfc5424：指定系统日志采集使用RFC5424协议解析日志。<br>auto：自动匹配rfc3164或者rfc5424其中一种协议。<br>只有在LogType为service_syslog时生效，其余类型无需填写。<br>注意：</p><ul><li>该字段适用于：创建采集规则配置、修改采集规则配置</li><li>COS导入不支持此字段。</li></ul>
        # @type ParseProtocol: String
        # @param MetadataType: <p>元数据类型。0: 不使用元数据信息；1:使用机器组元数据；2:使用用户自定义元数据；3:使用采集配置路径。<br>注意：</p><ul><li>COS导入不支持此字段。</li></ul>
        # @type MetadataType: Integer
        # @param PathRegex: <p>采集配置路径正则表达式。</p><p><pre><code>请用&quot;()&quot;标识路径中目标字段对应的正则表达式，解析时将&quot;()&quot;视为捕获组，并以__TAG__.{i}:{目标字段}的形式与日志一起上报，其中i为捕获组的序号。若不希望以序号为键名，可以通过命名捕获组&quot;(?&lt;{键名}&gt;{正则})&quot;自定义键名，并以__TAG__.{键名}:{目标字段}的形式与日志一起上报。最多支持5个捕获组</code></pre></p><p>注意：</p><ul><li>MetadataType为3时必填。</li><li>COS导入不支持此字段。</li></ul>
        # @type PathRegex: String
        # @param MetaTags: <p>用户自定义元数据信息。<br>注意：</p><ul><li>MetadataType为2时必填。</li><li>COS导入不支持此字段。</li></ul>
        # @type MetaTags: Array
        # @param EventLogRules: <p>Windows事件日志采集规则，只有在LogType为windows_event_log时生效，其余类型无需填写。</p>
        # @type EventLogRules: Array
        # @param AdvanceFilterRules: <p>日志过滤规则列表（新版）。<br>注意：</p><ul><li>2.9.3以下版本LogListener不支持， 请使用FilterKeyRegex配置日志过滤规则。</li><li>自建k8s采集配置（CreateConfigExtra、ModifyConfigExtra）不支持此字段。</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AdvanceFilterRules: Array
        # @param RawLogKey: <p>原始日志的键名称(Key)；所有原始日志， 均以您指定的键名称（Key），原始日志内容作为值（Value）进行上传，为空时表示不开启原始日志上传。</p><ul><li>COS导入不支持此字段。</li></ul>
        # @type RawLogKey: String
        # @param Units: <p>采集范围。空数组表示采集全部Unit，非空数组表示采集指定Unit</p>
        # @type Units: Array
        # @param IncludeKernel: <p>是否采集内核日志</p><p>默认值：true</p>
        # @type IncludeKernel: Boolean
        # @param UseJournalTime: <p>是否使用journal原始时间。true ：用 journal 原始时间；false： 用采集时间 </p><p>默认值：false</p>
        # @type UseJournalTime: Boolean
        # @param KeysDelimiter: <p>字段间分隔符数组（长度 = keys.length），每个元素是前一字段结尾到当前字段开头的分隔串</p>
        # @type KeysDelimiter: Array
        # @param KeysFlag: <p>字段标志位数组（长度 = keys.length），<code>0</code> = 普通字段，<code>1</code> = 包含子字段需二次拆分</p>
        # @type KeysFlag: Array
        # @param SampleRate: <p>默认抽样比例</p><p>取值范围：[0.01, 100]</p><p>最多两位小数</p>
        # @type SampleRate: Float
        # @param SampleRules: <p>抽样规则</p>
        # @type SampleRules: Array

        attr_accessor :TimeKey, :TimeFormat, :Delimiter, :LogRegex, :BeginRegex, :Keys, :FilterKeyRegex, :UnMatchUpLoadSwitch, :UnMatchLogKey, :Backtracking, :IsGBK, :JsonStandard, :Protocol, :Address, :ParseProtocol, :MetadataType, :PathRegex, :MetaTags, :EventLogRules, :AdvanceFilterRules, :RawLogKey, :Units, :IncludeKernel, :UseJournalTime, :KeysDelimiter, :KeysFlag, :SampleRate, :SampleRules

        def initialize(timekey=nil, timeformat=nil, delimiter=nil, logregex=nil, beginregex=nil, keys=nil, filterkeyregex=nil, unmatchuploadswitch=nil, unmatchlogkey=nil, backtracking=nil, isgbk=nil, jsonstandard=nil, protocol=nil, address=nil, parseprotocol=nil, metadatatype=nil, pathregex=nil, metatags=nil, eventlogrules=nil, advancefilterrules=nil, rawlogkey=nil, units=nil, includekernel=nil, usejournaltime=nil, keysdelimiter=nil, keysflag=nil, samplerate=nil, samplerules=nil)
          @TimeKey = timekey
          @TimeFormat = timeformat
          @Delimiter = delimiter
          @LogRegex = logregex
          @BeginRegex = beginregex
          @Keys = keys
          @FilterKeyRegex = filterkeyregex
          @UnMatchUpLoadSwitch = unmatchuploadswitch
          @UnMatchLogKey = unmatchlogkey
          @Backtracking = backtracking
          @IsGBK = isgbk
          @JsonStandard = jsonstandard
          @Protocol = protocol
          @Address = address
          @ParseProtocol = parseprotocol
          @MetadataType = metadatatype
          @PathRegex = pathregex
          @MetaTags = metatags
          @EventLogRules = eventlogrules
          @AdvanceFilterRules = advancefilterrules
          @RawLogKey = rawlogkey
          @Units = units
          @IncludeKernel = includekernel
          @UseJournalTime = usejournaltime
          @KeysDelimiter = keysdelimiter
          @KeysFlag = keysflag
          @SampleRate = samplerate
          @SampleRules = samplerules
        end

        def deserialize(params)
          @TimeKey = params['TimeKey']
          @TimeFormat = params['TimeFormat']
          @Delimiter = params['Delimiter']
          @LogRegex = params['LogRegex']
          @BeginRegex = params['BeginRegex']
          @Keys = params['Keys']
          unless params['FilterKeyRegex'].nil?
            @FilterKeyRegex = []
            params['FilterKeyRegex'].each do |i|
              keyregexinfo_tmp = KeyRegexInfo.new
              keyregexinfo_tmp.deserialize(i)
              @FilterKeyRegex << keyregexinfo_tmp
            end
          end
          @UnMatchUpLoadSwitch = params['UnMatchUpLoadSwitch']
          @UnMatchLogKey = params['UnMatchLogKey']
          @Backtracking = params['Backtracking']
          @IsGBK = params['IsGBK']
          @JsonStandard = params['JsonStandard']
          @Protocol = params['Protocol']
          @Address = params['Address']
          @ParseProtocol = params['ParseProtocol']
          @MetadataType = params['MetadataType']
          @PathRegex = params['PathRegex']
          unless params['MetaTags'].nil?
            @MetaTags = []
            params['MetaTags'].each do |i|
              metataginfo_tmp = MetaTagInfo.new
              metataginfo_tmp.deserialize(i)
              @MetaTags << metataginfo_tmp
            end
          end
          unless params['EventLogRules'].nil?
            @EventLogRules = []
            params['EventLogRules'].each do |i|
              eventlog_tmp = EventLog.new
              eventlog_tmp.deserialize(i)
              @EventLogRules << eventlog_tmp
            end
          end
          unless params['AdvanceFilterRules'].nil?
            @AdvanceFilterRules = []
            params['AdvanceFilterRules'].each do |i|
              advancefilterruleinfo_tmp = AdvanceFilterRuleInfo.new
              advancefilterruleinfo_tmp.deserialize(i)
              @AdvanceFilterRules << advancefilterruleinfo_tmp
            end
          end
          @RawLogKey = params['RawLogKey']
          @Units = params['Units']
          @IncludeKernel = params['IncludeKernel']
          @UseJournalTime = params['UseJournalTime']
          @KeysDelimiter = params['KeysDelimiter']
          @KeysFlag = params['KeysFlag']
          @SampleRate = params['SampleRate']
          unless params['SampleRules'].nil?
            @SampleRules = []
            params['SampleRules'].each do |i|
              sampleruleinfo_tmp = SampleRuleInfo.new
              sampleruleinfo_tmp.deserialize(i)
              @SampleRules << sampleruleinfo_tmp
            end
          end
        end
      end

      # 文件路径信息
      class FilePathInfo < TencentCloud::Common::AbstractModel
        # @param Path: 文件路径
        # @type Path: String
        # @param File: 文件名称
        # @type File: String

        attr_accessor :Path, :File

        def initialize(path=nil, file=nil)
          @Path = path
          @File = file
        end

        def deserialize(params)
          @Path = params['Path']
          @File = params['File']
        end
      end

      # 过滤器
      class Filter < TencentCloud::Common::AbstractModel
        # @param Key: 需要过滤的字段。
        # @type Key: String
        # @param Values: 需要过滤的值。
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

      # 投递日志的过滤规则
      class FilterRuleInfo < TencentCloud::Common::AbstractModel
        # @param Key: 过滤规则Key
        # @type Key: String
        # @param Regex: 过滤规则
        # @type Regex: String
        # @param Value: 过滤规则Value
        # @type Value: String

        attr_accessor :Key, :Regex, :Value

        def initialize(key=nil, regex=nil, value=nil)
          @Key = key
          @Regex = regex
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          @Regex = params['Regex']
          @Value = params['Value']
        end
      end

      # 投递类任务数据过滤统计信息
      class FilterStatistics < TencentCloud::Common::AbstractModel
        # @param OriginalCount: <p>原始日志数</p>
        # @type OriginalCount: Integer
        # @param FilteredCount: <p>过滤后日志数</p>
        # @type FilteredCount: Integer
        # @param FilteredResult: <p>过滤后结果</p>
        # @type FilteredResult: Array

        attr_accessor :OriginalCount, :FilteredCount, :FilteredResult

        def initialize(originalcount=nil, filteredcount=nil, filteredresult=nil)
          @OriginalCount = originalcount
          @FilteredCount = filteredcount
          @FilteredResult = filteredresult
        end

        def deserialize(params)
          @OriginalCount = params['OriginalCount']
          @FilteredCount = params['FilteredCount']
          @FilteredResult = params['FilteredResult']
        end
      end

      # 全文索引配置
      class FullTextInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param Tokenizer: 全文索引的分词符，其中的每个字符代表一个分词符；
        # 仅支持英文符号、\n\t\r及转义符\；
        # 注意：\n\t\r本身已被转义，直接使用双引号包裹即可作为入参，无需再次转义。使用API Explorer进行调试时请使用JSON参数输入方式，以避免\n\t\r被重复转义
        # @type Tokenizer: String
        # @param ContainZH: 是否包含中文
        # @type ContainZH: Boolean

        attr_accessor :CaseSensitive, :Tokenizer, :ContainZH

        def initialize(casesensitive=nil, tokenizer=nil, containzh=nil)
          @CaseSensitive = casesensitive
          @Tokenizer = tokenizer
          @ContainZH = containzh
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          @Tokenizer = params['Tokenizer']
          @ContainZH = params['ContainZH']
        end
      end

      # GetAlarmLog请求参数结构体
      class GetAlarmLogRequest < TencentCloud::Common::AbstractModel
        # @param From: <p>要查询的执行详情的起始时间，Unix时间戳，单位ms。</p>
        # @type From: Integer
        # @param To: <p>要查询的执行详情的结束时间，Unix时间戳，单位ms。</p>
        # @type To: Integer
        # @param Query: <p>查询过滤条件，例如：</p><ul><li>按告警策略ID查询：<code>alert_id:&quot;alarm-0745ec00-e605-xxxx-b50b-54afe61fc971&quot;</code><ul><li>通过<a href="https://cloud.tencent.com/document/api/614/56461">获取告警策略列表</a>获取告警策略ID</li></ul></li><li>按监控对象ID查询：<code>monitored_object:&quot;823d8bfa-76a7-xxxx-8399-8cda74d4009b&quot;</code><ul><li>通过<a href="https://cloud.tencent.com/document/api/614/56461">获取告警策略列表</a>获取监控对象ID</li></ul></li><li>按告警策略ID及监控对象ID查询：<code>alert_id:&quot;alarm-0745ec00-e605-xxxx-b50b-54afe61fc971&quot; AND monitored_object:&quot;823d8bfa-76a7-xxxx-8399-8cda74d4009b&quot;</code></li><li>按告警策略ID及监控对象ID查询支持SQL语句：<code>(alert_id:&quot;alarm-5ce45495-0918-4d58-xxxx-768134bf330c&quot;) AND (monitored_object:&quot;3c514e84-6f1f-46ec-xxxx-05de6163f7fe&quot;) AND NOT condition_evaluate_result: &quot;Skip&quot; AND condition_evaluate_result:[* TO *] | SELECT count(*) as top50StatisticsTotalCount, count_if(condition_evaluate_result=&#39;ProcessError&#39;) as top50StatisticsFailureCount, count_if(notification_send_result!=&#39;NotSend&#39;) as top50NoticeTotalCount, count_if(notification_send_result=&#39;SendPartFail&#39; or notification_send_result=&#39;SendFail&#39;) as top50NoticeFailureCount, alert_id, alert_name, monitored_object, topic_type, happen_threshold, alert_threshold, notify_template group by alert_id, alert_name, monitored_object,topic_type, happen_threshold, alert_threshold, notify_template order by top50StatisticsTotalCount desc limit 1</code></li></ul><p>该查询语句走Lucene语法（已废弃）</p>
        # @type Query: String
        # @param QueryString: <p>查询过滤条件，例如：- 按告警策略ID查询：<code>alert_id:&quot;alarm-0745ec00-e605-xxxx-b50b-54afe61fc971&quot;</code>   - 通过<a href="https://cloud.tencent.com/document/api/614/56461">获取告警策略列表</a>获取告警策略ID- 按监控对象ID查询：<code>monitored_object:&quot;823d8bfa-76a7-xxxx-8399-8cda74d4009b&quot;</code>  - 通过<a href="https://cloud.tencent.com/document/api/614/56461">获取告警策略列表</a>获取监控对象ID- 按告警策略ID及监控对象ID查询：<code>alert_id:&quot;alarm-0745ec00-e605-xxxx-b50b-54afe61fc971&quot; AND monitored_object:&quot;823d8bfa-76a7-xxxx-8399-8cda74d4009b&quot;</code>- 按告警策略ID及监控对象ID查询支持SQL语句：<code>(alert_id:&quot;alarm-5ce45495-0918-4d58-xxxx-768134bf330c&quot;) AND (monitored_object:&quot;3c514e84-6f1f-46ec-xxxx-05de6163f7fe&quot;) AND NOT condition_evaluate_result: &quot;Skip&quot; AND condition_evaluate_result:[* TO *] | SELECT count(*) as top50StatisticsTotalCount, count_if(condition_evaluate_result=&#39;ProcessError&#39;) as top50StatisticsFailureCount, count_if(notification_send_result!=&#39;NotSend&#39;) as top50NoticeTotalCount, count_if(notification_send_result=&#39;SendPartFail&#39; or notification_send_result=&#39;SendFail&#39;) as top50NoticeFailureCount, alert_id, alert_name, monitored_object, topic_type, happen_threshold, alert_threshold, notify_template group by alert_id, alert_name, monitored_object,topic_type, happen_threshold, alert_threshold, notify_template order by top50StatisticsTotalCount desc limit 1</code></p><p>该查询语句走CQL语法</p>
        # @type QueryString: String
        # @param Limit: <p>单次查询返回的执行详情条数，最大值为1000</p>
        # @type Limit: Integer
        # @param Context: <p>透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时。<br>注意：</p><ul><li>透传该参数时，请勿修改除该参数外的其它参数</li><li>仅当检索分析语句(Query)不包含SQL时有效，SQL获取后续结果参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a></li></ul>
        # @type Context: String
        # @param Sort: <p>原始日志是否按时间排序返回；可选值：asc(升序)、desc(降序)，默认为 desc<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>SQL结果排序方式参考<a href="https://cloud.tencent.com/document/product/614/58978" target="_blank">SQL ORDER BY语法</a></li></ul>
        # @type Sort: String
        # @param UseNewAnalysis: <p>true：代表使用新的检索结果返回方式，输出参数AnalysisRecords和Columns有效；<br>false：代表使用老的检索结果返回方式，输出AnalysisResults和ColNames有效；<br>两种返回方式在编码格式上有少量区别，建议使用true。</p>
        # @type UseNewAnalysis: Boolean

        attr_accessor :From, :To, :Query, :QueryString, :Limit, :Context, :Sort, :UseNewAnalysis
        extend Gem::Deprecate
        deprecate :Query, :none, 2026, 12
        deprecate :Query=, :none, 2026, 12

        def initialize(from=nil, to=nil, query=nil, querystring=nil, limit=nil, context=nil, sort=nil, usenewanalysis=nil)
          @From = from
          @To = to
          @Query = query
          @QueryString = querystring
          @Limit = limit
          @Context = context
          @Sort = sort
          @UseNewAnalysis = usenewanalysis
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @Query = params['Query']
          @QueryString = params['QueryString']
          @Limit = params['Limit']
          @Context = params['Context']
          @Sort = params['Sort']
          @UseNewAnalysis = params['UseNewAnalysis']
        end
      end

      # GetAlarmLog返回参数结构体
      class GetAlarmLogResponse < TencentCloud::Common::AbstractModel
        # @param Context: <p>加载后续详情的Context</p>
        # @type Context: String
        # @param ListOver: <p>指定时间范围内的告警执行详情是否完整返回</p>
        # @type ListOver: Boolean
        # @param Analysis: <p>返回的结果是否为SQL分析结果</p>
        # @type Analysis: Boolean
        # @param ColNames: <p>分析结果的列名，如果Query语句有SQL查询，则返回查询字段的列名；<br>否则为空。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColNames: Array
        # @param Results: <p>执行详情查询结果。<br>当Query字段无SQL语句时，返回查询结果。<br>当Query字段有SQL语句时，可能返回null。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Results: Array
        # @param AnalysisResults: <p>执行详情统计分析结果。当Query字段有SQL语句时，返回SQL统计结果，否则可能返回null。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisResults: Array
        # @param AnalysisRecords: <p>执行详情统计分析结果；UseNewAnalysis为true有效。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisRecords: Array
        # @param Columns: <p>分析结果的列名， UseNewAnalysis为true有效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :Analysis, :ColNames, :Results, :AnalysisResults, :AnalysisRecords, :Columns, :RequestId

        def initialize(context=nil, listover=nil, analysis=nil, colnames=nil, results=nil, analysisresults=nil, analysisrecords=nil, columns=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @Analysis = analysis
          @ColNames = colnames
          @Results = results
          @AnalysisResults = analysisresults
          @AnalysisRecords = analysisrecords
          @Columns = columns
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          @Analysis = params['Analysis']
          @ColNames = params['ColNames']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              loginfo_tmp = LogInfo.new
              loginfo_tmp.deserialize(i)
              @Results << loginfo_tmp
            end
          end
          unless params['AnalysisResults'].nil?
            @AnalysisResults = []
            params['AnalysisResults'].each do |i|
              logitems_tmp = LogItems.new
              logitems_tmp.deserialize(i)
              @AnalysisResults << logitems_tmp
            end
          end
          @AnalysisRecords = params['AnalysisRecords']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              column_tmp = Column.new
              column_tmp.deserialize(i)
              @Columns << column_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # GetClsService请求参数结构体
      class GetClsServiceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # GetClsService返回参数结构体
      class GetClsServiceResponse < TencentCloud::Common::AbstractModel
        # @param Status: 账户服务开通状态，0:服务已开通，1:服务未开通
        # @type Status: Integer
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

      # GetMetricLabelValues请求参数结构体
      class GetMetricLabelValuesRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>时序主题id</p>
        # @type TopicId: String
        # @param LabelName: <p>时序label名称</p>
        # @type LabelName: String
        # @param Start: <p>起始时间</p>
        # @type Start: Integer
        # @param End: <p>结束时间</p>
        # @type End: Integer
        # @param Match: <p>Label匹配规则</p>
        # @type Match: Array

        attr_accessor :TopicId, :LabelName, :Start, :End, :Match

        def initialize(topicid=nil, labelname=nil, start=nil, _end=nil, match=nil)
          @TopicId = topicid
          @LabelName = labelname
          @Start = start
          @End = _end
          @Match = match
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @LabelName = params['LabelName']
          @Start = params['Start']
          @End = params['End']
          @Match = params['Match']
        end
      end

      # GetMetricLabelValues返回参数结构体
      class GetMetricLabelValuesResponse < TencentCloud::Common::AbstractModel
        # @param Values: <p>时序metric label values</p>
        # @type Values: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Values, :RequestId

        def initialize(values=nil, requestid=nil)
          @Values = values
          @RequestId = requestid
        end

        def deserialize(params)
          @Values = params['Values']
          @RequestId = params['RequestId']
        end
      end

      # kafka协议消费组区分信息
      class GroupPartitionInfo < TencentCloud::Common::AbstractModel
        # @param PartitionId: 分区id
        # @type PartitionId: Integer
        # @param CommitTimestamp: 分区最新数据时间戳，单位：s
        # @type CommitTimestamp: Integer
        # @param Consumer: 消费者
        # @type Consumer: String

        attr_accessor :PartitionId, :CommitTimestamp, :Consumer

        def initialize(partitionid=nil, committimestamp=nil, consumer=nil)
          @PartitionId = partitionid
          @CommitTimestamp = committimestamp
          @Consumer = consumer
        end

        def deserialize(params)
          @PartitionId = params['PartitionId']
          @CommitTimestamp = params['CommitTimestamp']
          @Consumer = params['Consumer']
        end
      end

      # 分组触发条件
      class GroupTriggerConditionInfo < TencentCloud::Common::AbstractModel
        # @param Key: 分组触发字段名称
        # @type Key: String
        # @param Value: 分组触发字段值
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

      # 符合检索条件的关键词，一般用于高亮显示。仅支持键值检索，不支持全文检索
      class HighLightItem < TencentCloud::Common::AbstractModel
        # @param Key: 高亮的日志字段名称
        # @type Key: String
        # @param Values: 高亮的关键词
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

      # 直方图详细信息
      class HistogramInfo < TencentCloud::Common::AbstractModel
        # @param Count: 统计周期内的日志条数
        # @type Count: Integer
        # @param BTime: 按 period 取整后的 unix timestamp： 单位毫秒
        # @type BTime: Integer

        attr_accessor :Count, :BTime

        def initialize(count=nil, btime=nil)
          @Count = count
          @BTime = btime
        end

        def deserialize(params)
          @Count = params['Count']
          @BTime = params['BTime']
        end
      end

      # 自建k8s-节点文件配置信息
      class HostFileInfo < TencentCloud::Common::AbstractModel
        # @param LogPath: 日志文件夹
        # @type LogPath: String
        # @param FilePattern: 日志文件名
        # @type FilePattern: String
        # @param CustomLabels: metadata信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomLabels: Array

        attr_accessor :LogPath, :FilePattern, :CustomLabels

        def initialize(logpath=nil, filepattern=nil, customlabels=nil)
          @LogPath = logpath
          @FilePattern = filepattern
          @CustomLabels = customlabels
        end

        def deserialize(params)
          @LogPath = params['LogPath']
          @FilePattern = params['FilePattern']
          @CustomLabels = params['CustomLabels']
        end
      end

      # 主机指标采集配置
      class HostMetricConfig < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集配置 id
        # @type ConfigId: String
        # @param Name: 采集配置名称
        # @type Name: String
        # @param Interval: 采集频率,单位ms
        # @type Interval: Integer
        # @param HostMetricItems: 采集项.
        # @type HostMetricItems: Array
        # @param MachineGroupIds: 机器组 id 列表
        # @type MachineGroupIds: Array
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer
        # @param UpdateTime: 修改时间
        # @type UpdateTime: Integer

        attr_accessor :ConfigId, :Name, :Interval, :HostMetricItems, :MachineGroupIds, :CreateTime, :UpdateTime

        def initialize(configid=nil, name=nil, interval=nil, hostmetricitems=nil, machinegroupids=nil, createtime=nil, updatetime=nil)
          @ConfigId = configid
          @Name = name
          @Interval = interval
          @HostMetricItems = hostmetricitems
          @MachineGroupIds = machinegroupids
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @Interval = params['Interval']
          unless params['HostMetricItems'].nil?
            @HostMetricItems = []
            params['HostMetricItems'].each do |i|
              hostmetricitem_tmp = HostMetricItem.new
              hostmetricitem_tmp.deserialize(i)
              @HostMetricItems << hostmetricitem_tmp
            end
          end
          @MachineGroupIds = params['MachineGroupIds']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 主机指标采集项
      class HostMetricItem < TencentCloud::Common::AbstractModel
        # @param Type: 主机指标采集项类型。支持"cpu"，"mem"，"net"，"disk"，"system"。

        # - cpu：CPU
        # - mem：内存
        # - net：网络
        # - disk：磁盘
        # - system：系统
        # @type Type: String

        attr_accessor :Type

        def initialize(type=nil)
          @Type = type
        end

        def deserialize(params)
          @Type = params['Type']
        end
      end

      # 实例信息
      class Instance < TencentCloud::Common::AbstractModel
        # @param Values: 实例信息
        # @type Values: Array

        attr_accessor :Values

        def initialize(values=nil)
          @Values = values
        end

        def deserialize(params)
          @Values = params['Values']
        end
      end

      # 实例配置信息
      class InstanceConfig < TencentCloud::Common::AbstractModel
        # @param InstanceDimension: 实例维度
        # @type InstanceDimension: Array
        # @param Instances: 实例值
        # @type Instances: Array

        attr_accessor :InstanceDimension, :Instances

        def initialize(instancedimension=nil, instances=nil)
          @InstanceDimension = instancedimension
          @Instances = instances
        end

        def deserialize(params)
          @InstanceDimension = params['InstanceDimension']
          unless params['Instances'].nil?
            @Instances = []
            params['Instances'].each do |i|
              instance_tmp = Instance.new
              instance_tmp.deserialize(i)
              @Instances << instance_tmp
            end
          end
        end
      end

      # 云产品指标订阅预览结果实例信息
      class InstanceData < TencentCloud::Common::AbstractModel
        # @param MetricName: 云监控指标名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricName: String
        # @param CLSMetricName: CLS指标名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CLSMetricName: String
        # @param Namespace: 云产品命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param Dimensions: 实例信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Dimensions: Array
        # @param Period: 周期,单位：秒
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Period: Integer
        # @param Value: 指标统计值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Value: Float
        # @param ErrMsg: 错误信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String

        attr_accessor :MetricName, :CLSMetricName, :Namespace, :Dimensions, :Period, :Value, :ErrMsg

        def initialize(metricname=nil, clsmetricname=nil, namespace=nil, dimensions=nil, period=nil, value=nil, errmsg=nil)
          @MetricName = metricname
          @CLSMetricName = clsmetricname
          @Namespace = namespace
          @Dimensions = dimensions
          @Period = period
          @Value = value
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @CLSMetricName = params['CLSMetricName']
          @Namespace = params['Namespace']
          unless params['Dimensions'].nil?
            @Dimensions = []
            params['Dimensions'].each do |i|
              dimension_tmp = Dimension.new
              dimension_tmp.deserialize(i)
              @Dimensions << dimension_tmp
            end
          end
          @Period = params['Period']
          @Value = params['Value']
          @ErrMsg = params['ErrMsg']
        end
      end

      # **JsonExpandInfo 数据结构描述**：
      # ```
      # JSON嵌套展开配置
      # ```

      # **各字段描述**：

      # | 字段 | 描述 |
      # |------|------|
      # | Switch | 是否开启JSON嵌套展开 |
      # | Fields | 待展开的JSON字段列表，1~3个 |
      # | DropOriginal | 展开后是否丢弃原始字段，默认true |
      # | ConflictPolicy | 字段冲突策略，keep_outer:保留外层(默认)，keep_inner:保留内层 |

      # **LogRechargeRuleInfo 新增字段**：

      # | 字段 | 描述 |
      # |------|------|
      # | JsonExpand | JSON嵌套展开配置，仅RechargeType为json_log时生效 |
      class JsonExpandInfo < TencentCloud::Common::AbstractModel
        # @param Switch: <p>是否开启JSON嵌套展开功能。开启后将对指定JSON字段进行扁平化展开处理</p><p>默认值：无（必选参数）</p>
        # @type Switch: Boolean
        # @param Fields: <p>待展开的JSON字段名列表，支持1~3个字段，字段名不可为空串且不可重复 </p><p>入参限制：1. 字段数量：1~3个2. 每个字段名长度不超过128个字符3. 字段名不可为空字符串4. 字段名之间不可重复</p><p>默认值：无（必选参数）</p><p>取值参考：取值：message；描述：示例字段名</p><p>示例：[&quot;message&quot;, &quot;data&quot;, &quot;content&quot;]</p>
        # @type Fields: Array
        # @param DropOriginal: <p>展开后是否丢弃原始的嵌套字段。true: 丢弃原始字段只保留展开后的平铺字段; false: 保留原始字段同时增加展开后的平铺字段</p><p>枚举值：</p><ul><li>true / false： 丢弃原字段 / 保留原字段</li></ul><p>默认值：true</p><p>非必选，不传时默认为true</p>
        # @type DropOriginal: Boolean
        # @param ConflictPolicy: <p>展开后的字段与已有字段发生冲突时的处理策略</p><p>枚举值：</p><ul><li>keep_outer / keep_inner： 保留外层(已存在)字段 / 保留内层(新展开)字段</li></ul><p>默认值：keep_outer</p><p>非必选，不传时默认为keep_outer</p>
        # @type ConflictPolicy: String

        attr_accessor :Switch, :Fields, :DropOriginal, :ConflictPolicy

        def initialize(switch=nil, fields=nil, droporiginal=nil, conflictpolicy=nil)
          @Switch = switch
          @Fields = fields
          @DropOriginal = droporiginal
          @ConflictPolicy = conflictpolicy
        end

        def deserialize(params)
          @Switch = params['Switch']
          @Fields = params['Fields']
          @DropOriginal = params['DropOriginal']
          @ConflictPolicy = params['ConflictPolicy']
        end
      end

      # JSON类型描述
      class JsonInfo < TencentCloud::Common::AbstractModel
        # @param EnableTag: 启用标志
        # @type EnableTag: Boolean
        # @param MetaFields: 元数据信息列表, 可选值为 __SOURCE__、__FILENAME__、__TIMESTAMP__、__HOSTNAME__。

        # - __SOURCE__：日志采集的源 IP，示例：10.0.1.2
        # - __FILENAME__：日志采集的文件名，示例：/data/log/nginx/access.log
        # - __TIMESTAMP__：日志时间戳（毫秒级别 Unix 时间戳），按时间范围检索日志时，将自动使用该时间对日志进行检索，在控制台显示为“日志时间”，示例：1640005601188
        # - __HOSTNAME__：日志来源机器名称，需使用2.7.4及以上版本的 Loglistener 才会采集该字段，示例：localhost
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetaFields: Array
        # @param JsonType: 投递Json格式，0：字符串方式投递；1:以结构化方式投递
        # @type JsonType: Integer

        attr_accessor :EnableTag, :MetaFields, :JsonType

        def initialize(enabletag=nil, metafields=nil, jsontype=nil)
          @EnableTag = enabletag
          @MetaFields = metafields
          @JsonType = jsontype
        end

        def deserialize(params)
          @EnableTag = params['EnableTag']
          @MetaFields = params['MetaFields']
          @JsonType = params['JsonType']
        end
      end

      # kafka协议消费内容
      class KafkaConsumerContent < TencentCloud::Common::AbstractModel
        # @param Format: <p>消费数据格式。 0：原始内容；1：JSON。</p>
        # @type Format: Integer
        # @param EnableTag: <p>是否投递 TAG 信息<br>Format为0时，此字段不需要赋值</p>
        # @type EnableTag: Boolean
        # @param MetaFields: <p>元数据信息列表, 可选值为：__SOURCE__、__FILENAME__<br>、__TIMESTAMP__、__HOSTNAME__、__PKGID__<br>Format为0时，此字段不需要赋值</p>
        # @type MetaFields: Array
        # @param TagTransaction: <p>tag数据处理方式：1:不平铺（默认值）；2:平铺。</p><p>不平铺示例：<br>TAG信息：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code><br>不平铺：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code></p><p>平铺示例：<br>TAG信息：<code>{&quot;__TAG__&quot;:{&quot;fieldA&quot;:200,&quot;fieldB&quot;:&quot;text&quot;}}</code><br>平铺：<code>{&quot;__TAG__.fieldA&quot;:200,&quot;__TAG__.fieldB&quot;:&quot;text&quot;}</code></p>
        # @type TagTransaction: Integer
        # @param JsonType: <p>消费数据Json格式：<br>1：不转义（默认格式）<br>2：转义</p><p>投递Json格式。<br>JsonType为1：和原始日志一致，不转义。示例：<br>日志原文：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code><br>投递到Ckafka：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code></p><p>JsonType为2：转义。示例：<br>日志原文：<code>{&quot;a&quot;:&quot;aa&quot;, &quot;b&quot;:{&quot;b1&quot;:&quot;b1b1&quot;, &quot;c1&quot;:&quot;c1c1&quot;}}</code><br>投递到Ckafka：<code>{&quot;a&quot;:&quot;aa&quot;,&quot;b&quot;:&quot;{\&quot;b1\&quot;:\&quot;b1b1\&quot;, \&quot;c1\&quot;:\&quot;c1c1\&quot;}&quot;}</code></p>
        # @type JsonType: Integer
        # @param AutoConvertNumber: <p>数值类型自动转换开关</p><p>枚举值：</p><ul><li>true： JSON 结构中第一层级的 value 中的数字字符串（如 &quot;123&quot; ）会被自动转换为数值类型（int / float）。</li><li>false： JSON 结构中第一层级的 value 中的数字字符串（如 &quot;123&quot; ）为字符串。</li></ul><p>默认值：false</p>
        # @type AutoConvertNumber: Boolean

        attr_accessor :Format, :EnableTag, :MetaFields, :TagTransaction, :JsonType, :AutoConvertNumber

        def initialize(format=nil, enabletag=nil, metafields=nil, tagtransaction=nil, jsontype=nil, autoconvertnumber=nil)
          @Format = format
          @EnableTag = enabletag
          @MetaFields = metafields
          @TagTransaction = tagtransaction
          @JsonType = jsontype
          @AutoConvertNumber = autoconvertnumber
        end

        def deserialize(params)
          @Format = params['Format']
          @EnableTag = params['EnableTag']
          @MetaFields = params['MetaFields']
          @TagTransaction = params['TagTransaction']
          @JsonType = params['JsonType']
          @AutoConvertNumber = params['AutoConvertNumber']
        end
      end

      # Kafka访问协议
      class KafkaProtocolInfo < TencentCloud::Common::AbstractModel
        # @param Protocol: <p>协议类型，支持的协议类型包括 plaintext、sasl_plaintext 或 sasl_ssl。建议使用 sasl_ssl，此协议会进行连接加密同时需要用户认证。</p><ul><li>当IsEncryptionAddr为true时，Protocol必填。</li><li>支持的协议类型如下：<ul><li>plaintext：纯文本无加密协议</li><li>sasl_ssl：SASL 认证 + SSL 加密</li><li>ssl：纯 SSL/TLS 加密协议</li><li>sasl_plaintext：SASL 认证 + 非加密通道</li></ul></li></ul>
        # @type Protocol: String
        # @param Mechanism: <p>加密类型，支持 PLAIN、SCRAM-SHA-256 或 SCRAM-SHA-512。</p><ul><li>当Protocol为  <code>sasl_plaintext</code> 或 <code>sasl_ssl</code> 时 Mechanism 必填。</li><li>支持加密类型如下<ul><li>PLAIN：明文认证</li><li>SCRAM-SHA-256：基于挑战-响应机制，使用PBKDF2-HMAC-SHA256算法</li><li>SCRAM-SHA-512：增强版SCRAM，使用PBKDF2-HMAC-SHA512算法</li></ul></li></ul>
        # @type Mechanism: String
        # @param UserName: <p>用户名。<br>当Protocol为sasl_plaintext或sasl_ssl时必填</p>
        # @type UserName: String
        # @param Password: <p>用户密码。<br>当Protocol为sasl_plaintext或sasl_ssl时必填</p>
        # @type Password: String
        # @param EnableClientCertificate: <p>是否开启客户端证书验证</p>
        # @type EnableClientCertificate: Integer
        # @param EnableServerCertificate: <p>是否开启服务端证书验证</p>
        # @type EnableServerCertificate: Integer
        # @param CACertificateId: <p>云托管CA证书id</p>
        # @type CACertificateId: String
        # @param SVRCertificateId: <p>云托管服务端证书id</p>
        # @type SVRCertificateId: String

        attr_accessor :Protocol, :Mechanism, :UserName, :Password, :EnableClientCertificate, :EnableServerCertificate, :CACertificateId, :SVRCertificateId

        def initialize(protocol=nil, mechanism=nil, username=nil, password=nil, enableclientcertificate=nil, enableservercertificate=nil, cacertificateid=nil, svrcertificateid=nil)
          @Protocol = protocol
          @Mechanism = mechanism
          @UserName = username
          @Password = password
          @EnableClientCertificate = enableclientcertificate
          @EnableServerCertificate = enableservercertificate
          @CACertificateId = cacertificateid
          @SVRCertificateId = svrcertificateid
        end

        def deserialize(params)
          @Protocol = params['Protocol']
          @Mechanism = params['Mechanism']
          @UserName = params['UserName']
          @Password = params['Password']
          @EnableClientCertificate = params['EnableClientCertificate']
          @EnableServerCertificate = params['EnableServerCertificate']
          @CACertificateId = params['CACertificateId']
          @SVRCertificateId = params['SVRCertificateId']
        end
      end

      # Kafka导入配置信息
      class KafkaRechargeInfo < TencentCloud::Common::AbstractModel
        # @param Id: <p>Kafka数据订阅配置的ID。</p>
        # @type Id: String
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param Name: <p>Kafka导入任务名称</p>
        # @type Name: String
        # @param KafkaType: <p>导入Kafka类型，0: 腾讯云CKafka，1: 用户自建Kafka</p>
        # @type KafkaType: Integer
        # @param KafkaInstance: <p>腾讯云CKafka实例ID，KafkaType为0时必填</p>
        # @type KafkaInstance: String
        # @param ServerAddr: <p>服务地址</p>
        # @type ServerAddr: String
        # @param IsEncryptionAddr: <p>ServerAddr是否为加密连接</p>
        # @type IsEncryptionAddr: Boolean
        # @param Protocol: <p>加密访问协议，IsEncryptionAddr参数为true时必填</p>
        # @type Protocol: :class:`Tencentcloud::Cls.v20201016.models.KafkaProtocolInfo`
        # @param UserKafkaTopics: <p>用户需要导入的Kafka相关topic列表，多个topic之间使用半角逗号隔开</p>
        # @type UserKafkaTopics: String
        # @param ConsumerGroupName: <p>用户Kafka消费组名称</p>
        # @type ConsumerGroupName: String
        # @param Status: <p>状态 ，1：运行中；2：暂停。</p>
        # @type Status: Integer
        # @param Offset: <p>导入数据位置，-2:最早（默认），-1：最晚</p>
        # @type Offset: Integer
        # @param CreateTime: <p>创建时间。格式<code>YYYY-MM-DD HH:MM:SS</code></p>
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间。格式<code>YYYY-MM-DD HH:MM:SS</code></p>
        # @type UpdateTime: String
        # @param LogRechargeRule: <p>日志导入规则</p>
        # @type LogRechargeRule: :class:`Tencentcloud::Cls.v20201016.models.LogRechargeRuleInfo`
        # @param NetworkInfo: <p>私有网络信息</p>
        # @type NetworkInfo: :class:`Tencentcloud::Cls.v20201016.models.NetworkInfo`
        # @param UserKafkaMeta: <p>用户kafka拓展信息</p>
        # @type UserKafkaMeta: :class:`Tencentcloud::Cls.v20201016.models.UserKafkaMeta`

        attr_accessor :Id, :TopicId, :Name, :KafkaType, :KafkaInstance, :ServerAddr, :IsEncryptionAddr, :Protocol, :UserKafkaTopics, :ConsumerGroupName, :Status, :Offset, :CreateTime, :UpdateTime, :LogRechargeRule, :NetworkInfo, :UserKafkaMeta

        def initialize(id=nil, topicid=nil, name=nil, kafkatype=nil, kafkainstance=nil, serveraddr=nil, isencryptionaddr=nil, protocol=nil, userkafkatopics=nil, consumergroupname=nil, status=nil, offset=nil, createtime=nil, updatetime=nil, logrechargerule=nil, networkinfo=nil, userkafkameta=nil)
          @Id = id
          @TopicId = topicid
          @Name = name
          @KafkaType = kafkatype
          @KafkaInstance = kafkainstance
          @ServerAddr = serveraddr
          @IsEncryptionAddr = isencryptionaddr
          @Protocol = protocol
          @UserKafkaTopics = userkafkatopics
          @ConsumerGroupName = consumergroupname
          @Status = status
          @Offset = offset
          @CreateTime = createtime
          @UpdateTime = updatetime
          @LogRechargeRule = logrechargerule
          @NetworkInfo = networkinfo
          @UserKafkaMeta = userkafkameta
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @KafkaType = params['KafkaType']
          @KafkaInstance = params['KafkaInstance']
          @ServerAddr = params['ServerAddr']
          @IsEncryptionAddr = params['IsEncryptionAddr']
          unless params['Protocol'].nil?
            @Protocol = KafkaProtocolInfo.new
            @Protocol.deserialize(params['Protocol'])
          end
          @UserKafkaTopics = params['UserKafkaTopics']
          @ConsumerGroupName = params['ConsumerGroupName']
          @Status = params['Status']
          @Offset = params['Offset']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['LogRechargeRule'].nil?
            @LogRechargeRule = LogRechargeRuleInfo.new
            @LogRechargeRule.deserialize(params['LogRechargeRule'])
          end
          unless params['NetworkInfo'].nil?
            @NetworkInfo = NetworkInfo.new
            @NetworkInfo.deserialize(params['NetworkInfo'])
          end
          unless params['UserKafkaMeta'].nil?
            @UserKafkaMeta = UserKafkaMeta.new
            @UserKafkaMeta.deserialize(params['UserKafkaMeta'])
          end
        end
      end

      # 需要过滤日志的key，及其对应的regex
      class KeyRegexInfo < TencentCloud::Common::AbstractModel
        # @param Key: 需要过滤日志的key
        # @type Key: String
        # @param Regex: key对应的过滤规则regex
        # @type Regex: String

        attr_accessor :Key, :Regex

        def initialize(key=nil, regex=nil)
          @Key = key
          @Regex = regex
        end

        def deserialize(params)
          @Key = params['Key']
          @Regex = params['Regex']
        end
      end

      # 键值或者元字段索引的字段信息
      class KeyValueInfo < TencentCloud::Common::AbstractModel
        # @param Key: 需要配置键值或者元字段索引的字段名称，仅支持字母、数字、下划线和-./@，且不能以下划线开头

        # 注意：
        # 1，元字段（tag）的Key无需额外添加`__TAG__.`前缀，与上传日志时对应的字段Key一致即可，腾讯云控制台展示时将自动添加`__TAG__.`前缀
        # 2，键值索引（KeyValue）及元字段索引（Tag）中的Key总数不能超过300
        # 3，Key的层级不能超过10层，例如a.b.c.d.e.f.g.h.j.k
        # 4，不允许同时包含json父子级字段，例如a及a.b
        # @type Key: String
        # @param Value: 字段的索引描述信息
        # @type Value: :class:`Tencentcloud::Cls.v20201016.models.ValueInfo`

        attr_accessor :Key, :Value

        def initialize(key=nil, value=nil)
          @Key = key
          @Value = value
        end

        def deserialize(params)
          @Key = params['Key']
          unless params['Value'].nil?
            @Value = ValueInfo.new
            @Value.deserialize(params['Value'])
          end
        end
      end

      # 标签结构体
      class Label < TencentCloud::Common::AbstractModel
        # @param Key: 标签的键。有效标签键有两个部分：可选前缀和名称，以斜杠 (/) 分隔。名称部分是必需的，并且必须不超过 63 个字符，以字母数字字符 ([a-z0-9A-Z]) 开头和结尾，中间有破折号(-)、下划线(_)、点(.) 和字母数字。前缀是可选的。如果指定，前缀必须是 DNS 子域：一系列以点 (.) 分隔的 DNS 标签，总长度不超过 253 个字符，后跟斜杠 ( /)。

        # -  prefix 格式  `[a-z0-9]([-a-z0-9]*[a-z0-9])?(\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*`
        # -  name 格式 `([A-Za-z0-9][-A-Za-z0-9_.]*)?[A-Za-z0-9]`
        # - key不能重复
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: String
        # @param Operate: 标签键值直接的比较关系。 不同业务场景支持的比较符不同，具体支持那些参考接口业务描述。
        # 例如：`in`、`notin`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Operate: String
        # @param Values: 标签的值.
        # - 最大支持63个字符。
        # - 格式：`([A-Za-z0-9][-A-Za-z0-9_.]*)?[A-Za-z0-9]`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Values: Array

        attr_accessor :Key, :Operate, :Values

        def initialize(key=nil, operate=nil, values=nil)
          @Key = key
          @Operate = operate
          @Values = values
        end

        def deserialize(params)
          @Key = params['Key']
          @Operate = params['Operate']
          @Values = params['Values']
        end
      end

      # 采集日志配置信息
      class LogConfigInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param LogsetId: 日志集ID
        # @type LogsetId: String
        # @param Path: 采集日志路径列表
        # @type Path: String
        # @param LogType: 日志类型
        # @type LogType: String
        # @param ExtractRule: 提取规则
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param LogFormat: 日志格式化格式
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogFormat: String
        # @param ExcludePaths: 黑名单path列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExcludePaths: Array
        # @param UserDefineRule: 用户自定义解析字符串
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UserDefineRule: String
        # @param ConfigId: 采集配置ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConfigId: String
        # @param GroupIds: 使用了元数据的机器组ID列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupIds: Array

        attr_accessor :TopicId, :LogsetId, :Path, :LogType, :ExtractRule, :LogFormat, :ExcludePaths, :UserDefineRule, :ConfigId, :GroupIds

        def initialize(topicid=nil, logsetid=nil, path=nil, logtype=nil, extractrule=nil, logformat=nil, excludepaths=nil, userdefinerule=nil, configid=nil, groupids=nil)
          @TopicId = topicid
          @LogsetId = logsetid
          @Path = path
          @LogType = logtype
          @ExtractRule = extractrule
          @LogFormat = logformat
          @ExcludePaths = excludepaths
          @UserDefineRule = userdefinerule
          @ConfigId = configid
          @GroupIds = groupids
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Path = params['Path']
          @LogType = params['LogType']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          @LogFormat = params['LogFormat']
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @UserDefineRule = params['UserDefineRule']
          @ConfigId = params['ConfigId']
          @GroupIds = params['GroupIds']
        end
      end

      # 日志上下文信息
      class LogContextInfo < TencentCloud::Common::AbstractModel
        # @param Source: 日志来源设备
        # @type Source: String
        # @param Filename: 采集路径
        # @type Filename: String
        # @param Content: 日志内容
        # @type Content: String
        # @param PkgId: 日志包序号
        # @type PkgId: String
        # @param PkgLogId: 日志包内一条日志的序号
        # @type PkgLogId: Integer
        # @param BTime: 日志时间戳
        # @type BTime: Integer
        # @param HostName: 日志来源主机名称
        # @type HostName: String
        # @param RawLog: 原始日志(仅在日志创建索引异常时有值)
        # @type RawLog: String
        # @param IndexStatus: 日志创建索引异常原因(仅在日志创建索引异常时有值)
        # @type IndexStatus: String
        # @param HighLights: 日志内容的高亮描述信息
        # @type HighLights: Array

        attr_accessor :Source, :Filename, :Content, :PkgId, :PkgLogId, :BTime, :HostName, :RawLog, :IndexStatus, :HighLights

        def initialize(source=nil, filename=nil, content=nil, pkgid=nil, pkglogid=nil, btime=nil, hostname=nil, rawlog=nil, indexstatus=nil, highlights=nil)
          @Source = source
          @Filename = filename
          @Content = content
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @BTime = btime
          @HostName = hostname
          @RawLog = rawlog
          @IndexStatus = indexstatus
          @HighLights = highlights
        end

        def deserialize(params)
          @Source = params['Source']
          @Filename = params['Filename']
          @Content = params['Content']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          @BTime = params['BTime']
          @HostName = params['HostName']
          @RawLog = params['RawLog']
          @IndexStatus = params['IndexStatus']
          unless params['HighLights'].nil?
            @HighLights = []
            params['HighLights'].each do |i|
              highlightitem_tmp = HighLightItem.new
              highlightitem_tmp.deserialize(i)
              @HighLights << highlightitem_tmp
            end
          end
        end
      end

      # 日志结果信息
      class LogInfo < TencentCloud::Common::AbstractModel
        # @param Time: <p>日志时间，单位ms</p>
        # @type Time: Integer
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param TopicName: <p>日志主题名称</p>
        # @type TopicName: String
        # @param Source: <p>日志来源IP</p>
        # @type Source: String
        # @param FileName: <p>日志文件名称</p>
        # @type FileName: String
        # @param PkgId: <p>日志上报请求包的ID</p>
        # @type PkgId: String
        # @param PkgLogId: <p>请求包内日志的ID</p>
        # @type PkgLogId: String
        # @param HighLights: <p>符合检索条件的关键词，一般用于高亮显示。仅支持键值检索，不支持全文检索</p>
        # @type HighLights: Array
        # @param LogJson: <p>日志内容的Json序列化字符串</p>
        # @type LogJson: String
        # @param HostName: <p>日志来源主机名称</p>
        # @type HostName: String
        # @param RawLog: <p>原始日志(仅在日志创建索引异常时有值)</p>
        # @type RawLog: String
        # @param IndexStatus: <p>日志创建索引异常原因(仅在日志创建索引异常时有值)</p>
        # @type IndexStatus: String
        # @param TimeNanos: <p>日志时间，单位ns</p><p>单位：纳秒</p>
        # @type TimeNanos: Integer

        attr_accessor :Time, :TopicId, :TopicName, :Source, :FileName, :PkgId, :PkgLogId, :HighLights, :LogJson, :HostName, :RawLog, :IndexStatus, :TimeNanos

        def initialize(time=nil, topicid=nil, topicname=nil, source=nil, filename=nil, pkgid=nil, pkglogid=nil, highlights=nil, logjson=nil, hostname=nil, rawlog=nil, indexstatus=nil, timenanos=nil)
          @Time = time
          @TopicId = topicid
          @TopicName = topicname
          @Source = source
          @FileName = filename
          @PkgId = pkgid
          @PkgLogId = pkglogid
          @HighLights = highlights
          @LogJson = logjson
          @HostName = hostname
          @RawLog = rawlog
          @IndexStatus = indexstatus
          @TimeNanos = timenanos
        end

        def deserialize(params)
          @Time = params['Time']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Source = params['Source']
          @FileName = params['FileName']
          @PkgId = params['PkgId']
          @PkgLogId = params['PkgLogId']
          unless params['HighLights'].nil?
            @HighLights = []
            params['HighLights'].each do |i|
              highlightitem_tmp = HighLightItem.new
              highlightitem_tmp.deserialize(i)
              @HighLights << highlightitem_tmp
            end
          end
          @LogJson = params['LogJson']
          @HostName = params['HostName']
          @RawLog = params['RawLog']
          @IndexStatus = params['IndexStatus']
          @TimeNanos = params['TimeNanos']
        end
      end

      # 日志中的KV对
      class LogItem < TencentCloud::Common::AbstractModel
        # @param Key: 日志Key
        # @type Key: String
        # @param Value: 日志Value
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

      # LogItem的数组
      class LogItems < TencentCloud::Common::AbstractModel
        # @param Data: 分析结果返回的KV数据对
        # @type Data: Array

        attr_accessor :Data

        def initialize(data=nil)
          @Data = data
        end

        def deserialize(params)
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              logitem_tmp = LogItem.new
              logitem_tmp.deserialize(i)
              @Data << logitem_tmp
            end
          end
        end
      end

      # 日志导入规则
      class LogRechargeRuleInfo < TencentCloud::Common::AbstractModel
        # @param RechargeType: <p>导入类型，支持json_log：json格式日志，minimalist_log: 单行全文，fullregex_log: 单行完全正则</p>
        # @type RechargeType: String
        # @param EncodingFormat: <p>解析编码格式，0: UTF-8（默认值），1: GBK</p>
        # @type EncodingFormat: Integer
        # @param DefaultTimeSwitch: <p>使用默认时间状态。true：开启后将使用系统当前时间或 Kafka 消息时间戳作为日志时间戳；false：关闭将使用日志中的时间字段作为日志时间戳。 默认：true</p>
        # @type DefaultTimeSwitch: Boolean
        # @param LogRegex: <p>整条日志匹配规则，只有RechargeType为fullregex_log时有效</p>
        # @type LogRegex: String
        # @param UnMatchLogSwitch: <p>解析失败日志是否上传，true表示上传，false表示不上传</p>
        # @type UnMatchLogSwitch: Boolean
        # @param UnMatchLogKey: <p>解析失败日志的键名称</p>
        # @type UnMatchLogKey: String
        # @param UnMatchLogTimeSrc: <p>解析失败日志时间来源，0: 系统当前时间，1: Kafka消息时间戳</p>
        # @type UnMatchLogTimeSrc: Integer
        # @param DefaultTimeSrc: <p>默认时间来源，0: 系统当前时间，1: Kafka消息时间戳</p>
        # @type DefaultTimeSrc: Integer
        # @param TimeKey: <p>时间字段，日志中代表时间的字段名。</p><ul><li>当DefaultTimeSwitch为false，且RechargeType数据提取模式为 <code>json_log</code> JSON-文件日志 或 <code>fullregex_log</code> 单行完全正则-文件日志时， TimeKey不能为空。</li></ul>
        # @type TimeKey: String
        # @param TimeRegex: <p>时间提取正则表达式。</p><ul><li>当DefaultTimeSwitch为false，且RechargeType数据提取模式为 <code>minimalist_log</code> 单行全文-文件日志时， TimeRegex不能为空。</li><li>仅需输入日志中代表时间的字段的正则表达式即可；若匹配到多个字段，将使用第一个。<br> 例：日志原文为：message with time 2022-08-08 14:20:20，则您可以设置提取时间正则为\d\d\d\d-\d\d-\d\d \d\d:\d\d:\d\d</li></ul>
        # @type TimeRegex: String
        # @param TimeFormat: <p>时间字段格式。</p><ul><li>当DefaultTimeSwitch为false时， TimeFormat不能为空。</li></ul>
        # @type TimeFormat: String
        # @param TimeZone: <p>时间字段时区。</p><ul><li><p>当DefaultTimeSwitch为false时， TimeZone不能为空。</p></li><li><p>时区格式规则<br>前缀：使用 GMT 或 UTC 作为时区基准<br>偏移量：</p><ul><li><code>-</code> 表示西时区（比基准时间晚）</li><li><code>+</code> 表示东时区（比基准时间早）</li><li>格式为 ±HH:MM（小时:分钟）</li></ul></li><li><p>当前支持：<br><pre><code>&quot;GMT-12:00&quot; &quot;GMT-11:00&quot; &quot;GMT-10:00&quot; &quot;GMT-09:30&quot; &quot;GMT-09:00&quot; &quot;GMT-08:00&quot; &quot;GMT-07:00&quot; &quot;GMT-06:00&quot; &quot;GMT-05:00&quot; &quot;GMT-04:00&quot; &quot;GMT-03:30&quot; &quot;GMT-03:00&quot; &quot;GMT-02:00&quot; &quot;GMT-01:00&quot; &quot;GMT+00:00&quot;&quot;GMT+01:00&quot;&quot;GMT+02:00&quot;&quot;GMT+03:30&quot;&quot;GMT+04:00&quot;&quot;GMT+04:30&quot;&quot;GMT+05:00&quot;&quot;GMT+05:30&quot;&quot;GMT+05:45&quot;&quot;GMT+06:00&quot;&quot;GMT+06:30&quot;&quot;GMT+07:00&quot;&quot;GMT+08:00&quot;&quot;GMT+09:00&quot;&quot;GMT+09:30&quot;&quot;GMT+10:00&quot;&quot;GMT+10:30&quot;&quot;GMT+11:00&quot;&quot;GMT+11:30&quot;&quot;GMT+12:00&quot;&quot;GMT+12:45&quot;&quot;GMT+13:00&quot;&quot;GMT+14:00&quot;&quot;UTC-11:00&quot;&quot;UTC-10:00&quot;&quot;UTC-09:00&quot;&quot;UTC-08:00&quot;&quot;UTC-12:00&quot;&quot;UTC-07:00&quot;&quot;UTC-06:00&quot;&quot;UTC-05:00&quot;&quot;UTC-04:30&quot;&quot;UTC-04:00&quot;&quot;UTC-03:30&quot;&quot;UTC-03:00&quot;&quot;UTC-02:00&quot;&quot;UTC-01:00&quot;&quot;UTC+00:00&quot;&quot;UTC+01:00&quot;&quot;UTC+02:00&quot;&quot;UTC+03:00&quot;&quot;UTC+03:30&quot;&quot;UTC+04:00&quot;&quot;UTC+04:30&quot;&quot;UTC+05:00&quot;&quot;UTC+05:45&quot;&quot;UTC+06:00&quot;&quot;UTC+06:30&quot;&quot;UTC+07:00&quot;&quot;UTC+08:00&quot;&quot;UTC+09:00&quot;&quot;UTC+09:30&quot;&quot;UTC+10:00&quot;&quot;UTC+11:00&quot;&quot;UTC+12:00&quot;&quot;UTC+13:00&quot;</code></pre></p></li></ul>
        # @type TimeZone: String
        # @param Metadata: <p>元数据信息，Kafka导入支持kafka_topic,kafka_partition,kafka_offset,kafka_timestamp</p>
        # @type Metadata: Array
        # @param Keys: <p>日志Key列表，RechargeType为full_regex_log、delimiter_log时必填</p>
        # @type Keys: Array
        # @param ParseArray: <p>json解析模式，开启首层数据解析</p>
        # @type ParseArray: Boolean
        # @param Delimiter: <p>分隔符解析模式-分隔符<br>当解析格式为分隔符提取时，该字段必填</p>
        # @type Delimiter: String
        # @param JsonExpand: <p>JSON嵌套展开配置。仅RechargeType为json_log时生效，不传表示不开启。</p>
        # @type JsonExpand: :class:`Tencentcloud::Cls.v20201016.models.JsonExpandInfo`

        attr_accessor :RechargeType, :EncodingFormat, :DefaultTimeSwitch, :LogRegex, :UnMatchLogSwitch, :UnMatchLogKey, :UnMatchLogTimeSrc, :DefaultTimeSrc, :TimeKey, :TimeRegex, :TimeFormat, :TimeZone, :Metadata, :Keys, :ParseArray, :Delimiter, :JsonExpand

        def initialize(rechargetype=nil, encodingformat=nil, defaulttimeswitch=nil, logregex=nil, unmatchlogswitch=nil, unmatchlogkey=nil, unmatchlogtimesrc=nil, defaulttimesrc=nil, timekey=nil, timeregex=nil, timeformat=nil, timezone=nil, metadata=nil, keys=nil, parsearray=nil, delimiter=nil, jsonexpand=nil)
          @RechargeType = rechargetype
          @EncodingFormat = encodingformat
          @DefaultTimeSwitch = defaulttimeswitch
          @LogRegex = logregex
          @UnMatchLogSwitch = unmatchlogswitch
          @UnMatchLogKey = unmatchlogkey
          @UnMatchLogTimeSrc = unmatchlogtimesrc
          @DefaultTimeSrc = defaulttimesrc
          @TimeKey = timekey
          @TimeRegex = timeregex
          @TimeFormat = timeformat
          @TimeZone = timezone
          @Metadata = metadata
          @Keys = keys
          @ParseArray = parsearray
          @Delimiter = delimiter
          @JsonExpand = jsonexpand
        end

        def deserialize(params)
          @RechargeType = params['RechargeType']
          @EncodingFormat = params['EncodingFormat']
          @DefaultTimeSwitch = params['DefaultTimeSwitch']
          @LogRegex = params['LogRegex']
          @UnMatchLogSwitch = params['UnMatchLogSwitch']
          @UnMatchLogKey = params['UnMatchLogKey']
          @UnMatchLogTimeSrc = params['UnMatchLogTimeSrc']
          @DefaultTimeSrc = params['DefaultTimeSrc']
          @TimeKey = params['TimeKey']
          @TimeRegex = params['TimeRegex']
          @TimeFormat = params['TimeFormat']
          @TimeZone = params['TimeZone']
          @Metadata = params['Metadata']
          @Keys = params['Keys']
          @ParseArray = params['ParseArray']
          @Delimiter = params['Delimiter']
          unless params['JsonExpand'].nil?
            @JsonExpand = JsonExpandInfo.new
            @JsonExpand.deserialize(params['JsonExpand'])
          end
        end
      end

      # 日志集相关信息
      class LogsetInfo < TencentCloud::Common::AbstractModel
        # @param LogsetId: 日志集ID
        # @type LogsetId: String
        # @param LogsetName: 日志集名称
        # @type LogsetName: String
        # @param CreateTime: 创建时间。格式 `YYYY-MM-DD HH:MM:SS`
        # @type CreateTime: String
        # @param AssumerUin: 若AssumerUin非空，则表示创建该日志集的服务方Uin
        # @type AssumerUin: Integer
        # @param AssumerName: 云产品标识，日志集由其它云产品创建时，该字段会显示云产品名称，例如CDN、TKE
        # @type AssumerName: String
        # @param Tags: 日志集绑定的标签
        # @type Tags: Array
        # @param TopicCount: 日志集下日志主题的数目
        # @type TopicCount: Integer
        # @param RoleName: 若AssumerName非空，则表示创建该日志集的服务方角色
        # @type RoleName: String
        # @param MetricTopicCount: 日志集下指标主题的数目
        # @type MetricTopicCount: Integer

        attr_accessor :LogsetId, :LogsetName, :CreateTime, :AssumerUin, :AssumerName, :Tags, :TopicCount, :RoleName, :MetricTopicCount

        def initialize(logsetid=nil, logsetname=nil, createtime=nil, assumeruin=nil, assumername=nil, tags=nil, topiccount=nil, rolename=nil, metrictopiccount=nil)
          @LogsetId = logsetid
          @LogsetName = logsetname
          @CreateTime = createtime
          @AssumerUin = assumeruin
          @AssumerName = assumername
          @Tags = tags
          @TopicCount = topiccount
          @RoleName = rolename
          @MetricTopicCount = metrictopiccount
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @CreateTime = params['CreateTime']
          @AssumerUin = params['AssumerUin']
          @AssumerName = params['AssumerName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @TopicCount = params['TopicCount']
          @RoleName = params['RoleName']
          @MetricTopicCount = params['MetricTopicCount']
        end
      end

      # 机器组信息
      class MachineGroupInfo < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组ID
        # @type GroupId: String
        # @param GroupName: 机器组名称
        # @type GroupName: String
        # @param MachineGroupType: 机器组类型
        # @type MachineGroupType: :class:`Tencentcloud::Cls.v20201016.models.MachineGroupTypeInfo`
        # @param CreateTime: 创建时间
        # 时间格式：yyyy-MM-dd HH:mm:ss
        # @type CreateTime: String
        # @param Tags: 机器组绑定的标签列表
        # @type Tags: Array
        # @param AutoUpdate: 是否开启机器组自动更新
        # @type AutoUpdate: String
        # @param UpdateStartTime: 升级开始时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateStartTime: String
        # @param UpdateEndTime: 升级结束时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateEndTime: String
        # @param ServiceLogging: 是否开启服务日志，用于记录因Loglistener 服务自身产生的log，开启后，会创建内部日志集cls_service_logging和日志主题loglistener_status,loglistener_alarm,loglistener_business，不产生计费
        # @type ServiceLogging: Boolean
        # @param DelayCleanupTime: 机器组中机器离线定期清理时间，单位天，默认设置30天。
        # @type DelayCleanupTime: Integer
        # @param MetaTags: 机器组元数据信息列表
        # @type MetaTags: Array
        # @param OSType: 操作系统类型，0: Linux，1: windows
        # @type OSType: Integer

        attr_accessor :GroupId, :GroupName, :MachineGroupType, :CreateTime, :Tags, :AutoUpdate, :UpdateStartTime, :UpdateEndTime, :ServiceLogging, :DelayCleanupTime, :MetaTags, :OSType

        def initialize(groupid=nil, groupname=nil, machinegrouptype=nil, createtime=nil, tags=nil, autoupdate=nil, updatestarttime=nil, updateendtime=nil, servicelogging=nil, delaycleanuptime=nil, metatags=nil, ostype=nil)
          @GroupId = groupid
          @GroupName = groupname
          @MachineGroupType = machinegrouptype
          @CreateTime = createtime
          @Tags = tags
          @AutoUpdate = autoupdate
          @UpdateStartTime = updatestarttime
          @UpdateEndTime = updateendtime
          @ServiceLogging = servicelogging
          @DelayCleanupTime = delaycleanuptime
          @MetaTags = metatags
          @OSType = ostype
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          unless params['MachineGroupType'].nil?
            @MachineGroupType = MachineGroupTypeInfo.new
            @MachineGroupType.deserialize(params['MachineGroupType'])
          end
          @CreateTime = params['CreateTime']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoUpdate = params['AutoUpdate']
          @UpdateStartTime = params['UpdateStartTime']
          @UpdateEndTime = params['UpdateEndTime']
          @ServiceLogging = params['ServiceLogging']
          @DelayCleanupTime = params['DelayCleanupTime']
          unless params['MetaTags'].nil?
            @MetaTags = []
            params['MetaTags'].each do |i|
              metataginfo_tmp = MetaTagInfo.new
              metataginfo_tmp.deserialize(i)
              @MetaTags << metataginfo_tmp
            end
          end
          @OSType = params['OSType']
        end
      end

      # 机器组类型描述
      class MachineGroupTypeInfo < TencentCloud::Common::AbstractModel
        # @param Type: 机器组类型。支持 ip 和 label。
        # - ip：表示该机器组Values中存的是采集机器的ip地址
        # - label：表示该机器组Values中存储的是机器的标签
        # @type Type: String
        # @param Values: 机器描述列表。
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

      # 机器状态信息
      class MachineInfo < TencentCloud::Common::AbstractModel
        # @param Ip: 机器的IP
        # @type Ip: String
        # @param InstanceID: 机器实例ID
        # @type InstanceID: String
        # @param Status: 机器状态，0:异常，1:正常
        # @type Status: Integer
        # @param OfflineTime: 机器离线时间，空为正常，异常返回具体时间。时间格式：YYYY-MM-DD HH:mm:ss
        # @type OfflineTime: String
        # @param AutoUpdate: 机器是否开启自动升级。0:关闭，1:开启
        # @type AutoUpdate: Integer
        # @param Version: 机器当前版本号。
        # @type Version: String
        # @param UpdateStatus: 机器升级功能状态。 0：升级成功；1：升级中；-1：升级失败。
        # @type UpdateStatus: Integer
        # @param ErrCode: 机器升级结果标识。
        # 0：成功；1200：升级成功；其他值表示异常。
        # @type ErrCode: Integer
        # @param ErrMsg: 机器升级结果信息。
        # “ok”：成功；“update success”：升级成功；其他值为失败原因。
        # @type ErrMsg: String

        attr_accessor :Ip, :InstanceID, :Status, :OfflineTime, :AutoUpdate, :Version, :UpdateStatus, :ErrCode, :ErrMsg

        def initialize(ip=nil, instanceid=nil, status=nil, offlinetime=nil, autoupdate=nil, version=nil, updatestatus=nil, errcode=nil, errmsg=nil)
          @Ip = ip
          @InstanceID = instanceid
          @Status = status
          @OfflineTime = offlinetime
          @AutoUpdate = autoupdate
          @Version = version
          @UpdateStatus = updatestatus
          @ErrCode = errcode
          @ErrMsg = errmsg
        end

        def deserialize(params)
          @Ip = params['Ip']
          @InstanceID = params['InstanceID']
          @Status = params['Status']
          @OfflineTime = params['OfflineTime']
          @AutoUpdate = params['AutoUpdate']
          @Version = params['Version']
          @UpdateStatus = params['UpdateStatus']
          @ErrCode = params['ErrCode']
          @ErrMsg = params['ErrMsg']
        end
      end

      # MergePartition请求参数结构体
      class MergePartitionRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param PartitionId: 合并的PartitionId（找到下一个分区InclusiveBeginKey与入参PartitionId对应的ExclusiveEndKey相等，且找到的分区必须是读写分区（Status:readwrite），入参PartitionId与找到的PartitionId设置为只读分区（Status:readonly）,再新建一个新的读写分区） 。[获取分区列表](https://cloud.tencent.com/document/product/614/56470)

        # 1. 入参PartitionId只能是读写分区（Status的值有readonly，readwrite），且能找到入参PartitionId的下一个可读写分区（找到下一个分区InclusiveBeginKey与入参PartitionId对应的ExclusiveEndKey相等）；
        # 2. 入参PartitionId不能是最后一个分区（PartitionId的ExclusiveEndKey不能是ffffffffffffffffffffffffffffffff）；
        # 3. topic的分区数量是有限制的（默认50个），合并之后不能超过最大分区，否则不能合并。
        # @type PartitionId: Integer

        attr_accessor :TopicId, :PartitionId

        def initialize(topicid=nil, partitionid=nil)
          @TopicId = topicid
          @PartitionId = partitionid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @PartitionId = params['PartitionId']
        end
      end

      # MergePartition返回参数结构体
      class MergePartitionResponse < TencentCloud::Common::AbstractModel
        # @param Partitions: 合并结果集
        # @type Partitions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Partitions, :RequestId

        def initialize(partitions=nil, requestid=nil)
          @Partitions = partitions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Partitions'].nil?
            @Partitions = []
            params['Partitions'].each do |i|
              partitioninfo_tmp = PartitionInfo.new
              partitioninfo_tmp.deserialize(i)
              @Partitions << partitioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 会话内容
      class Message < TencentCloud::Common::AbstractModel
        # @param Role: <p>角色</p><p>枚举值：</p><ul><li>user： 用户</li><li>assistant： AI助手</li></ul>
        # @type Role: String
        # @param Content: <p>文本内容</p>
        # @type Content: String
        # @param ReasoningContent: <p>思维链内容。<br>用于展示模型思考过程，仅深度思考模式可用。仅作为输出参数返回，在进行多轮对话时，无需传入输入参数中。</p>
        # @type ReasoningContent: String
        # @param ToolCalls: <p>模型生成的工具调用。仅支持输出参数返回。</p>
        # @type ToolCalls: Array

        attr_accessor :Role, :Content, :ReasoningContent, :ToolCalls

        def initialize(role=nil, content=nil, reasoningcontent=nil, toolcalls=nil)
          @Role = role
          @Content = content
          @ReasoningContent = reasoningcontent
          @ToolCalls = toolcalls
        end

        def deserialize(params)
          @Role = params['Role']
          @Content = params['Content']
          @ReasoningContent = params['ReasoningContent']
          unless params['ToolCalls'].nil?
            @ToolCalls = []
            params['ToolCalls'].each do |i|
              toolcall_tmp = ToolCall.new
              toolcall_tmp.deserialize(i)
              @ToolCalls << toolcall_tmp
            end
          end
        end
      end

      # 元数据信息
      class MetaTagInfo < TencentCloud::Common::AbstractModel
        # @param Key: 元数据key
        # @type Key: String
        # @param Value: 元数据value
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

      # Splunk任务投递元信息
      class MetadataInfo < TencentCloud::Common::AbstractModel
        # @param Format: 数据格式,rawlog/json
        # @type Format: String
        # @param MetaFields: 投递字段，包括\_\_SOURCE\_\_、\_\_FILENAME\_\_
        # 、\_\_TIMESTAMP\_\_、\_\_HOSTNAME\_\_、\_\_PKG\_ID\_\_
        # @type MetaFields: Array
        # @param EnableTag: 是否投递__TAG__字段
        # @type EnableTag: Boolean
        # @param TagJsonTiled: JSON是否平铺，投递__TAG__字段时必填
        # @type TagJsonTiled: Boolean

        attr_accessor :Format, :MetaFields, :EnableTag, :TagJsonTiled

        def initialize(format=nil, metafields=nil, enabletag=nil, tagjsontiled=nil)
          @Format = format
          @MetaFields = metafields
          @EnableTag = enabletag
          @TagJsonTiled = tagjsontiled
        end

        def deserialize(params)
          @Format = params['Format']
          @MetaFields = params['MetaFields']
          @EnableTag = params['EnableTag']
          @TagJsonTiled = params['TagJsonTiled']
        end
      end

      # Metadata数组项
      class MetadataItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>元数据标签键</p>
        # @type Key: String
        # @param Value: <p>元数据标签值</p>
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

      # 指标采集配置
      class MetricCollectConfig < TencentCloud::Common::AbstractModel
        # @param ConfigId: 采集配置id
        # @type ConfigId: String
        # @param TopicIds: 日志主题id。
        # @type TopicIds: Array
        # @param Source: 采集配置来源。支持 ：`0`、`1`
        # - 0:自建k8s
        # - 1:TKE
        # @type Source: Integer
        # @param GroupIds: 机器组id。
        # @type GroupIds: Array
        # @param Type: 监控类型。支持 ：`0`、`1`，不支持修改

        # - 0:基础监控
        # - 1:自定义监控,
        # @type Type: Integer
        # @param Flag: 采集配置方式。支持 ：`0`、`1`，不支持修改
        # - 0:普通配置方式，Type字段只能为：`1`
        # - 1:YAML导入方式，Type 可以是：`0`或者`1`
        # @type Flag: Integer
        # @param Name: 名称：长度不超过253字符，校验格式  ` [a-z0-9]([-a-z0-9]*[a-z0-9])?(\.[a-z0-9]([-a-z0-9]*[a-z0-9])?)*`。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param Spec: 采集对象, Flag=0时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Spec: :class:`Tencentcloud::Cls.v20201016.models.MetricSpec`
        # @param MetricRelabels: 标签处理, Flag=0时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricRelabels: Array
        # @param MetricLabel: 自定义元数据, Flag=0时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MetricLabel: :class:`Tencentcloud::Cls.v20201016.models.MetricConfigLabel`
        # @param Scheme: 通信协议 `http`、`https`；Flag=0时生效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Scheme: String
        # @param ScrapeInterval: 采集频率,  Flag=0时生效
        # - 校验格式：`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScrapeInterval: String
        # @param ScrapeTimeout: 采集超时时间。  Flag=0 && Type=1时生效
        # - format:`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`

        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScrapeTimeout: String
        # @param HonorLabels: Prometheus如何处理标签之间的冲突。当Flag=0生效，支持`true`,`false`

        # - `false`:配置数据中冲突的标签重命名
        # - `true`:忽略冲突的服务器端标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HonorLabels: Boolean
        # @param YamlSpec: 采集配置yaml格式字符串, Flag=1时必填
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type YamlSpec: :class:`Tencentcloud::Cls.v20201016.models.MetricYamlSpec`
        # @param Operate: 操作状态,0:应用,1:暂停
        # @type Operate: Integer
        # @param CreateTime: 创建时间戳 秒级
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间戳 秒级
        # @type UpdateTime: Integer

        attr_accessor :ConfigId, :TopicIds, :Source, :GroupIds, :Type, :Flag, :Name, :Spec, :MetricRelabels, :MetricLabel, :Scheme, :ScrapeInterval, :ScrapeTimeout, :HonorLabels, :YamlSpec, :Operate, :CreateTime, :UpdateTime

        def initialize(configid=nil, topicids=nil, source=nil, groupids=nil, type=nil, flag=nil, name=nil, spec=nil, metricrelabels=nil, metriclabel=nil, scheme=nil, scrapeinterval=nil, scrapetimeout=nil, honorlabels=nil, yamlspec=nil, operate=nil, createtime=nil, updatetime=nil)
          @ConfigId = configid
          @TopicIds = topicids
          @Source = source
          @GroupIds = groupids
          @Type = type
          @Flag = flag
          @Name = name
          @Spec = spec
          @MetricRelabels = metricrelabels
          @MetricLabel = metriclabel
          @Scheme = scheme
          @ScrapeInterval = scrapeinterval
          @ScrapeTimeout = scrapetimeout
          @HonorLabels = honorlabels
          @YamlSpec = yamlspec
          @Operate = operate
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @TopicIds = params['TopicIds']
          @Source = params['Source']
          @GroupIds = params['GroupIds']
          @Type = params['Type']
          @Flag = params['Flag']
          @Name = params['Name']
          unless params['Spec'].nil?
            @Spec = MetricSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['MetricRelabels'].nil?
            @MetricRelabels = []
            params['MetricRelabels'].each do |i|
              relabeling_tmp = Relabeling.new
              relabeling_tmp.deserialize(i)
              @MetricRelabels << relabeling_tmp
            end
          end
          unless params['MetricLabel'].nil?
            @MetricLabel = MetricConfigLabel.new
            @MetricLabel.deserialize(params['MetricLabel'])
          end
          @Scheme = params['Scheme']
          @ScrapeInterval = params['ScrapeInterval']
          @ScrapeTimeout = params['ScrapeTimeout']
          @HonorLabels = params['HonorLabels']
          unless params['YamlSpec'].nil?
            @YamlSpec = MetricYamlSpec.new
            @YamlSpec.deserialize(params['YamlSpec'])
          end
          @Operate = params['Operate']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 指标配置信息
      class MetricConfig < TencentCloud::Common::AbstractModel
        # @param MetricName: 指标名称
        # @type MetricName: String
        # @param Periods: 统计周期,单位:秒（s）
        # @type Periods: Array
        # @param MetricLabels: 自定义指标标签
        # @type MetricLabels: Array

        attr_accessor :MetricName, :Periods, :MetricLabels

        def initialize(metricname=nil, periods=nil, metriclabels=nil)
          @MetricName = metricname
          @Periods = periods
          @MetricLabels = metriclabels
        end

        def deserialize(params)
          @MetricName = params['MetricName']
          @Periods = params['Periods']
          unless params['MetricLabels'].nil?
            @MetricLabels = []
            params['MetricLabels'].each do |i|
              metriclabel_tmp = MetricLabel.new
              metriclabel_tmp.deserialize(i)
              @MetricLabels << metriclabel_tmp
            end
          end
        end
      end

      # 指标采集label配置信息
      class MetricConfigLabel < TencentCloud::Common::AbstractModel
        # @param Metadata: 元数据。
        # 支持
        # - `namespace`
        # - `pod_name`
        # - `pod_ip`
        # - `pod_uid`
        # - `container_name`
        # - `container_id`
        # - `image_name`
        # - `cluster_id`
        # - `node_id`
        # - `node_ip`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Metadata: Array
        # @param Label: 元数据Pod Label信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: :class:`Tencentcloud::Cls.v20201016.models.AppointLabel`
        # @param CustomLabels: 自定义label信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomLabels: Array

        attr_accessor :Metadata, :Label, :CustomLabels

        def initialize(metadata=nil, label=nil, customlabels=nil)
          @Metadata = metadata
          @Label = label
          @CustomLabels = customlabels
        end

        def deserialize(params)
          @Metadata = params['Metadata']
          unless params['Label'].nil?
            @Label = AppointLabel.new
            @Label.deserialize(params['Label'])
          end
          unless params['CustomLabels'].nil?
            @CustomLabels = []
            params['CustomLabels'].each do |i|
              customlabel_tmp = CustomLabel.new
              customlabel_tmp.deserialize(i)
              @CustomLabels << customlabel_tmp
            end
          end
        end
      end

      # 过滤器
      class MetricLabel < TencentCloud::Common::AbstractModel
        # @param Key: 指标名称
        # @type Key: String
        # @param Value: 指标内容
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

      # 采集对象
      class MetricSpec < TencentCloud::Common::AbstractModel
        # @param CustomSpecs: 自定义指标采集配置项
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CustomSpecs: Array

        attr_accessor :CustomSpecs

        def initialize(customspecs=nil)
          @CustomSpecs = customspecs
        end

        def deserialize(params)
          unless params['CustomSpecs'].nil?
            @CustomSpecs = []
            params['CustomSpecs'].each do |i|
              custommetricspec_tmp = CustomMetricSpec.new
              custommetricspec_tmp.deserialize(i)
              @CustomSpecs << custommetricspec_tmp
            end
          end
        end
      end

      # 指标订阅配置信息
      class MetricSubscribeInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 订阅任务id。
        # @type TaskId: String
        # @param TopicId: 日志主题id。
        # @type TopicId: String
        # @param Name: 订阅任务名称。
        # @type Name: String
        # @param Namespace: 云产品命名空间。
        # @type Namespace: String
        # @param Metrics: 指标配置信息。
        # @type Metrics: Array
        # @param InstanceInfo: 实例配置信息。
        # @type InstanceInfo: :class:`Tencentcloud::Cls.v20201016.models.InstanceConfig`
        # @param Enable: 订阅任务开关。1:暂停 2:启用
        # @type Enable: Integer
        # @param Status: 订阅任务运行状态。0:创建中 1:暂停 2:运行中 3:异常
        # @type Status: Integer
        # @param ErrMsg: 订阅任务运行异常时的错误信息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ErrMsg: String
        # @param CreateTime: 创建时间（秒级时间戳）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间（秒级时间戳）
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer

        attr_accessor :TaskId, :TopicId, :Name, :Namespace, :Metrics, :InstanceInfo, :Enable, :Status, :ErrMsg, :CreateTime, :UpdateTime

        def initialize(taskid=nil, topicid=nil, name=nil, namespace=nil, metrics=nil, instanceinfo=nil, enable=nil, status=nil, errmsg=nil, createtime=nil, updatetime=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @Namespace = namespace
          @Metrics = metrics
          @InstanceInfo = instanceinfo
          @Enable = enable
          @Status = status
          @ErrMsg = errmsg
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Namespace = params['Namespace']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              metricconfig_tmp = MetricConfig.new
              metricconfig_tmp.deserialize(i)
              @Metrics << metricconfig_tmp
            end
          end
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceConfig.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          @Enable = params['Enable']
          @Status = params['Status']
          @ErrMsg = params['ErrMsg']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 指标采集yaml格式配置
      class MetricYamlSpec < TencentCloud::Common::AbstractModel
        # @param Type: yaml监控类型。
        # 支持：
        # - PodMonitor
        # - ServiceMonitor
        # - ScrapeConfig
        # - ScrapeConfig-prometheus

        # `PodMonitor `,`ServiceMonitor `,`ScrapeConfig ` 属于prometheus-operator
        # `ScrapeConfig-prometheus` 属于prometheus
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Type: String
        # @param Spec: 配置yaml格式。
        # 例如：Type: ServiceMonitor


        # ```
        # apiVersion: monitoring.coreos.com/v1
        # kind: ServiceMonitor
        # metadata:
        #   name: test
        #   namespace: test
        #   labels:
        #     k8s-app1: test
        #     k8s-app2: test
        # spec:
        #   endpoints:
        #     - interval: 15s
        #       port: 8080-8080-tcp
        #       path: /metrics
        #       relabelings:
        #         - action: replace
        #           sourceLabels:
        #             - __meta_kubernetes_pod_label_app
        #           targetLabel: application
        #   namespaceSelector:
        #     matchNames:
        #       - test
        #   selector:
        #     matchLabels:
        #       app: test
        # ```
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Spec: String

        attr_accessor :Type, :Spec

        def initialize(type=nil, spec=nil)
          @Type = type
          @Spec = spec
        end

        def deserialize(params)
          @Type = params['Type']
          @Spec = params['Spec']
        end
      end

      # ModifyAgentApplication请求参数结构体
      class ModifyAgentApplicationRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用id</p>
        # @type ApplicationId: String
        # @param ApplicationName: <p>应用名称</p><p>参数格式：- 不能为空字符串- 不能包含字符<code>|</code>- 不能超过64字符</p>
        # @type ApplicationName: String

        attr_accessor :ApplicationId, :ApplicationName

        def initialize(applicationid=nil, applicationname=nil)
          @ApplicationId = applicationid
          @ApplicationName = applicationname
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApplicationName = params['ApplicationName']
        end
      end

      # ModifyAgentApplication返回参数结构体
      class ModifyAgentApplicationResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAlarmNotice请求参数结构体
      class ModifyAlarmNoticeRequest < TencentCloud::Common::AbstractModel
        # @param AlarmNoticeId: <p>通知渠道组ID。-通过<a href="https://cloud.tencent.com/document/api/614/56462">获取通知渠道组列表</a>获取通知渠道组ID</p>
        # @type AlarmNoticeId: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的通知渠道组。最大支持10个标签键值对，并且不能有重复的键值对。</p>
        # @type Tags: Array
        # @param Name: <p>通知渠道组名称。</p>
        # @type Name: String
        # @param Type: <p>通知类型。可选值：</p><li> Trigger - 告警触发</li><li> Recovery - 告警恢复</li><li> All - 告警触发和告警恢复</li>
        # @type Type: String
        # @param NoticeReceivers: <p>通知接收对象。</p>
        # @type NoticeReceivers: Array
        # @param WebCallbacks: <p>接口回调信息（包括企业微信等）。</p>
        # @type WebCallbacks: Array
        # @param NoticeRules: <p>通知规则。</p><p>注意: </p><ul><li>Type、NoticeReceivers和WebCallbacks是一组配置，NoticeRules是另一组配置，2组配置互斥。</li><li>传其中一组数据，则另一组数据置空。</li></ul>
        # @type NoticeRules: Array
        # @param JumpDomain: <p>调用链接域名。http:// 或者 https:// 开头，不能/结尾</p>
        # @type JumpDomain: String
        # @param DeliverStatus: <p>投递日志开关。</p><p>参数值：<br>1：关闭；</p><p>2：开启</p>
        # @type DeliverStatus: Integer
        # @param DeliverConfig: <p>投递日志配置。</p>
        # @type DeliverConfig: :class:`Tencentcloud::Cls.v20201016.models.DeliverConfig`
        # @param AlarmShieldStatus: <p>免登录操作告警开关。</p><p>参数值：<br>        1：关闭<br>        2：开启（默认开启）</p>
        # @type AlarmShieldStatus: Integer
        # @param SecureDetailStatus: <p>告警详情安全认证跳转开关，未传时默认&quot;关闭&quot;</p><p>枚举值：</p><ul><li>1： 关闭（默认值）</li><li>2： 开启</li></ul>
        # @type SecureDetailStatus: Integer
        # @param CallbackPrioritize: <p>统一设定自定义回调参数。</p><ul><li>true: 使用通知内容模板中的自定义回调参数覆盖告警策略中单独配置的请求头及请求内容。</li><li>false:优先使用告警策略中单独配置的请求头及请求内容。</li></ul>
        # @type CallbackPrioritize: Boolean

        attr_accessor :AlarmNoticeId, :Tags, :Name, :Type, :NoticeReceivers, :WebCallbacks, :NoticeRules, :JumpDomain, :DeliverStatus, :DeliverConfig, :AlarmShieldStatus, :SecureDetailStatus, :CallbackPrioritize

        def initialize(alarmnoticeid=nil, tags=nil, name=nil, type=nil, noticereceivers=nil, webcallbacks=nil, noticerules=nil, jumpdomain=nil, deliverstatus=nil, deliverconfig=nil, alarmshieldstatus=nil, securedetailstatus=nil, callbackprioritize=nil)
          @AlarmNoticeId = alarmnoticeid
          @Tags = tags
          @Name = name
          @Type = type
          @NoticeReceivers = noticereceivers
          @WebCallbacks = webcallbacks
          @NoticeRules = noticerules
          @JumpDomain = jumpdomain
          @DeliverStatus = deliverstatus
          @DeliverConfig = deliverconfig
          @AlarmShieldStatus = alarmshieldstatus
          @SecureDetailStatus = securedetailstatus
          @CallbackPrioritize = callbackprioritize
        end

        def deserialize(params)
          @AlarmNoticeId = params['AlarmNoticeId']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Name = params['Name']
          @Type = params['Type']
          unless params['NoticeReceivers'].nil?
            @NoticeReceivers = []
            params['NoticeReceivers'].each do |i|
              noticereceiver_tmp = NoticeReceiver.new
              noticereceiver_tmp.deserialize(i)
              @NoticeReceivers << noticereceiver_tmp
            end
          end
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallback_tmp = WebCallback.new
              webcallback_tmp.deserialize(i)
              @WebCallbacks << webcallback_tmp
            end
          end
          unless params['NoticeRules'].nil?
            @NoticeRules = []
            params['NoticeRules'].each do |i|
              noticerule_tmp = NoticeRule.new
              noticerule_tmp.deserialize(i)
              @NoticeRules << noticerule_tmp
            end
          end
          @JumpDomain = params['JumpDomain']
          @DeliverStatus = params['DeliverStatus']
          unless params['DeliverConfig'].nil?
            @DeliverConfig = DeliverConfig.new
            @DeliverConfig.deserialize(params['DeliverConfig'])
          end
          @AlarmShieldStatus = params['AlarmShieldStatus']
          @SecureDetailStatus = params['SecureDetailStatus']
          @CallbackPrioritize = params['CallbackPrioritize']
        end
      end

      # ModifyAlarmNotice返回参数结构体
      class ModifyAlarmNoticeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAlarm请求参数结构体
      class ModifyAlarmRequest < TencentCloud::Common::AbstractModel
        # @param AlarmId: <p>告警策略ID。-通过<a href="https://cloud.tencent.com/document/product/614/56461">获取告警策略列表</a>获取告警策略ID</p>
        # @type AlarmId: String
        # @param Name: <p>告警策略名称。最大支持255个字节，不支持 &#39;|&#39;。</p>
        # @type Name: String
        # @param MonitorTime: <p>监控任务运行时间点。</p>
        # @type MonitorTime: :class:`Tencentcloud::Cls.v20201016.models.MonitorTime`
        # @param Condition: <p>告警信息发送的触发条件。</p><p>注意:  </p><ul><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type Condition: String
        # @param AlarmLevel: <p>告警级别。</p><p>0:警告(Warn);1:提醒(Info);2:紧急 (Critical)</p><p>注意:  </p><ul><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type AlarmLevel: Integer
        # @param MultiConditions: <p>多触发条件。 </p><p>注意:  </p><ul><li>Condition和AlarmLevel是一组配置，MultiConditions是另一组配置，2组配置互斥。</li></ul>
        # @type MultiConditions: Array
        # @param TriggerCount: <p>持续周期。持续满足触发条件TriggerCount个周期后，再进行告警；最小值为1，最大值为2000。</p>
        # @type TriggerCount: Integer
        # @param AlarmPeriod: <p>告警重复的周期。单位是分钟。取值范围是0~1440。</p>
        # @type AlarmPeriod: Integer
        # @param AlarmTargets: <p>监控对象列表。</p>
        # @type AlarmTargets: Array
        # @param Status: <p>是否开启告警策略。</p>
        # @type Status: Boolean
        # @param Enable: <p>该参数已废弃，请使用Status参数控制是否开启告警策略。</p>
        # @type Enable: Boolean
        # @param MessageTemplate: <p>用户自定义告警内容</p>
        # @type MessageTemplate: String
        # @param CallBack: <p>用户自定义回调</p>
        # @type CallBack: :class:`Tencentcloud::Cls.v20201016.models.CallBackInfo`
        # @param Analysis: <p>多维分析</p>
        # @type Analysis: Array
        # @param GroupTriggerStatus: <p>分组触发状态。true：开启，false：关闭（默认）</p>
        # @type GroupTriggerStatus: Boolean
        # @param GroupTriggerCondition: <p>分组触发条件。</p>
        # @type GroupTriggerCondition: Array
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的告警策略。最大支持10个标签键值对，并且不能有重复的键值对。</p>
        # @type Tags: Array
        # @param MonitorObjectType: <p>监控对象类型。0:执行语句共用监控对象; 1:每个执行语句单独选择监控对象。<br>当值为1时，AlarmTargets元素个数不能超过10个，AlarmTargets中的Number必须是从1开始的连续正整数，不能重复。</p>
        # @type MonitorObjectType: Integer
        # @param Classifications: <p>告警附加分类信息列表。<br>Classifications元素个数不能超过20个。<br>Classifications元素的Key不能为空，不能重复，长度不能超过50个字符，符合正则 <code>^[a-z]([a-z0-9_]{0,49})$</code>。<br>Classifications元素的Value长度不能超过200个字符。</p>
        # @type Classifications: Array
        # @param AlarmNoticeIds: <p>关联的日志服务告警通知渠道组列表。-通过<a href="https://cloud.tencent.com/document/product/614/56462">获取通知渠道组列表</a>获取关联的告警通知渠道组列表，和MonitorNotice互斥</p>
        # @type AlarmNoticeIds: Array
        # @param MonitorNotice: <p>关联的可观测平台通知模板，与 AlarmNoticeIds 参数互斥，不能同时使用</p>
        # @type MonitorNotice: :class:`Tencentcloud::Cls.v20201016.models.MonitorNotice`

        attr_accessor :AlarmId, :Name, :MonitorTime, :Condition, :AlarmLevel, :MultiConditions, :TriggerCount, :AlarmPeriod, :AlarmTargets, :Status, :Enable, :MessageTemplate, :CallBack, :Analysis, :GroupTriggerStatus, :GroupTriggerCondition, :Tags, :MonitorObjectType, :Classifications, :AlarmNoticeIds, :MonitorNotice
        extend Gem::Deprecate
        deprecate :Enable, :none, 2026, 12
        deprecate :Enable=, :none, 2026, 12

        def initialize(alarmid=nil, name=nil, monitortime=nil, condition=nil, alarmlevel=nil, multiconditions=nil, triggercount=nil, alarmperiod=nil, alarmtargets=nil, status=nil, enable=nil, messagetemplate=nil, callback=nil, analysis=nil, grouptriggerstatus=nil, grouptriggercondition=nil, tags=nil, monitorobjecttype=nil, classifications=nil, alarmnoticeids=nil, monitornotice=nil)
          @AlarmId = alarmid
          @Name = name
          @MonitorTime = monitortime
          @Condition = condition
          @AlarmLevel = alarmlevel
          @MultiConditions = multiconditions
          @TriggerCount = triggercount
          @AlarmPeriod = alarmperiod
          @AlarmTargets = alarmtargets
          @Status = status
          @Enable = enable
          @MessageTemplate = messagetemplate
          @CallBack = callback
          @Analysis = analysis
          @GroupTriggerStatus = grouptriggerstatus
          @GroupTriggerCondition = grouptriggercondition
          @Tags = tags
          @MonitorObjectType = monitorobjecttype
          @Classifications = classifications
          @AlarmNoticeIds = alarmnoticeids
          @MonitorNotice = monitornotice
        end

        def deserialize(params)
          @AlarmId = params['AlarmId']
          @Name = params['Name']
          unless params['MonitorTime'].nil?
            @MonitorTime = MonitorTime.new
            @MonitorTime.deserialize(params['MonitorTime'])
          end
          @Condition = params['Condition']
          @AlarmLevel = params['AlarmLevel']
          unless params['MultiConditions'].nil?
            @MultiConditions = []
            params['MultiConditions'].each do |i|
              multicondition_tmp = MultiCondition.new
              multicondition_tmp.deserialize(i)
              @MultiConditions << multicondition_tmp
            end
          end
          @TriggerCount = params['TriggerCount']
          @AlarmPeriod = params['AlarmPeriod']
          unless params['AlarmTargets'].nil?
            @AlarmTargets = []
            params['AlarmTargets'].each do |i|
              alarmtarget_tmp = AlarmTarget.new
              alarmtarget_tmp.deserialize(i)
              @AlarmTargets << alarmtarget_tmp
            end
          end
          @Status = params['Status']
          @Enable = params['Enable']
          @MessageTemplate = params['MessageTemplate']
          unless params['CallBack'].nil?
            @CallBack = CallBackInfo.new
            @CallBack.deserialize(params['CallBack'])
          end
          unless params['Analysis'].nil?
            @Analysis = []
            params['Analysis'].each do |i|
              analysisdimensional_tmp = AnalysisDimensional.new
              analysisdimensional_tmp.deserialize(i)
              @Analysis << analysisdimensional_tmp
            end
          end
          @GroupTriggerStatus = params['GroupTriggerStatus']
          @GroupTriggerCondition = params['GroupTriggerCondition']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @MonitorObjectType = params['MonitorObjectType']
          unless params['Classifications'].nil?
            @Classifications = []
            params['Classifications'].each do |i|
              alarmclassification_tmp = AlarmClassification.new
              alarmclassification_tmp.deserialize(i)
              @Classifications << alarmclassification_tmp
            end
          end
          @AlarmNoticeIds = params['AlarmNoticeIds']
          unless params['MonitorNotice'].nil?
            @MonitorNotice = MonitorNotice.new
            @MonitorNotice.deserialize(params['MonitorNotice'])
          end
        end
      end

      # ModifyAlarm返回参数结构体
      class ModifyAlarmResponse < TencentCloud::Common::AbstractModel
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

      # ModifyAlarmShield请求参数结构体
      class ModifyAlarmShieldRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 屏蔽规则ID。-通过[获取告警屏蔽配置规则](https://cloud.tencent.com/document/api/614/103650)获取屏蔽规则ID
        # @type TaskId: String
        # @param AlarmNoticeId: 通知渠道组id。-通过[获取告警屏蔽配置规则](https://cloud.tencent.com/document/api/614/103650)获取通知渠道组id
        # @type AlarmNoticeId: String
        # @param StartTime: 屏蔽开始时间，秒级(s)时间戳。
        # @type StartTime: Integer
        # @param EndTime: 屏蔽结束时间，秒级(s)时间戳。
        # @type EndTime: Integer
        # @param Type: 屏蔽类型。1：屏蔽所有通知，2：按照Rule参数屏蔽匹配规则的通知。
        # @type Type: Integer
        # @param Rule: 屏蔽规则，当Type为2时必填。规则填写方式详见[产品文档](https://cloud.tencent.com/document/product/614/103178#rule)。
        # @type Rule: String
        # @param Reason: 屏蔽原因。
        # @type Reason: String
        # @param Status: 规则状态。只有规则状态为生效中（status:1）时，才能将其修改为已失效（status:2）。
        # 枚举：0（未生效），1（生效中），2（已失效）
        # @type Status: Integer

        attr_accessor :TaskId, :AlarmNoticeId, :StartTime, :EndTime, :Type, :Rule, :Reason, :Status

        def initialize(taskid=nil, alarmnoticeid=nil, starttime=nil, endtime=nil, type=nil, rule=nil, reason=nil, status=nil)
          @TaskId = taskid
          @AlarmNoticeId = alarmnoticeid
          @StartTime = starttime
          @EndTime = endtime
          @Type = type
          @Rule = rule
          @Reason = reason
          @Status = status
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @AlarmNoticeId = params['AlarmNoticeId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Type = params['Type']
          @Rule = params['Rule']
          @Reason = params['Reason']
          @Status = params['Status']
        end
      end

      # ModifyAlarmShield返回参数结构体
      class ModifyAlarmShieldResponse < TencentCloud::Common::AbstractModel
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

      # ModifyApiKeyStatus请求参数结构体
      class ModifyApiKeyStatusRequest < TencentCloud::Common::AbstractModel
        # @param ApplicationId: <p>应用ID</p>
        # @type ApplicationId: String
        # @param ApiKeyId: <p>API Key ID</p>
        # @type ApiKeyId: String
        # @param Status: <p>目标状态：1启用，0禁用</p>
        # @type Status: Integer

        attr_accessor :ApplicationId, :ApiKeyId, :Status

        def initialize(applicationid=nil, apikeyid=nil, status=nil)
          @ApplicationId = applicationid
          @ApiKeyId = apikeyid
          @Status = status
        end

        def deserialize(params)
          @ApplicationId = params['ApplicationId']
          @ApiKeyId = params['ApiKeyId']
          @Status = params['Status']
        end
      end

      # ModifyApiKeyStatus返回参数结构体
      class ModifyApiKeyStatusResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCLSDeliverTask请求参数结构体
      class ModifyCLSDeliverTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param TaskName: <p>任务名称</p><p>参数格式：<code>^[a-zA-Z0-9_-]{1,64}$</code></p>
        # @type TaskName: String
        # @param SourceTopicConfig: <p>源主题信息</p>
        # @type SourceTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.SourceTopicConfig`
        # @param TargetTopicConfig: <p>目标主题信息</p>
        # @type TargetTopicConfig: :class:`Tencentcloud::Cls.v20201016.models.TargetTopicConfig`
        # @param DeliverRule: <p>投递规则</p>
        # @type DeliverRule: :class:`Tencentcloud::Cls.v20201016.models.DeliverRule`
        # @param Enable: <p>状态</p><p>枚举值：</p><ul><li>0： 运行</li><li>1： 暂停</li></ul>
        # @type Enable: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。</p><p>枚举值：</p><ul><li>1： 关闭</li><li>2： 开启</li></ul>
        # @type HasServicesLog: Integer
        # @param AppendFieldConfig: <p>日志附加信息配置</p>
        # @type AppendFieldConfig: :class:`Tencentcloud::Cls.v20201016.models.AppendFieldConfigInfo`

        attr_accessor :TaskId, :TaskName, :SourceTopicConfig, :TargetTopicConfig, :DeliverRule, :Enable, :HasServicesLog, :AppendFieldConfig

        def initialize(taskid=nil, taskname=nil, sourcetopicconfig=nil, targettopicconfig=nil, deliverrule=nil, enable=nil, hasserviceslog=nil, appendfieldconfig=nil)
          @TaskId = taskid
          @TaskName = taskname
          @SourceTopicConfig = sourcetopicconfig
          @TargetTopicConfig = targettopicconfig
          @DeliverRule = deliverrule
          @Enable = enable
          @HasServicesLog = hasserviceslog
          @AppendFieldConfig = appendfieldconfig
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          unless params['SourceTopicConfig'].nil?
            @SourceTopicConfig = SourceTopicConfig.new
            @SourceTopicConfig.deserialize(params['SourceTopicConfig'])
          end
          unless params['TargetTopicConfig'].nil?
            @TargetTopicConfig = TargetTopicConfig.new
            @TargetTopicConfig.deserialize(params['TargetTopicConfig'])
          end
          unless params['DeliverRule'].nil?
            @DeliverRule = DeliverRule.new
            @DeliverRule.deserialize(params['DeliverRule'])
          end
          @Enable = params['Enable']
          @HasServicesLog = params['HasServicesLog']
          unless params['AppendFieldConfig'].nil?
            @AppendFieldConfig = AppendFieldConfigInfo.new
            @AppendFieldConfig.deserialize(params['AppendFieldConfig'])
          end
        end
      end

      # ModifyCLSDeliverTask返回参数结构体
      class ModifyCLSDeliverTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCloudProductLogCollection请求参数结构体
      class ModifyCloudProductLogCollectionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param AssumerName: <p>云产品标识，支持枚举：CDS、CWP、CDB、TDSQL-C、MongoDB、TDStore、DCDB、MariaDB、PostgreSQL、BH、APIS</p>
        # @type AssumerName: String
        # @param LogType: <p>日志类型，支持枚举：CDS-AUDIT、CDS-RISK、CDB-AUDIT、TDSQL-C-AUDIT、MongoDB-AUDIT、MongoDB-SlowLog、MongoDB-ErrorLog、TDMYSQL-SLOW、DCDB-AUDIT、DCDB-SLOW、DCDB-ERROR、MariaDB-AUDIT、MariaDB-SLOW、MariaDB-ERROR、PostgreSQL-SLOW、PostgreSQL-ERROR、PostgreSQL-AUDIT、BH-FILELOG、BH-COMMANDLOG、APIS-ACCESS</p>
        # @type LogType: String
        # @param CloudProductRegion: <p>云产品地域。 不同日志类型(LogType)地域入參格式存在差异， 请参考如下示例：</p><ul><li>CDS所有日志类型：ap-guangzhou</li><li>CDB-AUDIT: gz</li><li>TDSQL-C-AUDIT: gz</li><li>MongoDB-AUDIT: gz</li><li>MongoDB-SlowLog：ap-guangzhou</li><li>MongoDB-ErrorLog：ap-guangzhou</li><li>TDMYSQL-SLOW：gz</li><li>DCDB所有日志类型：gz</li><li>MariaDB所有日志类型：gz</li><li>PostgreSQL所有日志类型：gz</li><li>BH所有日志类型：overseas-polaris(中国香港地区和其他)/fsi-polaris(金融区)/general-polaris(普通区)/intl-sg-prod(国际站)</li><li>APIS所有日志类型：gz</li></ul>
        # @type CloudProductRegion: String
        # @param Extend: <p>日志配置拓展信息， 一般用于存储额外的日志投递配置</p>
        # @type Extend: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的logset和topic。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array

        attr_accessor :InstanceId, :AssumerName, :LogType, :CloudProductRegion, :Extend, :Tags

        def initialize(instanceid=nil, assumername=nil, logtype=nil, cloudproductregion=nil, extend=nil, tags=nil)
          @InstanceId = instanceid
          @AssumerName = assumername
          @LogType = logtype
          @CloudProductRegion = cloudproductregion
          @Extend = extend
          @Tags = tags
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @AssumerName = params['AssumerName']
          @LogType = params['LogType']
          @CloudProductRegion = params['CloudProductRegion']
          @Extend = params['Extend']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyCloudProductLogCollection返回参数结构体
      class ModifyCloudProductLogCollectionResponse < TencentCloud::Common::AbstractModel
        # @param Message: <p>额外信息。如修改topic、logset标签失败。</p>
        # @type Message: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Message, :RequestId

        def initialize(message=nil, requestid=nil)
          @Message = message
          @RequestId = requestid
        end

        def deserialize(params)
          @Message = params['Message']
          @RequestId = params['RequestId']
        end
      end

      # ModifyConfigExtra请求参数结构体
      class ModifyConfigExtraRequest < TencentCloud::Common::AbstractModel
        # @param ConfigExtraId: 采集配置扩展信息id
        # - 通过[获取特殊采集配置](https://cloud.tencent.com/document/api/614/71164)获取采集配置扩展信息id。
        # @type ConfigExtraId: String
        # @param Name: 采集配置规程名称，最长63个字符，只能包含小写字符、数字及分隔符（“-”），且必须以小写字符开头，数字或小写字符结尾
        # @type Name: String
        # @param TopicId: 日志主题id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param HostFile: 自建k8s-节点文件配置信息,包括文件路径、名称及元数据相关信息。

        # - 详情参考  [HostFileInfo](https://cloud.tencent.com/document/api/614/56471#HostFileInfo) 文档。
        # @type HostFile: :class:`Tencentcloud::Cls.v20201016.models.HostFileInfo`
        # @param ContainerFile: 采集配置标记。
        # - 目前只支持label_k8s，用于标记自建k8s集群使用的采集配置
        # - 详情参考 [ ContainerFileInfo](https://cloud.tencent.com/document/api/614/56471#ContainerFileInfo) 文档
        # @type ContainerFile: :class:`Tencentcloud::Cls.v20201016.models.ContainerFileInfo`
        # @param ContainerStdout: 自建 Kubernetes 容器标准输出配置。不传此对象则保留原配置；传入时整体替换，须同时提供需要保留的容器选择条件。详见 [ContainerStdoutInfo](https://cloud.tencent.com/document/api/614/56471#ContainerStdoutInfo)。
        # @type ContainerStdout: :class:`Tencentcloud::Cls.v20201016.models.ContainerStdoutInfo`
        # @param LogType: 采集的日志类型，默认为minimalist_log。支持以下类型：
        # - json_log代表：JSON-文件日志（详见[使用 JSON 提取模式采集日志](https://cloud.tencent.com/document/product/614/17419)）；
        # - delimiter_log代表：分隔符-文件日志（详见[使用分隔符提取模式采集日志](https://cloud.tencent.com/document/product/614/17420)）；
        # - minimalist_log代表：单行全文-文件日志（详见[使用单行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17421)）；
        # - fullregex_log代表：单行完全正则-文件日志（详见[使用单行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52365)）；
        # - multiline_log代表：多行全文-文件日志（详见[使用多行全文提取模式采集日志](https://cloud.tencent.com/document/product/614/17422)）；
        # - multiline_fullregex_log代表：多行完全正则-文件日志（详见[使用多行-完全正则提取模式采集日志](https://cloud.tencent.com/document/product/614/52366)）；
        # - user_define_log代表：组合解析（适用于多格式嵌套的日志，详见[使用组合解析提取模式采集日志](https://cloud.tencent.com/document/product/614/61310)）。
        # @type LogType: String
        # @param LogFormat: 日志格式化方式，用于容器采集场景。
        # - stdout-docker-json：用于docker容器采集场景
        # - stdout-containerd：用于containerd容器采集场景
        # @type LogFormat: String
        # @param ExtractRule: 日志提取规则。不传则保留原规则；传入时整体替换，包括其中的 AdvanceFilterRules。要清除高级过滤，可在新的提取规则中省略 AdvanceFilterRules 或传入空数组；请保留当前日志类型要求的其他提取字段。未同时传入 LogType 时，按配置已有的日志类型校验。
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: 采集黑名单路径列表
        # @type ExcludePaths: Array
        # @param UserDefineRule: 组合解析采集规则，用于复杂场景下的日志采集。
        # - 取值参考：[使用组合解析提取模式采集日志
        # ](https://cloud.tencent.com/document/product/614/61310)
        # @type UserDefineRule: String
        # @param Type: 容器场景，日志采集输入类型，支持以下三种类型
        # - container_stdout 标准输出
        # - container_file 容器文件
        # - host_file 主机节点文件
        # @type Type: String
        # @param GroupId: 机器组ID
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/api/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param ConfigFlag: 自建采集配置标
        # @type ConfigFlag: String
        # @param LogsetId: 日志集ID
        # - 通过[获取日志集列表](https://cloud.tencent.com/document/api/614/58624)获取日志集Id。
        # @type LogsetId: String
        # @param LogsetName: 日志集名称
        # - 通过[获取日志集列表](https://cloud.tencent.com/document/api/614/58624)获取日志集名称。
        # @type LogsetName: String
        # @param TopicName: 日志主题名称
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题名称。
        # @type TopicName: String
        # @param AdvancedConfig: 高级采集配置。 Json字符串， Key/Value定义为如下：
        # - ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时
        # - ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数
        # - ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false
        # - ClsAgentDefault(自定义默认值，无特殊含义，用于清空其他选项)，建议取值0
        # @type AdvancedConfig: String

        attr_accessor :ConfigExtraId, :Name, :TopicId, :HostFile, :ContainerFile, :ContainerStdout, :LogType, :LogFormat, :ExtractRule, :ExcludePaths, :UserDefineRule, :Type, :GroupId, :ConfigFlag, :LogsetId, :LogsetName, :TopicName, :AdvancedConfig
        extend Gem::Deprecate
        deprecate :LogFormat, :none, 2026, 12
        deprecate :LogFormat=, :none, 2026, 12

        def initialize(configextraid=nil, name=nil, topicid=nil, hostfile=nil, containerfile=nil, containerstdout=nil, logtype=nil, logformat=nil, extractrule=nil, excludepaths=nil, userdefinerule=nil, type=nil, groupid=nil, configflag=nil, logsetid=nil, logsetname=nil, topicname=nil, advancedconfig=nil)
          @ConfigExtraId = configextraid
          @Name = name
          @TopicId = topicid
          @HostFile = hostfile
          @ContainerFile = containerfile
          @ContainerStdout = containerstdout
          @LogType = logtype
          @LogFormat = logformat
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @UserDefineRule = userdefinerule
          @Type = type
          @GroupId = groupid
          @ConfigFlag = configflag
          @LogsetId = logsetid
          @LogsetName = logsetname
          @TopicName = topicname
          @AdvancedConfig = advancedconfig
        end

        def deserialize(params)
          @ConfigExtraId = params['ConfigExtraId']
          @Name = params['Name']
          @TopicId = params['TopicId']
          unless params['HostFile'].nil?
            @HostFile = HostFileInfo.new
            @HostFile.deserialize(params['HostFile'])
          end
          unless params['ContainerFile'].nil?
            @ContainerFile = ContainerFileInfo.new
            @ContainerFile.deserialize(params['ContainerFile'])
          end
          unless params['ContainerStdout'].nil?
            @ContainerStdout = ContainerStdoutInfo.new
            @ContainerStdout.deserialize(params['ContainerStdout'])
          end
          @LogType = params['LogType']
          @LogFormat = params['LogFormat']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @UserDefineRule = params['UserDefineRule']
          @Type = params['Type']
          @GroupId = params['GroupId']
          @ConfigFlag = params['ConfigFlag']
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @TopicName = params['TopicName']
          @AdvancedConfig = params['AdvancedConfig']
        end
      end

      # ModifyConfigExtra返回参数结构体
      class ModifyConfigExtraResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConfig请求参数结构体
      class ModifyConfigRequest < TencentCloud::Common::AbstractModel
        # @param ConfigId: <p>采集规则配置ID，通过<a href="https://cloud.tencent.com/document/product/614/58616">获取采集规则配置</a>返回信息获取。</p>
        # @type ConfigId: String
        # @param Name: <p>采集规则配置名称</p><ul><li>不能包含特殊字符｜</li><li>长度不能超过255字符，超过会被截断</li></ul>
        # @type Name: String
        # @param Path: <p>日志采集路径，包含文件名</p>
        # @type Path: String
        # @param LogType: <p>采集的日志类型。支持以下类型：</p><ul><li>json_log代表：JSON-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17419">使用 JSON 提取模式采集日志</a>）；</li><li>delimiter_log代表：分隔符-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17420">使用分隔符提取模式采集日志</a>）；</li><li>minimalist_log代表：单行全文-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17421">使用单行全文提取模式采集日志</a>）；</li><li>fullregex_log代表：单行完全正则-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/52365">使用单行-完全正则提取模式采集日志</a>）；</li><li>multiline_log代表：多行全文-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/17422">使用多行全文提取模式采集日志</a>）；</li><li>multiline_fullregex_log代表：多行完全正则-文件日志（详见<a href="https://cloud.tencent.com/document/product/614/52366">使用多行-完全正则提取模式采集日志</a>）；</li><li>user_define_log代表：组合解析（适用于多格式嵌套的日志，详见<a href="https://cloud.tencent.com/document/product/614/61310">使用组合解析提取模式采集日志</a>）；</li><li>service_syslog代表：syslog 采集（详见<a href="https://cloud.tencent.com/document/product/614/81454">采集 Syslog</a>）；</li><li>windows_event_log代表：Windows事件日志（详见<a href="https://cloud.tencent.com/document/product/614/96678">采集 Windows 事件日志</a>）。</li><li>journal_log代表：journal日志采集</li></ul>
        # @type LogType: String
        # @param ExtractRule: <p>提取规则，如果设置了ExtractRule，则必须设置LogType</p>
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param ExcludePaths: <p>采集黑名单路径列表</p>
        # @type ExcludePaths: Array
        # @param Output: <p>采集配置关联的日志主题（TopicId）</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type Output: String
        # @param UserDefineRule: <p>用户自定义解析字符串，Json格式序列化的字符串。</p>
        # @type UserDefineRule: String
        # @param AdvancedConfig: <p>高级采集配置。 Json字符串， Key/Value定义为如下：</p><ul><li>ClsAgentFileTimeout(超时属性), 取值范围: 大于等于0的整数， 0为不超时</li><li>ClsAgentMaxDepth(最大目录深度)，取值范围: 大于等于0的整数</li><li>ClsAgentParseFailMerge(合并解析失败日志)，取值范围: true或false<br>样例：<br><code>{\&quot;ClsAgentFileTimeout\&quot;:0,\&quot;ClsAgentMaxDepth\&quot;:10,\&quot;ClsAgentParseFailMerge\&quot;:true}</code></li></ul>
        # @type AdvancedConfig: String
        # @param InputType: <p>日志输入类型（<span style="color:red; font-weight:bold">注：windows场景必填且仅支持file和windows_event类型</span>）</p><ul><li>file: 文件类型采集</li><li>windows_event：windows事件采集</li><li>syslog：系统日志采集</li></ul>
        # @type InputType: String

        attr_accessor :ConfigId, :Name, :Path, :LogType, :ExtractRule, :ExcludePaths, :Output, :UserDefineRule, :AdvancedConfig, :InputType

        def initialize(configid=nil, name=nil, path=nil, logtype=nil, extractrule=nil, excludepaths=nil, output=nil, userdefinerule=nil, advancedconfig=nil, inputtype=nil)
          @ConfigId = configid
          @Name = name
          @Path = path
          @LogType = logtype
          @ExtractRule = extractrule
          @ExcludePaths = excludepaths
          @Output = output
          @UserDefineRule = userdefinerule
          @AdvancedConfig = advancedconfig
          @InputType = inputtype
        end

        def deserialize(params)
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @Path = params['Path']
          @LogType = params['LogType']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          unless params['ExcludePaths'].nil?
            @ExcludePaths = []
            params['ExcludePaths'].each do |i|
              excludepathinfo_tmp = ExcludePathInfo.new
              excludepathinfo_tmp.deserialize(i)
              @ExcludePaths << excludepathinfo_tmp
            end
          end
          @Output = params['Output']
          @UserDefineRule = params['UserDefineRule']
          @AdvancedConfig = params['AdvancedConfig']
          @InputType = params['InputType']
        end
      end

      # ModifyConfig返回参数结构体
      class ModifyConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConsole请求参数结构体
      class ModifyConsoleRequest < TencentCloud::Common::AbstractModel
        # @param ConsoleId: <p>DataSight控制台ConsoleId</p>
        # @type ConsoleId: String
        # @param AccessMode: <p>访问方式：public - 公网，internal - 内网</p>
        # @type AccessMode: Array
        # @param LoginMode: <p>登录方式</p><p>枚举值：</p><ul><li>0： 账号密码鉴权</li><li>1： 匿名登录</li><li>2： 第三方认证登录</li></ul>
        # @type LoginMode: Integer
        # @param DomainPrefix: <p>自定义域名前缀</p>
        # @type DomainPrefix: String
        # @param Accounts: <p>用户账号信息</p><p>“账号密码鉴权”登录方式必传。<br>如果SecretId、SecretKey、RoleArn都不传，表示不修改这部分鉴权信息。</p>
        # @type Accounts: Array
        # @param AnonymousLogin: <p>匿名登录账号信息</p><p>“匿名登录”登录方式必传。<br>如果SecretId、SecretKey、RoleArn都不传，表示不修改这部分鉴权信息。</p>
        # @type AnonymousLogin: :class:`Tencentcloud::Cls.v20201016.models.AnonymousLoginInfo`
        # @param IntranetType: <p>内网类型，默认为0</p>
        # @type IntranetType: Integer
        # @param IntranetRegion: <p>内网地域</p>
        # @type IntranetRegion: String
        # @param VpcId: <p>内网私有网络VpcId</p>
        # @type VpcId: String
        # @param SubnetId: <p>内网子网SubnetId</p>
        # @type SubnetId: String
        # @param AuthRoles: <p>Auth用户角色信息</p><p>“第三方认证登录”登录方式必传。<br>如果SecretId、SecretKey、RoleArn都不传，表示不修改这部分鉴权信息。</p>
        # @type AuthRoles: Array
        # @param HideParams: <p>自定义隐藏参数</p>
        # @type HideParams: Array
        # @param AccessControlRules: <p>访问控制规则</p><p>“第三方认证登录”登录方式必传 AccessMode: internal &amp;&amp; Action: ACCEPT 规则</p>
        # @type AccessControlRules: Array
        # @param Remarks: <p>备注</p>
        # @type Remarks: String
        # @param Menus: <p>自定义显示菜单</p>
        # @type Menus: Array

        attr_accessor :ConsoleId, :AccessMode, :LoginMode, :DomainPrefix, :Accounts, :AnonymousLogin, :IntranetType, :IntranetRegion, :VpcId, :SubnetId, :AuthRoles, :HideParams, :AccessControlRules, :Remarks, :Menus

        def initialize(consoleid=nil, accessmode=nil, loginmode=nil, domainprefix=nil, accounts=nil, anonymouslogin=nil, intranettype=nil, intranetregion=nil, vpcid=nil, subnetid=nil, authroles=nil, hideparams=nil, accesscontrolrules=nil, remarks=nil, menus=nil)
          @ConsoleId = consoleid
          @AccessMode = accessmode
          @LoginMode = loginmode
          @DomainPrefix = domainprefix
          @Accounts = accounts
          @AnonymousLogin = anonymouslogin
          @IntranetType = intranettype
          @IntranetRegion = intranetregion
          @VpcId = vpcid
          @SubnetId = subnetid
          @AuthRoles = authroles
          @HideParams = hideparams
          @AccessControlRules = accesscontrolrules
          @Remarks = remarks
          @Menus = menus
        end

        def deserialize(params)
          @ConsoleId = params['ConsoleId']
          @AccessMode = params['AccessMode']
          @LoginMode = params['LoginMode']
          @DomainPrefix = params['DomainPrefix']
          unless params['Accounts'].nil?
            @Accounts = []
            params['Accounts'].each do |i|
              consoleaccount_tmp = ConsoleAccount.new
              consoleaccount_tmp.deserialize(i)
              @Accounts << consoleaccount_tmp
            end
          end
          unless params['AnonymousLogin'].nil?
            @AnonymousLogin = AnonymousLoginInfo.new
            @AnonymousLogin.deserialize(params['AnonymousLogin'])
          end
          @IntranetType = params['IntranetType']
          @IntranetRegion = params['IntranetRegion']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          unless params['AuthRoles'].nil?
            @AuthRoles = []
            params['AuthRoles'].each do |i|
              authroleinfo_tmp = AuthRoleInfo.new
              authroleinfo_tmp.deserialize(i)
              @AuthRoles << authroleinfo_tmp
            end
          end
          @HideParams = params['HideParams']
          unless params['AccessControlRules'].nil?
            @AccessControlRules = []
            params['AccessControlRules'].each do |i|
              accesscontrolrule_tmp = AccessControlRule.new
              accesscontrolrule_tmp.deserialize(i)
              @AccessControlRules << accesscontrolrule_tmp
            end
          end
          @Remarks = params['Remarks']
          @Menus = params['Menus']
        end
      end

      # ModifyConsole返回参数结构体
      class ModifyConsoleResponse < TencentCloud::Common::AbstractModel
        # @param ConsoleId: <p>DataSight控制台Id</p>
        # @type ConsoleId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsoleId, :RequestId

        def initialize(consoleid=nil, requestid=nil)
          @ConsoleId = consoleid
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsoleId = params['ConsoleId']
          @RequestId = params['RequestId']
        end
      end

      # ModifyConsoleSharing请求参数结构体
      class ModifyConsoleSharingRequest < TencentCloud::Common::AbstractModel
        # @param SharingId: 免密分享Id。
        # - 通过 [获取免密分享列表](https://cloud.tencent.com/document/product/614/109798) 获取免密分享Id。
        # - 通过 [创建免密分享](https://cloud.tencent.com/document/product/614/109800) 获取免密分享Id。
        # @type SharingId: String
        # @param DurationMilliseconds: 指定分享链接有效期，单位：毫秒，最长可设定有效期为30天
        # @type DurationMilliseconds: Integer

        attr_accessor :SharingId, :DurationMilliseconds

        def initialize(sharingid=nil, durationmilliseconds=nil)
          @SharingId = sharingid
          @DurationMilliseconds = durationmilliseconds
        end

        def deserialize(params)
          @SharingId = params['SharingId']
          @DurationMilliseconds = params['DurationMilliseconds']
        end
      end

      # ModifyConsoleSharing返回参数结构体
      class ModifyConsoleSharingResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConsumerGroup请求参数结构体
      class ModifyConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 更新的目标消费者组标识
        # @type ConsumerGroup: String
        # @param Timeout: 消费者心跳超时时间（秒）
        # @type Timeout: Integer
        # @param Topics: 更新的消费者组包含的日志主题列表
        # @type Topics: Array
        # @param LogsetId: 日志集Id（日志主题所属的日志集）
        # @type LogsetId: String

        attr_accessor :ConsumerGroup, :Timeout, :Topics, :LogsetId

        def initialize(consumergroup=nil, timeout=nil, topics=nil, logsetid=nil)
          @ConsumerGroup = consumergroup
          @Timeout = timeout
          @Topics = topics
          @LogsetId = logsetid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @Timeout = params['Timeout']
          @Topics = params['Topics']
          @LogsetId = params['LogsetId']
        end
      end

      # ModifyConsumerGroup返回参数结构体
      class ModifyConsumerGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyConsumer请求参数结构体
      class ModifyConsumerRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>投递任务绑定的日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Effective: <p>投递任务是否生效，默认不生效</p>
        # @type Effective: Boolean
        # @param NeedContent: <p>是否投递日志的元数据信息，默认为 true。<br>当NeedContent为true时：字段Content有效。<br>当NeedContent为false时：字段Content无效。</p>
        # @type NeedContent: Boolean
        # @param Content: <p>如果需要投递元数据信息，元数据信息的描述</p>
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ConsumerContent`
        # @param Ckafka: <p>CKafka的描述</p>
        # @type Ckafka: :class:`Tencentcloud::Cls.v20201016.models.Ckafka`
        # @param Compression: <p>投递时压缩方式，取值0，2，3。[0：NONE；2：SNAPPY；3：LZ4]</p>
        # @type Compression: Integer
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param AdvancedConfig: <p>高级配置</p>
        # @type AdvancedConfig: :class:`Tencentcloud::Cls.v20201016.models.AdvancedConsumerConfiguration`
        # @param DSLFilter: <p>日志预过滤-数据写入 ckafka 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :Effective, :NeedContent, :Content, :Ckafka, :Compression, :RoleArn, :ExternalId, :AdvancedConfig, :DSLFilter

        def initialize(topicid=nil, effective=nil, needcontent=nil, content=nil, ckafka=nil, compression=nil, rolearn=nil, externalid=nil, advancedconfig=nil, dslfilter=nil)
          @TopicId = topicid
          @Effective = effective
          @NeedContent = needcontent
          @Content = content
          @Ckafka = ckafka
          @Compression = compression
          @RoleArn = rolearn
          @ExternalId = externalid
          @AdvancedConfig = advancedconfig
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Effective = params['Effective']
          @NeedContent = params['NeedContent']
          unless params['Content'].nil?
            @Content = ConsumerContent.new
            @Content.deserialize(params['Content'])
          end
          unless params['Ckafka'].nil?
            @Ckafka = Ckafka.new
            @Ckafka.deserialize(params['Ckafka'])
          end
          @Compression = params['Compression']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          unless params['AdvancedConfig'].nil?
            @AdvancedConfig = AdvancedConsumerConfiguration.new
            @AdvancedConfig.deserialize(params['AdvancedConfig'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # ModifyConsumer返回参数结构体
      class ModifyConsumerResponse < TencentCloud::Common::AbstractModel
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

      # ModifyCosRecharge请求参数结构体
      class ModifyCosRechargeRequest < TencentCloud::Common::AbstractModel
        # @param Id: COS导入配置Id。

        # - 通过[获取cos导入配置](https://cloud.tencent.com/document/product/614/88099)接口获取COS导入配置Id。
        # @type Id: String
        # @param TopicId: 日志主题Id。

        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Name: COS导入任务名称,最大支持128个字节。
        # @type Name: String
        # @param Enable: 任务状态   0： 停用 ， 1：启用
        # @type Enable: Integer
        # @param Bucket: COS存储桶，详见产品支持的[存储桶命名规范](https://cloud.tencent.com/document/product/436/13312)。

        # - 通过[GET Service（List Buckets）](https://cloud.tencent.com/document/product/436/8291)获取COS存储桶。
        # @type Bucket: String
        # @param BucketRegion: COS存储桶所在地域，详见产品支持的[地域列表](https://cloud.tencent.com/document/product/436/6224)。
        # @type BucketRegion: String
        # @param Prefix: COS文件所在文件夹的前缀。为空串时投递存储桶下所有的文件。
        # @type Prefix: String
        # @param LogType: 采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文； 默认为minimalist_log
        # @type LogType: String
        # @param Compress: 解析格式。supported: "", "gzip", "lzop", "snappy"。空串表示不压缩。
        # @type Compress: String
        # @param ExtractRuleInfo: 提取规则，如果设置了ExtractRule，则必须设置LogType
        # @type ExtractRuleInfo: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param TaskType: COS导入任务类型。1：一次性导入任务；2：持续性导入任务。
        # @type TaskType: Integer
        # @param Metadata: 元数据。支持 bucket，object。
        # @type Metadata: Array

        attr_accessor :Id, :TopicId, :Name, :Enable, :Bucket, :BucketRegion, :Prefix, :LogType, :Compress, :ExtractRuleInfo, :TaskType, :Metadata

        def initialize(id=nil, topicid=nil, name=nil, enable=nil, bucket=nil, bucketregion=nil, prefix=nil, logtype=nil, compress=nil, extractruleinfo=nil, tasktype=nil, metadata=nil)
          @Id = id
          @TopicId = topicid
          @Name = name
          @Enable = enable
          @Bucket = bucket
          @BucketRegion = bucketregion
          @Prefix = prefix
          @LogType = logtype
          @Compress = compress
          @ExtractRuleInfo = extractruleinfo
          @TaskType = tasktype
          @Metadata = metadata
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Enable = params['Enable']
          @Bucket = params['Bucket']
          @BucketRegion = params['BucketRegion']
          @Prefix = params['Prefix']
          @LogType = params['LogType']
          @Compress = params['Compress']
          unless params['ExtractRuleInfo'].nil?
            @ExtractRuleInfo = ExtractRuleInfo.new
            @ExtractRuleInfo.deserialize(params['ExtractRuleInfo'])
          end
          @TaskType = params['TaskType']
          @Metadata = params['Metadata']
        end
      end

      # ModifyCosRecharge返回参数结构体
      class ModifyCosRechargeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDashboard请求参数结构体
      class ModifyDashboardRequest < TencentCloud::Common::AbstractModel
        # @param DashboardId: 仪表盘id。通过 [获取仪表盘](https://cloud.tencent.com/document/api/614/95636)接口获取DashboardId。
        # @type DashboardId: String
        # @param DashboardName: 仪表盘名称
        # @type DashboardName: String
        # @param Data: 仪表盘配置数据
        # @type Data: String
        # @param Tags: 标签描述列表，通过指定该参数可以同时绑定标签到相应的日志主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。
        # @type Tags: Array

        attr_accessor :DashboardId, :DashboardName, :Data, :Tags

        def initialize(dashboardid=nil, dashboardname=nil, data=nil, tags=nil)
          @DashboardId = dashboardid
          @DashboardName = dashboardname
          @Data = data
          @Tags = tags
        end

        def deserialize(params)
          @DashboardId = params['DashboardId']
          @DashboardName = params['DashboardName']
          @Data = params['Data']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyDashboard返回参数结构体
      class ModifyDashboardResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDashboardSubscribe请求参数结构体
      class ModifyDashboardSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param Id: 仪表盘订阅id。通过 [获取仪表盘订阅列表](https://cloud.tencent.com/document/api/614/105779)接口获取Id。
        # @type Id: Integer
        # @param DashboardId: 仪表盘id。通过 [获取仪表盘](https://cloud.tencent.com/document/api/614/95636)接口获取DashboardId。
        # @type DashboardId: String
        # @param Name: 仪表盘订阅名称。最大支持128个字符，且不支持'|'字符。
        # @type Name: String
        # @param Cron: 订阅时间cron表达式，格式为：{秒数} {分钟} {小时} {日期} {月份} {星期}；（有效数据为：{分钟} {小时} {日期} {月份} {星期}）。
        # @type Cron: String
        # @param SubscribeData: 仪表盘订阅数据。
        # @type SubscribeData: :class:`Tencentcloud::Cls.v20201016.models.DashboardSubscribeData`

        attr_accessor :Id, :DashboardId, :Name, :Cron, :SubscribeData

        def initialize(id=nil, dashboardid=nil, name=nil, cron=nil, subscribedata=nil)
          @Id = id
          @DashboardId = dashboardid
          @Name = name
          @Cron = cron
          @SubscribeData = subscribedata
        end

        def deserialize(params)
          @Id = params['Id']
          @DashboardId = params['DashboardId']
          @Name = params['Name']
          @Cron = params['Cron']
          unless params['SubscribeData'].nil?
            @SubscribeData = DashboardSubscribeData.new
            @SubscribeData.deserialize(params['SubscribeData'])
          end
        end
      end

      # ModifyDashboardSubscribe返回参数结构体
      class ModifyDashboardSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDataTransform请求参数结构体
      class ModifyDataTransformRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 数据加工任务ID
        # - 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务Id。
        # @type TaskId: String
        # @param Name: 加工任务名称
        # - 通过[获取数据加工任务列表基本信息](https://cloud.tencent.com/document/product/614/72182)获取数据加工任务名称。

        # 名称限制
        # - 不能为空字符串
        # - 不能包含字符'|'
        # - 最长 255 个字符
        # @type Name: String
        # @param EtlContent: 加工语句。 当FuncType为2时，EtlContent必须使用[log_auto_output](https://cloud.tencent.com/document/product/614/70733#b3c58797-4825-4807-bef4-68106e25024f)

        # 其他参考文档：

        # - [创建加工任务](https://cloud.tencent.com/document/product/614/63940)
        # -  [函数总览](https://cloud.tencent.com/document/product/614/70395)
        # @type EtlContent: String
        # @param EnableFlag: 任务启动状态. 默认为1，开启,  2关闭
        # @type EnableFlag: Integer
        # @param DstResources: 加工任务目的topic_id以及别名
        # @type DstResources: Array
        # @param BackupGiveUpData: 超限之后是否丢弃日志数据
        # @type BackupGiveUpData: Boolean
        # @param HasServicesLog: 是否开启投递服务日志。1关闭，2开启
        # @type HasServicesLog: Integer
        # @param KeepFailureLog: 保留失败日志状态。 1:不保留，2:保留
        # @type KeepFailureLog: Integer
        # @param FailureLogKey: 失败日志的字段名称
        # @type FailureLogKey: String
        # @param DataTransformSqlDataSources: 外部数据源信息
        # @type DataTransformSqlDataSources: Array
        # @param EnvInfos: 设置的环境变量
        # @type EnvInfos: Array

        attr_accessor :TaskId, :Name, :EtlContent, :EnableFlag, :DstResources, :BackupGiveUpData, :HasServicesLog, :KeepFailureLog, :FailureLogKey, :DataTransformSqlDataSources, :EnvInfos

        def initialize(taskid=nil, name=nil, etlcontent=nil, enableflag=nil, dstresources=nil, backupgiveupdata=nil, hasserviceslog=nil, keepfailurelog=nil, failurelogkey=nil, datatransformsqldatasources=nil, envinfos=nil)
          @TaskId = taskid
          @Name = name
          @EtlContent = etlcontent
          @EnableFlag = enableflag
          @DstResources = dstresources
          @BackupGiveUpData = backupgiveupdata
          @HasServicesLog = hasserviceslog
          @KeepFailureLog = keepfailurelog
          @FailureLogKey = failurelogkey
          @DataTransformSqlDataSources = datatransformsqldatasources
          @EnvInfos = envinfos
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Name = params['Name']
          @EtlContent = params['EtlContent']
          @EnableFlag = params['EnableFlag']
          unless params['DstResources'].nil?
            @DstResources = []
            params['DstResources'].each do |i|
              datatransformresouceinfo_tmp = DataTransformResouceInfo.new
              datatransformresouceinfo_tmp.deserialize(i)
              @DstResources << datatransformresouceinfo_tmp
            end
          end
          @BackupGiveUpData = params['BackupGiveUpData']
          @HasServicesLog = params['HasServicesLog']
          @KeepFailureLog = params['KeepFailureLog']
          @FailureLogKey = params['FailureLogKey']
          unless params['DataTransformSqlDataSources'].nil?
            @DataTransformSqlDataSources = []
            params['DataTransformSqlDataSources'].each do |i|
              datatransformsqldatasource_tmp = DataTransformSqlDataSource.new
              datatransformsqldatasource_tmp.deserialize(i)
              @DataTransformSqlDataSources << datatransformsqldatasource_tmp
            end
          end
          unless params['EnvInfos'].nil?
            @EnvInfos = []
            params['EnvInfos'].each do |i|
              envinfo_tmp = EnvInfo.new
              envinfo_tmp.deserialize(i)
              @EnvInfos << envinfo_tmp
            end
          end
        end
      end

      # ModifyDataTransform返回参数结构体
      class ModifyDataTransformResponse < TencentCloud::Common::AbstractModel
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

      # ModifyDlcDeliver请求参数结构体
      class ModifyDlcDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param TaskId: <p>任务id。</p>
        # @type TaskId: String
        # @param Name: <p>名称：长度不超过64字符，以字母开头，接受0-9,a-z,A-Z, _,-,中文字符。</p>
        # @type Name: String
        # @param DeliverType: <p>投递类型。0:批投递,1:实时投递</p>
        # @type DeliverType: Integer
        # @param StartTime: <p>投递时间范围的开始时间</p>
        # @type StartTime: Integer
        # @param EndTime: <p>投递时间范围的结束时间。 如果为空，则表示不限时</p>
        # @type EndTime: Integer
        # @param MaxSize: <p>投递文件大小,单位MB。 DeliverType=0时必填，范围 5&lt;= MaxSize &lt;= 256。</p>
        # @type MaxSize: Integer
        # @param Interval: <p>投递间隔，单位秒。 DeliverType=0时必填，范围 300&lt;= Interval &lt;=900。</p>
        # @type Interval: Integer
        # @param DlcInfo: <p>dlc配置信息</p>
        # @type DlcInfo: :class:`Tencentcloud::Cls.v20201016.models.DlcInfo`
        # @param HasServicesLog: <p>是否开启投递服务日志。1关闭，2开启。默认开启</p>
        # @type HasServicesLog: Integer
        # @param Status: <p>任务状态。</p><p>枚举值：</p><ul><li>1： 运行</li><li>2： 停止</li></ul>
        # @type Status: Integer
        # @param AutoCreateField: <p>自动创建dlc字段</p><p>默认值：false</p><p>当您的日志中有新增字段时，系统自动将其投递至DLC</p>
        # @type AutoCreateField: Boolean
        # @param DlcFailHandle: <p>将投递失败的日志存储至DLC表</p>
        # @type DlcFailHandle: :class:`Tencentcloud::Cls.v20201016.models.DlcFailHandle`
        # @param DSLFilter: <p>日志预过滤-数据写入 Splunk 的原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :TopicId, :TaskId, :Name, :DeliverType, :StartTime, :EndTime, :MaxSize, :Interval, :DlcInfo, :HasServicesLog, :Status, :AutoCreateField, :DlcFailHandle, :DSLFilter

        def initialize(topicid=nil, taskid=nil, name=nil, delivertype=nil, starttime=nil, endtime=nil, maxsize=nil, interval=nil, dlcinfo=nil, hasserviceslog=nil, status=nil, autocreatefield=nil, dlcfailhandle=nil, dslfilter=nil)
          @TopicId = topicid
          @TaskId = taskid
          @Name = name
          @DeliverType = delivertype
          @StartTime = starttime
          @EndTime = endtime
          @MaxSize = maxsize
          @Interval = interval
          @DlcInfo = dlcinfo
          @HasServicesLog = hasserviceslog
          @Status = status
          @AutoCreateField = autocreatefield
          @DlcFailHandle = dlcfailhandle
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TaskId = params['TaskId']
          @Name = params['Name']
          @DeliverType = params['DeliverType']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @MaxSize = params['MaxSize']
          @Interval = params['Interval']
          unless params['DlcInfo'].nil?
            @DlcInfo = DlcInfo.new
            @DlcInfo.deserialize(params['DlcInfo'])
          end
          @HasServicesLog = params['HasServicesLog']
          @Status = params['Status']
          @AutoCreateField = params['AutoCreateField']
          unless params['DlcFailHandle'].nil?
            @DlcFailHandle = DlcFailHandle.new
            @DlcFailHandle.deserialize(params['DlcFailHandle'])
          end
          @DSLFilter = params['DSLFilter']
        end
      end

      # ModifyDlcDeliver返回参数结构体
      class ModifyDlcDeliverResponse < TencentCloud::Common::AbstractModel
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

      # ModifyEsRecharge请求参数结构体
      class ModifyEsRechargeRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 导入任务id。
        # @type TaskId: String
        # @param TopicId: 日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。
        # @type TopicId: String
        # @param Name: 名称：长度不超过64字符。
        # @type Name: String
        # @param Index: 索引信息。不同索引可以通过英文逗号分隔，支持*通配符
        # @type Index: String
        # @param Query: es查询语句。
        # @type Query: String
        # @param EsInfo: es集群配置信息。
        # @type EsInfo: :class:`Tencentcloud::Cls.v20201016.models.EsInfo`
        # @param ImportInfo: es导入信息。
        # @type ImportInfo: :class:`Tencentcloud::Cls.v20201016.models.EsImportInfo`
        # @param TimeInfo: es导入时间字段信息。
        # @type TimeInfo: :class:`Tencentcloud::Cls.v20201016.models.EsTimeInfo`
        # @param Status: 任务状态。1:运行， 2:暂停
        # @type Status: Integer
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。
        # @type HasServicesLog: Integer

        attr_accessor :TaskId, :TopicId, :Name, :Index, :Query, :EsInfo, :ImportInfo, :TimeInfo, :Status, :HasServicesLog

        def initialize(taskid=nil, topicid=nil, name=nil, index=nil, query=nil, esinfo=nil, importinfo=nil, timeinfo=nil, status=nil, hasserviceslog=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @Index = index
          @Query = query
          @EsInfo = esinfo
          @ImportInfo = importinfo
          @TimeInfo = timeinfo
          @Status = status
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Index = params['Index']
          @Query = params['Query']
          unless params['EsInfo'].nil?
            @EsInfo = EsInfo.new
            @EsInfo.deserialize(params['EsInfo'])
          end
          unless params['ImportInfo'].nil?
            @ImportInfo = EsImportInfo.new
            @ImportInfo.deserialize(params['ImportInfo'])
          end
          unless params['TimeInfo'].nil?
            @TimeInfo = EsTimeInfo.new
            @TimeInfo.deserialize(params['TimeInfo'])
          end
          @Status = params['Status']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # ModifyEsRecharge返回参数结构体
      class ModifyEsRechargeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyHostMetricConfig请求参数结构体
      class ModifyHostMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param ConfigId: 采集配置id
        # @type ConfigId: String
        # @param Name: 名称。

        # - 长度不超过 64字符。
        # @type Name: String
        # @param MachineGroupIds: 机器组id列表。最多支持100个机器组。
        # @type MachineGroupIds: Array
        # @param Interval: 采集频率。单位:ms。 最小支持5000ms
        # @type Interval: Integer
        # @param HostMetricItems: 采集项。支持"cpu"，"mem"，"net"，"disk"，"system"。**目前仅支持:所有采集项都需配置**。
        # - cpu：CPU
        # - mem：内存
        # - net：网络
        # - disk：磁盘
        # - system：系统
        # @type HostMetricItems: Array

        attr_accessor :TopicId, :ConfigId, :Name, :MachineGroupIds, :Interval, :HostMetricItems

        def initialize(topicid=nil, configid=nil, name=nil, machinegroupids=nil, interval=nil, hostmetricitems=nil)
          @TopicId = topicid
          @ConfigId = configid
          @Name = name
          @MachineGroupIds = machinegroupids
          @Interval = interval
          @HostMetricItems = hostmetricitems
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ConfigId = params['ConfigId']
          @Name = params['Name']
          @MachineGroupIds = params['MachineGroupIds']
          @Interval = params['Interval']
          unless params['HostMetricItems'].nil?
            @HostMetricItems = []
            params['HostMetricItems'].each do |i|
              hostmetricitem_tmp = HostMetricItem.new
              hostmetricitem_tmp.deserialize(i)
              @HostMetricItems << hostmetricitem_tmp
            end
          end
        end
      end

      # ModifyHostMetricConfig返回参数结构体
      class ModifyHostMetricConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyIndex请求参数结构体
      class ModifyIndexRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Status: 索引状态。false：关闭索引， true：开启索引
        # 开启后可对日志进行检索分析，将产生索引流量、索引存储及相应费用。[费用详情](https://cloud.tencent.com/document/product/614/45802#.E8.AE.A1.E8.B4.B9.E9.A1.B9)
        # @type Status: Boolean
        # @param Rule: 索引规则
        # @type Rule: :class:`Tencentcloud::Cls.v20201016.models.RuleInfo`
        # @param IncludeInternalFields: 内置保留字段（`__FILENAME__`，`__HOSTNAME__`及`__SOURCE__`）是否包含至全文索引，默认为false，推荐设置为true
        # * false:不包含
        # * true:包含
        # @type IncludeInternalFields: Boolean
        # @param MetadataFlag: 元数据字段（前缀为`__TAG__`的字段）是否包含至全文索引，默认为0，推荐设置为1
        # * 0:仅包含开启键值索引的元数据字段
        # * 1:包含所有元数据字段
        # * 2:不包含任何元数据字段
        # @type MetadataFlag: Integer
        # @param CoverageField: 自定义日志解析异常存储字段。
        # @type CoverageField: String

        attr_accessor :TopicId, :Status, :Rule, :IncludeInternalFields, :MetadataFlag, :CoverageField

        def initialize(topicid=nil, status=nil, rule=nil, includeinternalfields=nil, metadataflag=nil, coveragefield=nil)
          @TopicId = topicid
          @Status = status
          @Rule = rule
          @IncludeInternalFields = includeinternalfields
          @MetadataFlag = metadataflag
          @CoverageField = coveragefield
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Status = params['Status']
          unless params['Rule'].nil?
            @Rule = RuleInfo.new
            @Rule.deserialize(params['Rule'])
          end
          @IncludeInternalFields = params['IncludeInternalFields']
          @MetadataFlag = params['MetadataFlag']
          @CoverageField = params['CoverageField']
        end
      end

      # ModifyIndex返回参数结构体
      class ModifyIndexResponse < TencentCloud::Common::AbstractModel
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

      # ModifyKafkaConsumerGroupOffset请求参数结构体
      class ModifyKafkaConsumerGroupOffsetRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # ModifyKafkaConsumerGroupOffset返回参数结构体
      class ModifyKafkaConsumerGroupOffsetResponse < TencentCloud::Common::AbstractModel
        # @param Code: 状态码。0：成功，-1：失败
        # @type Code: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Code, :RequestId

        def initialize(code=nil, requestid=nil)
          @Code = code
          @RequestId = requestid
        end

        def deserialize(params)
          @Code = params['Code']
          @RequestId = params['RequestId']
        end
      end

      # ModifyKafkaConsumer请求参数结构体
      class ModifyKafkaConsumerRequest < TencentCloud::Common::AbstractModel
        # @param FromTopicId: <p>日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type FromTopicId: String
        # @param Compression: <p>压缩方式。0：不压缩；2：使用Snappy压缩；3：使用LZ4压缩</p>
        # @type Compression: Integer
        # @param ConsumerContent: <p>kafka协议消费数据格式</p>
        # @type ConsumerContent: :class:`Tencentcloud::Cls.v20201016.models.KafkaConsumerContent`
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer
        # @param EnableInternetConsume: <p>外网消费开关。</p>
        # @type EnableInternetConsume: Boolean
        # @param EnableIntranetConsume: <p>内网消费开关。</p>
        # @type EnableIntranetConsume: Boolean
        # @param ScopeType: <p>消费范围类型，0:最新，1:历史+最新</p>
        # @type ScopeType: Integer

        attr_accessor :FromTopicId, :Compression, :ConsumerContent, :HasServicesLog, :EnableInternetConsume, :EnableIntranetConsume, :ScopeType

        def initialize(fromtopicid=nil, compression=nil, consumercontent=nil, hasserviceslog=nil, enableinternetconsume=nil, enableintranetconsume=nil, scopetype=nil)
          @FromTopicId = fromtopicid
          @Compression = compression
          @ConsumerContent = consumercontent
          @HasServicesLog = hasserviceslog
          @EnableInternetConsume = enableinternetconsume
          @EnableIntranetConsume = enableintranetconsume
          @ScopeType = scopetype
        end

        def deserialize(params)
          @FromTopicId = params['FromTopicId']
          @Compression = params['Compression']
          unless params['ConsumerContent'].nil?
            @ConsumerContent = KafkaConsumerContent.new
            @ConsumerContent.deserialize(params['ConsumerContent'])
          end
          @HasServicesLog = params['HasServicesLog']
          @EnableInternetConsume = params['EnableInternetConsume']
          @EnableIntranetConsume = params['EnableIntranetConsume']
          @ScopeType = params['ScopeType']
        end
      end

      # ModifyKafkaConsumer返回参数结构体
      class ModifyKafkaConsumerResponse < TencentCloud::Common::AbstractModel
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

      # ModifyKafkaRecharge请求参数结构体
      class ModifyKafkaRechargeRequest < TencentCloud::Common::AbstractModel
        # @param Id: <p>导入配置Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/94448">创建Kafka数据订阅任务</a>获取Kafka导入配置Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/94446">获取Kafka数据订阅任务列表</a>获取Kafka导入配置Id。</li></ul>
        # @type Id: String
        # @param TopicId: <p>导入CLS目标TopicId。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>Kafka导入配置名称</p>
        # @type Name: String
        # @param KafkaType: <p>导入Kafka类型，0：腾讯云CKafka：1：用户自建Kafka。</p>
        # @type KafkaType: Integer
        # @param KafkaInstance: <p>腾讯云CKafka实例ID，KafkaType为0时必填。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/597/40835">获取实例列表信息</a> 获取实例id。</li></ul>
        # @type KafkaInstance: String
        # @param ServerAddr: <p>服务地址，KafkaType为1时必填。</p>
        # @type ServerAddr: String
        # @param IsEncryptionAddr: <p>ServerAddr是否为加密连接，KafkaType为1时必填。</p>
        # @type IsEncryptionAddr: Boolean
        # @param Protocol: <p>加密访问协议，KafkaType参数为1并且IsEncryptionAddr参数为true时必填。</p>
        # @type Protocol: :class:`Tencentcloud::Cls.v20201016.models.KafkaProtocolInfo`
        # @param UserKafkaTopics: <p>用户需要导入的Kafka相关topic列表，多个topic之间使用半角逗号隔开。</p><ul><li>Kafka类型为腾讯云CKafka时：通过 <a href="https://cloud.tencent.com/document/product/597/40847">获取主题列表</a> 获取TopicName。</li></ul>
        # @type UserKafkaTopics: String
        # @param ConsumerGroupName: <p>用户Kafka消费组名称</p>
        # @type ConsumerGroupName: String
        # @param LogRechargeRule: <p>日志导入规则</p>
        # @type LogRechargeRule: :class:`Tencentcloud::Cls.v20201016.models.LogRechargeRuleInfo`
        # @param StatusControl: <p>导入控制，1：暂停；2：启动。</p>
        # @type StatusControl: Integer
        # @param NetworkInfo: <p>私有网络信息参数</p>
        # @type NetworkInfo: :class:`Tencentcloud::Cls.v20201016.models.NetworkInfo`
        # @param UserKafkaMeta: <p>用户kafka拓展信息</p>
        # @type UserKafkaMeta: :class:`Tencentcloud::Cls.v20201016.models.UserKafkaMeta`

        attr_accessor :Id, :TopicId, :Name, :KafkaType, :KafkaInstance, :ServerAddr, :IsEncryptionAddr, :Protocol, :UserKafkaTopics, :ConsumerGroupName, :LogRechargeRule, :StatusControl, :NetworkInfo, :UserKafkaMeta

        def initialize(id=nil, topicid=nil, name=nil, kafkatype=nil, kafkainstance=nil, serveraddr=nil, isencryptionaddr=nil, protocol=nil, userkafkatopics=nil, consumergroupname=nil, logrechargerule=nil, statuscontrol=nil, networkinfo=nil, userkafkameta=nil)
          @Id = id
          @TopicId = topicid
          @Name = name
          @KafkaType = kafkatype
          @KafkaInstance = kafkainstance
          @ServerAddr = serveraddr
          @IsEncryptionAddr = isencryptionaddr
          @Protocol = protocol
          @UserKafkaTopics = userkafkatopics
          @ConsumerGroupName = consumergroupname
          @LogRechargeRule = logrechargerule
          @StatusControl = statuscontrol
          @NetworkInfo = networkinfo
          @UserKafkaMeta = userkafkameta
        end

        def deserialize(params)
          @Id = params['Id']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @KafkaType = params['KafkaType']
          @KafkaInstance = params['KafkaInstance']
          @ServerAddr = params['ServerAddr']
          @IsEncryptionAddr = params['IsEncryptionAddr']
          unless params['Protocol'].nil?
            @Protocol = KafkaProtocolInfo.new
            @Protocol.deserialize(params['Protocol'])
          end
          @UserKafkaTopics = params['UserKafkaTopics']
          @ConsumerGroupName = params['ConsumerGroupName']
          unless params['LogRechargeRule'].nil?
            @LogRechargeRule = LogRechargeRuleInfo.new
            @LogRechargeRule.deserialize(params['LogRechargeRule'])
          end
          @StatusControl = params['StatusControl']
          unless params['NetworkInfo'].nil?
            @NetworkInfo = NetworkInfo.new
            @NetworkInfo.deserialize(params['NetworkInfo'])
          end
          unless params['UserKafkaMeta'].nil?
            @UserKafkaMeta = UserKafkaMeta.new
            @UserKafkaMeta.deserialize(params['UserKafkaMeta'])
          end
        end
      end

      # ModifyKafkaRecharge返回参数结构体
      class ModifyKafkaRechargeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyLog请求参数结构体
      class ModifyLogRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p><p>仅在创建日志主题时，开启了日志修改/删除开关的主题，支持日志修改/删除。该功能暂时仅面向白名单内客户使用。</p>
        # @type TopicId: String
        # @param From: <p>检索时间范围-开始时间</p><p>单位：ms</p>
        # @type From: Integer
        # @param To: <p>检索时间范围-结束时间</p><p>单位：ms</p>
        # @type To: Integer
        # @param QueryString: <p>日志检索条件，仅支持 CQL 语法，不支持 Lucene 语法</p><p>对符合检索条件的日志进行修改</p>
        # @type QueryString: String
        # @param ModifyMode: <p>修改模式</p><p>枚举值：</p><ul><li>PARTIAL： 只修改指定的日志字段</li><li>REPLACE： 整体替换原有日志（不包含预置字段及元数据字段）</li></ul>
        # @type ModifyMode: String
        # @param ModifyContent: <p>修改内容</p><p>不支持修改预置字段(__FILENAME__、__SOURCE__等，但不包括__CONTENT__)及元数据字段(__TAG__开头的字段)</p>
        # @type ModifyContent: String

        attr_accessor :TopicId, :From, :To, :QueryString, :ModifyMode, :ModifyContent

        def initialize(topicid=nil, from=nil, to=nil, querystring=nil, modifymode=nil, modifycontent=nil)
          @TopicId = topicid
          @From = from
          @To = to
          @QueryString = querystring
          @ModifyMode = modifymode
          @ModifyContent = modifycontent
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @From = params['From']
          @To = params['To']
          @QueryString = params['QueryString']
          @ModifyMode = params['ModifyMode']
          @ModifyContent = params['ModifyContent']
        end
      end

      # ModifyLog返回参数结构体
      class ModifyLogResponse < TencentCloud::Common::AbstractModel
        # @param AffectedRows: <p>影响日志条数</p>
        # @type AffectedRows: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :AffectedRows, :RequestId

        def initialize(affectedrows=nil, requestid=nil)
          @AffectedRows = affectedrows
          @RequestId = requestid
        end

        def deserialize(params)
          @AffectedRows = params['AffectedRows']
          @RequestId = params['RequestId']
        end
      end

      # ModifyLogset请求参数结构体
      class ModifyLogsetRequest < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集Id。通过 <a href="https://cloud.tencent.com/document/product/614/58624">获取日志集列表</a>获取日志集Id。</p>
        # @type LogsetId: String
        # @param LogsetName: <p>日志集名字。- 最大支持255个字符。不支持&quot;|&quot;字符。</p>
        # @type LogsetName: String
        # @param Tags: <p>日志集的绑定的标签键值对。最大支持10个标签键值对，同一个资源只能同时绑定一个标签键。</p>
        # @type Tags: Array

        attr_accessor :LogsetId, :LogsetName, :Tags

        def initialize(logsetid=nil, logsetname=nil, tags=nil)
          @LogsetId = logsetid
          @LogsetName = logsetname
          @Tags = tags
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyLogset返回参数结构体
      class ModifyLogsetResponse < TencentCloud::Common::AbstractModel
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

      # ModifyMachineGroup请求参数结构体
      class ModifyMachineGroupRequest < TencentCloud::Common::AbstractModel
        # @param GroupId: 机器组Id
        # - 通过[获取机器组列表](https://cloud.tencent.com/document/product/614/56438)获取机器组Id。
        # @type GroupId: String
        # @param GroupName: 机器组名称
        # 输入限制：
        # - 不能为空字符串
        # - 不能包含字符'|'
        # @type GroupName: String
        # @param MachineGroupType: 机器组类型。
        # Type：ip，Values中为ip字符串列表机器组；
        # Type：label，Values中为标签字符串列表机器组。
        # @type MachineGroupType: :class:`Tencentcloud::Cls.v20201016.models.MachineGroupTypeInfo`
        # @param Tags: 标签列表
        # @type Tags: Array
        # @param AutoUpdate: 是否开启机器组自动更新
        # @type AutoUpdate: Boolean
        # @param UpdateStartTime: 升级开始时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateStartTime: String
        # @param UpdateEndTime: 升级结束时间，建议业务低峰期升级LogListener
        # 时间格式：HH:mm:ss
        # @type UpdateEndTime: String
        # @param ServiceLogging: 是否开启服务日志，用于记录因Loglistener 服务自身产生的log，开启后，会创建内部日志集cls_service_logging和日志主题loglistener_status,loglistener_alarm,loglistener_business，不产生计费
        # @type ServiceLogging: Boolean
        # @param DelayCleanupTime: 机器组中机器定期离线清理时间。单位：天
        # @type DelayCleanupTime: Integer
        # @param MetaTags: 机器组元数据信息列表
        # @type MetaTags: Array

        attr_accessor :GroupId, :GroupName, :MachineGroupType, :Tags, :AutoUpdate, :UpdateStartTime, :UpdateEndTime, :ServiceLogging, :DelayCleanupTime, :MetaTags

        def initialize(groupid=nil, groupname=nil, machinegrouptype=nil, tags=nil, autoupdate=nil, updatestarttime=nil, updateendtime=nil, servicelogging=nil, delaycleanuptime=nil, metatags=nil)
          @GroupId = groupid
          @GroupName = groupname
          @MachineGroupType = machinegrouptype
          @Tags = tags
          @AutoUpdate = autoupdate
          @UpdateStartTime = updatestarttime
          @UpdateEndTime = updateendtime
          @ServiceLogging = servicelogging
          @DelayCleanupTime = delaycleanuptime
          @MetaTags = metatags
        end

        def deserialize(params)
          @GroupId = params['GroupId']
          @GroupName = params['GroupName']
          unless params['MachineGroupType'].nil?
            @MachineGroupType = MachineGroupTypeInfo.new
            @MachineGroupType.deserialize(params['MachineGroupType'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @AutoUpdate = params['AutoUpdate']
          @UpdateStartTime = params['UpdateStartTime']
          @UpdateEndTime = params['UpdateEndTime']
          @ServiceLogging = params['ServiceLogging']
          @DelayCleanupTime = params['DelayCleanupTime']
          unless params['MetaTags'].nil?
            @MetaTags = []
            params['MetaTags'].each do |i|
              metataginfo_tmp = MetaTagInfo.new
              metataginfo_tmp.deserialize(i)
              @MetaTags << metataginfo_tmp
            end
          end
        end
      end

      # ModifyMachineGroup返回参数结构体
      class ModifyMachineGroupResponse < TencentCloud::Common::AbstractModel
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

      # ModifyMetricConfig请求参数结构体
      class ModifyMetricConfigRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标日志主题id。
        # - 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # - 通过 [创建日志主题](https://cloud.tencent.com/document/product/614/56456) 获取日志主题Id。注意BizType 0:日志主题（默认值）， 1:指标主题
        # @type TopicId: String
        # @param ConfigId: 指标采集配置id
        # @type ConfigId: String
        # @param Source: 采集配置来源。支持 ：`0`、`1`
        # - 0:自建k8s
        # - 1:TKE
        # @type Source: Integer
        # @param GroupIds: 机器组id。
        # @type GroupIds: Array
        # @param Operate: 操作状态,0:应用,1:暂停
        # @type Operate: Integer
        # @param Spec: 采集对象, Flag=0时生效
        # @type Spec: :class:`Tencentcloud::Cls.v20201016.models.MetricSpec`
        # @param MetricRelabels: 标签处理, Flag=0时生效
        # @type MetricRelabels: Array
        # @param MetricLabel: 自定义元数据, Flag=0时生效
        # @type MetricLabel: :class:`Tencentcloud::Cls.v20201016.models.MetricConfigLabel`
        # @param Scheme: 通信协议 `http`、`https`；Flag=0时生效
        # @type Scheme: String
        # @param ScrapeInterval: 采集频率,  Flag=0时生效
        # - 校验格式：`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`
        # - 默认：60s
        # @type ScrapeInterval: String
        # @param ScrapeTimeout: 采集超时时间。   Flag=0时生效
        # - 校验格式：`^(((\d+)y)?((\d+)w)?((\d+)d)?((\d+)h)?((\d+)m)?((\d+)s)?((\d+)ms)?|0)$`
        # @type ScrapeTimeout: String
        # @param HonorLabels: Prometheus如何处理标签之间的冲突。当Flag=0 && Type=1时生效，支持`true`,`false`
        # - `false`:配置数据中冲突的标签重命名
        # - `true`:忽略冲突的服务器端标签
        # @type HonorLabels: Boolean
        # @param YamlSpec: 采集配置yaml格式字符串, Flag=1时必填
        # @type YamlSpec: :class:`Tencentcloud::Cls.v20201016.models.MetricYamlSpec`

        attr_accessor :TopicId, :ConfigId, :Source, :GroupIds, :Operate, :Spec, :MetricRelabels, :MetricLabel, :Scheme, :ScrapeInterval, :ScrapeTimeout, :HonorLabels, :YamlSpec

        def initialize(topicid=nil, configid=nil, source=nil, groupids=nil, operate=nil, spec=nil, metricrelabels=nil, metriclabel=nil, scheme=nil, scrapeinterval=nil, scrapetimeout=nil, honorlabels=nil, yamlspec=nil)
          @TopicId = topicid
          @ConfigId = configid
          @Source = source
          @GroupIds = groupids
          @Operate = operate
          @Spec = spec
          @MetricRelabels = metricrelabels
          @MetricLabel = metriclabel
          @Scheme = scheme
          @ScrapeInterval = scrapeinterval
          @ScrapeTimeout = scrapetimeout
          @HonorLabels = honorlabels
          @YamlSpec = yamlspec
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ConfigId = params['ConfigId']
          @Source = params['Source']
          @GroupIds = params['GroupIds']
          @Operate = params['Operate']
          unless params['Spec'].nil?
            @Spec = MetricSpec.new
            @Spec.deserialize(params['Spec'])
          end
          unless params['MetricRelabels'].nil?
            @MetricRelabels = []
            params['MetricRelabels'].each do |i|
              relabeling_tmp = Relabeling.new
              relabeling_tmp.deserialize(i)
              @MetricRelabels << relabeling_tmp
            end
          end
          unless params['MetricLabel'].nil?
            @MetricLabel = MetricConfigLabel.new
            @MetricLabel.deserialize(params['MetricLabel'])
          end
          @Scheme = params['Scheme']
          @ScrapeInterval = params['ScrapeInterval']
          @ScrapeTimeout = params['ScrapeTimeout']
          @HonorLabels = params['HonorLabels']
          unless params['YamlSpec'].nil?
            @YamlSpec = MetricYamlSpec.new
            @YamlSpec.deserialize(params['YamlSpec'])
          end
        end
      end

      # ModifyMetricConfig返回参数结构体
      class ModifyMetricConfigResponse < TencentCloud::Common::AbstractModel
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

      # ModifyMetricSubscribe请求参数结构体
      class ModifyMetricSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标采集任务的日志主题id。必填字段
        # @type TopicId: String
        # @param TaskId: 指标采集任务id。必填字段
        # @type TaskId: String
        # @param Name: 名称：长度不超过64字符，以字母开头，接受0-9,a-z,A-Z, _,-,中文字符。
        # @type Name: String
        # @param Namespace: 云产品命名空间。
        # @type Namespace: String
        # @param Metrics: 指标配置信息。
        # @type Metrics: Array
        # @param InstanceInfo: 实例配置信息。
        # @type InstanceInfo: :class:`Tencentcloud::Cls.v20201016.models.InstanceConfig`
        # @param Enable: 任务状态。

        # 1： 未启用

        # 2： 启用
        # @type Enable: Integer

        attr_accessor :TopicId, :TaskId, :Name, :Namespace, :Metrics, :InstanceInfo, :Enable

        def initialize(topicid=nil, taskid=nil, name=nil, namespace=nil, metrics=nil, instanceinfo=nil, enable=nil)
          @TopicId = topicid
          @TaskId = taskid
          @Name = name
          @Namespace = namespace
          @Metrics = metrics
          @InstanceInfo = instanceinfo
          @Enable = enable
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TaskId = params['TaskId']
          @Name = params['Name']
          @Namespace = params['Namespace']
          unless params['Metrics'].nil?
            @Metrics = []
            params['Metrics'].each do |i|
              metricconfig_tmp = MetricConfig.new
              metricconfig_tmp.deserialize(i)
              @Metrics << metricconfig_tmp
            end
          end
          unless params['InstanceInfo'].nil?
            @InstanceInfo = InstanceConfig.new
            @InstanceInfo.deserialize(params['InstanceInfo'])
          end
          @Enable = params['Enable']
        end
      end

      # ModifyMetricSubscribe返回参数结构体
      class ModifyMetricSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNetworkApplication请求参数结构体
      class ModifyNetworkApplicationRequest < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: <p>网络应用id</p>
        # @type NetworkAppId: String
        # @param Name: <p>网络应用名称：长度不超过64字符，名称不能重复。</p><ul><li>只能包含以下字符：<ul><li>英文字母（大小写）</li><li>数字</li><li>下划线</li><li>连字符（减号）</li><li>汉字</li></ul></li><li>至少包含一个字符</li><li>不能包含空格</li><li>不能包含其他特殊字符（如 @、#、$、% 等）</li></ul>
        # @type Name: String

        attr_accessor :NetworkAppId, :Name

        def initialize(networkappid=nil, name=nil)
          @NetworkAppId = networkappid
          @Name = name
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
          @Name = params['Name']
        end
      end

      # ModifyNetworkApplication返回参数结构体
      class ModifyNetworkApplicationResponse < TencentCloud::Common::AbstractModel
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

      # ModifyNoticeContent请求参数结构体
      class ModifyNoticeContentRequest < TencentCloud::Common::AbstractModel
        # @param NoticeContentId: 通知内容模板ID。-通过[获取通知内容模板](https://cloud.tencent.com/document/api/614/111714)获取通知内容模板ID
        # @type NoticeContentId: String
        # @param Name: 通知内容模板名称。
        # @type Name: String
        # @param Type: 通知内容语言。

        # 0：中文 1：英文
        # @type Type: Integer
        # @param NoticeContents: 通知内容模板详细信息。
        # @type NoticeContents: Array

        attr_accessor :NoticeContentId, :Name, :Type, :NoticeContents

        def initialize(noticecontentid=nil, name=nil, type=nil, noticecontents=nil)
          @NoticeContentId = noticecontentid
          @Name = name
          @Type = type
          @NoticeContents = noticecontents
        end

        def deserialize(params)
          @NoticeContentId = params['NoticeContentId']
          @Name = params['Name']
          @Type = params['Type']
          unless params['NoticeContents'].nil?
            @NoticeContents = []
            params['NoticeContents'].each do |i|
              noticecontent_tmp = NoticeContent.new
              noticecontent_tmp.deserialize(i)
              @NoticeContents << noticecontent_tmp
            end
          end
        end
      end

      # ModifyNoticeContent返回参数结构体
      class ModifyNoticeContentResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRecordingRuleTask请求参数结构体
      class ModifyRecordingRuleTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID</p>
        # @type TaskId: String
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String
        # @param DstTopicId: <p>目标指标主题id</p>
        # @type DstTopicId: String
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param EnableFlag: <p>任务启动状态.   1开启,  2关闭</p>
        # @type EnableFlag: Integer
        # @param ProcessStartTime: <p>调度开始时间,Unix时间戳，单位ms</p>
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: <p>调度周期(分钟)，支持范围(0,1440]分钟。</p>
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: <p>执行延迟(秒)</p>
        # @type ProcessDelay: Integer
        # @param MetricName: <p>指标名称</p>
        # @type MetricName: String
        # @param RecordingRuleContent: <p>执行语句(PromQL)</p>
        # @type RecordingRuleContent: String
        # @param CustomMetricLabels: <p>自定义指标名称</p>
        # @type CustomMetricLabels: Array
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer

        attr_accessor :TaskId, :TopicId, :DstTopicId, :Name, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :MetricName, :RecordingRuleContent, :CustomMetricLabels, :HasServicesLog

        def initialize(taskid=nil, topicid=nil, dsttopicid=nil, name=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, metricname=nil, recordingrulecontent=nil, custommetriclabels=nil, hasserviceslog=nil)
          @TaskId = taskid
          @TopicId = topicid
          @DstTopicId = dsttopicid
          @Name = name
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @MetricName = metricname
          @RecordingRuleContent = recordingrulecontent
          @CustomMetricLabels = custommetriclabels
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @DstTopicId = params['DstTopicId']
          @Name = params['Name']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @MetricName = params['MetricName']
          @RecordingRuleContent = params['RecordingRuleContent']
          unless params['CustomMetricLabels'].nil?
            @CustomMetricLabels = []
            params['CustomMetricLabels'].each do |i|
              metriclabel_tmp = MetricLabel.new
              metriclabel_tmp.deserialize(i)
              @CustomMetricLabels << metriclabel_tmp
            end
          end
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # ModifyRecordingRuleTask返回参数结构体
      class ModifyRecordingRuleTaskResponse < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>预聚合任务id</p>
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

      # ModifyRecordingRuleYamlTask请求参数结构体
      class ModifyRecordingRuleYamlTaskRequest < TencentCloud::Common::AbstractModel
        # @param YamlID: <p>Yaml配置id</p>
        # @type YamlID: String
        # @param TopicId: <p>源指标主题id</p>
        # @type TopicId: String
        # @param DstTopicId: <p>目标指标主题id</p>
        # @type DstTopicId: String
        # @param EnableFlag: <p>任务状态； 1:开启；2:关闭</p>
        # @type EnableFlag: Integer
        # @param ProcessStartTime: <p>调度开始时间,Unix时间戳，单位ms</p>
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: <p>调度周期(分钟)，支持范围(0,1440]分钟。</p>
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: <p>执行延迟(秒)</p>
        # @type ProcessDelay: Integer
        # @param YamlConfigName: <p>yaml配置名称</p>
        # @type YamlConfigName: String
        # @param YamlContent: <p>yaml配置内容</p>
        # @type YamlContent: String
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer

        attr_accessor :YamlID, :TopicId, :DstTopicId, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :YamlConfigName, :YamlContent, :HasServicesLog

        def initialize(yamlid=nil, topicid=nil, dsttopicid=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, yamlconfigname=nil, yamlcontent=nil, hasserviceslog=nil)
          @YamlID = yamlid
          @TopicId = topicid
          @DstTopicId = dsttopicid
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @YamlConfigName = yamlconfigname
          @YamlContent = yamlcontent
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @YamlID = params['YamlID']
          @TopicId = params['TopicId']
          @DstTopicId = params['DstTopicId']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @YamlConfigName = params['YamlConfigName']
          @YamlContent = params['YamlContent']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # ModifyRecordingRuleYamlTask返回参数结构体
      class ModifyRecordingRuleYamlTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRemoteWriteTask请求参数结构体
      class ModifyRemoteWriteTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String
        # @param Enable: <p>任务状态<br>0 关闭 1 开启</p>
        # @type Enable: Integer
        # @param Name: <p>RemoteWrite任务名称</p>
        # @type Name: String
        # @param NetType: <p>1 内网 2外网</p>
        # @type NetType: Integer
        # @param VpcId: <p>私有网络id</p>
        # @type VpcId: String
        # @param Target: <p>目标服务名称</p>
        # @type Target: String
        # @param RemoteWriteURL: <p>目标地址</p>
        # @type RemoteWriteURL: String
        # @param AuthType: <p>0: 无鉴权 1: basic_auth 2: token</p>
        # @type AuthType: Integer
        # @param AuthInfo: <p>鉴权信息</p>
        # @type AuthInfo: :class:`Tencentcloud::Cls.v20201016.models.RemoteWriteAuthInfo`
        # @param VirtualGatewayType: <p>后端服务类型<br>-1 没有<br>0 CVM<br>1025 CLB</p>
        # @type VirtualGatewayType: Integer
        # @param InstanceId: <p>云时序数据库实例ID</p>
        # @type InstanceId: String
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer

        attr_accessor :TaskId, :TopicId, :Enable, :Name, :NetType, :VpcId, :Target, :RemoteWriteURL, :AuthType, :AuthInfo, :VirtualGatewayType, :InstanceId, :HasServicesLog

        def initialize(taskid=nil, topicid=nil, enable=nil, name=nil, nettype=nil, vpcid=nil, target=nil, remotewriteurl=nil, authtype=nil, authinfo=nil, virtualgatewaytype=nil, instanceid=nil, hasserviceslog=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Enable = enable
          @Name = name
          @NetType = nettype
          @VpcId = vpcid
          @Target = target
          @RemoteWriteURL = remotewriteurl
          @AuthType = authtype
          @AuthInfo = authinfo
          @VirtualGatewayType = virtualgatewaytype
          @InstanceId = instanceid
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Enable = params['Enable']
          @Name = params['Name']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          @Target = params['Target']
          @RemoteWriteURL = params['RemoteWriteURL']
          @AuthType = params['AuthType']
          unless params['AuthInfo'].nil?
            @AuthInfo = RemoteWriteAuthInfo.new
            @AuthInfo.deserialize(params['AuthInfo'])
          end
          @VirtualGatewayType = params['VirtualGatewayType']
          @InstanceId = params['InstanceId']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # ModifyRemoteWriteTask返回参数结构体
      class ModifyRemoteWriteTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourceGraphEntityTopicsRelation请求参数结构体
      class ModifyResourceGraphEntityTopicsRelationRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param EntityId: <p>实体id</p><p>仅支持手动关联tke以下实体：node、pod、deployment、statefulset、daemonset</p>
        # @type EntityId: String
        # @param TopicInfos: <p>资源图谱实体关联的topic</p>
        # @type TopicInfos: Array

        attr_accessor :ResourceGraphId, :EntityId, :TopicInfos

        def initialize(resourcegraphid=nil, entityid=nil, topicinfos=nil)
          @ResourceGraphId = resourcegraphid
          @EntityId = entityid
          @TopicInfos = topicinfos
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @EntityId = params['EntityId']
          unless params['TopicInfos'].nil?
            @TopicInfos = []
            params['TopicInfos'].each do |i|
              resourcegraphentityrelatedtopic_tmp = ResourceGraphEntityRelatedTopic.new
              resourcegraphentityrelatedtopic_tmp.deserialize(i)
              @TopicInfos << resourcegraphentityrelatedtopic_tmp
            end
          end
        end
      end

      # ModifyResourceGraphEntityTopicsRelation返回参数结构体
      class ModifyResourceGraphEntityTopicsRelationResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourceGraphProductIngestTask请求参数结构体
      class ModifyResourceGraphProductIngestTaskRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param TaskId: <p>待修改的任务id</p>
        # @type TaskId: String
        # @param SelectionMode: <p>实例选择方案</p><p>枚举值：</p><ul><li>0： 所有示例</li><li>1： 按标签选择</li><li>2： 手动选择</li></ul>
        # @type SelectionMode: Integer
        # @param InstanceIds: <p>实例id。当选择方式使用“指定实例”时，需要填写</p>
        # @type InstanceIds: Array
        # @param EBPFCollectRule: <p>eBPF 采集规则（仅 EBPF 产品）</p>
        # @type EBPFCollectRule: :class:`Tencentcloud::Cls.v20201016.models.EBPFCollectRule`
        # @param Tags: <p>标签。当实例选择方案使用“按标签选择”时，需要填写</p>
        # @type Tags: Array

        attr_accessor :ResourceGraphId, :TaskId, :SelectionMode, :InstanceIds, :EBPFCollectRule, :Tags

        def initialize(resourcegraphid=nil, taskid=nil, selectionmode=nil, instanceids=nil, ebpfcollectrule=nil, tags=nil)
          @ResourceGraphId = resourcegraphid
          @TaskId = taskid
          @SelectionMode = selectionmode
          @InstanceIds = instanceids
          @EBPFCollectRule = ebpfcollectrule
          @Tags = tags
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @TaskId = params['TaskId']
          @SelectionMode = params['SelectionMode']
          @InstanceIds = params['InstanceIds']
          unless params['EBPFCollectRule'].nil?
            @EBPFCollectRule = EBPFCollectRule.new
            @EBPFCollectRule.deserialize(params['EBPFCollectRule'])
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyResourceGraphProductIngestTask返回参数结构体
      class ModifyResourceGraphProductIngestTaskResponse < TencentCloud::Common::AbstractModel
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

      # ModifyResourceGraph请求参数结构体
      class ModifyResourceGraphRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>待修改的资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Name: <p>修改后的资源图谱名称</p>
        # @type Name: String
        # @param Description: <p>修改后的资源图谱描述</p>
        # @type Description: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的主题。最大支持10个标签键值对，同一个资源只能绑定到同一个标签键下。</p>
        # @type Tags: Array

        attr_accessor :ResourceGraphId, :Name, :Description, :Tags

        def initialize(resourcegraphid=nil, name=nil, description=nil, tags=nil)
          @ResourceGraphId = resourcegraphid
          @Name = name
          @Description = description
          @Tags = tags
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @Name = params['Name']
          @Description = params['Description']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # ModifyResourceGraph返回参数结构体
      class ModifyResourceGraphResponse < TencentCloud::Common::AbstractModel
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

      # ModifyS3Recharge请求参数结构体
      class ModifyS3RechargeRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>导入任务Id</p>
        # @type TaskId: String
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>s3导入任务名称,最大支持128个字节。</p><p>同一个TopicId下的s3任务Name必须唯一</p>
        # @type Name: String
        # @param TaskType: <p>s3导入任务类型.</p><p>枚举值：</p><ul><li>1： 一次性导入任务</li><li>2： 持续性导入任务</li></ul>
        # @type TaskType: Integer
        # @param Enable: <p>是否启用</p><p>枚举值：</p><ul><li>0： 暂停</li><li>1： 启用</li></ul>
        # @type Enable: Integer
        # @param Bucket: <p>s3存储桶</p>
        # @type Bucket: String
        # @param S3Region: <p>地域</p>
        # @type S3Region: String
        # @param AccessKeyId: <p>访问密钥 ID（Access Key ID）</p>
        # @type AccessKeyId: String
        # @param SecretAccessKey: <p>访问密钥Key（Secret Access Key）</p>
        # @type SecretAccessKey: String
        # @param Endpoint: <p>自定义端点</p>
        # @type Endpoint: String
        # @param LogType: <p>采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文；<br>默认为minimalist_log</p>
        # @type LogType: String
        # @param Prefix: <p>s3文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。</p>
        # @type Prefix: String
        # @param Compress: <p>压缩模式。支持: &quot;&quot;, &quot;gzip&quot;, &quot;lzop&quot;, &quot;snappy&quot;。</p>
        # @type Compress: String
        # @param ExtractRuleInfo: <p>提取规则，如果设置了ExtractRule，则必须设置LogType</p>
        # @type ExtractRuleInfo: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param SQSEnabled: <p>是否启用SQS。不传保持原配置； 开启开关仅对增量数据生效。</p>
        # @type SQSEnabled: Boolean
        # @param SQSUrl: <p>SQS队列URL。开启开关后仅对增量数据生效。</p>
        # @type SQSUrl: String

        attr_accessor :TaskId, :TopicId, :Name, :TaskType, :Enable, :Bucket, :S3Region, :AccessKeyId, :SecretAccessKey, :Endpoint, :LogType, :Prefix, :Compress, :ExtractRuleInfo, :SQSEnabled, :SQSUrl

        def initialize(taskid=nil, topicid=nil, name=nil, tasktype=nil, enable=nil, bucket=nil, s3region=nil, accesskeyid=nil, secretaccesskey=nil, endpoint=nil, logtype=nil, prefix=nil, compress=nil, extractruleinfo=nil, sqsenabled=nil, sqsurl=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @TaskType = tasktype
          @Enable = enable
          @Bucket = bucket
          @S3Region = s3region
          @AccessKeyId = accesskeyid
          @SecretAccessKey = secretaccesskey
          @Endpoint = endpoint
          @LogType = logtype
          @Prefix = prefix
          @Compress = compress
          @ExtractRuleInfo = extractruleinfo
          @SQSEnabled = sqsenabled
          @SQSUrl = sqsurl
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @TaskType = params['TaskType']
          @Enable = params['Enable']
          @Bucket = params['Bucket']
          @S3Region = params['S3Region']
          @AccessKeyId = params['AccessKeyId']
          @SecretAccessKey = params['SecretAccessKey']
          @Endpoint = params['Endpoint']
          @LogType = params['LogType']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
          unless params['ExtractRuleInfo'].nil?
            @ExtractRuleInfo = ExtractRuleInfo.new
            @ExtractRuleInfo.deserialize(params['ExtractRuleInfo'])
          end
          @SQSEnabled = params['SQSEnabled']
          @SQSUrl = params['SQSUrl']
        end
      end

      # ModifyS3Recharge返回参数结构体
      class ModifyS3RechargeResponse < TencentCloud::Common::AbstractModel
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

      # ModifyScheduledSql请求参数结构体
      class ModifyScheduledSqlRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务ID，通过<a href="https://cloud.tencent.com/document/product/614/95519">获取定时SQL分析任务列表</a>获取</p>
        # @type TaskId: String
        # @param SrcTopicId: <p>源日志主题，通过<a href="https://cloud.tencent.com/document/product/614/95519">获取定时SQL分析任务列表</a>获取</p>
        # @type SrcTopicId: String
        # @param EnableFlag: <p>任务启动状态.   1开启,  2关闭</p>
        # @type EnableFlag: Integer
        # @param DstResource: <p>定时SQL分析的目标日志主题</p>
        # @type DstResource: :class:`Tencentcloud::Cls.v20201016.models.ScheduledSqlResouceInfo`
        # @param ScheduledSqlContent: <p>查询语句</p>
        # @type ScheduledSqlContent: String
        # @param ProcessPeriod: <p>调度周期(分钟)，1~1440分钟</p>
        # @type ProcessPeriod: Integer
        # @param ProcessTimeWindow: <p>单次查询的时间窗口. 例子中为近15分钟</p>
        # @type ProcessTimeWindow: String
        # @param ProcessDelay: <p>执行延迟(秒)，0~120秒，默认60秒</p>
        # @type ProcessDelay: Integer
        # @param SrcTopicRegion: <p>源topicId的地域信息,支持地域见 <a href="https://cloud.tencent.com/document/api/614/56474#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">地域列表</a> 文档</p>
        # @type SrcTopicRegion: String
        # @param Name: <p>任务名称，0~255字符</p>
        # @type Name: String
        # @param SyntaxRule: <p>语法规则。 默认值为0。 0：Lucene语法，1：CQL语法</p>
        # @type SyntaxRule: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer
        # @param FullQuery: <p>全文检索查询标记。1：关闭，2：打开。</p>
        # @type FullQuery: Integer
        # @param ProcessPeriodUnit: <p>调度周期单位</p><p>取值范围：[1, 2]</p><p>默认值：1</p><p>默认值1（分钟），其他值2（秒）</p>
        # @type ProcessPeriodUnit: Integer

        attr_accessor :TaskId, :SrcTopicId, :EnableFlag, :DstResource, :ScheduledSqlContent, :ProcessPeriod, :ProcessTimeWindow, :ProcessDelay, :SrcTopicRegion, :Name, :SyntaxRule, :HasServicesLog, :FullQuery, :ProcessPeriodUnit

        def initialize(taskid=nil, srctopicid=nil, enableflag=nil, dstresource=nil, scheduledsqlcontent=nil, processperiod=nil, processtimewindow=nil, processdelay=nil, srctopicregion=nil, name=nil, syntaxrule=nil, hasserviceslog=nil, fullquery=nil, processperiodunit=nil)
          @TaskId = taskid
          @SrcTopicId = srctopicid
          @EnableFlag = enableflag
          @DstResource = dstresource
          @ScheduledSqlContent = scheduledsqlcontent
          @ProcessPeriod = processperiod
          @ProcessTimeWindow = processtimewindow
          @ProcessDelay = processdelay
          @SrcTopicRegion = srctopicregion
          @Name = name
          @SyntaxRule = syntaxrule
          @HasServicesLog = hasserviceslog
          @FullQuery = fullquery
          @ProcessPeriodUnit = processperiodunit
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @SrcTopicId = params['SrcTopicId']
          @EnableFlag = params['EnableFlag']
          unless params['DstResource'].nil?
            @DstResource = ScheduledSqlResouceInfo.new
            @DstResource.deserialize(params['DstResource'])
          end
          @ScheduledSqlContent = params['ScheduledSqlContent']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessTimeWindow = params['ProcessTimeWindow']
          @ProcessDelay = params['ProcessDelay']
          @SrcTopicRegion = params['SrcTopicRegion']
          @Name = params['Name']
          @SyntaxRule = params['SyntaxRule']
          @HasServicesLog = params['HasServicesLog']
          @FullQuery = params['FullQuery']
          @ProcessPeriodUnit = params['ProcessPeriodUnit']
        end
      end

      # ModifyScheduledSql返回参数结构体
      class ModifyScheduledSqlResponse < TencentCloud::Common::AbstractModel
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

      # ModifySearchView请求参数结构体
      class ModifySearchViewRequest < TencentCloud::Common::AbstractModel
        # @param ViewId: <p>视图ID</p>
        # @type ViewId: String
        # @param ViewName: <p>视图名称</p><p>参数格式：<code>^[a-z0-9][a-z0-9_-]{1,61}[a-z0-9]$</code></p>
        # @type ViewName: String
        # @param ViewType: <p>视图类型</p><p>枚举值：</p><ul><li>log： 日志主题</li><li>metric： 指标主题</li></ul><p>Topics字段中配置的主题信息应该与ViewType类型匹配</p>
        # @type ViewType: String
        # @param Topics: <p>查询视图中包含的主题，最大可包含10个主题</p>
        # @type Topics: Array
        # @param Description: <p>描述信息</p>
        # @type Description: String

        attr_accessor :ViewId, :ViewName, :ViewType, :Topics, :Description

        def initialize(viewid=nil, viewname=nil, viewtype=nil, topics=nil, description=nil)
          @ViewId = viewid
          @ViewName = viewname
          @ViewType = viewtype
          @Topics = topics
          @Description = description
        end

        def deserialize(params)
          @ViewId = params['ViewId']
          @ViewName = params['ViewName']
          @ViewType = params['ViewType']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              viewsearchtopic_tmp = ViewSearchTopic.new
              viewsearchtopic_tmp.deserialize(i)
              @Topics << viewsearchtopic_tmp
            end
          end
          @Description = params['Description']
        end
      end

      # ModifySearchView返回参数结构体
      class ModifySearchViewResponse < TencentCloud::Common::AbstractModel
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

      # ModifyShipper请求参数结构体
      class ModifyShipperRequest < TencentCloud::Common::AbstractModel
        # @param ShipperId: <p>投递规则Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/58745">获取投递任务列表</a>获取ShipperId。</li></ul>
        # @type ShipperId: String
        # @param Bucket: <p>COS存储桶，详见产品支持的<a href="https://cloud.tencent.com/document/product/436/13312">存储桶命名规范</a>。    </p><ul><li>通过<a href="https://cloud.tencent.com/document/product/436/8291">GET Service（List Buckets）</a>获取COS存储桶。</li></ul>
        # @type Bucket: String
        # @param Prefix: <p>投递规则投递的新的目录前缀。</p><ul><li>仅支持0-9A-Za-z-_/</li><li>最大支持256个字符</li></ul>
        # @type Prefix: String
        # @param Status: <p>投递规则的开关状态。true：开启投递任务；false：关闭投递任务。</p>
        # @type Status: Boolean
        # @param ShipperName: <p>投递规则的名字</p>
        # @type ShipperName: String
        # @param Interval: <p>投递的时间间隔，单位 秒，默认300，范围 300-900</p>
        # @type Interval: Integer
        # @param MaxSize: <p>投递的文件的最大值，单位 MB，默认256，范围 5-256</p>
        # @type MaxSize: Integer
        # @param FilterRules: <p>投递日志的过滤规则，匹配的日志进行投递，各rule之间是and关系，最多5个，数组为空则表示不过滤而全部投递</p>
        # @type FilterRules: Array
        # @param Partition: <p>投递日志的分区规则，支持strftime的时间格式表示</p>
        # @type Partition: String
        # @param Compress: <p>投递日志的压缩配置</p>
        # @type Compress: :class:`Tencentcloud::Cls.v20201016.models.CompressInfo`
        # @param Content: <p>投递日志的内容格式配置</p>
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ContentInfo`
        # @param FilenameMode: <p>投递文件命名配置，0：随机数命名，1：投递时间命名。</p>
        # @type FilenameMode: Integer
        # @param StorageType: <p>对象存储类型，默认值为 STANDARD。枚举值请参见<a href="https://cloud.tencent.com/document/product/436/33417"> 存储类型概述</a> 文档。<br>参考值有：</p><ul><li>STANDARD：标准存储</li><li>STANDARD_IA：低频存储</li><li>ARCHIVE：归档存储</li><li>DEEP_ARCHIVE：深度归档存储</li><li>MAZ_STANDARD：标准存储（多 AZ）</li><li>MAZ_STANDARD_IA：低频存储（多 AZ）</li><li>INTELLIGENT_TIERING：智能分层存储</li><li>MAZ_INTELLIGENT_TIERING：智能分层存储（多 AZ）</li></ul>
        # @type StorageType: String
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param TimeZone: <p>用于生成投递到COS 的文件路径中的时间变量</p><p>入参限制：支持下面时区列表</p><ul><li>GMT-12:00</li><li>GMT-11:00</li><li>GMT-10:00</li><li>GMT-09:30</li><li>GMT-09:00</li><li>GMT-08:00</li><li>GMT-07:00</li><li>GMT-06:00</li><li>GMT-05:00</li><li>GMT-04:00</li><li>GMT-03:30</li><li>GMT-03:00</li><li>GMT-02:00</li><li>GMT-01:00</li><li>GMT+00:00</li><li>GMT+01:00</li><li>GMT+02:00</li><li>GMT+03:30</li><li>GMT+04:00</li><li>GMT+04:30</li><li>GMT+05:00</li><li>GMT+05:30</li><li>GMT+05:45</li><li>GMT+06:00</li><li>GMT+06:30</li><li>GMT+07:00</li><li>GMT+08:00</li><li>GMT+09:00</li><li>GMT+09:30</li><li>GMT+10:00</li><li>GMT+10:30</li><li>GMT+11:00</li><li>GMT+11:30</li><li>GMT+12:00</li><li>GMT+12:45</li><li>GMT+13:00</li><li>GMT+14:00</li><li>UTC-11:00</li><li>UTC-10:00</li><li>UTC-09:00</li><li>UTC-08:00</li><li>UTC-12:00</li><li>UTC-07:00</li><li>UTC-06:00</li><li>UTC-05:00</li><li>UTC-04:30</li><li>UTC-04:00</li><li>UTC-03:30</li><li>UTC-03:00</li><li>UTC-02:00</li><li>UTC-01:00</li><li>UTC+00:00</li><li>UTC+01:00</li><li>UTC+02:00</li><li>UTC+03:00</li><li>UTC+03:30</li><li>UTC+04:00</li><li>UTC+04:30</li><li>UTC+05:00</li><li>UTC+05:45</li><li>UTC+06:00</li><li>UTC+06:30</li><li>UTC+07:00</li><li>UTC+08:00</li><li>UTC+09:00</li><li>UTC+09:30</li><li>UTC+10:00</li><li>UTC+11:00</li><li>UTC+12:00</li><li>UTC+13:00</li></ul>
        # @type TimeZone: String
        # @param DSLFilter: <p>预过滤处理-对写入COS原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :ShipperId, :Bucket, :Prefix, :Status, :ShipperName, :Interval, :MaxSize, :FilterRules, :Partition, :Compress, :Content, :FilenameMode, :StorageType, :RoleArn, :ExternalId, :TimeZone, :DSLFilter

        def initialize(shipperid=nil, bucket=nil, prefix=nil, status=nil, shippername=nil, interval=nil, maxsize=nil, filterrules=nil, partition=nil, compress=nil, content=nil, filenamemode=nil, storagetype=nil, rolearn=nil, externalid=nil, timezone=nil, dslfilter=nil)
          @ShipperId = shipperid
          @Bucket = bucket
          @Prefix = prefix
          @Status = status
          @ShipperName = shippername
          @Interval = interval
          @MaxSize = maxsize
          @FilterRules = filterrules
          @Partition = partition
          @Compress = compress
          @Content = content
          @FilenameMode = filenamemode
          @StorageType = storagetype
          @RoleArn = rolearn
          @ExternalId = externalid
          @TimeZone = timezone
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
          @Bucket = params['Bucket']
          @Prefix = params['Prefix']
          @Status = params['Status']
          @ShipperName = params['ShipperName']
          @Interval = params['Interval']
          @MaxSize = params['MaxSize']
          unless params['FilterRules'].nil?
            @FilterRules = []
            params['FilterRules'].each do |i|
              filterruleinfo_tmp = FilterRuleInfo.new
              filterruleinfo_tmp.deserialize(i)
              @FilterRules << filterruleinfo_tmp
            end
          end
          @Partition = params['Partition']
          unless params['Compress'].nil?
            @Compress = CompressInfo.new
            @Compress.deserialize(params['Compress'])
          end
          unless params['Content'].nil?
            @Content = ContentInfo.new
            @Content.deserialize(params['Content'])
          end
          @FilenameMode = params['FilenameMode']
          @StorageType = params['StorageType']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          @TimeZone = params['TimeZone']
          @DSLFilter = params['DSLFilter']
        end
      end

      # ModifyShipper返回参数结构体
      class ModifyShipperResponse < TencentCloud::Common::AbstractModel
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

      # ModifySplunkDeliver请求参数结构体
      class ModifySplunkDeliverRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param TopicId: <p>日志主题id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>投递任务名称name有以下限制：- 不能为空- 长度不大于256- 只能包含aA-zZ、下划线、-、0-9</p>
        # @type Name: String
        # @param Enable: <p>投递任务启用状态；0:禁用；1:启用</p>
        # @type Enable: Integer
        # @param NetInfo: <p>splunk投递任务-目标配置</p>
        # @type NetInfo: :class:`Tencentcloud::Cls.v20201016.models.NetInfo`
        # @param MetadataInfo: <p>splunk投递任务元信息</p>
        # @type MetadataInfo: :class:`Tencentcloud::Cls.v20201016.models.MetadataInfo`
        # @param HasServiceLog: <p>是否启用服务日志；1:关闭；2:开启</p>
        # @type HasServiceLog: Integer
        # @param IndexAck: <p>高级配置-是否启用索引器;<br>1-不开启；2-开启；默认为：1</p>
        # @type IndexAck: Integer
        # @param Source: <p>高级配置-数据来源；不超过64个字符</p>
        # @type Source: String
        # @param SourceType: <p>高级配置-数据来源类型；不超过64个字符</p>
        # @type SourceType: String
        # @param Index: <p>高级配置-Splunk写入的索引；不超过64个字符</p>
        # @type Index: String
        # @param Channel: <p>高级配置-通道。<br>需满足限制：如果启用索引器，该值不能为空</p>
        # @type Channel: String
        # @param DSLFilter: <p>预过滤处理-对写入 Splunk 原始数据进行预过滤处理</p>
        # @type DSLFilter: String
        # @param ExternalRole: <p>高级配置-跨账户投递用户角色授权信息</p><p>取值参考：<a href="https://console.cloud.tencent.com/cam/role/create?payloadType=account">新建自定义角色</a></p>
        # @type ExternalRole: :class:`Tencentcloud::Cls.v20201016.models.ExternalRole`

        attr_accessor :TaskId, :TopicId, :Name, :Enable, :NetInfo, :MetadataInfo, :HasServiceLog, :IndexAck, :Source, :SourceType, :Index, :Channel, :DSLFilter, :ExternalRole

        def initialize(taskid=nil, topicid=nil, name=nil, enable=nil, netinfo=nil, metadatainfo=nil, hasservicelog=nil, indexack=nil, source=nil, sourcetype=nil, index=nil, channel=nil, dslfilter=nil, externalrole=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @Enable = enable
          @NetInfo = netinfo
          @MetadataInfo = metadatainfo
          @HasServiceLog = hasservicelog
          @IndexAck = indexack
          @Source = source
          @SourceType = sourcetype
          @Index = index
          @Channel = channel
          @DSLFilter = dslfilter
          @ExternalRole = externalrole
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Enable = params['Enable']
          unless params['NetInfo'].nil?
            @NetInfo = NetInfo.new
            @NetInfo.deserialize(params['NetInfo'])
          end
          unless params['MetadataInfo'].nil?
            @MetadataInfo = MetadataInfo.new
            @MetadataInfo.deserialize(params['MetadataInfo'])
          end
          @HasServiceLog = params['HasServiceLog']
          @IndexAck = params['IndexAck']
          @Source = params['Source']
          @SourceType = params['SourceType']
          @Index = params['Index']
          @Channel = params['Channel']
          @DSLFilter = params['DSLFilter']
          unless params['ExternalRole'].nil?
            @ExternalRole = ExternalRole.new
            @ExternalRole.deserialize(params['ExternalRole'])
          end
        end
      end

      # ModifySplunkDeliver返回参数结构体
      class ModifySplunkDeliverResponse < TencentCloud::Common::AbstractModel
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

      # ModifyTopic请求参数结构体
      class ModifyTopicRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>主题ID- 通过<a href="https://cloud.tencent.com/document/product/614/56454">获取主题列表</a>获取主题Id。</p>
        # @type TopicId: String
        # @param TopicName: <p>主题名称<br>输入限制：</p><ul><li>不能为空字符串</li><li>不能包含字符&#39;|&#39;</li><li>不能使用以下名称[&quot;cls_service_log&quot;,&quot;loglistener_status&quot;,&quot;loglistener_alarm&quot;,&quot;loglistener_business&quot;,&quot;cls_service_metric&quot;]</li></ul>
        # @type TopicName: String
        # @param Tags: <p>标签描述列表，通过指定该参数可以同时绑定标签到相应的主题。最大支持10个标签键值对，并且不能有重复的键值对。</p>
        # @type Tags: Array
        # @param Status: <p>主题是否开启采集，true：开启采集；false：关闭采集。<br>控制台目前不支持修改此参数。</p>
        # @type Status: Boolean
        # @param AutoSplit: <p>是否开启自动分裂</p>
        # @type AutoSplit: Boolean
        # @param MaxSplitPartitions: <p>若开启最大分裂，该主题能够允许的最大分区数；<br>默认为50；必须为正数</p>
        # @type MaxSplitPartitions: Integer
        # @param Period: <p>生命周期，单位天，标准存储取值范围1~3600，低频存储取值范围7~3600。取值为3640时代表永久保存</p>
        # @type Period: Integer
        # @param StorageType: <p>存储类型：cold 低频存储，hot 标准存储</p>
        # @type StorageType: String
        # @param Describes: <p>主题描述</p>
        # @type Describes: String
        # @param HotPeriod: <p>0：日志主题关闭日志沉降。<br>非0：日志主题开启日志沉降后标准存储的天数。HotPeriod需要大于等于7，且小于Period。<br>仅在StorageType为 hot 时生效，指标主题不支持该配置。</p>
        # @type HotPeriod: Integer
        # @param IsWebTracking: <p>免鉴权开关。 false：关闭； true：开启。<br>开启后将支持指定操作匿名访问该日志主题。详情请参见<a href="https://cloud.tencent.com/document/product/614/41035">日志主题</a>。</p>
        # @type IsWebTracking: Boolean
        # @param Extends: <p>主题扩展信息</p>
        # @type Extends: :class:`Tencentcloud::Cls.v20201016.models.TopicExtendInfo`
        # @param PartitionCount: <p>主题分区数量。<br>默认为1；<br>取值范围及约束：</p><ul><li>当输入值&lt;=0，系统自动调整为1。</li><li>如果未传MaxSplitPartitions，需要PartitionCount&lt;=50；</li><li>如果传递了MaxSplitPartitions，需要PartitionCount&lt;=MaxSplitPartitions；</li></ul>
        # @type PartitionCount: Integer
        # @param CancelTopicAsyncTaskID: <p>取消切换存储任务的id</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取取消切换存储任务的id【Topics中的TopicAsyncTaskID字段】。</li></ul>
        # @type CancelTopicAsyncTaskID: String
        # @param Encryption: <p>加密相关参数。 支持加密地域并且开白用户可以传此参数，其他场景不能传递该参数。<br>只支持传入1：kms-cls 云产品秘钥加密</p>
        # @type Encryption: Integer
        # @param CustomKmsInfo: <p>用户自定义 KMS 密钥信息；为空则使用默认密钥（别名 KMS-CLS）</p><p>当参数 Encryption为 1 时生效</p>
        # @type CustomKmsInfo: :class:`Tencentcloud::Cls.v20201016.models.CustomKmsInfo`
        # @param IsSourceFrom: <p>开启记录公网来源ip和服务端接收时间</p>
        # @type IsSourceFrom: Boolean
        # @param BillingMode: <p>计费模式</p><p>枚举值：</p><ul><li>0： 按使用功能计费</li><li>1： 按原始日志量计费（目前仅面向少部分客户支持）</li></ul><p>默认值：0</p>
        # @type BillingMode: Integer

        attr_accessor :TopicId, :TopicName, :Tags, :Status, :AutoSplit, :MaxSplitPartitions, :Period, :StorageType, :Describes, :HotPeriod, :IsWebTracking, :Extends, :PartitionCount, :CancelTopicAsyncTaskID, :Encryption, :CustomKmsInfo, :IsSourceFrom, :BillingMode

        def initialize(topicid=nil, topicname=nil, tags=nil, status=nil, autosplit=nil, maxsplitpartitions=nil, period=nil, storagetype=nil, describes=nil, hotperiod=nil, iswebtracking=nil, extends=nil, partitioncount=nil, canceltopicasynctaskid=nil, encryption=nil, customkmsinfo=nil, issourcefrom=nil, billingmode=nil)
          @TopicId = topicid
          @TopicName = topicname
          @Tags = tags
          @Status = status
          @AutoSplit = autosplit
          @MaxSplitPartitions = maxsplitpartitions
          @Period = period
          @StorageType = storagetype
          @Describes = describes
          @HotPeriod = hotperiod
          @IsWebTracking = iswebtracking
          @Extends = extends
          @PartitionCount = partitioncount
          @CancelTopicAsyncTaskID = canceltopicasynctaskid
          @Encryption = encryption
          @CustomKmsInfo = customkmsinfo
          @IsSourceFrom = issourcefrom
          @BillingMode = billingmode
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @Status = params['Status']
          @AutoSplit = params['AutoSplit']
          @MaxSplitPartitions = params['MaxSplitPartitions']
          @Period = params['Period']
          @StorageType = params['StorageType']
          @Describes = params['Describes']
          @HotPeriod = params['HotPeriod']
          @IsWebTracking = params['IsWebTracking']
          unless params['Extends'].nil?
            @Extends = TopicExtendInfo.new
            @Extends.deserialize(params['Extends'])
          end
          @PartitionCount = params['PartitionCount']
          @CancelTopicAsyncTaskID = params['CancelTopicAsyncTaskID']
          @Encryption = params['Encryption']
          unless params['CustomKmsInfo'].nil?
            @CustomKmsInfo = CustomKmsInfo.new
            @CustomKmsInfo.deserialize(params['CustomKmsInfo'])
          end
          @IsSourceFrom = params['IsSourceFrom']
          @BillingMode = params['BillingMode']
        end
      end

      # ModifyTopic返回参数结构体
      class ModifyTopicResponse < TencentCloud::Common::AbstractModel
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

      # ModifyWebCallback请求参数结构体
      class ModifyWebCallbackRequest < TencentCloud::Common::AbstractModel
        # @param WebCallbackId: 告警渠道回调配置ID。-通过[获取告警渠道回调配置列表](https://cloud.tencent.com/document/api/614/115229)获取告警渠道回调配置ID
        # @type WebCallbackId: String
        # @param Name: 告警渠道回调配置名称。最大支持255个字节
        # @type Name: String
        # @param Type: 渠道类型

        # WeCom:企业微信;DingTalk:钉钉;Lark:飞书;Http:自定义回调;
        # @type Type: String
        # @param Webhook: 回调地址。
        # @type Webhook: String
        # @param Method: 请求方式。

        # 支持POST、PUT。

        # 注意：当Type为Http时，必填。
        # @type Method: String
        # @param Key: 秘钥信息。最大支持1024个字节
        # @type Key: String

        attr_accessor :WebCallbackId, :Name, :Type, :Webhook, :Method, :Key

        def initialize(webcallbackid=nil, name=nil, type=nil, webhook=nil, method=nil, key=nil)
          @WebCallbackId = webcallbackid
          @Name = name
          @Type = type
          @Webhook = webhook
          @Method = method
          @Key = key
        end

        def deserialize(params)
          @WebCallbackId = params['WebCallbackId']
          @Name = params['Name']
          @Type = params['Type']
          @Webhook = params['Webhook']
          @Method = params['Method']
          @Key = params['Key']
        end
      end

      # ModifyWebCallback返回参数结构体
      class ModifyWebCallbackResponse < TencentCloud::Common::AbstractModel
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

      # 提供多个Notice信息
      class MonitorNotice < TencentCloud::Common::AbstractModel
        # @param Notices: 以数组的形式提供MonitorNoticeRule
        # @type Notices: Array

        attr_accessor :Notices

        def initialize(notices=nil)
          @Notices = notices
        end

        def deserialize(params)
          unless params['Notices'].nil?
            @Notices = []
            params['Notices'].each do |i|
              monitornoticerule_tmp = MonitorNoticeRule.new
              monitornoticerule_tmp.deserialize(i)
              @Notices << monitornoticerule_tmp
            end
          end
        end
      end

      # 腾讯云可观测平台通知渠道组信息
      class MonitorNoticeRule < TencentCloud::Common::AbstractModel
        # @param NoticeId: <p>腾讯云可观测平台通知模板 ID</p>
        # @type NoticeId: String
        # @param ContentTmplId: <p>腾讯云可观测平台内容模板ID，为空时使用默认内容模板</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ContentTmplId: String
        # @param AlarmLevels: <p>告警级别,0:警告(Warn); 1:提醒(Info); 2:紧急 (Critical)</p>
        # @type AlarmLevels: Array

        attr_accessor :NoticeId, :ContentTmplId, :AlarmLevels

        def initialize(noticeid=nil, contenttmplid=nil, alarmlevels=nil)
          @NoticeId = noticeid
          @ContentTmplId = contenttmplid
          @AlarmLevels = alarmlevels
        end

        def deserialize(params)
          @NoticeId = params['NoticeId']
          @ContentTmplId = params['ContentTmplId']
          @AlarmLevels = params['AlarmLevels']
        end
      end

      # 告警策略中监控任务的执行时间点
      class MonitorTime < TencentCloud::Common::AbstractModel
        # @param Type: <p>执行周期， 可选值：<code>Period</code>、<code>Fixed</code>、<code>Cron</code>。</p><ul><li>Period：固定频率</li><li>Fixed：固定时间</li><li>Cron：Cron表达式</li></ul>
        # @type Type: String
        # @param Time: <p>执行的周期，或者定制执行的时间节点。单位为分钟，取值范围为1~1440。<br>当type为<code>Period</code>,<code>Fixed</code>时，time字段生效。</p>
        # @type Time: Integer
        # @param CronExpression: <p>执行的周期cron表达式。示例：<code>0/1 * * * *</code> 从左到右每个field的含义 Minutes field(分钟), Hours field(小时),Day of month field(日期),Month field(月份),Day of week field(星期)， 不支持秒级别。当type为<code>Cron</code>时，CronExpression字段生效。</p>
        # @type CronExpression: String

        attr_accessor :Type, :Time, :CronExpression

        def initialize(type=nil, time=nil, cronexpression=nil)
          @Type = type
          @Time = time
          @CronExpression = cronexpression
        end

        def deserialize(params)
          @Type = params['Type']
          @Time = params['Time']
          @CronExpression = params['CronExpression']
        end
      end

      # 多触发条件。
      class MultiCondition < TencentCloud::Common::AbstractModel
        # @param Condition: 触发条件。
        # @type Condition: String
        # @param AlarmLevel: 告警级别。0:警告(Warn); 1:提醒(Info); 2:紧急 (Critical)。

        # - 不填则默认为0。
        # @type AlarmLevel: Integer

        attr_accessor :Condition, :AlarmLevel

        def initialize(condition=nil, alarmlevel=nil)
          @Condition = condition
          @AlarmLevel = alarmlevel
        end

        def deserialize(params)
          @Condition = params['Condition']
          @AlarmLevel = params['AlarmLevel']
        end
      end

      # 多日志主题检索相关信息
      class MultiTopicSearchInformation < TencentCloud::Common::AbstractModel
        # @param TopicId: 要检索分析的日志主题ID
        # @type TopicId: String
        # @param Context: 透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时
        # @type Context: String

        attr_accessor :TopicId, :Context

        def initialize(topicid=nil, context=nil)
          @TopicId = topicid
          @Context = context
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Context = params['Context']
        end
      end

      # Splunk投递任务-目标配置网络信息相关
      class NetInfo < TencentCloud::Common::AbstractModel
        # @param Host: 网络地址
        # @type Host: String
        # @param Port: 端口
        # @type Port: Integer
        # @param Token: 认证token
        # @type Token: String
        # @param NetType: 网络类型;1：内网；2:外网
        # @type NetType: Integer
        # @param VpcId: 所属网络；如果网络类型为内网，该字段必填
        # @type VpcId: String
        # @param VirtualGatewayType: 网络服务类型；如果网络类型为内网，该字段必填
        # - 0:云上cvm
        # - 3:云上专线网关
        # - 11:云联网
        # - 1025:云上clb
        # @type VirtualGatewayType: Integer
        # @param IsSSL: 认证机制，是否使用SSL，默认不使用
        # @type IsSSL: Boolean

        attr_accessor :Host, :Port, :Token, :NetType, :VpcId, :VirtualGatewayType, :IsSSL

        def initialize(host=nil, port=nil, token=nil, nettype=nil, vpcid=nil, virtualgatewaytype=nil, isssl=nil)
          @Host = host
          @Port = port
          @Token = token
          @NetType = nettype
          @VpcId = vpcid
          @VirtualGatewayType = virtualgatewaytype
          @IsSSL = isssl
        end

        def deserialize(params)
          @Host = params['Host']
          @Port = params['Port']
          @Token = params['Token']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          @VirtualGatewayType = params['VirtualGatewayType']
          @IsSSL = params['IsSSL']
        end
      end

      # 网络应用任务详情
      class NetworkApplicationDetail < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: 网络应用Id
        # @type NetworkAppId: String
        # @param Name: 网络应用名称
        # @type Name: String
        # @param Region: 地域code
        # @type Region: String
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param LogsetId: 日志集id
        # @type LogsetId: String
        # @param Token: 应用token
        # @type Token: String
        # @param Uin: 主账号id
        # @type Uin: Integer
        # @param SubUin: 子账号id
        # @type SubUin: Integer
        # @param CreateTime: 创建时间，秒级时间戳
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间，秒级时间戳
        # @type UpdateTime: Integer

        attr_accessor :NetworkAppId, :Name, :Region, :TopicId, :LogsetId, :Token, :Uin, :SubUin, :CreateTime, :UpdateTime

        def initialize(networkappid=nil, name=nil, region=nil, topicid=nil, logsetid=nil, token=nil, uin=nil, subuin=nil, createtime=nil, updatetime=nil)
          @NetworkAppId = networkappid
          @Name = name
          @Region = region
          @TopicId = topicid
          @LogsetId = logsetid
          @Token = token
          @Uin = uin
          @SubUin = subuin
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
          @Name = params['Name']
          @Region = params['Region']
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Token = params['Token']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 网络应用任务信息
      class NetworkApplicationInfo < TencentCloud::Common::AbstractModel
        # @param NetworkAppId: 网络应用Id
        # @type NetworkAppId: String
        # @param Name: 网络应用名称
        # @type Name: String
        # @param Region: 地域code
        # @type Region: String
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param LogsetId: 日志集id
        # @type LogsetId: String
        # @param Uin: 主账号id
        # @type Uin: Integer
        # @param SubUin: 子账号id
        # @type SubUin: Integer
        # @param CreateTime: 创建时间，秒级时间戳
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间，秒级时间戳
        # @type UpdateTime: Integer

        attr_accessor :NetworkAppId, :Name, :Region, :TopicId, :LogsetId, :Uin, :SubUin, :CreateTime, :UpdateTime

        def initialize(networkappid=nil, name=nil, region=nil, topicid=nil, logsetid=nil, uin=nil, subuin=nil, createtime=nil, updatetime=nil)
          @NetworkAppId = networkappid
          @Name = name
          @Region = region
          @TopicId = topicid
          @LogsetId = logsetid
          @Uin = uin
          @SubUin = subuin
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @NetworkAppId = params['NetworkAppId']
          @Name = params['Name']
          @Region = params['Region']
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 网络打通信息
      class NetworkInfo < TencentCloud::Common::AbstractModel
        # @param NetworkType: <p>网络类型。 0：公网，1：内网</p>
        # @type NetworkType: Integer
        # @param VpcID: <p>私有网络id</p>
        # @type VpcID: String
        # @param AppID: <p>私有网络所属用户app id</p>
        # @type AppID: Integer
        # @param VirtualGatewayType: <p>网络服务类型。0：CVM，3：专线网关，11：云联网，1025：CLB</p>
        # @type VirtualGatewayType: Integer
        # @param VpcGatewayIndex: <p>专线网关id或者云联网id</p>
        # @type VpcGatewayIndex: String
        # @param PrivateDomainNames: <p>私有域名映射地址</p>
        # @type PrivateDomainNames: Array

        attr_accessor :NetworkType, :VpcID, :AppID, :VirtualGatewayType, :VpcGatewayIndex, :PrivateDomainNames

        def initialize(networktype=nil, vpcid=nil, appid=nil, virtualgatewaytype=nil, vpcgatewayindex=nil, privatedomainnames=nil)
          @NetworkType = networktype
          @VpcID = vpcid
          @AppID = appid
          @VirtualGatewayType = virtualgatewaytype
          @VpcGatewayIndex = vpcgatewayindex
          @PrivateDomainNames = privatedomainnames
        end

        def deserialize(params)
          @NetworkType = params['NetworkType']
          @VpcID = params['VpcID']
          @AppID = params['AppID']
          @VirtualGatewayType = params['VirtualGatewayType']
          @VpcGatewayIndex = params['VpcGatewayIndex']
          unless params['PrivateDomainNames'].nil?
            @PrivateDomainNames = []
            params['PrivateDomainNames'].each do |i|
              privatedomainnames_tmp = PrivateDomainNames.new
              privatedomainnames_tmp.deserialize(i)
              @PrivateDomainNames << privatedomainnames_tmp
            end
          end
        end
      end

      # 通知内容模板详细配置
      class NoticeContent < TencentCloud::Common::AbstractModel
        # @param Type: 渠道类型

        # Email:邮件;Sms:短信;WeChat:微信;Phone:电话;WeCom:企业微信;DingTalk:钉钉;Lark:飞书;Http:自定义回调;
        # @type Type: String
        # @param TriggerContent: 告警触发通知内容模板。
        # @type TriggerContent: :class:`Tencentcloud::Cls.v20201016.models.NoticeContentInfo`
        # @param RecoveryContent: 告警恢复通知内容模板。
        # @type RecoveryContent: :class:`Tencentcloud::Cls.v20201016.models.NoticeContentInfo`

        attr_accessor :Type, :TriggerContent, :RecoveryContent

        def initialize(type=nil, triggercontent=nil, recoverycontent=nil)
          @Type = type
          @TriggerContent = triggercontent
          @RecoveryContent = recoverycontent
        end

        def deserialize(params)
          @Type = params['Type']
          unless params['TriggerContent'].nil?
            @TriggerContent = NoticeContentInfo.new
            @TriggerContent.deserialize(params['TriggerContent'])
          end
          unless params['RecoveryContent'].nil?
            @RecoveryContent = NoticeContentInfo.new
            @RecoveryContent.deserialize(params['RecoveryContent'])
          end
        end
      end

      # 通知模板内容
      class NoticeContentInfo < TencentCloud::Common::AbstractModel
        # @param Title: 通知内容模板标题信息。
        # 部分通知渠道类型不支持“标题”，请参照[腾讯云控制台页面](https://console.cloud.tencent.com/cls/alarm/notice-template)。
        # @type Title: String
        # @param Content: 通知内容模板正文信息。
        # @type Content: String
        # @param Headers: 请求头（Request Headers）：在HTTP请求中，请求头包含了客户端向服务器发送的附加信息，如用户代理、授权凭证、期望的响应格式等。
        # 仅“自定义回调”支持该配置。
        # @type Headers: Array

        attr_accessor :Title, :Content, :Headers

        def initialize(title=nil, content=nil, headers=nil)
          @Title = title
          @Content = content
          @Headers = headers
        end

        def deserialize(params)
          @Title = params['Title']
          @Content = params['Content']
          @Headers = params['Headers']
        end
      end

      # 通知内容模板信息
      class NoticeContentTemplate < TencentCloud::Common::AbstractModel
        # @param NoticeContentId: 通知内容模板ID。
        # @type NoticeContentId: String
        # @param Name: 通知内容模板名称
        # @type Name: String
        # @param Type: 语言类型。

        # 0： 中文
        # 1： 英文
        # @type Type: Integer
        # @param NoticeContents: 通知内容模板信息。
        # @type NoticeContents: Array
        # @param Flag: 通知内容模板标记。

        # 0： 用户自定义
        # 1： 系统内置
        # @type Flag: Integer
        # @param Uin: 创建者主账号。
        # @type Uin: Integer
        # @param SubUin: 创建/修改者子账号。
        # @type SubUin: Integer
        # @param CreateTime: 创建时间 秒级(s)时间戳。
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间 秒级(s)时间戳。
        # @type UpdateTime: Integer

        attr_accessor :NoticeContentId, :Name, :Type, :NoticeContents, :Flag, :Uin, :SubUin, :CreateTime, :UpdateTime

        def initialize(noticecontentid=nil, name=nil, type=nil, noticecontents=nil, flag=nil, uin=nil, subuin=nil, createtime=nil, updatetime=nil)
          @NoticeContentId = noticecontentid
          @Name = name
          @Type = type
          @NoticeContents = noticecontents
          @Flag = flag
          @Uin = uin
          @SubUin = subuin
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @NoticeContentId = params['NoticeContentId']
          @Name = params['Name']
          @Type = params['Type']
          unless params['NoticeContents'].nil?
            @NoticeContents = []
            params['NoticeContents'].each do |i|
              noticecontent_tmp = NoticeContent.new
              noticecontent_tmp.deserialize(i)
              @NoticeContents << noticecontent_tmp
            end
          end
          @Flag = params['Flag']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 告警通知接收者信息
      class NoticeReceiver < TencentCloud::Common::AbstractModel
        # @param ReceiverType: 接受者类型。可选值：
        # -  Uin - 用户ID
        # - Group - 用户组ID
        # 暂不支持其余接收者类型。
        # @type ReceiverType: String
        # @param ReceiverIds: 接收者。
        # 当ReceiverType为Uin时，ReceiverIds的值为用户uid。[子用户信息查询](https://cloud.tencent.com/document/api/598/53486)
        # 当ReceiverType为Group时，ReceiverIds的值为用户组id。[CAM用户组](https://cloud.tencent.com/document/product/598/34589)
        # @type ReceiverIds: Array
        # @param ReceiverChannels: 通知接收渠道。
        # - Email - 邮件
        # - Sms - 短信
        # - WeChat - 微信
        # - Phone - 电话
        # @type ReceiverChannels: Array
        # @param NoticeContentId: 通知内容模板ID，使用Default-zh引用默认模板（中文），使用Default-en引用DefaultTemplate(English)。-通过[获取通知内容模板](https://cloud.tencent.com/document/product/614/111714)获取通知内容模板ID
        # @type NoticeContentId: String
        # @param StartTime: 允许接收信息的开始时间。格式：`15:04:05`。必填
        # @type StartTime: String
        # @param EndTime: 允许接收信息的结束时间。格式：`15:04:05`。必填
        # @type EndTime: String
        # @param Index: 位序。

        # - 入参时无效。
        # - 出参时有效。
        # @type Index: Integer

        attr_accessor :ReceiverType, :ReceiverIds, :ReceiverChannels, :NoticeContentId, :StartTime, :EndTime, :Index

        def initialize(receivertype=nil, receiverids=nil, receiverchannels=nil, noticecontentid=nil, starttime=nil, endtime=nil, index=nil)
          @ReceiverType = receivertype
          @ReceiverIds = receiverids
          @ReceiverChannels = receiverchannels
          @NoticeContentId = noticecontentid
          @StartTime = starttime
          @EndTime = endtime
          @Index = index
        end

        def deserialize(params)
          @ReceiverType = params['ReceiverType']
          @ReceiverIds = params['ReceiverIds']
          @ReceiverChannels = params['ReceiverChannels']
          @NoticeContentId = params['NoticeContentId']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Index = params['Index']
        end
      end

      # 通知规则
      class NoticeRule < TencentCloud::Common::AbstractModel
        # @param Rule: 匹配规则 JSON串。
        # **rule规则树格式为嵌套结构体JSON字符串**
        # `{"Value":"AND","Type":"Operation","Children":[{"Value":"OR","Type":"Operation","Children":[{"Type":"Condition","Value":"Level","Children":[{"Value":"In","Type":"Compare"},{"Value":"[1,0]","Type":"Value"}]},{"Type":"Condition","Value":"Level","Children":[{"Value":"NotIn","Type":"Compare"},{"Value":"[2]","Type":"Value"}]}]}]}`

        # **rule规则树限制规则如下**：
        # - 顶层rule中Type可取值：`Condition`，`Operation`
        # - Type为`Operation`的子节点支持的Type可取值：`Condition`，`Operation`
        # - Type为`Condition`的子节点支持的Type可取值：`String`，`Compare`，`Array`，`TimeRange`，`Value`，`Key`
        # - 其他Type无子节点
        # - 当rule Type为`Operation`时，value可取值：`AND`，`OR`
        # - 当rule Type为`Condition`时，value不可为空，子节点个数不能小于2
        #     - 当子节点Type为  `Compare` 时，value可取值：`>`，`<`，`>=`，`<=`，`=`，`!=`，`Between`，`NotBetween`，`=~`，`!=~`，`In`，`NotIn`
        #     - value为`Between`，`NotBetween`时，下一个子节点value必须是长度为2的数组
        #     - value为`=~`，`!=~`时，下一个子节点value必须是一个正则表达式
        #     - value为`In`，`NotIn`时， 下一个子节点value必须是一个数组

        # **业务参数含义**：
        # - Type：Condition 表示是规则条件，Value：Level 表示告警等级
        #     - 子节点Type支持`Compare`，Value支持`In`，`NotIn`
        #     - 下一个子节点value支持的值：0（警告），1（提醒），2 （紧急）
        # 以下示例表示：告警等级属于提醒
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"Level\",\"Children\":[{\"Value\":\"In\",\"Type\":\"Compare\"},{\"Value\":\"[1]\",\"Type\":\"Value\"}]}]}`

        # - Type：Condition 表示是规则条件，Value：NotifyType 表示通知类型
        #     - 子节点Type支持`Compare`，Value支持`In`，`NotIn`
        #     - 下一个子节点value支持的值：1（告警通知），2 （恢复通知）
        # 以下示例表示：通知类型属于告警通知或通知类型不属于恢复通知
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"NotifyType\",\"Children\":[{\"Value\":\"In\",\"Type\":\"Compare\"},{\"Value\":\"[1]\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"NotifyType\",\"Children\":[{\"Value\":\"NotIn\",\"Type\":\"Compare\"},{\"Value\":\"[2]\",\"Type\":\"Value\"}]}]}]}`

        # - Type：Condition 表示是规则条件，Value：AlarmID 表示告警策略
        #     - 子节点Type支持`Compare`，Value支持`In`，`NotIn`
        #     - 下一个子节点value支持的值：告警策略id数组
        # 以下示例表示：告警策略属于alarm-53af048c-254b-4c73-bb48-xxx,alarm-6dfa8bc5-08da-4d64-b6cb-xxx或告警策略不属于alarm-1036314c-1e49-4cee-a8fb-xxx
        # `"{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"AlarmID\",\"Children\":[{\"Value\":\"In\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"alarm-53af048c-254b-4c73-bb48-xxx\\\",\\\"alarm-6dfa8bc5-08da-4d64-b6cb-xxx\\\"]\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"AlarmID\",\"Children\":[{\"Value\":\"NotIn\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"alarm-1036314c-1e49-4cee-a8fb-xxx\\\"]\",\"Type\":\"Value\"}]}]}]}"`

        # - Type：Condition 表示是规则条件，Value：AlarmName 表示告警策略名称
        #     - 子节点Type支持`Compare`，Value支持`=~`，`!=~`
        #     - 下一个子节点value支持的值：必须是正则表达式
        # 以下示例表示：告警策略名称正则匹配^test$或告警策略名称正则不匹配^hahaha$
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"AlarmName\",\"Children\":[{\"Value\":\"=~\",\"Type\":\"Compare\"},{\"Value\":\"^test$\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"AlarmName\",\"Children\":[{\"Value\":\"!=~\",\"Type\":\"Compare\"},{\"Value\":\"^hahaha$\",\"Type\":\"Value\"}]}]}]}`

        # - Type：Condition 表示是规则条件，Value：Label 表示告警分类字段
        #     - 子节点Type支持`Compare`，Value支持`In`，`NotIn`，`=~`，`!=~`
        #     - 下一个子节点value支持的值：`In`，`NotIn` 时value是数组，`=~`，`!=~`时value是正则表达式
        # 以下示例表示：告警分类字段key1属于v1或告警分类字段key2不属于v2或告警分类字段key3正则匹配^test$或告警分类字段key4正则不匹配^hahaha$
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"Label\",\"Children\":[{\"Value\":\"key1\",\"Type\":\"Key\"},{\"Value\":\"In\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"v1\\\"]\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Label\",\"Children\":[{\"Value\":\"key2\",\"Type\":\"Key\"},{\"Value\":\"NotIn\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"v2\\\"]\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Label\",\"Children\":[{\"Value\":\"key3\",\"Type\":\"Key\"},{\"Value\":\"=~\",\"Type\":\"Compare\"},{\"Value\":\"^test$\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Label\",\"Children\":[{\"Value\":\"key4\",\"Type\":\"Key\"},{\"Value\":\"!=~\",\"Type\":\"Compare\"},{\"Value\":\"^hahaha$\",\"Type\":\"Value\"}]}]}]}`

        # - Type：Condition 表示是规则条件，Value：NotifyTime 表示通知时间
        #     - 子节点Type支持`Compare`，Value支持`Between `，`NotBetween `
        #     - 下一个子节点value支持的值：长度为2，格式为`14:20:36`的字符串数组
        # 以下示例表示：通知时间在指定范围内14:18:36至14:33:36或通知时间不在指定范围内14:20:36至14:30:36
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"NotifyTime\",\"Children\":[{\"Value\":\"Between\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"14:18:36\\\",\\\"14:33:36\\\"]\",\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"NotifyTime\",\"Children\":[{\"Value\":\"NotBetween\",\"Type\":\"Compare\"},{\"Value\":\"[\\\"14:20:36\\\",\\\"14:30:36\\\"]\",\"Type\":\"Value\"}]}]}]}`

        # - Type：Condition 表示是规则条件，Value：Duration 表示告警持续时间
        #     - 子节点Type支持`Compare`，Value支持`>`，`<`，`>=`，`<=`
        #     - 下一个子节点value支持的值：整型值单位分钟
        # 以下示例表示：告警持续时间大于1分钟或告警持续时间大于等于2分钟或告警持续时间小于3分钟或告警持续时间小于等于4分钟
        # `{\"Value\":\"AND\",\"Type\":\"Operation\",\"Children\":[{\"Value\":\"OR\",\"Type\":\"Operation\",\"Children\":[{\"Type\":\"Condition\",\"Value\":\"Duration\",\"Children\":[{\"Value\":\">\",\"Type\":\"Compare\"},{\"Value\":1,\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Duration\",\"Children\":[{\"Value\":\">=\",\"Type\":\"Compare\"},{\"Value\":2,\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Duration\",\"Children\":[{\"Value\":\"<\",\"Type\":\"Compare\"},{\"Value\":3,\"Type\":\"Value\"}]},{\"Type\":\"Condition\",\"Value\":\"Duration\",\"Children\":[{\"Value\":\"<=\",\"Type\":\"Compare\"},{\"Value\":4,\"Type\":\"Value\"}]}]}]}`
        # @type Rule: String
        # @param NoticeReceivers: 告警通知接收者信息。
        # @type NoticeReceivers: Array
        # @param WebCallbacks: 告警通知模板回调信息，包括企业微信、钉钉、飞书。
        # @type WebCallbacks: Array
        # @param Escalate: 告警升级开关。`true`：开启告警升级、`false`：关闭告警升级，默认：false
        # @type Escalate: Boolean
        # @param Type: 告警升级条件。`1`：无人认领且未恢复、`2`：未恢复，默认为1
        # - 无人认领且未恢复：告警没有恢复并且没有人认领则升级
        # - 未恢复：当前告警持续未恢复则升级
        # @type Type: Integer
        # @param Interval: 告警升级间隔。单位：分钟，范围`[1，14400]`
        # @type Interval: Integer
        # @param EscalateNotice: 告警升级后下一个环节的通知渠道配置
        # @type EscalateNotice: :class:`Tencentcloud::Cls.v20201016.models.EscalateNoticeInfo`

        attr_accessor :Rule, :NoticeReceivers, :WebCallbacks, :Escalate, :Type, :Interval, :EscalateNotice

        def initialize(rule=nil, noticereceivers=nil, webcallbacks=nil, escalate=nil, type=nil, interval=nil, escalatenotice=nil)
          @Rule = rule
          @NoticeReceivers = noticereceivers
          @WebCallbacks = webcallbacks
          @Escalate = escalate
          @Type = type
          @Interval = interval
          @EscalateNotice = escalatenotice
        end

        def deserialize(params)
          @Rule = params['Rule']
          unless params['NoticeReceivers'].nil?
            @NoticeReceivers = []
            params['NoticeReceivers'].each do |i|
              noticereceiver_tmp = NoticeReceiver.new
              noticereceiver_tmp.deserialize(i)
              @NoticeReceivers << noticereceiver_tmp
            end
          end
          unless params['WebCallbacks'].nil?
            @WebCallbacks = []
            params['WebCallbacks'].each do |i|
              webcallback_tmp = WebCallback.new
              webcallback_tmp.deserialize(i)
              @WebCallbacks << webcallback_tmp
            end
          end
          @Escalate = params['Escalate']
          @Type = params['Type']
          @Interval = params['Interval']
          unless params['EscalateNotice'].nil?
            @EscalateNotice = EscalateNoticeInfo.new
            @EscalateNotice.deserialize(params['EscalateNotice'])
          end
        end
      end

      # OpenClawService请求参数结构体
      class OpenClawServiceRequest < TencentCloud::Common::AbstractModel
        # @param Tag: <p>标签类型</p><p>枚举值：</p><ul><li>OpenClaw： OpenClaw类型</li><li>ClawPro： ClawPro类型</li></ul>
        # @type Tag: String
        # @param EnableTrace: <p>是否创建 trace 主题，默认为 false</p><p>枚举值：</p><ul><li>true： 创建trace 主题</li><li>false： 不创建trace 主题</li></ul>
        # @type EnableTrace: Boolean

        attr_accessor :Tag, :EnableTrace

        def initialize(tag=nil, enabletrace=nil)
          @Tag = tag
          @EnableTrace = enabletrace
        end

        def deserialize(params)
          @Tag = params['Tag']
          @EnableTrace = params['EnableTrace']
        end
      end

      # OpenClawService返回参数结构体
      class OpenClawServiceResponse < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集id</p><p><a href="https://cloud.tencent.com/document/product/614/41034">日志集文档</a></p>
        # @type LogsetId: String
        # @param LogsetName: <p>日志集名称</p>
        # @type LogsetName: String
        # @param TopicId: <p>日志主题id</p><p><a href="https://cloud.tencent.com/document/product/614/41035">日志主题文档</a></p>
        # @type TopicId: String
        # @param TopicName: <p>日志主题名称</p>
        # @type TopicName: String
        # @param MetricTopicId: <p>指标主题id</p><p><a href="https://cloud.tencent.com/document/product/614/90328">指标主题文档</a></p>
        # @type MetricTopicId: String
        # @param MetricTopicName: <p>指标主题名称</p>
        # @type MetricTopicName: String
        # @param MachineGroupId: <p>机器组id</p><p><a href="https://cloud.tencent.com/document/product/614/17412">机器组文档</a></p>
        # @type MachineGroupId: String
        # @param MachineGroupName: <p>机器组名称</p>
        # @type MachineGroupName: String
        # @param AppLogConfigId: <p>采集配置id。应用日志</p><p><a href="https://cloud.tencent.com/document/product/614/33494">采集概述文档</a> - <a href="https://cloud.tencent.com/document/product/614/57497">LogListener 采集配置导入</a></p>
        # @type AppLogConfigId: String
        # @param AppLogConfigName: <p>采集配置名称。应用日志</p>
        # @type AppLogConfigName: String
        # @param SessionLogConfigId: <p>采集配置id。会话日志</p><p><a href="https://cloud.tencent.com/document/product/614/33494">采集概述文档</a> - <a href="https://cloud.tencent.com/document/product/614/57497">LogListener 采集配置导入</a></p>
        # @type SessionLogConfigId: String
        # @param SessionLogConfigName: <p>采集配置名称。会话日志</p>
        # @type SessionLogConfigName: String
        # @param TraceTopicId: <p>trace 主题 ID</p>
        # @type TraceTopicId: String
        # @param TraceTopicName: <p>trace 主题名称</p>
        # @type TraceTopicName: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogsetId, :LogsetName, :TopicId, :TopicName, :MetricTopicId, :MetricTopicName, :MachineGroupId, :MachineGroupName, :AppLogConfigId, :AppLogConfigName, :SessionLogConfigId, :SessionLogConfigName, :TraceTopicId, :TraceTopicName, :RequestId

        def initialize(logsetid=nil, logsetname=nil, topicid=nil, topicname=nil, metrictopicid=nil, metrictopicname=nil, machinegroupid=nil, machinegroupname=nil, applogconfigid=nil, applogconfigname=nil, sessionlogconfigid=nil, sessionlogconfigname=nil, tracetopicid=nil, tracetopicname=nil, requestid=nil)
          @LogsetId = logsetid
          @LogsetName = logsetname
          @TopicId = topicid
          @TopicName = topicname
          @MetricTopicId = metrictopicid
          @MetricTopicName = metrictopicname
          @MachineGroupId = machinegroupid
          @MachineGroupName = machinegroupname
          @AppLogConfigId = applogconfigid
          @AppLogConfigName = applogconfigname
          @SessionLogConfigId = sessionlogconfigid
          @SessionLogConfigName = sessionlogconfigname
          @TraceTopicId = tracetopicid
          @TraceTopicName = tracetopicname
          @RequestId = requestid
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @MetricTopicId = params['MetricTopicId']
          @MetricTopicName = params['MetricTopicName']
          @MachineGroupId = params['MachineGroupId']
          @MachineGroupName = params['MachineGroupName']
          @AppLogConfigId = params['AppLogConfigId']
          @AppLogConfigName = params['AppLogConfigName']
          @SessionLogConfigId = params['SessionLogConfigId']
          @SessionLogConfigName = params['SessionLogConfigName']
          @TraceTopicId = params['TraceTopicId']
          @TraceTopicName = params['TraceTopicName']
          @RequestId = params['RequestId']
        end
      end

      # OpenClsService请求参数结构体
      class OpenClsServiceRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # OpenClsService返回参数结构体
      class OpenClsServiceResponse < TencentCloud::Common::AbstractModel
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

      # OpenKafkaConsumer请求参数结构体
      class OpenKafkaConsumerRequest < TencentCloud::Common::AbstractModel
        # @param FromTopicId: <p>日志主题Id。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a> 获取日志主题Id。</li><li>通过 <a href="https://cloud.tencent.com/document/product/614/56456">创建日志主题</a> 获取日志主题Id。</li></ul>
        # @type FromTopicId: String
        # @param Compression: <p>压缩方式[0:NONE；2:SNAPPY；3:LZ4]，默认：0</p>
        # @type Compression: Integer
        # @param ConsumerContent: <p>kafka协议消费数据格式</p>
        # @type ConsumerContent: :class:`Tencentcloud::Cls.v20201016.models.KafkaConsumerContent`
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。 默认值：2</p>
        # @type HasServicesLog: Integer
        # @param EnableInternetConsume: <p>外网消费开关，默认开启</p>
        # @type EnableInternetConsume: Boolean
        # @param EnableIntranetConsume: <p>内网消费开关，默认开启</p>
        # @type EnableIntranetConsume: Boolean
        # @param ScopeType: <p>消费范围类型，0:最新；1:历史+最新；默认值:0</p>
        # @type ScopeType: Integer

        attr_accessor :FromTopicId, :Compression, :ConsumerContent, :HasServicesLog, :EnableInternetConsume, :EnableIntranetConsume, :ScopeType

        def initialize(fromtopicid=nil, compression=nil, consumercontent=nil, hasserviceslog=nil, enableinternetconsume=nil, enableintranetconsume=nil, scopetype=nil)
          @FromTopicId = fromtopicid
          @Compression = compression
          @ConsumerContent = consumercontent
          @HasServicesLog = hasserviceslog
          @EnableInternetConsume = enableinternetconsume
          @EnableIntranetConsume = enableintranetconsume
          @ScopeType = scopetype
        end

        def deserialize(params)
          @FromTopicId = params['FromTopicId']
          @Compression = params['Compression']
          unless params['ConsumerContent'].nil?
            @ConsumerContent = KafkaConsumerContent.new
            @ConsumerContent.deserialize(params['ConsumerContent'])
          end
          @HasServicesLog = params['HasServicesLog']
          @EnableInternetConsume = params['EnableInternetConsume']
          @EnableIntranetConsume = params['EnableIntranetConsume']
          @ScopeType = params['ScopeType']
        end
      end

      # OpenKafkaConsumer返回参数结构体
      class OpenKafkaConsumerResponse < TencentCloud::Common::AbstractModel
        # @param TopicID: <p>KafkaConsumer 消费时使用的Topic参数</p>
        # @type TopicID: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TopicID, :RequestId

        def initialize(topicid=nil, requestid=nil)
          @TopicID = topicid
          @RequestId = requestid
        end

        def deserialize(params)
          @TopicID = params['TopicID']
          @RequestId = params['RequestId']
        end
      end

      # Parquet内容
      class ParquetInfo < TencentCloud::Common::AbstractModel
        # @param ParquetKeyInfo: ParquetKeyInfo数组
        # @type ParquetKeyInfo: Array

        attr_accessor :ParquetKeyInfo

        def initialize(parquetkeyinfo=nil)
          @ParquetKeyInfo = parquetkeyinfo
        end

        def deserialize(params)
          unless params['ParquetKeyInfo'].nil?
            @ParquetKeyInfo = []
            params['ParquetKeyInfo'].each do |i|
              parquetkeyinfo_tmp = ParquetKeyInfo.new
              parquetkeyinfo_tmp.deserialize(i)
              @ParquetKeyInfo << parquetkeyinfo_tmp
            end
          end
        end
      end

      # Parquet内容描述
      class ParquetKeyInfo < TencentCloud::Common::AbstractModel
        # @param KeyName: 键值名称
        # @type KeyName: String
        # @param KeyType: 数据类型，目前支持6种类型：string、boolean、int32、int64、float、double
        # @type KeyType: String
        # @param KeyNonExistingField: 解析失败赋值信息
        # @type KeyNonExistingField: String

        attr_accessor :KeyName, :KeyType, :KeyNonExistingField

        def initialize(keyname=nil, keytype=nil, keynonexistingfield=nil)
          @KeyName = keyname
          @KeyType = keytype
          @KeyNonExistingField = keynonexistingfield
        end

        def deserialize(params)
          @KeyName = params['KeyName']
          @KeyType = params['KeyType']
          @KeyNonExistingField = params['KeyNonExistingField']
        end
      end

      # 日志主题分区信息
      class PartitionInfo < TencentCloud::Common::AbstractModel
        # @param PartitionId: 分区ID
        # @type PartitionId: Integer
        # @param Status: 分区的状态（readwrite或者是readonly）
        # @type Status: String
        # @param InclusiveBeginKey: 分区哈希键起始key
        # @type InclusiveBeginKey: String
        # @param ExclusiveEndKey: 分区哈希键结束key
        # @type ExclusiveEndKey: String
        # @param CreateTime: 分区创建时间
        # 时间格式：yyyy-MM-dd HH:mm:ss
        # @type CreateTime: String
        # @param LastWriteTime: 只读分区数据停止写入时间
        # 时间格式：yyyy-MM-dd HH:mm:ss
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastWriteTime: String

        attr_accessor :PartitionId, :Status, :InclusiveBeginKey, :ExclusiveEndKey, :CreateTime, :LastWriteTime

        def initialize(partitionid=nil, status=nil, inclusivebeginkey=nil, exclusiveendkey=nil, createtime=nil, lastwritetime=nil)
          @PartitionId = partitionid
          @Status = status
          @InclusiveBeginKey = inclusivebeginkey
          @ExclusiveEndKey = exclusiveendkey
          @CreateTime = createtime
          @LastWriteTime = lastwritetime
        end

        def deserialize(params)
          @PartitionId = params['PartitionId']
          @Status = params['Status']
          @InclusiveBeginKey = params['InclusiveBeginKey']
          @ExclusiveEndKey = params['ExclusiveEndKey']
          @CreateTime = params['CreateTime']
          @LastWriteTime = params['LastWriteTime']
        end
      end

      # PartitionOffsetInfo
      class PartitionOffsetInfo < TencentCloud::Common::AbstractModel
        # @param PartitionId: 分区id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PartitionId: Integer
        # @param Offset: offset点位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Offset: Integer

        attr_accessor :PartitionId, :Offset

        def initialize(partitionid=nil, offset=nil)
          @PartitionId = partitionid
          @Offset = offset
        end

        def deserialize(params)
          @PartitionId = params['PartitionId']
          @Offset = params['Offset']
        end
      end

      # PreviewKafkaRecharge请求参数结构体
      class PreviewKafkaRechargeRequest < TencentCloud::Common::AbstractModel
        # @param PreviewType: <p>预览类型，1：源数据预览；2：导出结果预览。</p>
        # @type PreviewType: Integer
        # @param KafkaType: <p>导入Kafka类型，0：腾讯云CKafka；1：用户自建Kafka。</p>
        # @type KafkaType: Integer
        # @param UserKafkaTopics: <p>用户需要导入的Kafka相关topic列表，多个topic之间使用半角逗号隔开。<br>最多支持100个。</p>
        # @type UserKafkaTopics: String
        # @param Offset: <p>导入数据位置，-2：最早；-1：最晚。</p>
        # @type Offset: Integer
        # @param KafkaInstance: <p>腾讯云CKafka实例ID，当KafkaType为0时参数KafkaInstance有效且必填。</p><ul><li>通过 <a href="https://cloud.tencent.com/document/product/597/40835">获取实例列表信息</a> 获取实例id。</li></ul>
        # @type KafkaInstance: String
        # @param ServerAddr: <p>服务地址。<br>KafkaType为1时ServerAddr必填。</p>
        # @type ServerAddr: String
        # @param IsEncryptionAddr: <p>ServerAddr是否为加密连接。<br>KafkaType为1时有效。</p>
        # @type IsEncryptionAddr: Boolean
        # @param Protocol: <p>加密访问协议。<br>KafkaType为1并且IsEncryptionAddr为true时Protocol必填。</p>
        # @type Protocol: :class:`Tencentcloud::Cls.v20201016.models.KafkaProtocolInfo`
        # @param ConsumerGroupName: <p>用户Kafka消费组。</p><ul><li>消费组是 Kafka 提供的可扩展且具有容错性的消费者机制，一个消费组中存在多个消费者，组内的所有消费者共同消费订阅 Topic 中的消息。一个消费者可同时消费多个 Partition，但一个 Partition 只能被消费组内的一个消费者消费。</li></ul>
        # @type ConsumerGroupName: String
        # @param LogRechargeRule: <p>日志导入规则</p>
        # @type LogRechargeRule: :class:`Tencentcloud::Cls.v20201016.models.LogRechargeRuleInfo`
        # @param NetworkInfo: <p>网络连接参数</p>
        # @type NetworkInfo: :class:`Tencentcloud::Cls.v20201016.models.NetworkInfo`
        # @param UserKafkaMeta: <p>用户kafka拓展信息</p>
        # @type UserKafkaMeta: :class:`Tencentcloud::Cls.v20201016.models.UserKafkaMeta`

        attr_accessor :PreviewType, :KafkaType, :UserKafkaTopics, :Offset, :KafkaInstance, :ServerAddr, :IsEncryptionAddr, :Protocol, :ConsumerGroupName, :LogRechargeRule, :NetworkInfo, :UserKafkaMeta

        def initialize(previewtype=nil, kafkatype=nil, userkafkatopics=nil, offset=nil, kafkainstance=nil, serveraddr=nil, isencryptionaddr=nil, protocol=nil, consumergroupname=nil, logrechargerule=nil, networkinfo=nil, userkafkameta=nil)
          @PreviewType = previewtype
          @KafkaType = kafkatype
          @UserKafkaTopics = userkafkatopics
          @Offset = offset
          @KafkaInstance = kafkainstance
          @ServerAddr = serveraddr
          @IsEncryptionAddr = isencryptionaddr
          @Protocol = protocol
          @ConsumerGroupName = consumergroupname
          @LogRechargeRule = logrechargerule
          @NetworkInfo = networkinfo
          @UserKafkaMeta = userkafkameta
        end

        def deserialize(params)
          @PreviewType = params['PreviewType']
          @KafkaType = params['KafkaType']
          @UserKafkaTopics = params['UserKafkaTopics']
          @Offset = params['Offset']
          @KafkaInstance = params['KafkaInstance']
          @ServerAddr = params['ServerAddr']
          @IsEncryptionAddr = params['IsEncryptionAddr']
          unless params['Protocol'].nil?
            @Protocol = KafkaProtocolInfo.new
            @Protocol.deserialize(params['Protocol'])
          end
          @ConsumerGroupName = params['ConsumerGroupName']
          unless params['LogRechargeRule'].nil?
            @LogRechargeRule = LogRechargeRuleInfo.new
            @LogRechargeRule.deserialize(params['LogRechargeRule'])
          end
          unless params['NetworkInfo'].nil?
            @NetworkInfo = NetworkInfo.new
            @NetworkInfo.deserialize(params['NetworkInfo'])
          end
          unless params['UserKafkaMeta'].nil?
            @UserKafkaMeta = UserKafkaMeta.new
            @UserKafkaMeta.deserialize(params['UserKafkaMeta'])
          end
        end
      end

      # PreviewKafkaRecharge返回参数结构体
      class PreviewKafkaRechargeResponse < TencentCloud::Common::AbstractModel
        # @param LogSample: <p>日志样例，PreviewType为2时返回</p>
        # @type LogSample: String
        # @param LogData: <p>日志预览结果</p>
        # @type LogData: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :LogSample, :LogData, :RequestId

        def initialize(logsample=nil, logdata=nil, requestid=nil)
          @LogSample = logsample
          @LogData = logdata
          @RequestId = requestid
        end

        def deserialize(params)
          @LogSample = params['LogSample']
          @LogData = params['LogData']
          @RequestId = params['RequestId']
        end
      end

      # 预览数据详情
      class PreviewLogStatistic < TencentCloud::Common::AbstractModel
        # @param LogContent: 日志内容
        # @type LogContent: String
        # @param LineNum: 行号。从0开始
        # @type LineNum: Integer
        # @param DstTopicId: 目标日志主题ID
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type DstTopicId: String
        # @param FailReason: 失败错误信息， 空字符串""表示正常
        # @type FailReason: String
        # @param Time: 日志时间，格式：`2024-05-07 17:13:17.105`

        # - 入参时无效
        # - 出参时有效，为日志中的时间格式
        # @type Time: String
        # @param DstTopicName: 目标topic-name
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DstTopicName: String

        attr_accessor :LogContent, :LineNum, :DstTopicId, :FailReason, :Time, :DstTopicName
        extend Gem::Deprecate
        deprecate :DstTopicName, :none, 2026, 12
        deprecate :DstTopicName=, :none, 2026, 12

        def initialize(logcontent=nil, linenum=nil, dsttopicid=nil, failreason=nil, time=nil, dsttopicname=nil)
          @LogContent = logcontent
          @LineNum = linenum
          @DstTopicId = dsttopicid
          @FailReason = failreason
          @Time = time
          @DstTopicName = dsttopicname
        end

        def deserialize(params)
          @LogContent = params['LogContent']
          @LineNum = params['LineNum']
          @DstTopicId = params['DstTopicId']
          @FailReason = params['FailReason']
          @Time = params['Time']
          @DstTopicName = params['DstTopicName']
        end
      end

      # 私有域名信息
      class PrivateDomainNames < TencentCloud::Common::AbstractModel
        # @param DomainName: 域名地址
        # @type DomainName: String
        # @param IpAddr: ip地址
        # @type IpAddr: String

        attr_accessor :DomainName, :IpAddr

        def initialize(domainname=nil, ipaddr=nil)
          @DomainName = domainname
          @IpAddr = ipaddr
        end

        def deserialize(params)
          @DomainName = params['DomainName']
          @IpAddr = params['IpAddr']
        end
      end

      # 产品接入任务详情
      class ProductIngestTaskDetail < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String
        # @param ProductIngestTaskItem: <p>接入任务信息</p>
        # @type ProductIngestTaskItem: :class:`Tencentcloud::Cls.v20201016.models.ProductIngestTaskItem`
        # @param SelectionMode: <p>接入实例选择方式</p><p>枚举值：</p><ul><li>0： 全部实例</li><li>1： 按标签筛选</li><li>2： 手动选择</li></ul>
        # @type SelectionMode: Integer
        # @param InstanceIds: <p>所选实例id列表</p>
        # @type InstanceIds: Array
        # @param Tags: <p>所选接入实例所处范围标签</p>
        # @type Tags: Array
        # @param EBPFCollectRule: <p>eBPF 采集规则</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EBPFCollectRule: :class:`Tencentcloud::Cls.v20201016.models.EBPFCollectRule`

        attr_accessor :TaskId, :ProductIngestTaskItem, :SelectionMode, :InstanceIds, :Tags, :EBPFCollectRule

        def initialize(taskid=nil, productingesttaskitem=nil, selectionmode=nil, instanceids=nil, tags=nil, ebpfcollectrule=nil)
          @TaskId = taskid
          @ProductIngestTaskItem = productingesttaskitem
          @SelectionMode = selectionmode
          @InstanceIds = instanceids
          @Tags = tags
          @EBPFCollectRule = ebpfcollectrule
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          unless params['ProductIngestTaskItem'].nil?
            @ProductIngestTaskItem = ProductIngestTaskItem.new
            @ProductIngestTaskItem.deserialize(params['ProductIngestTaskItem'])
          end
          @SelectionMode = params['SelectionMode']
          @InstanceIds = params['InstanceIds']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          unless params['EBPFCollectRule'].nil?
            @EBPFCollectRule = EBPFCollectRule.new
            @EBPFCollectRule.deserialize(params['EBPFCollectRule'])
          end
        end
      end

      # 数据接入列表行
      class ProductIngestTaskItem < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String
        # @param Name: <p>接入任务名称</p>
        # @type Name: String
        # @param Product: <p>产品分组</p>
        # @type Product: String
        # @param Status: <p>状态</p><p>枚举值：</p><ul><li>0： 接入中</li><li>1： 已接入</li><li>2： 接入失败</li><li>3： 删除中</li><li>4： 已删除</li><li>5： 删除失败</li></ul>
        # @type Status: Integer
        # @param CreateTime: <p>接入任务创建时间</p><p>单位：ms</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>接入任务修改时间</p><p>单位：ms</p>
        # @type UpdateTime: Integer

        attr_accessor :TaskId, :Name, :Product, :Status, :CreateTime, :UpdateTime

        def initialize(taskid=nil, name=nil, product=nil, status=nil, createtime=nil, updatetime=nil)
          @TaskId = taskid
          @Name = name
          @Product = product
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Name = params['Name']
          @Product = params['Product']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # QueryMetric请求参数结构体
      class QueryMetricRequest < TencentCloud::Common::AbstractModel
        # @param Query: 查询语句，使用PromQL语法
        # - 参考 [语法规则](https://cloud.tencent.com/document/product/614/90334) 文档
        # @type Query: String
        # @param TopicId: 指标主题ID
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Time: 查询时间，秒级Unix时间戳。为空时代表当前时间戳。
        # @type Time: Integer

        attr_accessor :Query, :TopicId, :Time

        def initialize(query=nil, topicid=nil, time=nil)
          @Query = query
          @TopicId = topicid
          @Time = time
        end

        def deserialize(params)
          @Query = params['Query']
          @TopicId = params['TopicId']
          @Time = params['Time']
        end
      end

      # QueryMetric返回参数结构体
      class QueryMetricResponse < TencentCloud::Common::AbstractModel
        # @param ResultType: 指标查询结果类型，支持
        # - scalar 标量值
        # - string 字符串值
        # - vector 瞬时向量
        # - matrix 区间向量
        # @type ResultType: String
        # @param Result: 指标查询结果
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultType, :Result, :RequestId

        def initialize(resulttype=nil, result=nil, requestid=nil)
          @ResultType = resulttype
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultType = params['ResultType']
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # QueryRangeMetric请求参数结构体
      class QueryRangeMetricRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 指标主题ID
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param Query: 查询语句，使用PromQL语法
        # - 参考 [语法规则](https://cloud.tencent.com/document/product/614/90334) 文档
        # @type Query: String
        # @param Start: 查询起始时间，秒级Unix时间戳
        # @type Start: Integer
        # @param End: 查询结束时间，秒级Unix时间戳
        # @type End: Integer
        # @param Step: 查询时间间隔，单位秒
        # @type Step: Integer

        attr_accessor :TopicId, :Query, :Start, :End, :Step

        def initialize(topicid=nil, query=nil, start=nil, _end=nil, step=nil)
          @TopicId = topicid
          @Query = query
          @Start = start
          @End = _end
          @Step = step
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Query = params['Query']
          @Start = params['Start']
          @End = params['End']
          @Step = params['Step']
        end
      end

      # QueryRangeMetric返回参数结构体
      class QueryRangeMetricResponse < TencentCloud::Common::AbstractModel
        # @param ResultType: 指标查询结果类型，支持
        # - scalar 标量值
        # - string 字符串值
        # - vector 瞬时向量
        # - matrix 区间向量
        # @type ResultType: String
        # @param Result: 指标查询结果
        # @type Result: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResultType, :Result, :RequestId

        def initialize(resulttype=nil, result=nil, requestid=nil)
          @ResultType = resulttype
          @Result = result
          @RequestId = requestid
        end

        def deserialize(params)
          @ResultType = params['ResultType']
          @Result = params['Result']
          @RequestId = params['RequestId']
        end
      end

      # 索引重建任务信息
      class RebuildIndexTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 索引重建任务ID
        # @type TaskId: String
        # @param Status: 索引重建任务当前状态，0:索引重建任务已创建，1:创建索引重建资源，2:索引重建资源创建完成，3:重建中，4:暂停，5:重建索引成功，6:重建成功（可检索），7:重建失败，8:撤销，9:删除元数据和索引
        # @type Status: Integer
        # @param StartTime: 重建任务开始时间戳
        # @type StartTime: Integer
        # @param EndTime: 重建任务结束时间戳
        # @type EndTime: Integer
        # @param RemainTime: 重投预估剩余时间，单位秒
        # @type RemainTime: Integer
        # @param CreateTime: 重建任务创建时间戳
        # @type CreateTime: Integer
        # @param Progress: 重投完成度，百分比
        # @type Progress: Float
        # @param UpdateTime: 重建任务更新时间
        # @type UpdateTime: Integer
        # @param StatusMessage: 附加状态描述信息（目前仅描述失败时失败原因）
        # @type StatusMessage: String

        attr_accessor :TaskId, :Status, :StartTime, :EndTime, :RemainTime, :CreateTime, :Progress, :UpdateTime, :StatusMessage

        def initialize(taskid=nil, status=nil, starttime=nil, endtime=nil, remaintime=nil, createtime=nil, progress=nil, updatetime=nil, statusmessage=nil)
          @TaskId = taskid
          @Status = status
          @StartTime = starttime
          @EndTime = endtime
          @RemainTime = remaintime
          @CreateTime = createtime
          @Progress = progress
          @UpdateTime = updatetime
          @StatusMessage = statusmessage
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Status = params['Status']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @RemainTime = params['RemainTime']
          @CreateTime = params['CreateTime']
          @Progress = params['Progress']
          @UpdateTime = params['UpdateTime']
          @StatusMessage = params['StatusMessage']
        end
      end

      # 预聚合任务详情
      class RecordingRuleTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 预聚合任务id
        # @type TaskId: String
        # @param TopicId: 源日志主题id
        # @type TopicId: String
        # @param Name: 预聚合任务名称
        # @type Name: String
        # @param CreateTime: 任务创建时间
        # @type CreateTime: String
        # @param UpdateTime: 任务更新时间
        # @type UpdateTime: String
        # @param Status: 任务状态，1:运行 2:停止 3:异常-找不到源日志主题 4:异常-找不到目标主题

        # 5: 访问权限问题 6:内部故障 7:其他故障
        # @type Status: Integer
        # @param EnableFlag: 任务启用状态，1开启,  2关闭
        # @type EnableFlag: Integer
        # @param ProcessStartTime: 调度开始时间
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: 调度周期(分钟)
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: 执行延迟(秒)
        # @type ProcessDelay: Integer
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。
        # @type HasServicesLog: Integer
        # @param RecordingRuleContent: 预聚合检索语句
        # @type RecordingRuleContent: String
        # @param MetricName: 指标名称
        # @type MetricName: String
        # @param CustomMetricLabels: 自定义指标名称
        # @type CustomMetricLabels: Array
        # @param YamlId: yaml配置文件id
        # @type YamlId: String
        # @param YamlConfigName: yaml配置文件名称
        # @type YamlConfigName: String
        # @param DstTopicId: 目标日志主题id
        # @type DstTopicId: String

        attr_accessor :TaskId, :TopicId, :Name, :CreateTime, :UpdateTime, :Status, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :HasServicesLog, :RecordingRuleContent, :MetricName, :CustomMetricLabels, :YamlId, :YamlConfigName, :DstTopicId

        def initialize(taskid=nil, topicid=nil, name=nil, createtime=nil, updatetime=nil, status=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, hasserviceslog=nil, recordingrulecontent=nil, metricname=nil, custommetriclabels=nil, yamlid=nil, yamlconfigname=nil, dsttopicid=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @HasServicesLog = hasserviceslog
          @RecordingRuleContent = recordingrulecontent
          @MetricName = metricname
          @CustomMetricLabels = custommetriclabels
          @YamlId = yamlid
          @YamlConfigName = yamlconfigname
          @DstTopicId = dsttopicid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @HasServicesLog = params['HasServicesLog']
          @RecordingRuleContent = params['RecordingRuleContent']
          @MetricName = params['MetricName']
          unless params['CustomMetricLabels'].nil?
            @CustomMetricLabels = []
            params['CustomMetricLabels'].each do |i|
              metriclabel_tmp = MetricLabel.new
              metriclabel_tmp.deserialize(i)
              @CustomMetricLabels << metriclabel_tmp
            end
          end
          @YamlId = params['YamlId']
          @YamlConfigName = params['YamlConfigName']
          @DstTopicId = params['DstTopicId']
        end
      end

      # 预聚合Yaml任务详情
      class RecordingRuleYamlTaskInfo < TencentCloud::Common::AbstractModel
        # @param YamlId: yaml配置文件id
        # @type YamlId: String
        # @param TopicId: 源日志主题id
        # @type TopicId: String
        # @param DstTopicId: 写入描述的日志主题id
        # @type DstTopicId: String
        # @param CreateTime: 任务创建时间
        # @type CreateTime: String
        # @param UpdateTime: 任务更新时间
        # @type UpdateTime: String
        # @param Status: 任务状态，1:运行 2:停止 3:异常-找不到源日志主题 4:异常-找不到目标主题

        # 5: 访问权限问题 6:内部故障 7:其他故障
        # @type Status: Integer
        # @param EnableFlag: 任务启用状态，1开启,  2关闭
        # @type EnableFlag: Integer
        # @param ProcessStartTime: 调度开始时间
        # @type ProcessStartTime: Integer
        # @param ProcessPeriod: 调度周期(分钟)
        # @type ProcessPeriod: Integer
        # @param ProcessDelay: 执行延迟(秒)
        # @type ProcessDelay: Integer
        # @param HasServicesLog: 是否开启投递服务日志。1：关闭，2：开启。
        # @type HasServicesLog: Integer
        # @param YamlConfigName: yaml配置文件名称
        # @type YamlConfigName: String
        # @param YamlContent: yaml配置文件内容
        # @type YamlContent: String
        # @param SubTaskCount: yaml文件子任务数量
        # @type SubTaskCount: Integer

        attr_accessor :YamlId, :TopicId, :DstTopicId, :CreateTime, :UpdateTime, :Status, :EnableFlag, :ProcessStartTime, :ProcessPeriod, :ProcessDelay, :HasServicesLog, :YamlConfigName, :YamlContent, :SubTaskCount

        def initialize(yamlid=nil, topicid=nil, dsttopicid=nil, createtime=nil, updatetime=nil, status=nil, enableflag=nil, processstarttime=nil, processperiod=nil, processdelay=nil, hasserviceslog=nil, yamlconfigname=nil, yamlcontent=nil, subtaskcount=nil)
          @YamlId = yamlid
          @TopicId = topicid
          @DstTopicId = dsttopicid
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @EnableFlag = enableflag
          @ProcessStartTime = processstarttime
          @ProcessPeriod = processperiod
          @ProcessDelay = processdelay
          @HasServicesLog = hasserviceslog
          @YamlConfigName = yamlconfigname
          @YamlContent = yamlcontent
          @SubTaskCount = subtaskcount
        end

        def deserialize(params)
          @YamlId = params['YamlId']
          @TopicId = params['TopicId']
          @DstTopicId = params['DstTopicId']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @EnableFlag = params['EnableFlag']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessDelay = params['ProcessDelay']
          @HasServicesLog = params['HasServicesLog']
          @YamlConfigName = params['YamlConfigName']
          @YamlContent = params['YamlContent']
          @SubTaskCount = params['SubTaskCount']
        end
      end

      # 标签重新标记配置。
      # 允许动态重写目标、警报、抓取样本和远程写入样本的标签集。
      class Relabeling < TencentCloud::Common::AbstractModel
        # @param Action: 基于正则表达式匹配执行的动作。
        # - replace: Label替换, 必填: SourceLabels, Separator, Regex, TargetLabel, Replacement
        # - labeldrop: 丢弃Label, 必填: Regex
        # - labelkeep: 保留Label, 必填: Regex
        # - lowercase: 小写化, 必填: SourceLabels, Separator, TargetLabel
        # - uppercase: 大写化, 必填: SourceLabels, Separator, TargetLabel
        # - dropequal: 丢弃指标-完全匹配, 必填: SourceLabels, Separator, TargetLabel
        # - keepequal: 保留指标-完全匹配, 必填: SourceLabels, Separator, TargetLabel
        # - drop: 丢弃指标-正则匹配, 必填: SourceLabels, Separator, Regex
        # - keep: 保留指标-正则匹配, 必填: SourceLabels, Separator, Regex
        # - hashmod:哈希取模, 必填: SourceLabels, Separator, TargetLabel, Modulus
        # - labelmap:Label映射, 必填: Regex, Replacement
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Action: String
        # @param SourceLabels: 原始label
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceLabels: Array
        # @param Separator: 原始label连接符。 必填时不能为空串， 长度不能超过256
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Separator: String
        # @param TargetLabel: 目标label。必填时不能为空串，校验格式：`^[a-zA-Z_][a-zA-Z0-9_]*$` ， 长度不能超过256
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetLabel: String
        # @param Replacement: 替换值。如果正则表达式匹配，则对其执行替换操作。
        # - 必填时不能为空串，长度不能超过256
        # - 当action为LabelMap时， Replacement 校验格式：`^(?:(?:[a-zA-Z_]|\$(?:\{\w+\}|\w+))+\w*)+$`
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Replacement: String
        # @param Regex: 正则表达式。提取与之匹配值。必填时不能为空串，校验必须是一个合法的 RE2
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Regex: String
        # @param Modulus: 获取源标签值的哈希值。必填时不能为空,不能为0
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Modulus: Integer

        attr_accessor :Action, :SourceLabels, :Separator, :TargetLabel, :Replacement, :Regex, :Modulus

        def initialize(action=nil, sourcelabels=nil, separator=nil, targetlabel=nil, replacement=nil, regex=nil, modulus=nil)
          @Action = action
          @SourceLabels = sourcelabels
          @Separator = separator
          @TargetLabel = targetlabel
          @Replacement = replacement
          @Regex = regex
          @Modulus = modulus
        end

        def deserialize(params)
          @Action = params['Action']
          @SourceLabels = params['SourceLabels']
          @Separator = params['Separator']
          @TargetLabel = params['TargetLabel']
          @Replacement = params['Replacement']
          @Regex = params['Regex']
          @Modulus = params['Modulus']
        end
      end

      # 已关联主题
      class RelatedTopicItem < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>主题 ID</p>
        # @type TopicId: String
        # @param Region: <p>主题地域</p>
        # @type Region: String
        # @param LogType: <p>日志类型</p><p>枚举值：</p><ul><li>Auditlog： 审计日志</li><li>Eventlog： 事件日志</li><li>ComponentLog： 组件日志</li></ul>
        # @type LogType: String
        # @param BizType: <p>日志类型， 0: 日志主题 ; 1: 指标主题</p><p>枚举值：</p><ul><li>0： 日志主题</li><li>1： 指标主题</li></ul>
        # @type BizType: Integer

        attr_accessor :TopicId, :Region, :LogType, :BizType

        def initialize(topicid=nil, region=nil, logtype=nil, biztype=nil)
          @TopicId = topicid
          @Region = region
          @LogType = logtype
          @BizType = biztype
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Region = params['Region']
          @LogType = params['LogType']
          @BizType = params['BizType']
        end
      end

      # 工作区关联的日志集
      class RelationLogset < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集id</p>
        # @type LogsetId: String
        # @param LogsetName: <p>日志集名称</p>
        # @type LogsetName: String

        attr_accessor :LogsetId, :LogsetName

        def initialize(logsetid=nil, logsetname=nil)
          @LogsetId = logsetid
          @LogsetName = logsetname
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @LogsetName = params['LogsetName']
        end
      end

      # 工作区关联的Topic
      class RelationTopic < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String
        # @param TopicName: <p>日志主题名称</p>
        # @type TopicName: String
        # @param Type: <p>日志主题类型</p><p>枚举值：</p><ul><li>entity： 实体主题</li><li>relation： 关系主题</li><li>ebpf： ebpf采集主题</li></ul>
        # @type Type: String

        attr_accessor :TopicId, :TopicName, :Type

        def initialize(topicid=nil, topicname=nil, type=nil)
          @TopicId = topicid
          @TopicName = topicname
          @Type = type
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @Type = params['Type']
        end
      end

      # Remote Write鉴权信息
      class RemoteWriteAuthInfo < TencentCloud::Common::AbstractModel
        # @param Username: basic auth username
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Username: String
        # @param Password: basic auth password
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Password: String
        # @param Token: basic auth token
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Token: String

        attr_accessor :Username, :Password, :Token

        def initialize(username=nil, password=nil, token=nil)
          @Username = username
          @Password = password
          @Token = token
        end

        def deserialize(params)
          @Username = params['Username']
          @Password = params['Password']
          @Token = params['Token']
        end
      end

      # RemoteWrite配置信息
      class RemoteWriteInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TopicId: <p>日志主题ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicId: String
        # @param Name: <p>Remote Write任务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Name: String
        # @param NetType: <p>网络类型<br>1: 内网<br>2:外网</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NetType: Integer
        # @param VpcId: <p>私有网络id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param Status: <p>任务运行状态<br>1: 运行中<br>2:暂停<br>3: 失败</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Status: Integer
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: String
        # @param UpdateTime: <p>更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: String
        # @param Target: <p>目标服务名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Target: String
        # @param RemoteWriteURL: <p>目标地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type RemoteWriteURL: String
        # @param AuthType: <p>鉴权类型<br>0: 无鉴权 1: basic_auth 2: token</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthType: Integer
        # @param AuthInfo: <p>鉴权信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AuthInfo: :class:`Tencentcloud::Cls.v20201016.models.RemoteWriteAuthInfo`
        # @param LogsetId: <p>日志集</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LogsetId: String
        # @param Enable: <p>任务状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Enable: Integer
        # @param VirtualGatewayType: <p>后端服务类型</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VirtualGatewayType: Integer
        # @param InstanceId: <p>云时序数据库实例ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type HasServicesLog: Integer

        attr_accessor :TaskId, :TopicId, :Name, :NetType, :VpcId, :Status, :CreateTime, :UpdateTime, :Target, :RemoteWriteURL, :AuthType, :AuthInfo, :LogsetId, :Enable, :VirtualGatewayType, :InstanceId, :HasServicesLog

        def initialize(taskid=nil, topicid=nil, name=nil, nettype=nil, vpcid=nil, status=nil, createtime=nil, updatetime=nil, target=nil, remotewriteurl=nil, authtype=nil, authinfo=nil, logsetid=nil, enable=nil, virtualgatewaytype=nil, instanceid=nil, hasserviceslog=nil)
          @TaskId = taskid
          @TopicId = topicid
          @Name = name
          @NetType = nettype
          @VpcId = vpcid
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Target = target
          @RemoteWriteURL = remotewriteurl
          @AuthType = authtype
          @AuthInfo = authinfo
          @LogsetId = logsetid
          @Enable = enable
          @VirtualGatewayType = virtualgatewaytype
          @InstanceId = instanceid
          @HasServicesLog = hasserviceslog
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @Name = params['Name']
          @NetType = params['NetType']
          @VpcId = params['VpcId']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Target = params['Target']
          @RemoteWriteURL = params['RemoteWriteURL']
          @AuthType = params['AuthType']
          unless params['AuthInfo'].nil?
            @AuthInfo = RemoteWriteAuthInfo.new
            @AuthInfo.deserialize(params['AuthInfo'])
          end
          @LogsetId = params['LogsetId']
          @Enable = params['Enable']
          @VirtualGatewayType = params['VirtualGatewayType']
          @InstanceId = params['InstanceId']
          @HasServicesLog = params['HasServicesLog']
        end
      end

      # 资源图谱基本信息
      class ResourceGraphDetailInfo < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Name: <p>工作区名称</p>
        # @type Name: String
        # @param Description: <p>工作区描述</p>
        # @type Description: String
        # @param Status: <p>工作区状态</p><p>枚举值：</p><ul><li>0： 初始化中</li><li>1： 成功</li><li>2： 失败</li><li>3： 删除中</li><li>4： 已删除</li><li>5： 删除失败</li></ul>
        # @type Status: Integer
        # @param AccessCount: <p>已接入产品数量</p>
        # @type AccessCount: Integer
        # @param Products: <p>接入的产品列表</p>
        # @type Products: Array
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: Integer
        # @param RelationLogset: <p>关联的日志集</p>
        # @type RelationLogset: :class:`Tencentcloud::Cls.v20201016.models.RelationLogset`
        # @param RelationTopics: <p>关联的topic</p>
        # @type RelationTopics: Array
        # @param Tags: <p>工作区绑定的标签信息</p>
        # @type Tags: Array

        attr_accessor :ResourceGraphId, :Name, :Description, :Status, :AccessCount, :Products, :CreateTime, :UpdateTime, :RelationLogset, :RelationTopics, :Tags

        def initialize(resourcegraphid=nil, name=nil, description=nil, status=nil, accesscount=nil, products=nil, createtime=nil, updatetime=nil, relationlogset=nil, relationtopics=nil, tags=nil)
          @ResourceGraphId = resourcegraphid
          @Name = name
          @Description = description
          @Status = status
          @AccessCount = accesscount
          @Products = products
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RelationLogset = relationlogset
          @RelationTopics = relationtopics
          @Tags = tags
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @Name = params['Name']
          @Description = params['Description']
          @Status = params['Status']
          @AccessCount = params['AccessCount']
          @Products = params['Products']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['RelationLogset'].nil?
            @RelationLogset = RelationLogset.new
            @RelationLogset.deserialize(params['RelationLogset'])
          end
          unless params['RelationTopics'].nil?
            @RelationTopics = []
            params['RelationTopics'].each do |i|
              relationtopic_tmp = RelationTopic.new
              relationtopic_tmp.deserialize(i)
              @RelationTopics << relationtopic_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # 资源图谱实体关联的日志主题信息
      class ResourceGraphEntityRelatedTopic < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String
        # @param Region: <p>日志主题所在地域</p>
        # @type Region: String
        # @param LogType: <p>日志类型</p><p>枚举值：</p><ul><li>bussinesslog： 业务日志</li></ul>
        # @type LogType: String
        # @param BizType: <p>日志类型</p><p>枚举值：</p><ul><li>0： 日志主题</li><li>1： 指标主题</li></ul>
        # @type BizType: Integer

        attr_accessor :TopicId, :Region, :LogType, :BizType

        def initialize(topicid=nil, region=nil, logtype=nil, biztype=nil)
          @TopicId = topicid
          @Region = region
          @LogType = logtype
          @BizType = biztype
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Region = params['Region']
          @LogType = params['LogType']
          @BizType = params['BizType']
        end
      end

      # 资源图谱基本信息
      class ResourceGraphInfo < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param Name: <p>工作区名称</p>
        # @type Name: String
        # @param Description: <p>工作区描述</p>
        # @type Description: String
        # @param Status: <p>工作区状态</p><p>枚举值：</p><ul><li>0： 初始化中</li><li>1： 成功</li><li>2： 失败</li><li>3： 删除中</li><li>4： 已删除</li><li>5： 删除失败</li></ul>
        # @type Status: Integer
        # @param CreateTime: <p>创建时间</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p>
        # @type UpdateTime: Integer
        # @param RelationLogset: <p>关联的日志集</p>
        # @type RelationLogset: :class:`Tencentcloud::Cls.v20201016.models.RelationLogset`
        # @param RelationTopics: <p>关联的topic</p>
        # @type RelationTopics: Array
        # @param Tags: <p>工作区绑定的标签信息</p>
        # @type Tags: Array

        attr_accessor :ResourceGraphId, :Name, :Description, :Status, :CreateTime, :UpdateTime, :RelationLogset, :RelationTopics, :Tags

        def initialize(resourcegraphid=nil, name=nil, description=nil, status=nil, createtime=nil, updatetime=nil, relationlogset=nil, relationtopics=nil, tags=nil)
          @ResourceGraphId = resourcegraphid
          @Name = name
          @Description = description
          @Status = status
          @CreateTime = createtime
          @UpdateTime = updatetime
          @RelationLogset = relationlogset
          @RelationTopics = relationtopics
          @Tags = tags
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @Name = params['Name']
          @Description = params['Description']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['RelationLogset'].nil?
            @RelationLogset = RelationLogset.new
            @RelationLogset.deserialize(params['RelationLogset'])
          end
          unless params['RelationTopics'].nil?
            @RelationTopics = []
            params['RelationTopics'].each do |i|
              relationtopic_tmp = RelationTopic.new
              relationtopic_tmp.deserialize(i)
              @RelationTopics << relationtopic_tmp
            end
          end
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
        end
      end

      # 资源图谱tke集群接入信息
      class ResourceGraphTkeClusterInfo < TencentCloud::Common::AbstractModel
        # @param ClusterId: <p>tke集群id</p>
        # @type ClusterId: String
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param ResourceGraphName: <p>资源图谱名称</p>
        # @type ResourceGraphName: String
        # @param TaskId: <p>资源图谱接入任务id</p>
        # @type TaskId: String
        # @param TaskName: <p>资源图谱接入任务名称</p>
        # @type TaskName: String

        attr_accessor :ClusterId, :ResourceGraphId, :ResourceGraphName, :TaskId, :TaskName

        def initialize(clusterid=nil, resourcegraphid=nil, resourcegraphname=nil, taskid=nil, taskname=nil)
          @ClusterId = clusterid
          @ResourceGraphId = resourcegraphid
          @ResourceGraphName = resourcegraphname
          @TaskId = taskid
          @TaskName = taskname
        end

        def deserialize(params)
          @ClusterId = params['ClusterId']
          @ResourceGraphId = params['ResourceGraphId']
          @ResourceGraphName = params['ResourceGraphName']
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
        end
      end

      # RetryResourceGraphProductIngestTask请求参数结构体
      class RetryResourceGraphProductIngestTaskRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String
        # @param TaskId: <p>接入任务id</p>
        # @type TaskId: String

        attr_accessor :ResourceGraphId, :TaskId

        def initialize(resourcegraphid=nil, taskid=nil)
          @ResourceGraphId = resourcegraphid
          @TaskId = taskid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
          @TaskId = params['TaskId']
        end
      end

      # RetryResourceGraphProductIngestTask返回参数结构体
      class RetryResourceGraphProductIngestTaskResponse < TencentCloud::Common::AbstractModel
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

      # RetryResourceGraph请求参数结构体
      class RetryResourceGraphRequest < TencentCloud::Common::AbstractModel
        # @param ResourceGraphId: <p>资源图谱id</p>
        # @type ResourceGraphId: String

        attr_accessor :ResourceGraphId

        def initialize(resourcegraphid=nil)
          @ResourceGraphId = resourcegraphid
        end

        def deserialize(params)
          @ResourceGraphId = params['ResourceGraphId']
        end
      end

      # RetryResourceGraph返回参数结构体
      class RetryResourceGraphResponse < TencentCloud::Common::AbstractModel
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

      # RetryShipperTask请求参数结构体
      class RetryShipperTaskRequest < TencentCloud::Common::AbstractModel
        # @param ShipperId: 投递规则Id。

        # - 通过 [获取投递任务列表](https://cloud.tencent.com/document/product/614/58745)获取ShipperId。
        # @type ShipperId: String
        # @param TaskId: 投递任务Id。

        # - 通过 [获取投递任务列表](https://cloud.tencent.com/document/product/614/58745) 获取TaskId。
        # @type TaskId: String

        attr_accessor :ShipperId, :TaskId

        def initialize(shipperid=nil, taskid=nil)
          @ShipperId = shipperid
          @TaskId = taskid
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
          @TaskId = params['TaskId']
        end
      end

      # RetryShipperTask返回参数结构体
      class RetryShipperTaskResponse < TencentCloud::Common::AbstractModel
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

      # 索引规则，FullText、KeyValue、Tag参数必须输入一个有效参数
      class RuleInfo < TencentCloud::Common::AbstractModel
        # @param FullText: 全文索引配置, 为空时代表未开启全文索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullText: :class:`Tencentcloud::Cls.v20201016.models.FullTextInfo`
        # @param KeyValue: 键值索引配置，为空时代表未开启键值索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type KeyValue: :class:`Tencentcloud::Cls.v20201016.models.RuleKeyValueInfo`
        # @param Tag: 元字段索引配置，为空时代表未开启元字段索引
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tag: :class:`Tencentcloud::Cls.v20201016.models.RuleTagInfo`
        # @param DynamicIndex: 键值索引自动配置，为空时代表未开启该功能。
        # 启用后自动将日志内的字段添加到键值索引中，包括日志中后续新增的字段。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DynamicIndex: :class:`Tencentcloud::Cls.v20201016.models.DynamicIndex`

        attr_accessor :FullText, :KeyValue, :Tag, :DynamicIndex

        def initialize(fulltext=nil, keyvalue=nil, tag=nil, dynamicindex=nil)
          @FullText = fulltext
          @KeyValue = keyvalue
          @Tag = tag
          @DynamicIndex = dynamicindex
        end

        def deserialize(params)
          unless params['FullText'].nil?
            @FullText = FullTextInfo.new
            @FullText.deserialize(params['FullText'])
          end
          unless params['KeyValue'].nil?
            @KeyValue = RuleKeyValueInfo.new
            @KeyValue.deserialize(params['KeyValue'])
          end
          unless params['Tag'].nil?
            @Tag = RuleTagInfo.new
            @Tag.deserialize(params['Tag'])
          end
          unless params['DynamicIndex'].nil?
            @DynamicIndex = DynamicIndex.new
            @DynamicIndex.deserialize(params['DynamicIndex'])
          end
        end
      end

      # 键值索引配置
      class RuleKeyValueInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param KeyValues: 需要建立索引的键值对信息
        # @type KeyValues: Array

        attr_accessor :CaseSensitive, :KeyValues

        def initialize(casesensitive=nil, keyvalues=nil)
          @CaseSensitive = casesensitive
          @KeyValues = keyvalues
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          unless params['KeyValues'].nil?
            @KeyValues = []
            params['KeyValues'].each do |i|
              keyvalueinfo_tmp = KeyValueInfo.new
              keyvalueinfo_tmp.deserialize(i)
              @KeyValues << keyvalueinfo_tmp
            end
          end
        end
      end

      # 元字段索引配置
      class RuleTagInfo < TencentCloud::Common::AbstractModel
        # @param CaseSensitive: 是否大小写敏感
        # @type CaseSensitive: Boolean
        # @param KeyValues: 元字段索引配置中的字段信息
        # @type KeyValues: Array

        attr_accessor :CaseSensitive, :KeyValues

        def initialize(casesensitive=nil, keyvalues=nil)
          @CaseSensitive = casesensitive
          @KeyValues = keyvalues
        end

        def deserialize(params)
          @CaseSensitive = params['CaseSensitive']
          unless params['KeyValues'].nil?
            @KeyValues = []
            params['KeyValues'].each do |i|
              keyvalueinfo_tmp = KeyValueInfo.new
              keyvalueinfo_tmp.deserialize(i)
              @KeyValues << keyvalueinfo_tmp
            end
          end
        end
      end

      # aws 导入信息
      class S3RechargeInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>导入任务Id</p>
        # @type TaskId: String
        # @param TopicId: <p>日志主题Id。- 通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</p>
        # @type TopicId: String
        # @param LogsetId: <p>日志集Id。通过 <a href="https://cloud.tencent.com/document/product/614/58624">获取日志集列表</a>获取日志集Id。</p>
        # @type LogsetId: String
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param Bucket: <p>s3存储桶</p>
        # @type Bucket: String
        # @param S3Region: <p>地域</p>
        # @type S3Region: String
        # @param AccessKeyId: <p>访问密钥 ID（Access Key ID）</p>
        # @type AccessKeyId: String
        # @param Endpoint: <p>自定义端点</p>
        # @type Endpoint: String
        # @param LogType: <p>采集的日志类型，json_log代表json格式日志，delimiter_log代表分隔符格式日志，minimalist_log代表单行全文；默认为minimalist_log</p>
        # @type LogType: String
        # @param Prefix: <p>s3文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。</p>
        # @type Prefix: String
        # @param Compress: <p>压缩模式。支持: &quot;&quot;, &quot;gzip&quot;, &quot;lzop&quot;, &quot;snappy&quot;。</p><p>默认值：不压缩</p>
        # @type Compress: String
        # @param ExtractRule: <p>提取规则，如果设置了ExtractRule，则必须设置LogType</p>
        # @type ExtractRule: :class:`Tencentcloud::Cls.v20201016.models.ExtractRuleInfo`
        # @param TaskType: <p>s3导入任务类型.</p><p>枚举值：</p><ul><li>1： 一次性导入任务</li><li>2： 持续性导入任务</li></ul>
        # @type TaskType: Integer
        # @param Metadata: <p>元数据。</p><p>枚举值：</p><ul><li>bucket： 桶</li><li>object： 对象</li></ul><p>选中元数据将以 <strong>TAG</strong>.{元数据}:xxx 的形式与日志一起导入。如：<strong>TAG</strong>.object: csv/object.gz</p>
        # @type Metadata: Array
        # @param Status: <p>任务状态</p><p>枚举值：</p><ul><li>0： 已创建</li><li>1： 运行中</li><li>2： 已停止</li><li>3： 已完成</li><li>4： 运行失败</li></ul>
        # @type Status: Integer
        # @param Enable: <p>是否启用</p><p>枚举值：</p><ul><li>0： 暂停</li><li>1： 启用</li></ul>
        # @type Enable: Integer
        # @param Progress: <p>进度条百分值</p>
        # @type Progress: Integer
        # @param CreateTime: <p>创建时间</p><p>单位：秒</p><p>秒级时间戳</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p><p>单位：秒</p><p>秒级时间戳</p>
        # @type UpdateTime: Integer
        # @param SQSEnabled: <p>是否启用SQS。</p>
        # @type SQSEnabled: Boolean
        # @param SQSUrl: <p>SQS队列URL。</p>
        # @type SQSUrl: String

        attr_accessor :TaskId, :TopicId, :LogsetId, :Name, :Bucket, :S3Region, :AccessKeyId, :Endpoint, :LogType, :Prefix, :Compress, :ExtractRule, :TaskType, :Metadata, :Status, :Enable, :Progress, :CreateTime, :UpdateTime, :SQSEnabled, :SQSUrl

        def initialize(taskid=nil, topicid=nil, logsetid=nil, name=nil, bucket=nil, s3region=nil, accesskeyid=nil, endpoint=nil, logtype=nil, prefix=nil, compress=nil, extractrule=nil, tasktype=nil, metadata=nil, status=nil, enable=nil, progress=nil, createtime=nil, updatetime=nil, sqsenabled=nil, sqsurl=nil)
          @TaskId = taskid
          @TopicId = topicid
          @LogsetId = logsetid
          @Name = name
          @Bucket = bucket
          @S3Region = s3region
          @AccessKeyId = accesskeyid
          @Endpoint = endpoint
          @LogType = logtype
          @Prefix = prefix
          @Compress = compress
          @ExtractRule = extractrule
          @TaskType = tasktype
          @Metadata = metadata
          @Status = status
          @Enable = enable
          @Progress = progress
          @CreateTime = createtime
          @UpdateTime = updatetime
          @SQSEnabled = sqsenabled
          @SQSUrl = sqsurl
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @S3Region = params['S3Region']
          @AccessKeyId = params['AccessKeyId']
          @Endpoint = params['Endpoint']
          @LogType = params['LogType']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
          unless params['ExtractRule'].nil?
            @ExtractRule = ExtractRuleInfo.new
            @ExtractRule.deserialize(params['ExtractRule'])
          end
          @TaskType = params['TaskType']
          @Metadata = params['Metadata']
          @Status = params['Status']
          @Enable = params['Enable']
          @Progress = params['Progress']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @SQSEnabled = params['SQSEnabled']
          @SQSUrl = params['SQSUrl']
        end
      end

      # 采集抽样规则
      class SampleRuleInfo < TencentCloud::Common::AbstractModel
        # @param Key: <p>参与匹配的字段名。日志中不存在该字段时视为不命中，继续匹配下一条规则。</p><p>入参限制：长度小于128，且不能为空字符串</p><p>全文类日志固定填  <code>__CONTENT__</code> 。</p>
        # @type Key: String
        # @param Rule: <p>匹配正则。</p><p>入参限制：长度小于256，不能为空字符串</p>
        # @type Rule: String
        # @param Rate: <p>命中本规则时的上报比例</p><p>取值范围：[0.01, 100]</p><p>最多两位小数</p>
        # @type Rate: Float

        attr_accessor :Key, :Rule, :Rate

        def initialize(key=nil, rule=nil, rate=nil)
          @Key = key
          @Rule = rule
          @Rate = rate
        end

        def deserialize(params)
          @Key = params['Key']
          @Rule = params['Rule']
          @Rate = params['Rate']
        end
      end

      # ScheduledSql的资源信息
      class ScheduledSqlResouceInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: 通过 [获取日志主题列表](https://cloud.tencent.com/document/product/614/56454) 获取日志主题Id。
        # @type TopicId: String
        # @param Region: 主题的地域信息，当前不支持跨地域，支持地域参考 [地域列表](https://cloud.tencent.com/document/api/614/56474#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8) 文档。
        # @type Region: String
        # @param BizType: 主题类型：0为日志主题，1为指标主题
        # @type BizType: Integer
        # @param MetricName: 指标名称。当BizType为1时，MetricName需要填写
        # @type MetricName: String
        # @param MetricNames: 指标名称
        # BizType为1时，优先使用MetricNames字段多指标只能填充到MetricNames字段，单指标建议填充到MetricName字段
        # @type MetricNames: Array
        # @param MetricLabels: 指标维度，不接受时间类型。
        # @type MetricLabels: Array
        # @param CustomTime: 指标时间戳，默认值为SQL查询时间范围的左侧时间点，您也可以指定其他字段（类型为uinx时间、TimeStamp，精度毫秒）为指标时间戳。
        # @type CustomTime: String
        # @param CustomMetricLabels: 除了MetricLabels，您还可以使用该参数，为指标补充静态的维度。
        # 维度名以字母或下划线开头，后面可以跟字母、数字或下划线，长度小于等于1024 字节
        # @type CustomMetricLabels: Array

        attr_accessor :TopicId, :Region, :BizType, :MetricName, :MetricNames, :MetricLabels, :CustomTime, :CustomMetricLabels

        def initialize(topicid=nil, region=nil, biztype=nil, metricname=nil, metricnames=nil, metriclabels=nil, customtime=nil, custommetriclabels=nil)
          @TopicId = topicid
          @Region = region
          @BizType = biztype
          @MetricName = metricname
          @MetricNames = metricnames
          @MetricLabels = metriclabels
          @CustomTime = customtime
          @CustomMetricLabels = custommetriclabels
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Region = params['Region']
          @BizType = params['BizType']
          @MetricName = params['MetricName']
          @MetricNames = params['MetricNames']
          @MetricLabels = params['MetricLabels']
          @CustomTime = params['CustomTime']
          unless params['CustomMetricLabels'].nil?
            @CustomMetricLabels = []
            params['CustomMetricLabels'].each do |i|
              metriclabel_tmp = MetricLabel.new
              metriclabel_tmp.deserialize(i)
              @CustomMetricLabels << metriclabel_tmp
            end
          end
        end
      end

      # ScheduledSql任务详情
      class ScheduledSqlTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>ScheduledSql任务id</p>
        # @type TaskId: String
        # @param Name: <p>ScheduledSql任务名称</p>
        # @type Name: String
        # @param SrcTopicId: <p>源日志主题id</p>
        # @type SrcTopicId: String
        # @param SrcTopicName: <p>源日志主题名称</p>
        # @type SrcTopicName: String
        # @param DstResource: <p>定时SQL分析目标主题</p>
        # @type DstResource: :class:`Tencentcloud::Cls.v20201016.models.ScheduledSqlResouceInfo`
        # @param CreateTime: <p>任务创建时间。格式：yyyy-MM-dd HH:mm:ss</p>
        # @type CreateTime: String
        # @param UpdateTime: <p>任务更新时间，格式：yyyy-MM-dd HH:mm:ss</p>
        # @type UpdateTime: String
        # @param Status: <p>任务状态，1:运行 2:停止 3:异常-找不到源日志主题 4:异常-找不到目标主题</p><p>5: 访问权限问题 6:内部故障 7:其他故障</p>
        # @type Status: Integer
        # @param EnableFlag: <p>任务启用状态，1开启,  2关闭</p>
        # @type EnableFlag: Integer
        # @param ScheduledSqlContent: <p>查询语句</p>
        # @type ScheduledSqlContent: String
        # @param ProcessStartTime: <p>调度开始时间，格式：yyyy-MM-dd HH:mm:ss</p>
        # @type ProcessStartTime: String
        # @param ProcessType: <p>调度类型，1:持续运行 2:指定时间范围</p>
        # @type ProcessType: Integer
        # @param ProcessEndTime: <p>调度结束时间，格式：yyyy-MM-dd HH:mm:ss，当process_type=2时为必传字段</p>
        # @type ProcessEndTime: String
        # @param ProcessPeriod: <p>调度周期(分钟)，1~1440分钟</p>
        # @type ProcessPeriod: Integer
        # @param ProcessTimeWindow: <p>查询的时间窗口. @m-15m, @m，意为近15分钟</p>
        # @type ProcessTimeWindow: String
        # @param ProcessDelay: <p>执行延迟(秒)，0~120秒，默认60秒</p>
        # @type ProcessDelay: Integer
        # @param SrcTopicRegion: <p>源topicId的地域信息，支持地域见 <a href="https://cloud.tencent.com/document/api/614/56474#.E5.9C.B0.E5.9F.9F.E5.88.97.E8.A1.A8">地域列表</a> 文档。</p>
        # @type SrcTopicRegion: String
        # @param SyntaxRule: <p>语法规则，0：Lucene语法，1：CQL语法</p>
        # @type SyntaxRule: Integer
        # @param HasServicesLog: <p>是否开启投递服务日志。1：关闭，2：开启。</p>
        # @type HasServicesLog: Integer
        # @param FullQuery: <p>全文检索标记。1：关闭，2：打开。</p>
        # @type FullQuery: Integer
        # @param ProcessPeriodUnit: <p>调度周期时间单位</p><p>取值范围：[1, 2]</p><p>默认值：1</p><p>默认值1（分钟），其他值2（秒）</p>
        # @type ProcessPeriodUnit: Integer

        attr_accessor :TaskId, :Name, :SrcTopicId, :SrcTopicName, :DstResource, :CreateTime, :UpdateTime, :Status, :EnableFlag, :ScheduledSqlContent, :ProcessStartTime, :ProcessType, :ProcessEndTime, :ProcessPeriod, :ProcessTimeWindow, :ProcessDelay, :SrcTopicRegion, :SyntaxRule, :HasServicesLog, :FullQuery, :ProcessPeriodUnit

        def initialize(taskid=nil, name=nil, srctopicid=nil, srctopicname=nil, dstresource=nil, createtime=nil, updatetime=nil, status=nil, enableflag=nil, scheduledsqlcontent=nil, processstarttime=nil, processtype=nil, processendtime=nil, processperiod=nil, processtimewindow=nil, processdelay=nil, srctopicregion=nil, syntaxrule=nil, hasserviceslog=nil, fullquery=nil, processperiodunit=nil)
          @TaskId = taskid
          @Name = name
          @SrcTopicId = srctopicid
          @SrcTopicName = srctopicname
          @DstResource = dstresource
          @CreateTime = createtime
          @UpdateTime = updatetime
          @Status = status
          @EnableFlag = enableflag
          @ScheduledSqlContent = scheduledsqlcontent
          @ProcessStartTime = processstarttime
          @ProcessType = processtype
          @ProcessEndTime = processendtime
          @ProcessPeriod = processperiod
          @ProcessTimeWindow = processtimewindow
          @ProcessDelay = processdelay
          @SrcTopicRegion = srctopicregion
          @SyntaxRule = syntaxrule
          @HasServicesLog = hasserviceslog
          @FullQuery = fullquery
          @ProcessPeriodUnit = processperiodunit
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Name = params['Name']
          @SrcTopicId = params['SrcTopicId']
          @SrcTopicName = params['SrcTopicName']
          unless params['DstResource'].nil?
            @DstResource = ScheduledSqlResouceInfo.new
            @DstResource.deserialize(params['DstResource'])
          end
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          @Status = params['Status']
          @EnableFlag = params['EnableFlag']
          @ScheduledSqlContent = params['ScheduledSqlContent']
          @ProcessStartTime = params['ProcessStartTime']
          @ProcessType = params['ProcessType']
          @ProcessEndTime = params['ProcessEndTime']
          @ProcessPeriod = params['ProcessPeriod']
          @ProcessTimeWindow = params['ProcessTimeWindow']
          @ProcessDelay = params['ProcessDelay']
          @SrcTopicRegion = params['SrcTopicRegion']
          @SyntaxRule = params['SyntaxRule']
          @HasServicesLog = params['HasServicesLog']
          @FullQuery = params['FullQuery']
          @ProcessPeriodUnit = params['ProcessPeriodUnit']
        end
      end

      # SearchCosRechargeInfo请求参数结构体
      class SearchCosRechargeInfoRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id。
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param LogsetId: 日志集Id。

        # - 通过[获取日志集列表](https://cloud.tencent.com/document/product/614/58624)获取日志集Id。
        # @type LogsetId: String
        # @param Name: COS导入任务名称,最大支持128个字节。
        # @type Name: String
        # @param Bucket: COS存储桶，详见产品支持的[存储桶命名规范](https://cloud.tencent.com/document/product/436/13312)。

        # - 通过[GET Service（List Buckets）](https://cloud.tencent.com/document/product/436/8291)获取COS存储桶。
        # @type Bucket: String
        # @param BucketRegion: COS存储桶所在地域，详见产品支持的[地域列表](https://cloud.tencent.com/document/product/436/6224)。
        # @type BucketRegion: String
        # @param Prefix: COS文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。
        # @type Prefix: String
        # @param Compress: 压缩模式:   "", "gzip", "lzop", "snappy"。  默认："" 不压缩
        # @type Compress: String

        attr_accessor :TopicId, :LogsetId, :Name, :Bucket, :BucketRegion, :Prefix, :Compress

        def initialize(topicid=nil, logsetid=nil, name=nil, bucket=nil, bucketregion=nil, prefix=nil, compress=nil)
          @TopicId = topicid
          @LogsetId = logsetid
          @Name = name
          @Bucket = bucket
          @BucketRegion = bucketregion
          @Prefix = prefix
          @Compress = compress
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @LogsetId = params['LogsetId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @BucketRegion = params['BucketRegion']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
        end
      end

      # SearchCosRechargeInfo返回参数结构体
      class SearchCosRechargeInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: 匹配到的存储桶下的某个文件的前几行数据
        # @type Data: Array
        # @param Sum: 匹配到的存储桶下的文件个数
        # @type Sum: Integer
        # @param Path: 当前预览文件路径
        # @type Path: String
        # @param Msg: 预览获取数据失败原因
        # @type Msg: String
        # @param Status: 状态。
        # - 0：成功
        # - 10000：参数错误，请确认参数
        # - 10001：授权失败，请确认授权
        # - 10002：获取文件列表失败，请稍后再试。若无法解决，请咨询 [在线支持](https://cloud.tencent.com/online-service) 或 [提交工单](https://console.cloud.tencent.com/workorder/category?level1_id=83&level2_id=469&source=14&data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&step=1) 处理。
        # - 10003：桶内无相应前缀文件，请使用正确的桶、文件前缀和压缩方式
        # - 10004：文件下载失败，请稍后再试。若无法解决，请咨询 [在线支持](https://cloud.tencent.com/online-service) 或 [提交工单](https://console.cloud.tencent.com/workorder/category?level1_id=83&level2_id=469&source=14&data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&step=1) 处理。
        # - 10005：文件解压缩失败，请选择正确的压缩方式然后再试
        # - 10006：读取文件内容失败，请确认文件可读
        # - 10007：文件预览失败，请稍后再试。若无法解决，请咨询 [在线支持](https://cloud.tencent.com/online-service) 或 [提交工单](https://console.cloud.tencent.com/workorder/category?level1_id=83&level2_id=469&source=14&data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&step=1) 处理。
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Sum, :Path, :Msg, :Status, :RequestId

        def initialize(data=nil, sum=nil, path=nil, msg=nil, status=nil, requestid=nil)
          @Data = data
          @Sum = sum
          @Path = path
          @Msg = msg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @Sum = params['Sum']
          @Path = params['Path']
          @Msg = params['Msg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # SearchDashboardSubscribe请求参数结构体
      class SearchDashboardSubscribeRequest < TencentCloud::Common::AbstractModel
        # @param DashboardId: 仪表盘id。通过 [获取仪表盘](https://cloud.tencent.com/document/api/614/95636)接口获取DashboardId。
        # @type DashboardId: String
        # @param SubscribeData: 仪表盘订阅数据。
        # @type SubscribeData: :class:`Tencentcloud::Cls.v20201016.models.DashboardSubscribeData`
        # @param Id: 仪表盘订阅Id。通过 [获取仪表盘订阅列表](https://cloud.tencent.com/document/api/614/105779)接口获取Id。
        # @type Id: Integer
        # @param Name: 仪表盘订阅名称。通过 [获取仪表盘订阅列表](https://cloud.tencent.com/document/api/614/105779)接口获取Name。
        # @type Name: String

        attr_accessor :DashboardId, :SubscribeData, :Id, :Name

        def initialize(dashboardid=nil, subscribedata=nil, id=nil, name=nil)
          @DashboardId = dashboardid
          @SubscribeData = subscribedata
          @Id = id
          @Name = name
        end

        def deserialize(params)
          @DashboardId = params['DashboardId']
          unless params['SubscribeData'].nil?
            @SubscribeData = DashboardSubscribeData.new
            @SubscribeData.deserialize(params['SubscribeData'])
          end
          @Id = params['Id']
          @Name = params['Name']
        end
      end

      # SearchDashboardSubscribe返回参数结构体
      class SearchDashboardSubscribeResponse < TencentCloud::Common::AbstractModel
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

      # 多日志主题检索错误信息
      class SearchLogErrors < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param ErrorMsg: 错误信息
        # @type ErrorMsg: String
        # @param ErrorCodeStr: 错误码
        # @type ErrorCodeStr: String

        attr_accessor :TopicId, :ErrorMsg, :ErrorCodeStr

        def initialize(topicid=nil, errormsg=nil, errorcodestr=nil)
          @TopicId = topicid
          @ErrorMsg = errormsg
          @ErrorCodeStr = errorcodestr
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @ErrorMsg = params['ErrorMsg']
          @ErrorCodeStr = params['ErrorCodeStr']
        end
      end

      # 多日志主题检索topic信息
      class SearchLogInfos < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param Period: 日志存储生命周期
        # @type Period: Integer
        # @param Context: 透传本次接口返回的Context值，可获取后续更多日志，过期时间1小时
        # @type Context: String

        attr_accessor :TopicId, :Period, :Context

        def initialize(topicid=nil, period=nil, context=nil)
          @TopicId = topicid
          @Period = period
          @Context = context
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Period = params['Period']
          @Context = params['Context']
        end
      end

      # SearchLog请求参数结构体
      class SearchLogRequest < TencentCloud::Common::AbstractModel
        # @param From: <p>要检索分析的日志的起始时间，<strong>Unix时间戳（毫秒）</strong></p><p>时间范围为左闭右开区间 [From, To)，包含 From 时刻</p>
        # @type From: Integer
        # @param To: <p>要检索分析的日志的结束时间，<strong>Unix时间戳（毫秒）</strong></p><p>时间范围为左闭右开区间 [From, To)，不包含 To 时刻</p>
        # @type To: Integer
        # @param QueryString: <p>检索分析语句，最大长度为12KB<br>语句由 <a href="https://cloud.tencent.com/document/product/614/47044" target="_blank">[检索条件]</a> | <a href="https://cloud.tencent.com/document/product/614/44061" target="_blank">[SQL语句]</a>构成，无需对日志进行统计分析时，可省略其中的管道符<code> | </code>及SQL语句<br>使用*或空字符串可查询所有日志</p><p>默认值：空字符串</p>
        # @type QueryString: String
        # @param QuerySyntax: <p>检索语法规则，默认值为1，推荐使用1 。</p><ul><li>0：Lucene语法</li><li>1：CQL语法（CLS Query Language，日志服务专用检索语法）</li></ul><p>详细说明参见<a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules" target="_blank">检索条件语法规则</a>。</p><p>默认值：1</p>
        # @type QuerySyntax: Integer
        # @param TopicId: <ul><li>要检索分析的日志主题ID，仅能指定一个日志主题。</li><li>如需同时检索多个日志主题，请使用Topics参数。</li><li>TopicId 和 Topics 不能同时使用，在一次请求中有且只能选择一个。</li></ul>
        # @type TopicId: String
        # @param Topics: <ul><li>要检索分析的日志主题列表，最大支持50个日志主题。</li><li>检索单个日志主题时请使用TopicId。</li><li>TopicId 和 Topics 不能同时使用，在一次请求中有且只能选择一个。</li></ul>
        # @type Topics: Array
        # @param Sort: <p>原始日志是否按时间排序返回；可选值：asc(升序)、desc(降序)，默认为 desc<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>SQL结果排序方式参考<a href="https://cloud.tencent.com/document/product/614/58978" target="_blank">SQL ORDER BY语法</a></li></ul>
        # @type Sort: String
        # @param Limit: <p>表示单次查询返回的原始日志条数，默认为100，最大值为1000。<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>SQL结果条数指定方式参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a></li></ul><p>可通过两种方式获取后续更多日志：</p><ul><li>Context:透传上次接口返回的Context值，获取后续更多日志，总计最多可获取1万条原始日志</li><li>Offset:偏移量，表示从第几行开始返回原始日志，无日志条数限制</li></ul>
        # @type Limit: Integer
        # @param Offset: <p>查询原始日志的偏移量，表示从第几行开始返回原始日志，默认为0。<br>注意：</p><ul><li>仅当检索分析语句(Query)不包含SQL时有效</li><li>不能与Context参数同时使用</li><li>仅适用于单日志主题检索</li></ul>
        # @type Offset: Integer
        # @param Context: <p>透传上次接口返回的Context值，可获取后续更多日志，总计最多可获取1万条原始日志，过期时间1小时。<br>注意：</p><ul><li>透传该参数时，请勿修改除该参数外的其它参数</li><li>仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context</li><li>仅当检索分析语句(Query)不包含SQL时有效，SQL获取后续结果参考<a href="https://cloud.tencent.com/document/product/614/58977" target="_blank">SQL LIMIT语法</a></li></ul>
        # @type Context: String
        # @param SamplingRate: <p>执行统计分析（Query中包含SQL）时，是否对原始日志先进行采样，再进行统计分析。<br>0：自动采样;<br>0～1：按指定采样率采样，例如0.02;<br>1：不采样，即精确分析<br>默认值为1</p>
        # @type SamplingRate: Float
        # @param UseNewAnalysis: <p>为true代表使用新的检索结果返回方式，输出参数AnalysisRecords和Columns有效<br>为false时代表使用老的检索结果返回方式, 输出AnalysisResults和ColNames有效<br>两种返回方式在编码格式上有少量区别，建议使用true</p>
        # @type UseNewAnalysis: Boolean
        # @param HighLight: <p>是否高亮符合检索条件的关键词，一般用于高亮显示。仅支持键值检索，不支持全文检索</p>
        # @type HighLight: Boolean
        # @param Query: <p><strong>Query字段已废弃，请使用QueryString字段</strong><br>字段差异：未指定语法规则时，Query默认使用Lucene语法，QueryString默认使用CQL语法，语法差异详见 <a href="https://cloud.tencent.com/document/product/614/47044#RetrievesConditionalRules">语法规则</a></p>
        # @type Query: String
        # @param SyntaxRule: <p><strong>SyntaxRule字段已废弃，请使用QuerySyntax字段</strong></p><p>字段差异：</p><ul><li>SyntaxRule与Query字段搭配使用，默认使用Lucene语法</li><li>QuerySyntax与QueryString字段搭配使用，默认使用CQL语法</li></ul><p>SyntaxRule参数说明：</p><ul><li>0：Lucene语法</li><li>1：CQL语法（CLS Query Language，日志服务专用检索语法）</li></ul>
        # @type SyntaxRule: Integer

        attr_accessor :From, :To, :QueryString, :QuerySyntax, :TopicId, :Topics, :Sort, :Limit, :Offset, :Context, :SamplingRate, :UseNewAnalysis, :HighLight, :Query, :SyntaxRule
        extend Gem::Deprecate
        deprecate :Query, :none, 2026, 12
        deprecate :Query=, :none, 2026, 12
        deprecate :SyntaxRule, :none, 2026, 12
        deprecate :SyntaxRule=, :none, 2026, 12

        def initialize(from=nil, to=nil, querystring=nil, querysyntax=nil, topicid=nil, topics=nil, sort=nil, limit=nil, offset=nil, context=nil, samplingrate=nil, usenewanalysis=nil, highlight=nil, query=nil, syntaxrule=nil)
          @From = from
          @To = to
          @QueryString = querystring
          @QuerySyntax = querysyntax
          @TopicId = topicid
          @Topics = topics
          @Sort = sort
          @Limit = limit
          @Offset = offset
          @Context = context
          @SamplingRate = samplingrate
          @UseNewAnalysis = usenewanalysis
          @HighLight = highlight
          @Query = query
          @SyntaxRule = syntaxrule
        end

        def deserialize(params)
          @From = params['From']
          @To = params['To']
          @QueryString = params['QueryString']
          @QuerySyntax = params['QuerySyntax']
          @TopicId = params['TopicId']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              multitopicsearchinformation_tmp = MultiTopicSearchInformation.new
              multitopicsearchinformation_tmp.deserialize(i)
              @Topics << multitopicsearchinformation_tmp
            end
          end
          @Sort = params['Sort']
          @Limit = params['Limit']
          @Offset = params['Offset']
          @Context = params['Context']
          @SamplingRate = params['SamplingRate']
          @UseNewAnalysis = params['UseNewAnalysis']
          @HighLight = params['HighLight']
          @Query = params['Query']
          @SyntaxRule = params['SyntaxRule']
        end
      end

      # SearchLog返回参数结构体
      class SearchLogResponse < TencentCloud::Common::AbstractModel
        # @param Context: <p>透传本次接口返回的Context值，可获取后续更多日志，过期时间1小时。<br>注意：</p><ul><li>仅适用于单日志主题检索，检索多个日志主题时，请使用Topics中的Context</li></ul>
        # @type Context: String
        # @param ListOver: <p>符合检索条件的日志是否已全部返回，如未全部返回可使用Context参数获取后续更多日志<br>注意：仅当检索分析语句(Query)不包含SQL时有效</p>
        # @type ListOver: Boolean
        # @param Analysis: <p>返回的是否为统计分析（即SQL）结果</p>
        # @type Analysis: Boolean
        # @param Results: <p>匹配检索条件的原始日志</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Results: Array
        # @param ColNames: <p>日志统计分析结果的列名<br>当UseNewAnalysis为false时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ColNames: Array
        # @param AnalysisResults: <p>日志统计分析结果<br>当UseNewAnalysis为false时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisResults: Array
        # @param AnalysisRecords: <p>日志统计分析结果<br>当UseNewAnalysis为true时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnalysisRecords: Array
        # @param Columns: <p>日志统计分析结果的列属性<br>当UseNewAnalysis为true时生效</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Columns: Array
        # @param SamplingRate: <p>本次统计分析使用的采样率</p>
        # @type SamplingRate: Float
        # @param Topics: <p>使用多日志主题检索时，各个日志主题的基本信息，例如报错信息。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topics: :class:`Tencentcloud::Cls.v20201016.models.SearchLogTopics`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Context, :ListOver, :Analysis, :Results, :ColNames, :AnalysisResults, :AnalysisRecords, :Columns, :SamplingRate, :Topics, :RequestId

        def initialize(context=nil, listover=nil, analysis=nil, results=nil, colnames=nil, analysisresults=nil, analysisrecords=nil, columns=nil, samplingrate=nil, topics=nil, requestid=nil)
          @Context = context
          @ListOver = listover
          @Analysis = analysis
          @Results = results
          @ColNames = colnames
          @AnalysisResults = analysisresults
          @AnalysisRecords = analysisrecords
          @Columns = columns
          @SamplingRate = samplingrate
          @Topics = topics
          @RequestId = requestid
        end

        def deserialize(params)
          @Context = params['Context']
          @ListOver = params['ListOver']
          @Analysis = params['Analysis']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              loginfo_tmp = LogInfo.new
              loginfo_tmp.deserialize(i)
              @Results << loginfo_tmp
            end
          end
          @ColNames = params['ColNames']
          unless params['AnalysisResults'].nil?
            @AnalysisResults = []
            params['AnalysisResults'].each do |i|
              logitems_tmp = LogItems.new
              logitems_tmp.deserialize(i)
              @AnalysisResults << logitems_tmp
            end
          end
          @AnalysisRecords = params['AnalysisRecords']
          unless params['Columns'].nil?
            @Columns = []
            params['Columns'].each do |i|
              column_tmp = Column.new
              column_tmp.deserialize(i)
              @Columns << column_tmp
            end
          end
          @SamplingRate = params['SamplingRate']
          unless params['Topics'].nil?
            @Topics = SearchLogTopics.new
            @Topics.deserialize(params['Topics'])
          end
          @RequestId = params['RequestId']
        end
      end

      # 多主题检索返回信息
      class SearchLogTopics < TencentCloud::Common::AbstractModel
        # @param Errors: 多日志主题检索对应的错误信息
        # @type Errors: Array
        # @param Infos: 多日志主题检索各日志主题信息
        # @type Infos: Array

        attr_accessor :Errors, :Infos

        def initialize(errors=nil, infos=nil)
          @Errors = errors
          @Infos = infos
        end

        def deserialize(params)
          unless params['Errors'].nil?
            @Errors = []
            params['Errors'].each do |i|
              searchlogerrors_tmp = SearchLogErrors.new
              searchlogerrors_tmp.deserialize(i)
              @Errors << searchlogerrors_tmp
            end
          end
          unless params['Infos'].nil?
            @Infos = []
            params['Infos'].each do |i|
              searchloginfos_tmp = SearchLogInfos.new
              searchloginfos_tmp.deserialize(i)
              @Infos << searchloginfos_tmp
            end
          end
        end
      end

      # SearchS3RechargeInfo请求参数结构体
      class SearchS3RechargeInfoRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题Id。</p><ul><li>通过<a href="https://cloud.tencent.com/document/product/614/56454">获取日志主题列表</a>获取日志主题Id。</li></ul>
        # @type TopicId: String
        # @param Name: <p>s3导入任务名称,最大支持128个字节。</p>
        # @type Name: String
        # @param Bucket: <p>s3存储桶</p>
        # @type Bucket: String
        # @param S3Region: <p>地域</p>
        # @type S3Region: String
        # @param AccessKeyId: <p>访问密钥 ID（Access Key ID）</p>
        # @type AccessKeyId: String
        # @param SecretAccessKey: <p>访问密钥Key（Secret Access Key）</p>
        # @type SecretAccessKey: String
        # @param Endpoint: <p>自定义端点</p>
        # @type Endpoint: String
        # @param Prefix: <p>s3文件所在文件夹的前缀。默认为空，投递存储桶下所有的文件。</p>
        # @type Prefix: String
        # @param Compress: <p>压缩模式。支持: &quot;&quot;, &quot;gzip&quot;, &quot;lzop&quot;, &quot;snappy&quot;。</p><p>默认值：不压缩</p>
        # @type Compress: String

        attr_accessor :TopicId, :Name, :Bucket, :S3Region, :AccessKeyId, :SecretAccessKey, :Endpoint, :Prefix, :Compress

        def initialize(topicid=nil, name=nil, bucket=nil, s3region=nil, accesskeyid=nil, secretaccesskey=nil, endpoint=nil, prefix=nil, compress=nil)
          @TopicId = topicid
          @Name = name
          @Bucket = bucket
          @S3Region = s3region
          @AccessKeyId = accesskeyid
          @SecretAccessKey = secretaccesskey
          @Endpoint = endpoint
          @Prefix = prefix
          @Compress = compress
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @Name = params['Name']
          @Bucket = params['Bucket']
          @S3Region = params['S3Region']
          @AccessKeyId = params['AccessKeyId']
          @SecretAccessKey = params['SecretAccessKey']
          @Endpoint = params['Endpoint']
          @Prefix = params['Prefix']
          @Compress = params['Compress']
        end
      end

      # SearchS3RechargeInfo返回参数结构体
      class SearchS3RechargeInfoResponse < TencentCloud::Common::AbstractModel
        # @param Data: <p>匹配到的存储桶下的某个文件的前几行数据</p>
        # @type Data: Array
        # @param Sum: <p>匹配到的存储桶下的文件个数</p>
        # @type Sum: Integer
        # @param Path: <p>当前预览文件路径</p>
        # @type Path: String
        # @param Msg: <p>预览获取数据失败原因</p>
        # @type Msg: String
        # @param Status: <p>状态。</p><ul><li>0：成功</li><li>10000：参数错误，请确认参数</li><li>10001：授权失败，请确认授权</li><li>10002：获取文件列表失败，请稍后再试。若无法解决，请咨询 <a href="https://cloud.tencent.com/online-service">在线支持</a> 或 <a href="https://console.cloud.tencent.com/workorder/category?level1_id=83&amp;level2_id=469&amp;source=14&amp;data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&amp;step=1">提交工单</a> 处理。</li><li>10003：桶内无相应前缀文件，请使用正确的桶、文件前缀和压缩方式</li><li>10004：文件下载失败，请稍后再试。若无法解决，请咨询 <a href="https://cloud.tencent.com/online-service">在线支持</a> 或 <a href="https://console.cloud.tencent.com/workorder/category?level1_id=83&amp;level2_id=469&amp;source=14&amp;data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&amp;step=1">提交工单</a> 处理。</li><li>10005：文件解压缩失败，请选择正确的压缩方式然后再试</li><li>10006：读取文件内容失败，请确认文件可读</li><li>10007：文件预览失败，请稍后再试。若无法解决，请咨询 <a href="https://cloud.tencent.com/online-service">在线支持</a> 或 <a href="https://console.cloud.tencent.com/workorder/category?level1_id=83&amp;level2_id=469&amp;source=14&amp;data_title=%E6%97%A5%E5%BF%97%E6%9C%8D%E5%8A%A1&amp;step=1">提交工单</a> 处理。</li></ul>
        # @type Status: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Data, :Sum, :Path, :Msg, :Status, :RequestId

        def initialize(data=nil, sum=nil, path=nil, msg=nil, status=nil, requestid=nil)
          @Data = data
          @Sum = sum
          @Path = path
          @Msg = msg
          @Status = status
          @RequestId = requestid
        end

        def deserialize(params)
          @Data = params['Data']
          @Sum = params['Sum']
          @Path = params['Path']
          @Msg = params['Msg']
          @Status = params['Status']
          @RequestId = params['RequestId']
        end
      end

      # 查询视图信息
      class SearchViewInfo < TencentCloud::Common::AbstractModel
        # @param ViewId: <p>视图ID</p>
        # @type ViewId: String
        # @param ViewName: <p>视图名称</p>
        # @type ViewName: String
        # @param ViewType: <p>视图类型</p><p>枚举值：</p><ul><li>log： 日志主题</li><li>metric： 指标主题</li></ul>
        # @type ViewType: String
        # @param LogsetId: <p>日志集id</p><p>视图所属日志集</p>
        # @type LogsetId: String
        # @param LogsetRegion: <p>日志集所属地域</p><p>参数格式：ap-guangzhou</p>
        # @type LogsetRegion: String
        # @param Topics: <p>视图日志主题信息</p>
        # @type Topics: Array
        # @param Description: <p>视图描述</p>
        # @type Description: String
        # @param CreateTime: <p>创建时间</p><p>单位：秒级别时间戳</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间</p><p>单位：秒级别时间戳</p>
        # @type UpdateTime: Integer

        attr_accessor :ViewId, :ViewName, :ViewType, :LogsetId, :LogsetRegion, :Topics, :Description, :CreateTime, :UpdateTime

        def initialize(viewid=nil, viewname=nil, viewtype=nil, logsetid=nil, logsetregion=nil, topics=nil, description=nil, createtime=nil, updatetime=nil)
          @ViewId = viewid
          @ViewName = viewname
          @ViewType = viewtype
          @LogsetId = logsetid
          @LogsetRegion = logsetregion
          @Topics = topics
          @Description = description
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @ViewId = params['ViewId']
          @ViewName = params['ViewName']
          @ViewType = params['ViewType']
          @LogsetId = params['LogsetId']
          @LogsetRegion = params['LogsetRegion']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              viewsearchtopic_tmp = ViewSearchTopic.new
              viewsearchtopic_tmp.deserialize(i)
              @Topics << viewsearchtopic_tmp
            end
          end
          @Description = params['Description']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # SendConsumerHeartbeat请求参数结构体
      class SendConsumerHeartbeatRequest < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 上报心跳的消费组标识
        # @type ConsumerGroup: String
        # @param Consumer: 上报心跳的消费者名称
        # （字母数字下划线，不允许数字、_开头， 长度小于256）
        # @type Consumer: String
        # @param LogsetId: 日志集ID
        # @type LogsetId: String
        # @param TopicPartitionsInfo: topic 分区信息
        # @type TopicPartitionsInfo: Array

        attr_accessor :ConsumerGroup, :Consumer, :LogsetId, :TopicPartitionsInfo

        def initialize(consumergroup=nil, consumer=nil, logsetid=nil, topicpartitionsinfo=nil)
          @ConsumerGroup = consumergroup
          @Consumer = consumer
          @LogsetId = logsetid
          @TopicPartitionsInfo = topicpartitionsinfo
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @Consumer = params['Consumer']
          @LogsetId = params['LogsetId']
          unless params['TopicPartitionsInfo'].nil?
            @TopicPartitionsInfo = []
            params['TopicPartitionsInfo'].each do |i|
              topicpartitioninfo_tmp = TopicPartitionInfo.new
              topicpartitioninfo_tmp.deserialize(i)
              @TopicPartitionsInfo << topicpartitioninfo_tmp
            end
          end
        end
      end

      # SendConsumerHeartbeat返回参数结构体
      class SendConsumerHeartbeatResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 日志主题对应的消费组标识
        # @type ConsumerGroup: String
        # @param TopicPartitionsInfo: 分区信息
        # @type TopicPartitionsInfo: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerGroup, :TopicPartitionsInfo, :RequestId

        def initialize(consumergroup=nil, topicpartitionsinfo=nil, requestid=nil)
          @ConsumerGroup = consumergroup
          @TopicPartitionsInfo = topicpartitionsinfo
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          unless params['TopicPartitionsInfo'].nil?
            @TopicPartitionsInfo = []
            params['TopicPartitionsInfo'].each do |i|
              topicpartitioninfo_tmp = TopicPartitionInfo.new
              topicpartitioninfo_tmp.deserialize(i)
              @TopicPartitionsInfo << topicpartitioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 服务日志topic信息
      class ServiceLogConfigInfo < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # 投递规则
      class ShipperInfo < TencentCloud::Common::AbstractModel
        # @param ShipperId: <p>投递规则ID</p>
        # @type ShipperId: String
        # @param TopicId: <p>日志主题ID</p>
        # @type TopicId: String
        # @param Bucket: <p>投递的bucket地址</p>
        # @type Bucket: String
        # @param Prefix: <p>投递的前缀目录</p>
        # @type Prefix: String
        # @param ShipperName: <p>投递规则的名字</p>
        # @type ShipperName: String
        # @param Interval: <p>投递的时间间隔，单位 秒</p>
        # @type Interval: Integer
        # @param MaxSize: <p>投递的文件的最大值，单位 MB</p>
        # @type MaxSize: Integer
        # @param Status: <p>是否生效</p>
        # @type Status: Boolean
        # @param FilterRules: <p>投递日志的过滤规则</p>
        # @type FilterRules: Array
        # @param Partition: <p>投递日志的分区规则，支持strftime的时间格式表示</p>
        # @type Partition: String
        # @param Compress: <p>投递日志的压缩配置</p>
        # @type Compress: :class:`Tencentcloud::Cls.v20201016.models.CompressInfo`
        # @param Content: <p>投递日志的内容格式配置</p>
        # @type Content: :class:`Tencentcloud::Cls.v20201016.models.ContentInfo`
        # @param CreateTime: <p>投递日志的创建时间。格式：YYYY-MM-DD HH:MM:SS</p>
        # @type CreateTime: String
        # @param FilenameMode: <p>投递文件命名配置，0：随机数命名，1：投递时间命名，默认0（随机数命名）</p>
        # @type FilenameMode: Integer
        # @param StartTime: <p>投递数据范围的开始时间点</p>
        # @type StartTime: Integer
        # @param EndTime: <p>投递数据范围的结束时间点</p>
        # @type EndTime: Integer
        # @param Progress: <p>历史数据投递的进度（仅当用户选择的数据内中历史数据时才有效）</p>
        # @type Progress: Float
        # @param RemainTime: <p>历史数据全部投递完成剩余的时间（仅当用户选择的数据中有历史数据时才有效）</p><p>单位：秒</p>
        # @type RemainTime: Integer
        # @param HistoryStatus: <p>历史任务状态：<br>0：实时任务<br>1：任务准备中<br>2：任务运行中<br>3：任务运行异常<br>4：任务运行结束</p>
        # @type HistoryStatus: Integer
        # @param StorageType: <p>对象存储类型，默认值为 STANDARD。枚举值请参见<a href="https://cloud.tencent.com/document/product/436/33417"> 存储类型概述</a> 文档。<br>参考值有：<br>STANDARD：标准存储<br>STANDARD_IA：低频存储<br>ARCHIVE：归档存储<br>DEEP_ARCHIVE：深度归档存储<br>MAZ_STANDARD：标准存储（多 AZ）<br>MAZ_STANDARD_IA：低频存储（多 AZ）<br>INTELLIGENT_TIERING：智能分层存储<br>MAZ_INTELLIGENT_TIERING：智能分层存储（多 AZ）</p>
        # @type StorageType: String
        # @param RoleArn: <p>角色访问描述名 <a href="https://cloud.tencent.com/document/product/598/19381">创建角色</a></p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p>
        # @type ExternalId: String
        # @param TaskStatus: <p>任务运行状态。支持<code>0</code>,<code>1</code>,<code>2</code></p><ul><li><code>0</code>: 停止</li><li><code>1</code>: 运行中</li><li><code>2</code>: 异常</li></ul>
        # @type TaskStatus: Integer
        # @param TimeZone: <p>用于生成投递到COS 的文件路径中的时间变量</p>
        # @type TimeZone: String
        # @param DSLFilter: <p>预过滤处理-对写入COS原始数据进行预过滤处理</p>
        # @type DSLFilter: String

        attr_accessor :ShipperId, :TopicId, :Bucket, :Prefix, :ShipperName, :Interval, :MaxSize, :Status, :FilterRules, :Partition, :Compress, :Content, :CreateTime, :FilenameMode, :StartTime, :EndTime, :Progress, :RemainTime, :HistoryStatus, :StorageType, :RoleArn, :ExternalId, :TaskStatus, :TimeZone, :DSLFilter

        def initialize(shipperid=nil, topicid=nil, bucket=nil, prefix=nil, shippername=nil, interval=nil, maxsize=nil, status=nil, filterrules=nil, partition=nil, compress=nil, content=nil, createtime=nil, filenamemode=nil, starttime=nil, endtime=nil, progress=nil, remaintime=nil, historystatus=nil, storagetype=nil, rolearn=nil, externalid=nil, taskstatus=nil, timezone=nil, dslfilter=nil)
          @ShipperId = shipperid
          @TopicId = topicid
          @Bucket = bucket
          @Prefix = prefix
          @ShipperName = shippername
          @Interval = interval
          @MaxSize = maxsize
          @Status = status
          @FilterRules = filterrules
          @Partition = partition
          @Compress = compress
          @Content = content
          @CreateTime = createtime
          @FilenameMode = filenamemode
          @StartTime = starttime
          @EndTime = endtime
          @Progress = progress
          @RemainTime = remaintime
          @HistoryStatus = historystatus
          @StorageType = storagetype
          @RoleArn = rolearn
          @ExternalId = externalid
          @TaskStatus = taskstatus
          @TimeZone = timezone
          @DSLFilter = dslfilter
        end

        def deserialize(params)
          @ShipperId = params['ShipperId']
          @TopicId = params['TopicId']
          @Bucket = params['Bucket']
          @Prefix = params['Prefix']
          @ShipperName = params['ShipperName']
          @Interval = params['Interval']
          @MaxSize = params['MaxSize']
          @Status = params['Status']
          unless params['FilterRules'].nil?
            @FilterRules = []
            params['FilterRules'].each do |i|
              filterruleinfo_tmp = FilterRuleInfo.new
              filterruleinfo_tmp.deserialize(i)
              @FilterRules << filterruleinfo_tmp
            end
          end
          @Partition = params['Partition']
          unless params['Compress'].nil?
            @Compress = CompressInfo.new
            @Compress.deserialize(params['Compress'])
          end
          unless params['Content'].nil?
            @Content = ContentInfo.new
            @Content.deserialize(params['Content'])
          end
          @CreateTime = params['CreateTime']
          @FilenameMode = params['FilenameMode']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Progress = params['Progress']
          @RemainTime = params['RemainTime']
          @HistoryStatus = params['HistoryStatus']
          @StorageType = params['StorageType']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
          @TaskStatus = params['TaskStatus']
          @TimeZone = params['TimeZone']
          @DSLFilter = params['DSLFilter']
        end
      end

      # 投递任务信息
      class ShipperTaskInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: 投递任务ID
        # @type TaskId: String
        # @param ShipperId: 投递信息ID
        # @type ShipperId: String
        # @param TopicId: 日志主题ID
        # @type TopicId: String
        # @param RangeStart: 本批投递的日志的开始时间戳，毫秒
        # @type RangeStart: Integer
        # @param RangeEnd: 本批投递的日志的结束时间戳， 毫秒
        # @type RangeEnd: Integer
        # @param StartTime: 本次投递任务的开始时间戳， 毫秒
        # @type StartTime: Integer
        # @param EndTime: 本次投递任务的结束时间戳， 毫秒
        # @type EndTime: Integer
        # @param Status: 本次投递的结果。"success"，"running"，"failed"

        # - success：任务成功。
        # - running：任务处理中。
        # - failed：任务失败。
        # @type Status: String
        # @param Message: 结果的详细信息
        # @type Message: String

        attr_accessor :TaskId, :ShipperId, :TopicId, :RangeStart, :RangeEnd, :StartTime, :EndTime, :Status, :Message

        def initialize(taskid=nil, shipperid=nil, topicid=nil, rangestart=nil, rangeend=nil, starttime=nil, endtime=nil, status=nil, message=nil)
          @TaskId = taskid
          @ShipperId = shipperid
          @TopicId = topicid
          @RangeStart = rangestart
          @RangeEnd = rangeend
          @StartTime = starttime
          @EndTime = endtime
          @Status = status
          @Message = message
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @ShipperId = params['ShipperId']
          @TopicId = params['TopicId']
          @RangeStart = params['RangeStart']
          @RangeEnd = params['RangeEnd']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @Status = params['Status']
          @Message = params['Message']
        end
      end

      # 源日志主题配置
      class SourceTopicConfig < TencentCloud::Common::AbstractModel
        # @param TopicFilterType: <p>日志主题筛选方式。</p><p>枚举值：</p><ul><li>1： 静态选择</li></ul>
        # @type TopicFilterType: Integer
        # @param LogsetId: <p>源日志集id</p>
        # @type LogsetId: String
        # @param Topics: <p>源日志主题列表</p><p>TopicFilterType=1时必填</p>
        # @type Topics: Array

        attr_accessor :TopicFilterType, :LogsetId, :Topics

        def initialize(topicfiltertype=nil, logsetid=nil, topics=nil)
          @TopicFilterType = topicfiltertype
          @LogsetId = logsetid
          @Topics = topics
        end

        def deserialize(params)
          @TopicFilterType = params['TopicFilterType']
          @LogsetId = params['LogsetId']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              sourcetopicinfo_tmp = SourceTopicInfo.new
              sourcetopicinfo_tmp.deserialize(i)
              @Topics << sourcetopicinfo_tmp
            end
          end
        end
      end

      # 源日志主题信息
      class SourceTopicInfo < TencentCloud::Common::AbstractModel
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String

        attr_accessor :TopicId

        def initialize(topicid=nil)
          @TopicId = topicid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
        end
      end

      # SplitPartition请求参数结构体
      class SplitPartitionRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题Id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param PartitionId: 待分裂分区Id
        # - 通过[获取分区列表](https://cloud.tencent.com/document/product/614/56470)获取待分裂分区Id。
        # @type PartitionId: Integer
        # @param SplitKey: 分区切分的哈希key的位置，只在Number=2时有意义
        # @type SplitKey: String
        # @param Number: 分区分裂个数(可选)，默认等于2
        # @type Number: Integer

        attr_accessor :TopicId, :PartitionId, :SplitKey, :Number

        def initialize(topicid=nil, partitionid=nil, splitkey=nil, number=nil)
          @TopicId = topicid
          @PartitionId = partitionid
          @SplitKey = splitkey
          @Number = number
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @PartitionId = params['PartitionId']
          @SplitKey = params['SplitKey']
          @Number = params['Number']
        end
      end

      # SplitPartition返回参数结构体
      class SplitPartitionResponse < TencentCloud::Common::AbstractModel
        # @param Partitions: 分裂结果集
        # @type Partitions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Partitions, :RequestId

        def initialize(partitions=nil, requestid=nil)
          @Partitions = partitions
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Partitions'].nil?
            @Partitions = []
            params['Partitions'].each do |i|
              partitioninfo_tmp = PartitionInfo.new
              partitioninfo_tmp.deserialize(i)
              @Partitions << partitioninfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # Splunk投递任务信息
      class SplunkDeliverInfo < TencentCloud::Common::AbstractModel
        # @param TaskId: <p>任务id</p>
        # @type TaskId: String
        # @param Name: <p>任务名称</p>
        # @type Name: String
        # @param Uin: <p>用户id</p>
        # @type Uin: Integer
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String
        # @param Status: <p>任务状态；1.运行中；2:暂停；3：异常</p>
        # @type Status: Integer
        # @param Enable: <p>启用状态；0:禁用；1:启用</p>
        # @type Enable: Integer
        # @param CreateTime: <p>创建时间；单位：秒</p>
        # @type CreateTime: Integer
        # @param UpdateTime: <p>更新时间；单位：秒</p>
        # @type UpdateTime: Integer
        # @param NetInfo: <p>splunk投递任务-目标配置</p>
        # @type NetInfo: :class:`Tencentcloud::Cls.v20201016.models.NetInfo`
        # @param Metadata: <p>splunk投递任务元信息</p>
        # @type Metadata: :class:`Tencentcloud::Cls.v20201016.models.MetadataInfo`
        # @param HasServiceLog: <p>是否启用服务日志；1:关闭；2:开启</p>
        # @type HasServiceLog: Integer
        # @param Source: <p>高级配置-数据来源；</p>
        # @type Source: String
        # @param SourceType: <p>高级配置-数据来源类型；</p>
        # @type SourceType: String
        # @param Index: <p>高级配置-Splunk写入的索引</p>
        # @type Index: String
        # @param IndexAck: <p>高级配置-是否启用索引器；1-不开启；2-开启；</p>
        # @type IndexAck: Integer
        # @param Channel: <p>高级配置-通道</p>
        # @type Channel: String
        # @param DSLFilter: <p>预过滤处理-对写入 Splunk 原始数据进行预过滤处理语句</p>
        # @type DSLFilter: String
        # @param ExternalRole: <p>高级配置-跨账户投递参数</p>
        # @type ExternalRole: :class:`Tencentcloud::Cls.v20201016.models.ExternalRole`

        attr_accessor :TaskId, :Name, :Uin, :TopicId, :Status, :Enable, :CreateTime, :UpdateTime, :NetInfo, :Metadata, :HasServiceLog, :Source, :SourceType, :Index, :IndexAck, :Channel, :DSLFilter, :ExternalRole

        def initialize(taskid=nil, name=nil, uin=nil, topicid=nil, status=nil, enable=nil, createtime=nil, updatetime=nil, netinfo=nil, metadata=nil, hasservicelog=nil, source=nil, sourcetype=nil, index=nil, indexack=nil, channel=nil, dslfilter=nil, externalrole=nil)
          @TaskId = taskid
          @Name = name
          @Uin = uin
          @TopicId = topicid
          @Status = status
          @Enable = enable
          @CreateTime = createtime
          @UpdateTime = updatetime
          @NetInfo = netinfo
          @Metadata = metadata
          @HasServiceLog = hasservicelog
          @Source = source
          @SourceType = sourcetype
          @Index = index
          @IndexAck = indexack
          @Channel = channel
          @DSLFilter = dslfilter
          @ExternalRole = externalrole
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @Name = params['Name']
          @Uin = params['Uin']
          @TopicId = params['TopicId']
          @Status = params['Status']
          @Enable = params['Enable']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
          unless params['NetInfo'].nil?
            @NetInfo = NetInfo.new
            @NetInfo.deserialize(params['NetInfo'])
          end
          unless params['Metadata'].nil?
            @Metadata = MetadataInfo.new
            @Metadata.deserialize(params['Metadata'])
          end
          @HasServiceLog = params['HasServiceLog']
          @Source = params['Source']
          @SourceType = params['SourceType']
          @Index = params['Index']
          @IndexAck = params['IndexAck']
          @Channel = params['Channel']
          @DSLFilter = params['DSLFilter']
          unless params['ExternalRole'].nil?
            @ExternalRole = ExternalRole.new
            @ExternalRole.deserialize(params['ExternalRole'])
          end
        end
      end

      # 创建资源实例时同时绑定的标签对说明
      class Tag < TencentCloud::Common::AbstractModel
        # @param Key: 标签键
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

      # 目标主题配置
      class TargetTopicConfig < TencentCloud::Common::AbstractModel
        # @param AccountType: <p>目标账号类型。</p><p>枚举值：</p><ul><li>1： 当前主账号</li><li>2： 其他主账号</li></ul>
        # @type AccountType: Integer
        # @param Region: <p>目标地域</p><p>参数格式：ap-guangzhou</p>
        # @type Region: String
        # @param LogsetId: <p>目标日志集id</p>
        # @type LogsetId: String
        # @param TopicId: <p>目标日志主题id</p>
        # @type TopicId: String
        # @param RoleArn: <p>角色ARN</p><p>AccountType=2时必填</p>
        # @type RoleArn: String
        # @param ExternalId: <p>外部ID</p><p>AccountType=2时必填</p>
        # @type ExternalId: String

        attr_accessor :AccountType, :Region, :LogsetId, :TopicId, :RoleArn, :ExternalId

        def initialize(accounttype=nil, region=nil, logsetid=nil, topicid=nil, rolearn=nil, externalid=nil)
          @AccountType = accounttype
          @Region = region
          @LogsetId = logsetid
          @TopicId = topicid
          @RoleArn = rolearn
          @ExternalId = externalid
        end

        def deserialize(params)
          @AccountType = params['AccountType']
          @Region = params['Region']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @RoleArn = params['RoleArn']
          @ExternalId = params['ExternalId']
        end
      end

      # 模型生成的工具调用
      class ToolCall < TencentCloud::Common::AbstractModel
        # @param Id: <p>工具调用id</p>
        # @type Id: String
        # @param Type: <p>工具调用类型，当前只支持function</p>
        # @type Type: String
        # @param Function: <p>具体的function调用</p>
        # @type Function: :class:`Tencentcloud::Cls.v20201016.models.ToolCallFunction`
        # @param Index: <p>索引值</p>
        # @type Index: Integer
        # @param ThoughtSignature: <p>模型返回的思考签名，执行工具后需在后续请求中原样回传</p>
        # @type ThoughtSignature: String

        attr_accessor :Id, :Type, :Function, :Index, :ThoughtSignature

        def initialize(id=nil, type=nil, function=nil, index=nil, thoughtsignature=nil)
          @Id = id
          @Type = type
          @Function = function
          @Index = index
          @ThoughtSignature = thoughtsignature
        end

        def deserialize(params)
          @Id = params['Id']
          @Type = params['Type']
          unless params['Function'].nil?
            @Function = ToolCallFunction.new
            @Function.deserialize(params['Function'])
          end
          @Index = params['Index']
          @ThoughtSignature = params['ThoughtSignature']
        end
      end

      # 具体的Tool Call Function调用
      class ToolCallFunction < TencentCloud::Common::AbstractModel
        # @param Name: <p>Function名称</p>
        # @type Name: String
        # @param Arguments: <p>Function参数，一般为json字符串</p>
        # @type Arguments: String

        attr_accessor :Name, :Arguments

        def initialize(name=nil, arguments=nil)
          @Name = name
          @Arguments = arguments
        end

        def deserialize(params)
          @Name = params['Name']
          @Arguments = params['Arguments']
        end
      end

      # 日志主题扩展信息
      class TopicExtendInfo < TencentCloud::Common::AbstractModel
        # @param AnonymousAccess: 日志主题免鉴权配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AnonymousAccess: :class:`Tencentcloud::Cls.v20201016.models.AnonymousInfo`

        attr_accessor :AnonymousAccess

        def initialize(anonymousaccess=nil)
          @AnonymousAccess = anonymousaccess
        end

        def deserialize(params)
          unless params['AnonymousAccess'].nil?
            @AnonymousAccess = AnonymousInfo.new
            @AnonymousAccess.deserialize(params['AnonymousAccess'])
          end
        end
      end

      # 仪表盘 topic与地域信息
      class TopicIdAndRegion < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id
        # @type TopicId: String
        # @param RegionId: 日志主题id所在的地域id。

        # id,地域,简称信息如下：
        # - 1,   广州,ap-guangzhou
        # - 4,   上海,ap-shanghai
        # - 5,   中国香港,ap-hongkong
        # - 7,   上海金融,ap-shanghai-fsi
        # - 8,   北京,ap-beijing
        # - 9,   新加坡,ap-singapore
        # - 11,  深圳金融,ap-shenzhen-fsi
        # - 15,  硅谷,na-siliconvalley
        # - 16,  成都,ap-chengdu
        # - 17,  法兰克福,eu-frankfurt
        # - 18,  首尔,ap-seoul
        # - 19,  重庆,ap-chongqing
        # - 22,  弗吉尼亚,na-ashburn
        # - 23,  曼谷,ap-bangkok
        # - 25,  东京,ap-tokyo
        # - 33,  南京,ap-nanjing
        # - 46,  北京金融,ap-beijing-fsi
        # - 72,  雅加达,ap-jakarta
        # - 74,  圣保罗,sa-saopaulo
        # @type RegionId: Integer

        attr_accessor :TopicId, :RegionId

        def initialize(topicid=nil, regionid=nil)
          @TopicId = topicid
          @RegionId = regionid
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @RegionId = params['RegionId']
        end
      end

      # 主题基本信息
      class TopicInfo < TencentCloud::Common::AbstractModel
        # @param LogsetId: <p>日志集ID</p>
        # @type LogsetId: String
        # @param TopicId: <p>主题ID</p>
        # @type TopicId: String
        # @param TopicName: <p>主题名称</p>
        # @type TopicName: String
        # @param PartitionCount: <p>主题分区个数</p>
        # @type PartitionCount: Integer
        # @param Index: <p>主题是否开启索引（主题类型需为日志主题）</p>
        # @type Index: Boolean
        # @param AssumerUin: <p>AssumerUin非空则表示创建该日志主题的服务方Uin</p>
        # @type AssumerUin: Integer
        # @param AssumerName: <p>云产品标识，主题由其它云产品创建时，该字段会显示云产品名称，例如CDN、TKE</p>
        # @type AssumerName: String
        # @param CreateTime: <p>创建时间。格式：yyyy-MM-dd HH:mm:ss</p>
        # @type CreateTime: String
        # @param Status: <p>主题是否开启采集，true：开启采集；false：关闭采集。<br>创建日志主题时默认开启，可通过SDK调用ModifyTopic修改此字段。<br>控制台目前不支持修改此参数。</p>
        # @type Status: Boolean
        # @param Tags: <p>主题绑定的标签信息</p>
        # @type Tags: Array
        # @param RoleName: <p>RoleName非空则表示创建该日志主题的服务方使用的角色</p>
        # @type RoleName: String
        # @param AutoSplit: <p>该主题是否开启自动分裂</p>
        # @type AutoSplit: Boolean
        # @param MaxSplitPartitions: <p>若开启自动分裂的话，该主题能够允许的最大分区数</p>
        # @type MaxSplitPartitions: Integer
        # @param StorageType: <p>主题的存储类型</p><ul><li>hot: 标准存储</li><li>cold: 低频存储</li></ul>
        # @type StorageType: String
        # @param Period: <p>生命周期，单位天，可取值范围1~3600。取值为3640时代表永久保存</p>
        # @type Period: Integer
        # @param SubAssumerName: <p>云产品二级标识，日志主题由其它云产品创建时，该字段会显示云产品名称及其日志类型的二级分类，例如TKE-Audit、TKE-Event。部分云产品仅有云产品标识(AssumerName)，无该字段。</p>
        # @type SubAssumerName: String
        # @param Describes: <p>主题描述</p>
        # @type Describes: String
        # @param HotPeriod: <p>开启日志沉降，标准存储的生命周期， hotPeriod &lt; Period。<br>标准存储为 hotPeriod, 低频存储则为 Period-hotPeriod。（主题类型需为日志主题）<br>HotPeriod=0为没有开启日志沉降。</p>
        # @type HotPeriod: Integer
        # @param KeyId: <p>kms-cls服务秘钥id</p><p>CustomKmsInfo为空时为系统默认密钥，CustomKmsInfo不为空时为用户自定义密钥</p>
        # @type KeyId: String
        # @param CustomKmsInfo: <p>用户自定义 KMS 密钥信息</p>
        # @type CustomKmsInfo: :class:`Tencentcloud::Cls.v20201016.models.CustomKmsInfo`
        # @param BizType: <p>主题类型。</p><ul><li>0: 日志主题 </li><li>1: 指标主题</li></ul>
        # @type BizType: Integer
        # @param IsWebTracking: <p>免鉴权开关。 false：关闭； true：开启。<br>开启后将支持指定操作匿名访问该日志主题。详情请参见<a href="https://cloud.tencent.com/document/product/614/41035">日志主题</a>。</p>
        # @type IsWebTracking: Boolean
        # @param Extends: <p>日志主题扩展信息</p>
        # @type Extends: :class:`Tencentcloud::Cls.v20201016.models.TopicExtendInfo`
        # @param TopicAsyncTaskID: <p>异步迁移任务ID</p>
        # @type TopicAsyncTaskID: String
        # @param MigrationStatus: <p>异步迁移状态</p><ul><li>1：进行中</li><li>2：已完成</li><li>3：失败</li><li>4：已取消</li></ul>
        # @type MigrationStatus: Integer
        # @param EffectiveDate: <p>异步迁移完成后，预计生效日期<br>时间格式：yyyy-MM-dd HH:mm:ss</p>
        # @type EffectiveDate: String
        # @param IsSourceFrom: <p>IsSourceFrom 开启记录公网来源ip和服务端接收时间</p>
        # @type IsSourceFrom: Boolean
        # @param BillingMode: <p>当前计费模式</p><p>枚举值：</p><ul><li>0： 按使用功能计费</li><li>1： 按原始日志量计费（目前仅面向少部分客户支持）</li></ul>
        # @type BillingMode: Integer
        # @param NewBillingMode: <p>如果有异步任务，任务成功后的新计费模式</p><p>枚举值：</p><ul><li>0： 按使用功能计费</li><li>1： 按原始日志量计费（目前仅面向少部分客户支持）</li></ul>
        # @type NewBillingMode: Integer
        # @param EnableClsAuditLog: <p>是否开启查询记录日志</p>
        # @type EnableClsAuditLog: Boolean

        attr_accessor :LogsetId, :TopicId, :TopicName, :PartitionCount, :Index, :AssumerUin, :AssumerName, :CreateTime, :Status, :Tags, :RoleName, :AutoSplit, :MaxSplitPartitions, :StorageType, :Period, :SubAssumerName, :Describes, :HotPeriod, :KeyId, :CustomKmsInfo, :BizType, :IsWebTracking, :Extends, :TopicAsyncTaskID, :MigrationStatus, :EffectiveDate, :IsSourceFrom, :BillingMode, :NewBillingMode, :EnableClsAuditLog

        def initialize(logsetid=nil, topicid=nil, topicname=nil, partitioncount=nil, index=nil, assumeruin=nil, assumername=nil, createtime=nil, status=nil, tags=nil, rolename=nil, autosplit=nil, maxsplitpartitions=nil, storagetype=nil, period=nil, subassumername=nil, describes=nil, hotperiod=nil, keyid=nil, customkmsinfo=nil, biztype=nil, iswebtracking=nil, extends=nil, topicasynctaskid=nil, migrationstatus=nil, effectivedate=nil, issourcefrom=nil, billingmode=nil, newbillingmode=nil, enableclsauditlog=nil)
          @LogsetId = logsetid
          @TopicId = topicid
          @TopicName = topicname
          @PartitionCount = partitioncount
          @Index = index
          @AssumerUin = assumeruin
          @AssumerName = assumername
          @CreateTime = createtime
          @Status = status
          @Tags = tags
          @RoleName = rolename
          @AutoSplit = autosplit
          @MaxSplitPartitions = maxsplitpartitions
          @StorageType = storagetype
          @Period = period
          @SubAssumerName = subassumername
          @Describes = describes
          @HotPeriod = hotperiod
          @KeyId = keyid
          @CustomKmsInfo = customkmsinfo
          @BizType = biztype
          @IsWebTracking = iswebtracking
          @Extends = extends
          @TopicAsyncTaskID = topicasynctaskid
          @MigrationStatus = migrationstatus
          @EffectiveDate = effectivedate
          @IsSourceFrom = issourcefrom
          @BillingMode = billingmode
          @NewBillingMode = newbillingmode
          @EnableClsAuditLog = enableclsauditlog
        end

        def deserialize(params)
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
          @TopicName = params['TopicName']
          @PartitionCount = params['PartitionCount']
          @Index = params['Index']
          @AssumerUin = params['AssumerUin']
          @AssumerName = params['AssumerName']
          @CreateTime = params['CreateTime']
          @Status = params['Status']
          unless params['Tags'].nil?
            @Tags = []
            params['Tags'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @Tags << tag_tmp
            end
          end
          @RoleName = params['RoleName']
          @AutoSplit = params['AutoSplit']
          @MaxSplitPartitions = params['MaxSplitPartitions']
          @StorageType = params['StorageType']
          @Period = params['Period']
          @SubAssumerName = params['SubAssumerName']
          @Describes = params['Describes']
          @HotPeriod = params['HotPeriod']
          @KeyId = params['KeyId']
          unless params['CustomKmsInfo'].nil?
            @CustomKmsInfo = CustomKmsInfo.new
            @CustomKmsInfo.deserialize(params['CustomKmsInfo'])
          end
          @BizType = params['BizType']
          @IsWebTracking = params['IsWebTracking']
          unless params['Extends'].nil?
            @Extends = TopicExtendInfo.new
            @Extends.deserialize(params['Extends'])
          end
          @TopicAsyncTaskID = params['TopicAsyncTaskID']
          @MigrationStatus = params['MigrationStatus']
          @EffectiveDate = params['EffectiveDate']
          @IsSourceFrom = params['IsSourceFrom']
          @BillingMode = params['BillingMode']
          @NewBillingMode = params['NewBillingMode']
          @EnableClsAuditLog = params['EnableClsAuditLog']
        end
      end

      # Partitions
      class TopicPartitionInfo < TencentCloud::Common::AbstractModel
        # @param TopicID: 日志主题ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicID: String
        # @param Partitions: 分区id列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Partitions: Array

        attr_accessor :TopicID, :Partitions

        def initialize(topicid=nil, partitions=nil)
          @TopicID = topicid
          @Partitions = partitions
        end

        def deserialize(params)
          @TopicID = params['TopicID']
          @Partitions = params['Partitions']
        end
      end

      # TopicPartitionOffsetInfo
      class TopicPartitionOffsetInfo < TencentCloud::Common::AbstractModel
        # @param TopicID: 日志主题id
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicID: String
        # @param PartitionOffsets: 分区点位信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PartitionOffsets: Array

        attr_accessor :TopicID, :PartitionOffsets

        def initialize(topicid=nil, partitionoffsets=nil)
          @TopicID = topicid
          @PartitionOffsets = partitionoffsets
        end

        def deserialize(params)
          @TopicID = params['TopicID']
          unless params['PartitionOffsets'].nil?
            @PartitionOffsets = []
            params['PartitionOffsets'].each do |i|
              partitionoffsetinfo_tmp = PartitionOffsetInfo.new
              partitionoffsetinfo_tmp.deserialize(i)
              @PartitionOffsets << partitionoffsetinfo_tmp
            end
          end
        end
      end

      # 拓扑边
      class TopologyEdge < TencentCloud::Common::AbstractModel
        # @param SrcEntityId: <p>源实体 ID</p>
        # @type SrcEntityId: String
        # @param DstEntityId: <p>目的实体 ID</p>
        # @type DstEntityId: String
        # @param RelationType: <p>关系类型：contains / same_as / calls</p><p>枚举值：</p><ul><li>contains： 包含关系，A 包含 B</li><li>same_as： 等价关系，A 等价 B</li><li>calls： 调用关系， A 调用 B</li></ul><p>默认值：-</p>
        # @type RelationType: String

        attr_accessor :SrcEntityId, :DstEntityId, :RelationType

        def initialize(srcentityid=nil, dstentityid=nil, relationtype=nil)
          @SrcEntityId = srcentityid
          @DstEntityId = dstentityid
          @RelationType = relationtype
        end

        def deserialize(params)
          @SrcEntityId = params['SrcEntityId']
          @DstEntityId = params['DstEntityId']
          @RelationType = params['RelationType']
        end
      end

      # 拓扑节点
      class TopologyNode < TencentCloud::Common::AbstractModel
        # @param EntityId: <p>实体 ID</p>
        # @type EntityId: String
        # @param Name: <p>实体名称</p>
        # @type Name: String
        # @param Domain: <p>实体所属域</p>
        # @type Domain: String
        # @param Product: <p>实体所在产品</p>
        # @type Product: String
        # @param EntityClassName: <p>实体类型</p>
        # @type EntityClassName: String
        # @param Depth: <p>距离中心节点深度</p>
        # @type Depth: Integer

        attr_accessor :EntityId, :Name, :Domain, :Product, :EntityClassName, :Depth

        def initialize(entityid=nil, name=nil, domain=nil, product=nil, entityclassname=nil, depth=nil)
          @EntityId = entityid
          @Name = name
          @Domain = domain
          @Product = product
          @EntityClassName = entityclassname
          @Depth = depth
        end

        def deserialize(params)
          @EntityId = params['EntityId']
          @Name = params['Name']
          @Domain = params['Domain']
          @Product = params['Product']
          @EntityClassName = params['EntityClassName']
          @Depth = params['Depth']
        end
      end

      # UploadLog请求参数结构体
      class UploadLogRequest < TencentCloud::Common::AbstractModel
        # @param TopicId: 日志主题id
        # - 通过[获取日志主题列表](https://cloud.tencent.com/document/product/614/56454)获取日志主题Id。
        # @type TopicId: String
        # @param HashKey: 该参数已废弃，请勿使用
        # @type HashKey: String
        # @param CompressType: 压缩方法，目前支持
        # - lz4
        # - zstd
        # @type CompressType: String

        attr_accessor :TopicId, :HashKey, :CompressType
        extend Gem::Deprecate
        deprecate :HashKey, :none, 2026, 12
        deprecate :HashKey=, :none, 2026, 12

        def initialize(topicid=nil, hashkey=nil, compresstype=nil)
          @TopicId = topicid
          @HashKey = hashkey
          @CompressType = compresstype
        end

        def deserialize(params)
          @TopicId = params['TopicId']
          @HashKey = params['HashKey']
          @CompressType = params['CompressType']
        end
      end

      # UploadLog返回参数结构体
      class UploadLogResponse < TencentCloud::Common::AbstractModel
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

      # 用户kafka扩展信息
      class UserKafkaMeta < TencentCloud::Common::AbstractModel
        # @param KafkaVersion: 用户kafka version
        # 支持如下版本：
        #   - 0.10.2.0
        #   - 1.0.0
        #   - 2.0.0
        #   - 2.2.0
        #   - 2.4.0
        #   - 2.6.0
        #   - 2.7.0
        #   - 2.8.0
        #   - 3.0.0
        #   - 3.2.0
        # @type KafkaVersion: String

        attr_accessor :KafkaVersion

        def initialize(kafkaversion=nil)
          @KafkaVersion = kafkaversion
        end

        def deserialize(params)
          @KafkaVersion = params['KafkaVersion']
        end
      end

      # 需要开启键值索引的字段的索引描述信息
      class ValueInfo < TencentCloud::Common::AbstractModel
        # @param Type: 字段类型，支持的类型有：long、text、double、json
        # 注意：json 类型目前仅部分用户或日志主题支持，如需使用请联系我们开启功能白名单
        # @type Type: String
        # @param Tokenizer: 字段的分词符，其中的每个字符代表一个分词符；
        # 仅支持英文符号、\n\t\r及转义符\；
        # long及double类型字段需为空；
        # 注意：\n\t\r本身已被转义，直接使用双引号包裹即可作为入参，无需再次转义。使用API Explorer进行调试时请使用JSON参数输入方式，以避免\n\t\r被重复转义
        # @type Tokenizer: String
        # @param SqlFlag: 字段是否开启分析功能
        # @type SqlFlag: Boolean
        # @param ContainZH: 是否包含中文，long及double类型字段需为false
        # @type ContainZH: Boolean
        # @param Alias: 字段别名
        # @type Alias: String
        # @param OpenIndexForChildOnly: 仅为子节点开启索引，本字段不开启。
        # 注意：仅json类型字段可配置该参数
        # @type OpenIndexForChildOnly: Boolean
        # @param ChildNode: json子节点列表
        # 注意：仅json类型字段可配置该参数
        # @type ChildNode: Array

        attr_accessor :Type, :Tokenizer, :SqlFlag, :ContainZH, :Alias, :OpenIndexForChildOnly, :ChildNode

        def initialize(type=nil, tokenizer=nil, sqlflag=nil, containzh=nil, _alias=nil, openindexforchildonly=nil, childnode=nil)
          @Type = type
          @Tokenizer = tokenizer
          @SqlFlag = sqlflag
          @ContainZH = containzh
          @Alias = _alias
          @OpenIndexForChildOnly = openindexforchildonly
          @ChildNode = childnode
        end

        def deserialize(params)
          @Type = params['Type']
          @Tokenizer = params['Tokenizer']
          @SqlFlag = params['SqlFlag']
          @ContainZH = params['ContainZH']
          @Alias = params['Alias']
          @OpenIndexForChildOnly = params['OpenIndexForChildOnly']
          unless params['ChildNode'].nil?
            @ChildNode = []
            params['ChildNode'].each do |i|
              keyvalueinfo_tmp = KeyValueInfo.new
              keyvalueinfo_tmp.deserialize(i)
              @ChildNode << keyvalueinfo_tmp
            end
          end
        end
      end

      # 查询视图主题配置
      class ViewSearchTopic < TencentCloud::Common::AbstractModel
        # @param Region: <p>日志集与主题所属地域</p><p>参数格式：ap-guangzhou</p><p>同一查询视图内，包含的各个主题需为相同地域</p>
        # @type Region: String
        # @param LogsetId: <p>日志集id</p>
        # @type LogsetId: String
        # @param TopicId: <p>日志主题id</p>
        # @type TopicId: String

        attr_accessor :Region, :LogsetId, :TopicId

        def initialize(region=nil, logsetid=nil, topicid=nil)
          @Region = region
          @LogsetId = logsetid
          @TopicId = topicid
        end

        def deserialize(params)
          @Region = params['Region']
          @LogsetId = params['LogsetId']
          @TopicId = params['TopicId']
        end
      end

      # 回调地址
      class WebCallback < TencentCloud::Common::AbstractModel
        # @param CallbackType: 回调的类型。可选值：
        # - Http(自定义接口回调)
        # - WeCom(企业微信)
        # - DingTalk(钉钉)
        # - Lark(飞书)
        # @type CallbackType: String
        # @param Url: 回调地址，最大支持1024个字节。
        # 也可使用WebCallbackId引用集成配置中的URL，此时该字段请填写为空字符串。
        # @type Url: String
        # @param WebCallbackId: 集成配置ID。-通过[获取告警渠道回调配置列表](https://cloud.tencent.com/document/product/614/115229)获取集成配置ID
        # @type WebCallbackId: String
        # @param Method: 回调方法。可选值：
        # - POST（默认值）
        # - PUT

        # 注意：
        # - 参数CallbackType为Http时为必选，其它回调方式无需填写。
        # @type Method: String
        # @param NoticeContentId: 通知内容模板ID，使用Default-zh引用默认模板（中文），使用Default-en引用DefaultTemplate(English)。
        # @type NoticeContentId: String
        # @param RemindType: 提醒类型。

        # 0：不提醒；1：指定人；2：所有人
        # @type RemindType: Integer
        # @param Mobiles: 电话列表。
        # @type Mobiles: Array
        # @param UserIds: 用户ID列表。
        # @type UserIds: Array
        # @param Headers: 该参数已废弃，请使用NoticeContentId。
        # @type Headers: Array
        # @param Body: 该参数已废弃，请使用NoticeContentId。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Body: String
        # @param Index: 序号。
        # - 入参无效。
        # - 出参有效。
        # @type Index: Integer

        attr_accessor :CallbackType, :Url, :WebCallbackId, :Method, :NoticeContentId, :RemindType, :Mobiles, :UserIds, :Headers, :Body, :Index
        extend Gem::Deprecate
        deprecate :Headers, :none, 2026, 12
        deprecate :Headers=, :none, 2026, 12
        deprecate :Body, :none, 2026, 12
        deprecate :Body=, :none, 2026, 12

        def initialize(callbacktype=nil, url=nil, webcallbackid=nil, method=nil, noticecontentid=nil, remindtype=nil, mobiles=nil, userids=nil, headers=nil, body=nil, index=nil)
          @CallbackType = callbacktype
          @Url = url
          @WebCallbackId = webcallbackid
          @Method = method
          @NoticeContentId = noticecontentid
          @RemindType = remindtype
          @Mobiles = mobiles
          @UserIds = userids
          @Headers = headers
          @Body = body
          @Index = index
        end

        def deserialize(params)
          @CallbackType = params['CallbackType']
          @Url = params['Url']
          @WebCallbackId = params['WebCallbackId']
          @Method = params['Method']
          @NoticeContentId = params['NoticeContentId']
          @RemindType = params['RemindType']
          @Mobiles = params['Mobiles']
          @UserIds = params['UserIds']
          @Headers = params['Headers']
          @Body = params['Body']
          @Index = params['Index']
        end
      end

      # 告警渠道回调配置信息
      class WebCallbackInfo < TencentCloud::Common::AbstractModel
        # @param WebCallbackId: 告警渠道回调配置id。
        # @type WebCallbackId: String
        # @param Name: 告警渠道回调配置名称。
        # @type Name: String
        # @param Type: 渠道类型

        # WeCom:企业微信;DingTalk:钉钉;Lark:飞书;Http:自定义回调;
        # @type Type: String
        # @param Webhook: 回调地址。
        # @type Webhook: String
        # @param Method: 请求方式。
        # @type Method: String
        # @param Key: 秘钥信息。
        # @type Key: String
        # @param Uin: 主账号。
        # @type Uin: Integer
        # @param SubUin: 子账号。
        # @type SubUin: Integer
        # @param CreateTime: 创建时间。秒(s)级时间戳
        # @type CreateTime: Integer
        # @param UpdateTime: 更新时间。秒(s)级时间戳
        # @type UpdateTime: Integer

        attr_accessor :WebCallbackId, :Name, :Type, :Webhook, :Method, :Key, :Uin, :SubUin, :CreateTime, :UpdateTime

        def initialize(webcallbackid=nil, name=nil, type=nil, webhook=nil, method=nil, key=nil, uin=nil, subuin=nil, createtime=nil, updatetime=nil)
          @WebCallbackId = webcallbackid
          @Name = name
          @Type = type
          @Webhook = webhook
          @Method = method
          @Key = key
          @Uin = uin
          @SubUin = subuin
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @WebCallbackId = params['WebCallbackId']
          @Name = params['Name']
          @Type = params['Type']
          @Webhook = params['Webhook']
          @Method = params['Method']
          @Key = params['Key']
          @Uin = params['Uin']
          @SubUin = params['SubUin']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

    end
  end
end

