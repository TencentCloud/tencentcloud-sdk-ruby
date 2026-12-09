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
  module Trocket
    module V20230308
      # ChangeMigratingTopicToNextStage请求参数结构体
      class ChangeMigratingTopicToNextStageRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicNameList: 主题名称列表，主题名称可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicNameList: Array
        # @param NamespaceList: 命名空间列表，仅4.x集群有效，与TopicNameList一一对应，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type NamespaceList: Array

        attr_accessor :TaskId, :TopicNameList, :NamespaceList

        def initialize(taskid=nil, topicnamelist=nil, namespacelist=nil)
          @TaskId = taskid
          @TopicNameList = topicnamelist
          @NamespaceList = namespacelist
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicNameList = params['TopicNameList']
          @NamespaceList = params['NamespaceList']
        end
      end

      # ChangeMigratingTopicToNextStage返回参数结构体
      class ChangeMigratingTopicToNextStageResponse < TencentCloud::Common::AbstractModel
        # @param Results: 迁移主题状态修改的结果列表
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Results, :RequestId

        def initialize(results=nil, requestid=nil)
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              topicstagechangeresult_tmp = TopicStageChangeResult.new
              topicstagechangeresult_tmp.deserialize(i)
              @Results << topicstagechangeresult_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 客户端订阅详情，可用于辅助判断哪些客户端订阅关系不一致
      class ClientSubscriptionInfo < TencentCloud::Common::AbstractModel
        # @param ClientId: 客户端ID
        # @type ClientId: String
        # @param ClientAddr: 客户端地址
        # @type ClientAddr: String
        # @param Topic: 订阅主题
        # @type Topic: String
        # @param SubString: 订阅表达式
        # @type SubString: String
        # @param ExpressionType: 订阅方式
        # @type ExpressionType: String

        attr_accessor :ClientId, :ClientAddr, :Topic, :SubString, :ExpressionType

        def initialize(clientid=nil, clientaddr=nil, topic=nil, substring=nil, expressiontype=nil)
          @ClientId = clientid
          @ClientAddr = clientaddr
          @Topic = topic
          @SubString = substring
          @ExpressionType = expressiontype
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientAddr = params['ClientAddr']
          @Topic = params['Topic']
          @SubString = params['SubString']
          @ExpressionType = params['ExpressionType']
        end
      end

      # 消费组信息
      class ConsumeGroupItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param ConsumerGroup: <p>消费组名称</p>
        # @type ConsumerGroup: String
        # @param ConsumeEnable: <p>是否开启消费</p>
        # @type ConsumeEnable: Boolean
        # @param ConsumeMessageOrderly: <p>顺序投递：true<br>并发投递：false</p>
        # @type ConsumeMessageOrderly: Boolean
        # @param MaxRetryTimes: <p>最大重试次数</p>
        # @type MaxRetryTimes: Integer
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param ClusterIdV4: <p>4.x的集群ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterIdV4: String
        # @param NamespaceV4: <p>4.x的命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceV4: String
        # @param ConsumerGroupV4: <p>4.x的消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerGroupV4: String
        # @param FullNamespaceV4: <p>4.x的完整命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullNamespaceV4: String
        # @param SubscribeTopicNum: <p>订阅的主题个数</p>
        # @type SubscribeTopicNum: Integer
        # @param CreateTime: <p>创建时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param TagList: <p>绑定的标签列表</p>
        # @type TagList: Array
        # @param RetryPolicy: <p>重试策略</p>
        # @type RetryPolicy: :class:`Tencentcloud::Trocket.v20230308.models.RetryPolicy`
        # @param ConsumeModel: <p>消费模式，枚举值如下：</p><ul><li>CLUSTERING：集群/广播消费</li><li>LITE：LiteTopic 消费</li></ul>
        # @type ConsumeModel: String
        # @param DeadLetterTargetTopic: <p>自定义的死信Topic名称</p>
        # @type DeadLetterTargetTopic: String
        # @param UpdateTime: <p>资源更新时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer
        # @param LiteSubModel: <p>Lite 订阅模式</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiteSubModel: String
        # @param LiteSubWildcard: <p>Lite 是否通配订阅</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiteSubWildcard: Boolean

        attr_accessor :InstanceId, :ConsumerGroup, :ConsumeEnable, :ConsumeMessageOrderly, :MaxRetryTimes, :Remark, :ClusterIdV4, :NamespaceV4, :ConsumerGroupV4, :FullNamespaceV4, :SubscribeTopicNum, :CreateTime, :TagList, :RetryPolicy, :ConsumeModel, :DeadLetterTargetTopic, :UpdateTime, :LiteSubModel, :LiteSubWildcard

        def initialize(instanceid=nil, consumergroup=nil, consumeenable=nil, consumemessageorderly=nil, maxretrytimes=nil, remark=nil, clusteridv4=nil, namespacev4=nil, consumergroupv4=nil, fullnamespacev4=nil, subscribetopicnum=nil, createtime=nil, taglist=nil, retrypolicy=nil, consumemodel=nil, deadlettertargettopic=nil, updatetime=nil, litesubmodel=nil, litesubwildcard=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
          @ConsumeEnable = consumeenable
          @ConsumeMessageOrderly = consumemessageorderly
          @MaxRetryTimes = maxretrytimes
          @Remark = remark
          @ClusterIdV4 = clusteridv4
          @NamespaceV4 = namespacev4
          @ConsumerGroupV4 = consumergroupv4
          @FullNamespaceV4 = fullnamespacev4
          @SubscribeTopicNum = subscribetopicnum
          @CreateTime = createtime
          @TagList = taglist
          @RetryPolicy = retrypolicy
          @ConsumeModel = consumemodel
          @DeadLetterTargetTopic = deadlettertargettopic
          @UpdateTime = updatetime
          @LiteSubModel = litesubmodel
          @LiteSubWildcard = litesubwildcard
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
          @ConsumeEnable = params['ConsumeEnable']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
          @MaxRetryTimes = params['MaxRetryTimes']
          @Remark = params['Remark']
          @ClusterIdV4 = params['ClusterIdV4']
          @NamespaceV4 = params['NamespaceV4']
          @ConsumerGroupV4 = params['ConsumerGroupV4']
          @FullNamespaceV4 = params['FullNamespaceV4']
          @SubscribeTopicNum = params['SubscribeTopicNum']
          @CreateTime = params['CreateTime']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          unless params['RetryPolicy'].nil?
            @RetryPolicy = RetryPolicy.new
            @RetryPolicy.deserialize(params['RetryPolicy'])
          end
          @ConsumeModel = params['ConsumeModel']
          @DeadLetterTargetTopic = params['DeadLetterTargetTopic']
          @UpdateTime = params['UpdateTime']
          @LiteSubModel = params['LiteSubModel']
          @LiteSubWildcard = params['LiteSubWildcard']
        end
      end

      # 消费者客户端
      class ConsumerClient < TencentCloud::Common::AbstractModel
        # @param ClientId: <p>客户端ID</p>
        # @type ClientId: String
        # @param ClientAddr: <p>客户端地址</p>
        # @type ClientAddr: String
        # @param Language: <p>客户端SDK语言</p>
        # @type Language: String
        # @param Version: <p>客户端SDK版本</p>
        # @type Version: String
        # @param ConsumerLag: <p>客户端消费堆积</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerLag: Integer
        # @param ChannelProtocol: <p>消费者客户端类型，枚举值如下：</p><ul><li>grpc：GRPC协议</li><li>remoting：Remoting协议</li><li>http：HTTP协议</li></ul>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelProtocol: String
        # @param ConsumerLabel: <p>开启灰度消费特性后，此值为消费者实例的灰度标签</p><p>参数格式：gray-label</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerLabel: String

        attr_accessor :ClientId, :ClientAddr, :Language, :Version, :ConsumerLag, :ChannelProtocol, :ConsumerLabel

        def initialize(clientid=nil, clientaddr=nil, language=nil, version=nil, consumerlag=nil, channelprotocol=nil, consumerlabel=nil)
          @ClientId = clientid
          @ClientAddr = clientaddr
          @Language = language
          @Version = version
          @ConsumerLag = consumerlag
          @ChannelProtocol = channelprotocol
          @ConsumerLabel = consumerlabel
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientAddr = params['ClientAddr']
          @Language = params['Language']
          @Version = params['Version']
          @ConsumerLag = params['ConsumerLag']
          @ChannelProtocol = params['ChannelProtocol']
          @ConsumerLabel = params['ConsumerLabel']
        end
      end

      # 消费组标签
      class ConsumerLabel < TencentCloud::Common::AbstractModel
        # @param Label: <p>标签</p>
        # @type Label: String
        # @param State: <p>标签状态</p><p>枚举值：</p><ul><li>ACTIVE： 生效中</li><li>DELETING： 删除中</li><li>UNKNOWN： 未知</li></ul>
        # @type State: String
        # @param UpdatedAt: <p>更新时间</p><p>单位：毫秒(ms)</p>
        # @type UpdatedAt: Integer

        attr_accessor :Label, :State, :UpdatedAt

        def initialize(label=nil, state=nil, updatedat=nil)
          @Label = label
          @State = state
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @Label = params['Label']
          @State = params['State']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 批量标签接口的单条失败项
      class ConsumerLabelFailure < TencentCloud::Common::AbstractModel
        # @param Key: <p>失败项标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerLabelKey`
        # @param Error: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Error: :class:`Tencentcloud::Trocket.v20230308.models.ErrorInfo`

        attr_accessor :Key, :Error

        def initialize(key=nil, error=nil)
          @Key = key
          @Error = error
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = ConsumerLabelKey.new
            @Key.deserialize(params['Key'])
          end
          unless params['Error'].nil?
            @Error = ErrorInfo.new
            @Error.deserialize(params['Error'])
          end
        end
      end

      # 消费组灰度标签项
      class ConsumerLabelItem < TencentCloud::Common::AbstractModel
        # @param Label: <p>标签名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String
        # @param State: <p>标签状态</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type State: String
        # @param UpdatedAt: <p>最近更新时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdatedAt: Integer

        attr_accessor :Label, :State, :UpdatedAt

        def initialize(label=nil, state=nil, updatedat=nil)
          @Label = label
          @State = state
          @UpdatedAt = updatedat
        end

        def deserialize(params)
          @Label = params['Label']
          @State = params['State']
          @UpdatedAt = params['UpdatedAt']
        end
      end

      # 消费组灰度标签键
      class ConsumerLabelKey < TencentCloud::Common::AbstractModel
        # @param Group: <p>消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Group: String
        # @param Label: <p>灰度标签名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String

        attr_accessor :Group, :Label

        def initialize(group=nil, label=nil)
          @Group = group
          @Label = label
        end

        def deserialize(params)
          @Group = params['Group']
          @Label = params['Label']
        end
      end

      # 单个消费组下的标签列表
      class ConsumerLabelList < TencentCloud::Common::AbstractModel
        # @param Group: <p>消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Group: String
        # @param TotalCount: <p>标签数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TotalCount: Integer
        # @param Labels: <p>标签列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Labels: Array

        attr_accessor :Group, :TotalCount, :Labels

        def initialize(group=nil, totalcount=nil, labels=nil)
          @Group = group
          @TotalCount = totalcount
          @Labels = labels
        end

        def deserialize(params)
          @Group = params['Group']
          @TotalCount = params['TotalCount']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              consumerlabelitem_tmp = ConsumerLabelItem.new
              consumerlabelitem_tmp.deserialize(i)
              @Labels << consumerlabelitem_tmp
            end
          end
        end
      end

      # 单个标签键命中的 Topic 路由结果
      class ConsumerLabelRoute < TencentCloud::Common::AbstractModel
        # @param Key: <p>标签键</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerLabelKey`
        # @param Routes: <p>命中的路由规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Routes: Array

        attr_accessor :Key, :Routes

        def initialize(key=nil, routes=nil)
          @Key = key
          @Routes = routes
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = ConsumerLabelKey.new
            @Key.deserialize(params['Key'])
          end
          unless params['Routes'].nil?
            @Routes = []
            params['Routes'].each do |i|
              consumerlabelrouteitem_tmp = ConsumerLabelRouteItem.new
              consumerlabelrouteitem_tmp.deserialize(i)
              @Routes << consumerlabelrouteitem_tmp
            end
          end
        end
      end

      # 标签命中的单条 Topic 路由规则项
      class ConsumerLabelRouteItem < TencentCloud::Common::AbstractModel
        # @param Topic: <p>Topic 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param MatchCondition: <p>匹配条件</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MatchCondition: String
        # @param TargetConsumerLabel: <p>目标消费组灰度标签名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TargetConsumerLabel: String

        attr_accessor :Topic, :MatchCondition, :TargetConsumerLabel

        def initialize(topic=nil, matchcondition=nil, targetconsumerlabel=nil)
          @Topic = topic
          @MatchCondition = matchcondition
          @TargetConsumerLabel = targetconsumerlabel
        end

        def deserialize(params)
          @Topic = params['Topic']
          @MatchCondition = params['MatchCondition']
          @TargetConsumerLabel = params['TargetConsumerLabel']
        end
      end

      # 消费组灰度路由配置键
      class ConsumerRouteKey < TencentCloud::Common::AbstractModel
        # @param Topic: <p>Topic 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param Group: <p>消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Group: String

        attr_accessor :Topic, :Group

        def initialize(topic=nil, group=nil)
          @Topic = topic
          @Group = group
        end

        def deserialize(params)
          @Topic = params['Topic']
          @Group = params['Group']
        end
      end

      # 消费组灰度路由配置及标签键
      class ConsumerRouteLabelKey < TencentCloud::Common::AbstractModel
        # @param Topic: <p>Topic 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param Group: <p>消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Group: String
        # @param Label: <p>灰度标签名称，为空表示完整路由配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Label: String

        attr_accessor :Topic, :Group, :Label

        def initialize(topic=nil, group=nil, label=nil)
          @Topic = topic
          @Group = group
          @Label = label
        end

        def deserialize(params)
          @Topic = params['Topic']
          @Group = params['Group']
          @Label = params['Label']
        end
      end

      # CreateConsumerGroup请求参数结构体
      class CreateConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param MaxRetryTimes: <p>最大重试次数，取值范围0～1000</p>
        # @type MaxRetryTimes: Integer
        # @param ConsumeEnable: <p>是否开启消费</p>
        # @type ConsumeEnable: Boolean
        # @param ConsumeMessageOrderly: <p>顺序投递：true<br>并发投递：false</p>
        # @type ConsumeMessageOrderly: Boolean
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param Remark: <p>备注信息，最多 128 个字符</p>
        # @type Remark: String
        # @param TagList: <p>标签列表</p>
        # @type TagList: Array
        # @param RetryPolicy: <p>重试策略</p>
        # @type RetryPolicy: :class:`Tencentcloud::Trocket.v20230308.models.RetryPolicy`
        # @param LiteTopic: <p>轻量主题</p>
        # @type LiteTopic: String
        # @param DeadLetterTargetTopic: <p>自定义死信 Topic</p><p>非必选，死信消息默认投递到系统死信 Topic</p>
        # @type DeadLetterTargetTopic: String
        # @param LiteSubWildcard: <p>是否开启通配符订阅</p><p>默认值：false</p>
        # @type LiteSubWildcard: Boolean
        # @param LiteSubModel: <p>轻量消息的订阅模式</p><p>枚举值：</p><ul><li>Shared： 共享模式</li><li>Exclusive： 排他模式</li></ul><p>默认值：Shared</p>
        # @type LiteSubModel: String

        attr_accessor :InstanceId, :MaxRetryTimes, :ConsumeEnable, :ConsumeMessageOrderly, :ConsumerGroup, :Remark, :TagList, :RetryPolicy, :LiteTopic, :DeadLetterTargetTopic, :LiteSubWildcard, :LiteSubModel

        def initialize(instanceid=nil, maxretrytimes=nil, consumeenable=nil, consumemessageorderly=nil, consumergroup=nil, remark=nil, taglist=nil, retrypolicy=nil, litetopic=nil, deadlettertargettopic=nil, litesubwildcard=nil, litesubmodel=nil)
          @InstanceId = instanceid
          @MaxRetryTimes = maxretrytimes
          @ConsumeEnable = consumeenable
          @ConsumeMessageOrderly = consumemessageorderly
          @ConsumerGroup = consumergroup
          @Remark = remark
          @TagList = taglist
          @RetryPolicy = retrypolicy
          @LiteTopic = litetopic
          @DeadLetterTargetTopic = deadlettertargettopic
          @LiteSubWildcard = litesubwildcard
          @LiteSubModel = litesubmodel
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @MaxRetryTimes = params['MaxRetryTimes']
          @ConsumeEnable = params['ConsumeEnable']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
          @ConsumerGroup = params['ConsumerGroup']
          @Remark = params['Remark']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          unless params['RetryPolicy'].nil?
            @RetryPolicy = RetryPolicy.new
            @RetryPolicy.deserialize(params['RetryPolicy'])
          end
          @LiteTopic = params['LiteTopic']
          @DeadLetterTargetTopic = params['DeadLetterTargetTopic']
          @LiteSubWildcard = params['LiteSubWildcard']
          @LiteSubModel = params['LiteSubModel']
        end
      end

      # CreateConsumerGroup返回参数结构体
      class CreateConsumerGroupResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID</p>
        # @type InstanceId: String
        # @param ConsumerGroup: <p>消费组名称</p>
        # @type ConsumerGroup: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :ConsumerGroup, :RequestId

        def initialize(instanceid=nil, consumergroup=nil, requestid=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsumerLabel请求参数结构体
      class CreateConsumerLabelRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Label: <p>标签</p>
        # @type Label: String
        # @param Group: <p>消费组</p>
        # @type Group: String

        attr_accessor :InstanceId, :Label, :Group

        def initialize(instanceid=nil, label=nil, group=nil)
          @InstanceId = instanceid
          @Label = label
          @Group = group
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Label = params['Label']
          @Group = params['Group']
        end
      end

      # CreateConsumerLabel返回参数结构体
      class CreateConsumerLabelResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID</p>
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Label: <p>标签</p>
        # @type Label: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Group, :Label, :RequestId

        def initialize(instanceid=nil, group=nil, label=nil, requestid=nil)
          @InstanceId = instanceid
          @Group = group
          @Label = label
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          @Label = params['Label']
          @RequestId = params['RequestId']
        end
      end

      # CreateConsumerLabels请求参数结构体
      class CreateConsumerLabelsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Labels: <p>消费组标签列表</p><p>入参限制：批量上限为 32 条</p>
        # @type Labels: Array

        attr_accessor :InstanceId, :Labels

        def initialize(instanceid=nil, labels=nil)
          @InstanceId = instanceid
          @Labels = labels
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              consumerlabelkey_tmp = ConsumerLabelKey.new
              consumerlabelkey_tmp.deserialize(i)
              @Labels << consumerlabelkey_tmp
            end
          end
        end
      end

      # CreateConsumerLabels返回参数结构体
      class CreateConsumerLabelsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param FailedCount: <p>失败数量</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FailedCount: Integer
        # @param Failures: <p>创建失败的消费组标签列表</p>
        # @type Failures: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FailedCount, :Failures, :RequestId

        def initialize(totalcount=nil, failedcount=nil, failures=nil, requestid=nil)
          @TotalCount = totalcount
          @FailedCount = failedcount
          @Failures = failures
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @FailedCount = params['FailedCount']
          unless params['Failures'].nil?
            @Failures = []
            params['Failures'].each do |i|
              consumerlabelfailure_tmp = ConsumerLabelFailure.new
              consumerlabelfailure_tmp.deserialize(i)
              @Failures << consumerlabelfailure_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # CreateInstance请求参数结构体
      class CreateInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceType: 实例类型，枚举值如下：

        # - EXPERIMENT：体验版

        # - BASIC：基础版

        # - PRO：专业版

        # - PLATINUM：铂金版
        # @type InstanceType: String
        # @param Name: 集群名称，不能为空， 3-64个字符，只能包含数字、字母、“-”和“_”
        # @type Name: String
        # @param SkuCode: 商品规格，从 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参获得。
        # @type SkuCode: String
        # @param VpcList: 集群绑定的VPC信息
        # @type VpcList: Array
        # @param Remark: 备注信息
        # @type Remark: String
        # @param TagList: 标签列表
        # @type TagList: Array
        # @param EnablePublic: 是否开启公网，默认值为false表示不开启
        # @type EnablePublic: Boolean
        # @param BillingFlow: 公网是否按流量计费，默认值为false表示不按流量计费
        # @type BillingFlow: Boolean
        # @param Bandwidth: 公网带宽（单位：兆），默认值为0。如果开启公网，该字段必须为大于0的正整数
        # @type Bandwidth: Integer
        # @param IpRules: 公网访问白名单，不填表示拒绝所有 IP 访问
        # @type IpRules: Array
        # @param MessageRetention: 消息保留时长（单位：小时），取值范围参考 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参：

        # - 默认值：DefaultRetention 参数
        # - 最小值：RetentionLowerLimit 参数
        # - 最大值：RetentionUpperLimit 参数
        # @type MessageRetention: Integer
        # @param PayMode: 付费模式（0: 后付费；1: 预付费），默认值为0
        # @type PayMode: Integer
        # @param RenewFlag: 预付费集群是否自动续费（0: 不自动续费；1: 自动续费），默认值为0
        # @type RenewFlag: Integer
        # @param TimeSpan: 预付费集群的购买时长（单位：月），取值范围为1～60，默认值为1
        # @type TimeSpan: Integer
        # @param MaxTopicNum: 最大可创建主题数，从 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参：

        # - 默认值和最小值：TopicNumLimit 参数
        # - 最大值：TopicNumUpperLimit 参数
        # @type MaxTopicNum: Integer
        # @param ZoneIds: 部署可用区列表，从 [DescribeZones](https://cloud.tencent.com/document/product/1596/77929) 接口返回中的 [ZoneInfo](https://cloud.tencent.com/document/api/1596/77932#ZoneInfo) 数据结构中获得。
        # @type ZoneIds: Array

        attr_accessor :InstanceType, :Name, :SkuCode, :VpcList, :Remark, :TagList, :EnablePublic, :BillingFlow, :Bandwidth, :IpRules, :MessageRetention, :PayMode, :RenewFlag, :TimeSpan, :MaxTopicNum, :ZoneIds

        def initialize(instancetype=nil, name=nil, skucode=nil, vpclist=nil, remark=nil, taglist=nil, enablepublic=nil, billingflow=nil, bandwidth=nil, iprules=nil, messageretention=nil, paymode=nil, renewflag=nil, timespan=nil, maxtopicnum=nil, zoneids=nil)
          @InstanceType = instancetype
          @Name = name
          @SkuCode = skucode
          @VpcList = vpclist
          @Remark = remark
          @TagList = taglist
          @EnablePublic = enablepublic
          @BillingFlow = billingflow
          @Bandwidth = bandwidth
          @IpRules = iprules
          @MessageRetention = messageretention
          @PayMode = paymode
          @RenewFlag = renewflag
          @TimeSpan = timespan
          @MaxTopicNum = maxtopicnum
          @ZoneIds = zoneids
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @Name = params['Name']
          @SkuCode = params['SkuCode']
          unless params['VpcList'].nil?
            @VpcList = []
            params['VpcList'].each do |i|
              vpcinfo_tmp = VpcInfo.new
              vpcinfo_tmp.deserialize(i)
              @VpcList << vpcinfo_tmp
            end
          end
          @Remark = params['Remark']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          @EnablePublic = params['EnablePublic']
          @BillingFlow = params['BillingFlow']
          @Bandwidth = params['Bandwidth']
          unless params['IpRules'].nil?
            @IpRules = []
            params['IpRules'].each do |i|
              iprule_tmp = IpRule.new
              iprule_tmp.deserialize(i)
              @IpRules << iprule_tmp
            end
          end
          @MessageRetention = params['MessageRetention']
          @PayMode = params['PayMode']
          @RenewFlag = params['RenewFlag']
          @TimeSpan = params['TimeSpan']
          @MaxTopicNum = params['MaxTopicNum']
          @ZoneIds = params['ZoneIds']
        end
      end

      # CreateInstance返回参数结构体
      class CreateInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: 集群ID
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

      # CreateMigrationTask请求参数结构体
      class CreateMigrationTaskRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Type: 0 - 未指定（存量）
        # 1 - 元数据导入
        # @type Type: Integer
        # @param Topics: 待导入的消费组列表
        # @type Topics: Array
        # @param Groups: 待导入的消费组列表
        # @type Groups: Array
        # @param Roles: 待导入的角色列表
        # @type Roles: Array

        attr_accessor :InstanceId, :Type, :Topics, :Groups, :Roles

        def initialize(instanceid=nil, type=nil, topics=nil, groups=nil, roles=nil)
          @InstanceId = instanceid
          @Type = type
          @Topics = topics
          @Groups = groups
          @Roles = roles
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
          unless params['Topics'].nil?
            @Topics = []
            params['Topics'].each do |i|
              topicitem_tmp = TopicItem.new
              topicitem_tmp.deserialize(i)
              @Topics << topicitem_tmp
            end
          end
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              consumegroupitem_tmp = ConsumeGroupItem.new
              consumegroupitem_tmp.deserialize(i)
              @Groups << consumegroupitem_tmp
            end
          end
          unless params['Roles'].nil?
            @Roles = []
            params['Roles'].each do |i|
              roleitem_tmp = RoleItem.new
              roleitem_tmp.deserialize(i)
              @Roles << roleitem_tmp
            end
          end
        end
      end

      # CreateMigrationTask返回参数结构体
      class CreateMigrationTaskResponse < TencentCloud::Common::AbstractModel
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

      # CreateRole请求参数结构体
      class CreateRoleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Role: 角色名称，不能为空，只支持数字 大小写字母 分隔符("_","-")，不能超过 32 个字符
        # @type Role: String
        # @param PermWrite: 是否开启生产权限
        # @type PermWrite: Boolean
        # @param PermRead: 是否开启消费权限
        # @type PermRead: Boolean
        # @param Remark: 备注
        # @type Remark: String
        # @param PermType: 权限类型，默认按集群授权（Cluster：集群级别；TopicAndGroup：主题&消费组级别）
        # @type PermType: String
        # @param DetailedPerms: Topic&Group维度权限配置，权限类型为 TopicAndGroup 时必填
        # @type DetailedPerms: Array
        # @param RoleGenerateMode: AK、SK的生成方式，AUTO：后端自动生成，MANUAL：用户手动输入
        # @type RoleGenerateMode: String
        # @param AccessKey: 选择MANUAL模式下，需要手动输入AK值
        # @type AccessKey: String
        # @param SecretKey: 选择MANUAL模式下，需要手动输入SK值
        # @type SecretKey: String

        attr_accessor :InstanceId, :Role, :PermWrite, :PermRead, :Remark, :PermType, :DetailedPerms, :RoleGenerateMode, :AccessKey, :SecretKey

        def initialize(instanceid=nil, role=nil, permwrite=nil, permread=nil, remark=nil, permtype=nil, detailedperms=nil, rolegeneratemode=nil, accesskey=nil, secretkey=nil)
          @InstanceId = instanceid
          @Role = role
          @PermWrite = permwrite
          @PermRead = permread
          @Remark = remark
          @PermType = permtype
          @DetailedPerms = detailedperms
          @RoleGenerateMode = rolegeneratemode
          @AccessKey = accesskey
          @SecretKey = secretkey
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Role = params['Role']
          @PermWrite = params['PermWrite']
          @PermRead = params['PermRead']
          @Remark = params['Remark']
          @PermType = params['PermType']
          unless params['DetailedPerms'].nil?
            @DetailedPerms = []
            params['DetailedPerms'].each do |i|
              detailedroleperm_tmp = DetailedRolePerm.new
              detailedroleperm_tmp.deserialize(i)
              @DetailedPerms << detailedroleperm_tmp
            end
          end
          @RoleGenerateMode = params['RoleGenerateMode']
          @AccessKey = params['AccessKey']
          @SecretKey = params['SecretKey']
        end
      end

      # CreateRole返回参数结构体
      class CreateRoleResponse < TencentCloud::Common::AbstractModel
        # @param Role: 角色名
        # @type Role: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Role, :RequestId

        def initialize(role=nil, requestid=nil)
          @Role = role
          @RequestId = requestid
        end

        def deserialize(params)
          @Role = params['Role']
          @RequestId = params['RequestId']
        end
      end

      # CreateTopic请求参数结构体
      class CreateTopicRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param TopicType: <p>主题类型</p><p>枚举值：</p><ul><li>NORMAL： 普通消息</li><li>FIFO： 顺序消息</li><li>DELAY： 延迟消息</li><li>TRANSACTION： 事务消息</li><li>LITE： 轻量消息</li><li>PRIORITY： 优先级消息</li></ul>
        # @type TopicType: String
        # @param QueueNum: <p>队列数量，取值范围3～16</p>
        # @type QueueNum: Integer
        # @param Remark: <p>备注信息，最多 128 个字符</p>
        # @type Remark: String
        # @param MsgTTL: <p>消息保留时长（单位：小时）</p>
        # @type MsgTTL: Integer
        # @param TagList: <p>标签列表</p>
        # @type TagList: Array
        # @param AutoExpireDelete: <p>是否过期自动删除（仅针对轻量主题类型）</p>
        # @type AutoExpireDelete: Boolean
        # @param AutoExpireTime: <p>过期时间，单位：秒（仅针对轻量主题类型）</p>
        # @type AutoExpireTime: Integer

        attr_accessor :InstanceId, :Topic, :TopicType, :QueueNum, :Remark, :MsgTTL, :TagList, :AutoExpireDelete, :AutoExpireTime

        def initialize(instanceid=nil, topic=nil, topictype=nil, queuenum=nil, remark=nil, msgttl=nil, taglist=nil, autoexpiredelete=nil, autoexpiretime=nil)
          @InstanceId = instanceid
          @Topic = topic
          @TopicType = topictype
          @QueueNum = queuenum
          @Remark = remark
          @MsgTTL = msgttl
          @TagList = taglist
          @AutoExpireDelete = autoexpiredelete
          @AutoExpireTime = autoexpiretime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @TopicType = params['TopicType']
          @QueueNum = params['QueueNum']
          @Remark = params['Remark']
          @MsgTTL = params['MsgTTL']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          @AutoExpireDelete = params['AutoExpireDelete']
          @AutoExpireTime = params['AutoExpireTime']
        end
      end

      # CreateTopic返回参数结构体
      class CreateTopicResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>集群ID</p>
        # @type InstanceId: String
        # @param Topic: <p>主题名</p>
        # @type Topic: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Topic, :RequestId

        def initialize(instanceid=nil, topic=nil, requestid=nil)
          @InstanceId = instanceid
          @Topic = topic
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @RequestId = params['RequestId']
        end
      end

      # DeleteConsumerGroup请求参数结构体
      class DeleteConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :ConsumerGroup

        def initialize(instanceid=nil, consumergroup=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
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

      # DeleteConsumerLabel请求参数结构体
      class DeleteConsumerLabelRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Label: <p>标签</p>
        # @type Label: String

        attr_accessor :InstanceId, :Group, :Label

        def initialize(instanceid=nil, group=nil, label=nil)
          @InstanceId = instanceid
          @Group = group
          @Label = label
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          @Label = params['Label']
        end
      end

      # DeleteConsumerLabel返回参数结构体
      class DeleteConsumerLabelResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsumerLabels请求参数结构体
      class DeleteConsumerLabelsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Labels: <p>批量删除的消费标签列表</p><p>入参限制：批量上限为 32 条</p>
        # @type Labels: Array

        attr_accessor :InstanceId, :Labels

        def initialize(instanceid=nil, labels=nil)
          @InstanceId = instanceid
          @Labels = labels
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              consumerlabelkey_tmp = ConsumerLabelKey.new
              consumerlabelkey_tmp.deserialize(i)
              @Labels << consumerlabelkey_tmp
            end
          end
        end
      end

      # DeleteConsumerLabels返回参数结构体
      class DeleteConsumerLabelsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param FailedCount: <p>失败数量</p>
        # @type FailedCount: Integer
        # @param Failures: <p>删除失败的消费组标签列表</p>
        # @type Failures: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FailedCount, :Failures, :RequestId

        def initialize(totalcount=nil, failedcount=nil, failures=nil, requestid=nil)
          @TotalCount = totalcount
          @FailedCount = failedcount
          @Failures = failures
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @FailedCount = params['FailedCount']
          unless params['Failures'].nil?
            @Failures = []
            params['Failures'].each do |i|
              consumerlabelfailure_tmp = ConsumerLabelFailure.new
              consumerlabelfailure_tmp.deserialize(i)
              @Failures << consumerlabelfailure_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # 批量删除路由配置的单条失败项
      class DeleteConsumerRouteConfigFailure < TencentCloud::Common::AbstractModel
        # @param Key: <p>失败项标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerRouteLabelKey`
        # @param Error: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Error: :class:`Tencentcloud::Trocket.v20230308.models.ErrorInfo`

        attr_accessor :Key, :Error

        def initialize(key=nil, error=nil)
          @Key = key
          @Error = error
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = ConsumerRouteLabelKey.new
            @Key.deserialize(params['Key'])
          end
          unless params['Error'].nil?
            @Error = ErrorInfo.new
            @Error.deserialize(params['Error'])
          end
        end
      end

      # DeleteConsumerRouteConfig请求参数结构体
      class DeleteConsumerRouteConfigRequest < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Label: <p>消费者标签</p><p>传入 Label 表示只删除该标签路由，不传表示删除完整路由</p>
        # @type Label: String

        attr_accessor :Topic, :InstanceId, :Group, :Label

        def initialize(topic=nil, instanceid=nil, group=nil, label=nil)
          @Topic = topic
          @InstanceId = instanceid
          @Group = group
          @Label = label
        end

        def deserialize(params)
          @Topic = params['Topic']
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          @Label = params['Label']
        end
      end

      # DeleteConsumerRouteConfig返回参数结构体
      class DeleteConsumerRouteConfigResponse < TencentCloud::Common::AbstractModel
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

      # DeleteConsumerRouteConfigs请求参数结构体
      class DeleteConsumerRouteConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Configs: <p>批量删除的消费组路由列表</p><p>入参限制：批量上限为 32 条</p><p>传入 Label 表示只删除该标签路由，不传表示删除完整路由</p>
        # @type Configs: Array

        attr_accessor :InstanceId, :Configs

        def initialize(instanceid=nil, configs=nil)
          @InstanceId = instanceid
          @Configs = configs
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              consumerroutelabelkey_tmp = ConsumerRouteLabelKey.new
              consumerroutelabelkey_tmp.deserialize(i)
              @Configs << consumerroutelabelkey_tmp
            end
          end
        end
      end

      # DeleteConsumerRouteConfigs返回参数结构体
      class DeleteConsumerRouteConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param FailedCount: <p>失败数量</p>
        # @type FailedCount: Integer
        # @param Failures: <p>删除失败的消费者路由列表</p>
        # @type Failures: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FailedCount, :Failures, :RequestId

        def initialize(totalcount=nil, failedcount=nil, failures=nil, requestid=nil)
          @TotalCount = totalcount
          @FailedCount = failedcount
          @Failures = failures
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @FailedCount = params['FailedCount']
          unless params['Failures'].nil?
            @Failures = []
            params['Failures'].each do |i|
              deleteconsumerrouteconfigfailure_tmp = DeleteConsumerRouteConfigFailure.new
              deleteconsumerrouteconfigfailure_tmp.deserialize(i)
              @Failures << deleteconsumerrouteconfigfailure_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DeleteInstance请求参数结构体
      class DeleteInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DeleteInstance返回参数结构体
      class DeleteInstanceResponse < TencentCloud::Common::AbstractModel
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

      # DeleteRole请求参数结构体
      class DeleteRoleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Role: 角色名称，从 [DescribeRoleList](https://cloud.tencent.com/document/api/1493/98862) 接口响应中的 [RoleItem](https://cloud.tencent.com/document/api/1493/96031#RoleItem) 或控制台获得。
        # @type Role: String

        attr_accessor :InstanceId, :Role

        def initialize(instanceid=nil, role=nil)
          @InstanceId = instanceid
          @Role = role
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Role = params['Role']
        end
      end

      # DeleteRole返回参数结构体
      class DeleteRoleResponse < TencentCloud::Common::AbstractModel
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

      # DeleteSmoothMigrationTask请求参数结构体
      class DeleteSmoothMigrationTaskRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String

        attr_accessor :TaskId

        def initialize(taskid=nil)
          @TaskId = taskid
        end

        def deserialize(params)
          @TaskId = params['TaskId']
        end
      end

      # DeleteSmoothMigrationTask返回参数结构体
      class DeleteSmoothMigrationTaskResponse < TencentCloud::Common::AbstractModel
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
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String

        attr_accessor :InstanceId, :Topic

        def initialize(instanceid=nil, topic=nil)
          @InstanceId = instanceid
          @Topic = topic
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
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

      # DescribeConsumerClientList请求参数结构体
      class DescribeConsumerClientListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer

        attr_accessor :InstanceId, :ConsumerGroup, :Filters, :Offset, :Limit

        def initialize(instanceid=nil, consumergroup=nil, filters=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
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

      # DescribeConsumerClientList返回参数结构体
      class DescribeConsumerClientListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 消费客户端
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              consumerclient_tmp = ConsumerClient.new
              consumerclient_tmp.deserialize(i)
              @Data << consumerclient_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerClient请求参数结构体
      class DescribeConsumerClientRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ClientId: <p>客户端ID，从 <a href="https://cloud.tencent.com/document/api/1493/120140">DescribeConsumerClientList</a> 接口中的 <a href="https://cloud.tencent.com/document/api/1493/96031#ConsumerClient">ConsumerClient</a> 出参中获得。</p>
        # @type ClientId: String
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :ClientId, :Filters, :Offset, :Limit, :ConsumerGroup

        def initialize(instanceid=nil, clientid=nil, filters=nil, offset=nil, limit=nil, consumergroup=nil)
          @InstanceId = instanceid
          @ClientId = clientid
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ClientId = params['ClientId']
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
          @ConsumerGroup = params['ConsumerGroup']
        end
      end

      # DescribeConsumerClient返回参数结构体
      class DescribeConsumerClientResponse < TencentCloud::Common::AbstractModel
        # @param Client: <p>客户端详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Client: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerClient`
        # @param TopicList: <p>主题消费信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicList: Array
        # @param TopicTotalCount: <p>订阅主题总数</p>
        # @type TopicTotalCount: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Client, :TopicList, :TopicTotalCount, :RequestId

        def initialize(client=nil, topiclist=nil, topictotalcount=nil, requestid=nil)
          @Client = client
          @TopicList = topiclist
          @TopicTotalCount = topictotalcount
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Client'].nil?
            @Client = ConsumerClient.new
            @Client.deserialize(params['Client'])
          end
          unless params['TopicList'].nil?
            @TopicList = []
            params['TopicList'].each do |i|
              topicconsumestats_tmp = TopicConsumeStats.new
              topicconsumestats_tmp.deserialize(i)
              @TopicList << topicconsumestats_tmp
            end
          end
          @TopicTotalCount = params['TopicTotalCount']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerGroupList请求参数结构体
      class DescribeConsumerGroupListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param TagFilters: 标签过滤器
        # @type TagFilters: Array
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param FromTopic: 查询指定主题下的消费组
        # @type FromTopic: String
        # @param SortedBy: 按照指定字段排序，枚举值如下：
        # - subscribeNum：订阅 Topic 个数
        # @type SortedBy: String
        # @param SortOrder: 按升序或降序排列，枚举值如下：

        # - asc：升序
        # - desc：降序
        # @type SortOrder: String

        attr_accessor :InstanceId, :TagFilters, :Filters, :Offset, :Limit, :FromTopic, :SortedBy, :SortOrder

        def initialize(instanceid=nil, tagfilters=nil, filters=nil, offset=nil, limit=nil, fromtopic=nil, sortedby=nil, sortorder=nil)
          @InstanceId = instanceid
          @TagFilters = tagfilters
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @FromTopic = fromtopic
          @SortedBy = sortedby
          @SortOrder = sortorder
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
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
          @FromTopic = params['FromTopic']
          @SortedBy = params['SortedBy']
          @SortOrder = params['SortOrder']
        end
      end

      # DescribeConsumerGroupList返回参数结构体
      class DescribeConsumerGroupListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 消费组列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              consumegroupitem_tmp = ConsumeGroupItem.new
              consumegroupitem_tmp.deserialize(i)
              @Data << consumegroupitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerGroup请求参数结构体
      class DescribeConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :ConsumerGroup

        def initialize(instanceid=nil, consumergroup=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
        end
      end

      # DescribeConsumerGroup返回参数结构体
      class DescribeConsumerGroupResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerNum: <p>在线消费者数量</p>
        # @type ConsumerNum: Integer
        # @param Tps: <p>TPS</p>
        # @type Tps: Integer
        # @param ConsumerLag: <p>消息堆积数量</p>
        # @type ConsumerLag: Integer
        # @param ConsumeType: <p>消费类型，枚举值如下：</p><ul><li>PULL：PULL 消费类型</li><li>PUSH：PUSH 消费类型</li><li>POP：POP 消费类型</li></ul>
        # @type ConsumeType: String
        # @param CreatedTime: <p>创建时间，<strong>Unix时间戳（毫秒）</strong></p>
        # @type CreatedTime: Integer
        # @param ConsumeMessageOrderly: <p>顺序投递：true<br>并发投递：false</p>
        # @type ConsumeMessageOrderly: Boolean
        # @param ConsumeEnable: <p>是否开启消费</p>
        # @type ConsumeEnable: Boolean
        # @param MaxRetryTimes: <p>最大重试次数</p>
        # @type MaxRetryTimes: Integer
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param MessageModel: <p>消费模式：<br>BROADCASTING 广播模式<br>CLUSTERING 集群模式</p>
        # @type MessageModel: String
        # @param RetryPolicy: <p>重试策略</p>
        # @type RetryPolicy: :class:`Tencentcloud::Trocket.v20230308.models.RetryPolicy`
        # @param ConsumeModel: <p>消费模式</p><p>枚举值：</p><ul><li>CLUSTERING： 集群/广播消费</li><li>LITE： LiteTopic消费</li></ul><p>默认值：CLUSTERING</p>
        # @type ConsumeModel: String
        # @param LiteTopic: <p>订阅的轻量主题（仅适用于轻量消费模式）</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiteTopic: String
        # @param DeadLetterTargetTopic: <p>自定义死信Topic</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeadLetterTargetTopic: String
        # @param UpdateTime: <p>资源更新时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer
        # @param LiteSubWildcard: <p>是否开启通配符订阅</p><p>默认值：false</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiteSubWildcard: Boolean
        # @param LiteSubModel: <p>轻量消息的订阅模式</p><p>枚举值：</p><ul><li>Shared： 共享模式</li><li>Exclusive： 排他模式</li></ul><p>默认值：Shared</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LiteSubModel: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerNum, :Tps, :ConsumerLag, :ConsumeType, :CreatedTime, :ConsumeMessageOrderly, :ConsumeEnable, :MaxRetryTimes, :Remark, :MessageModel, :RetryPolicy, :ConsumeModel, :LiteTopic, :DeadLetterTargetTopic, :UpdateTime, :LiteSubWildcard, :LiteSubModel, :RequestId

        def initialize(consumernum=nil, tps=nil, consumerlag=nil, consumetype=nil, createdtime=nil, consumemessageorderly=nil, consumeenable=nil, maxretrytimes=nil, remark=nil, messagemodel=nil, retrypolicy=nil, consumemodel=nil, litetopic=nil, deadlettertargettopic=nil, updatetime=nil, litesubwildcard=nil, litesubmodel=nil, requestid=nil)
          @ConsumerNum = consumernum
          @Tps = tps
          @ConsumerLag = consumerlag
          @ConsumeType = consumetype
          @CreatedTime = createdtime
          @ConsumeMessageOrderly = consumemessageorderly
          @ConsumeEnable = consumeenable
          @MaxRetryTimes = maxretrytimes
          @Remark = remark
          @MessageModel = messagemodel
          @RetryPolicy = retrypolicy
          @ConsumeModel = consumemodel
          @LiteTopic = litetopic
          @DeadLetterTargetTopic = deadlettertargettopic
          @UpdateTime = updatetime
          @LiteSubWildcard = litesubwildcard
          @LiteSubModel = litesubmodel
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsumerNum = params['ConsumerNum']
          @Tps = params['Tps']
          @ConsumerLag = params['ConsumerLag']
          @ConsumeType = params['ConsumeType']
          @CreatedTime = params['CreatedTime']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
          @ConsumeEnable = params['ConsumeEnable']
          @MaxRetryTimes = params['MaxRetryTimes']
          @Remark = params['Remark']
          @MessageModel = params['MessageModel']
          unless params['RetryPolicy'].nil?
            @RetryPolicy = RetryPolicy.new
            @RetryPolicy.deserialize(params['RetryPolicy'])
          end
          @ConsumeModel = params['ConsumeModel']
          @LiteTopic = params['LiteTopic']
          @DeadLetterTargetTopic = params['DeadLetterTargetTopic']
          @UpdateTime = params['UpdateTime']
          @LiteSubWildcard = params['LiteSubWildcard']
          @LiteSubModel = params['LiteSubModel']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerLabelList请求参数结构体
      class DescribeConsumerLabelListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String

        attr_accessor :InstanceId, :Group

        def initialize(instanceid=nil, group=nil)
          @InstanceId = instanceid
          @Group = group
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Group = params['Group']
        end
      end

      # DescribeConsumerLabelList返回参数结构体
      class DescribeConsumerLabelListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Labels: <p>标签列表</p>
        # @type Labels: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Labels, :RequestId

        def initialize(totalcount=nil, labels=nil, requestid=nil)
          @TotalCount = totalcount
          @Labels = labels
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              consumerlabel_tmp = ConsumerLabel.new
              consumerlabel_tmp.deserialize(i)
              @Labels << consumerlabel_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerLabelLists请求参数结构体
      class DescribeConsumerLabelListsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Groups: <p>消费组名称列表</p><p>入参限制：批量上限为 32 条</p>
        # @type Groups: Array

        attr_accessor :InstanceId, :Groups

        def initialize(instanceid=nil, groups=nil)
          @InstanceId = instanceid
          @Groups = groups
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Groups = params['Groups']
        end
      end

      # DescribeConsumerLabelLists返回参数结构体
      class DescribeConsumerLabelListsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Results: <p>消费者标签列表</p>
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Results, :RequestId

        def initialize(totalcount=nil, results=nil, requestid=nil)
          @TotalCount = totalcount
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              consumerlabellist_tmp = ConsumerLabelList.new
              consumerlabellist_tmp.deserialize(i)
              @Results << consumerlabellist_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerLabel请求参数结构体
      class DescribeConsumerLabelRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Label: <p>标签</p>
        # @type Label: String

        attr_accessor :InstanceId, :Group, :Label

        def initialize(instanceid=nil, group=nil, label=nil)
          @InstanceId = instanceid
          @Group = group
          @Label = label
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          @Label = params['Label']
        end
      end

      # DescribeConsumerLabel返回参数结构体
      class DescribeConsumerLabelResponse < TencentCloud::Common::AbstractModel
        # @param Label: <p>标签详情</p>
        # @type Label: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerLabel`
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Label, :RequestId

        def initialize(label=nil, requestid=nil)
          @Label = label
          @RequestId = requestid
        end

        def deserialize(params)
          unless params['Label'].nil?
            @Label = ConsumerLabel.new
            @Label.deserialize(params['Label'])
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerLabelRoutes请求参数结构体
      class DescribeConsumerLabelRoutesRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Labels: <p>批量查询的消费者标签列表</p><p>入参限制：批量上限为 32 条</p>
        # @type Labels: Array

        attr_accessor :InstanceId, :Labels

        def initialize(instanceid=nil, labels=nil)
          @InstanceId = instanceid
          @Labels = labels
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Labels'].nil?
            @Labels = []
            params['Labels'].each do |i|
              consumerlabelkey_tmp = ConsumerLabelKey.new
              consumerlabelkey_tmp.deserialize(i)
              @Labels << consumerlabelkey_tmp
            end
          end
        end
      end

      # DescribeConsumerLabelRoutes返回参数结构体
      class DescribeConsumerLabelRoutesResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Results: <p>消费者标签绑定的路由</p>
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Results, :RequestId

        def initialize(totalcount=nil, results=nil, requestid=nil)
          @TotalCount = totalcount
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              consumerlabelroute_tmp = ConsumerLabelRoute.new
              consumerlabelroute_tmp.deserialize(i)
              @Results << consumerlabelroute_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerLag请求参数结构体
      class DescribeConsumerLagRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param Namespace: 命名空间，4.x集群必填，从 [DescribeRocketMQNamespaces](https://cloud.tencent.com/document/api/1179/63419) 接口返回的 [RocketMQNamespace](https://cloud.tencent.com/document/api/1179/46089#RocketMQNamespace) 或控制台获得。
        # @type Namespace: String
        # @param SubscribeTopic: 订阅主题，不为空则查询订阅了该主题的消费组的堆积，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type SubscribeTopic: String

        attr_accessor :InstanceId, :ConsumerGroup, :Namespace, :SubscribeTopic

        def initialize(instanceid=nil, consumergroup=nil, namespace=nil, subscribetopic=nil)
          @InstanceId = instanceid
          @ConsumerGroup = consumergroup
          @Namespace = namespace
          @SubscribeTopic = subscribetopic
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumerGroup = params['ConsumerGroup']
          @Namespace = params['Namespace']
          @SubscribeTopic = params['SubscribeTopic']
        end
      end

      # DescribeConsumerLag返回参数结构体
      class DescribeConsumerLagResponse < TencentCloud::Common::AbstractModel
        # @param ConsumerLag: 堆积数
        # @type ConsumerLag: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ConsumerLag, :RequestId

        def initialize(consumerlag=nil, requestid=nil)
          @ConsumerLag = consumerlag
          @RequestId = requestid
        end

        def deserialize(params)
          @ConsumerLag = params['ConsumerLag']
          @RequestId = params['RequestId']
        end
      end

      # 批量查询路由配置的单条结果
      class DescribeConsumerRouteConfigItem < TencentCloud::Common::AbstractModel
        # @param Key: <p>配置项标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerRouteKey`
        # @param Version: <p>版本号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: Integer
        # @param Rules: <p>路由规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rules: Array
        # @param CutTimestamp: <p>切流时间戳</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CutTimestamp: Integer

        attr_accessor :Key, :Version, :Rules, :CutTimestamp

        def initialize(key=nil, version=nil, rules=nil, cuttimestamp=nil)
          @Key = key
          @Version = version
          @Rules = rules
          @CutTimestamp = cuttimestamp
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = ConsumerRouteKey.new
            @Key.deserialize(params['Key'])
          end
          @Version = params['Version']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              routerule_tmp = RouteRule.new
              routerule_tmp.deserialize(i)
              @Rules << routerule_tmp
            end
          end
          @CutTimestamp = params['CutTimestamp']
        end
      end

      # DescribeConsumerRouteConfig请求参数结构体
      class DescribeConsumerRouteConfigRequest < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String

        attr_accessor :Topic, :InstanceId, :Group

        def initialize(topic=nil, instanceid=nil, group=nil)
          @Topic = topic
          @InstanceId = instanceid
          @Group = group
        end

        def deserialize(params)
          @Topic = params['Topic']
          @InstanceId = params['InstanceId']
          @Group = params['Group']
        end
      end

      # DescribeConsumerRouteConfig返回参数结构体
      class DescribeConsumerRouteConfigResponse < TencentCloud::Common::AbstractModel
        # @param Version: <p>版本号</p>
        # @type Version: Integer
        # @param Rules: <p>路由规格</p>
        # @type Rules: Array
        # @param CutTimestamp: <p>切流时间戳</p>
        # @type CutTimestamp: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Version, :Rules, :CutTimestamp, :RequestId

        def initialize(version=nil, rules=nil, cuttimestamp=nil, requestid=nil)
          @Version = version
          @Rules = rules
          @CutTimestamp = cuttimestamp
          @RequestId = requestid
        end

        def deserialize(params)
          @Version = params['Version']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              routerule_tmp = RouteRule.new
              routerule_tmp.deserialize(i)
              @Rules << routerule_tmp
            end
          end
          @CutTimestamp = params['CutTimestamp']
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerRouteConfigs请求参数结构体
      class DescribeConsumerRouteConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Configs: <p>批量查询的路由配置列表</p><p>入参限制：批量上限为 32 条</p>
        # @type Configs: Array

        attr_accessor :InstanceId, :Configs

        def initialize(instanceid=nil, configs=nil)
          @InstanceId = instanceid
          @Configs = configs
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              consumerroutekey_tmp = ConsumerRouteKey.new
              consumerroutekey_tmp.deserialize(i)
              @Configs << consumerroutekey_tmp
            end
          end
        end
      end

      # DescribeConsumerRouteConfigs返回参数结构体
      class DescribeConsumerRouteConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Results: <p>路由配置列表</p>
        # @type Results: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Results, :RequestId

        def initialize(totalcount=nil, results=nil, requestid=nil)
          @TotalCount = totalcount
          @Results = results
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Results'].nil?
            @Results = []
            params['Results'].each do |i|
              describeconsumerrouteconfigitem_tmp = DescribeConsumerRouteConfigItem.new
              describeconsumerrouteconfigitem_tmp.deserialize(i)
              @Results << describeconsumerrouteconfigitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeConsumerRouteVersionList请求参数结构体
      class DescribeConsumerRouteVersionListRequest < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String

        attr_accessor :Topic, :InstanceId, :Group

        def initialize(topic=nil, instanceid=nil, group=nil)
          @Topic = topic
          @InstanceId = instanceid
          @Group = group
        end

        def deserialize(params)
          @Topic = params['Topic']
          @InstanceId = params['InstanceId']
          @Group = params['Group']
        end
      end

      # DescribeConsumerRouteVersionList返回参数结构体
      class DescribeConsumerRouteVersionListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Versions: <p>版本列表</p>
        # @type Versions: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Versions, :RequestId

        def initialize(totalcount=nil, versions=nil, requestid=nil)
          @TotalCount = totalcount
          @Versions = versions
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Versions'].nil?
            @Versions = []
            params['Versions'].each do |i|
              routeruleversion_tmp = RouteRuleVersion.new
              routeruleversion_tmp.deserialize(i)
              @Versions << routeruleversion_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeFusionInstanceList请求参数结构体
      class DescribeFusionInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param TagFilters: 标签过滤器
        # @type TagFilters: Array

        attr_accessor :Offset, :Limit, :Filters, :TagFilters

        def initialize(offset=nil, limit=nil, filters=nil, tagfilters=nil)
          @Offset = offset
          @Limit = limit
          @Filters = filters
          @TagFilters = tagfilters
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
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
        end
      end

      # DescribeFusionInstanceList返回参数结构体
      class DescribeFusionInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 实例列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              fusioninstanceitem_tmp = FusionInstanceItem.new
              fusioninstanceitem_tmp.deserialize(i)
              @Data << fusioninstanceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstanceList请求参数结构体
      class DescribeInstanceListRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param TagFilters: 标签过滤器
        # @type TagFilters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer

        attr_accessor :Filters, :TagFilters, :Offset, :Limit

        def initialize(filters=nil, tagfilters=nil, offset=nil, limit=nil)
          @Filters = filters
          @TagFilters = tagfilters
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
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeInstanceList返回参数结构体
      class DescribeInstanceListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 实例列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              instanceitem_tmp = InstanceItem.new
              instanceitem_tmp.deserialize(i)
              @Data << instanceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeInstance请求参数结构体
      class DescribeInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String

        attr_accessor :InstanceId

        def initialize(instanceid=nil)
          @InstanceId = instanceid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
        end
      end

      # DescribeInstance返回参数结构体
      class DescribeInstanceResponse < TencentCloud::Common::AbstractModel
        # @param InstanceType: 实例类型，
        # EXPERIMENT 体验版
        # BASIC 基础版
        # PRO  专业版
        # PLATINUM 铂金版
        # @type InstanceType: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param TopicNum: 主题数量
        # @type TopicNum: Integer
        # @param TopicNumLimit: 实例最大主题数量
        # @type TopicNumLimit: Integer
        # @param GroupNum: 消费组数量
        # @type GroupNum: Integer
        # @param GroupNumLimit: 实例最大消费组数量
        # @type GroupNumLimit: Integer
        # @param MessageRetention: 消息保留时间，小时为单位
        # @type MessageRetention: Integer
        # @param RetentionUpperLimit: 最大可调整消息保留时间，小时为单位
        # @type RetentionUpperLimit: Integer
        # @param RetentionLowerLimit: 最小可调整消息保留时间，小时为单位
        # @type RetentionLowerLimit: Integer
        # @param TpsLimit: TPS限流值
        # @type TpsLimit: Integer
        # @param ScaledTpsLimit: 弹性TPS限流值
        # @type ScaledTpsLimit: Integer
        # @param MaxMessageDelay: 延迟消息最长时间，小时为单位
        # @type MaxMessageDelay: Integer
        # @param CreatedTime: 创建时间，**Unix时间戳（毫秒）**
        # @type CreatedTime: Integer
        # @param SendReceiveRatio: 消息发送接收比例
        # @type SendReceiveRatio: Float
        # @param TagList: 标签
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param EndpointList: 接入点列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndpointList: Array
        # @param TopicQueueNumUpperLimit: 主题队列数上限
        # @type TopicQueueNumUpperLimit: Integer
        # @param TopicQueueNumLowerLimit: 主题队列数下限
        # @type TopicQueueNumLowerLimit: Integer
        # @param Remark: 备注信息
        # @type Remark: String
        # @param InstanceStatus: 实例状态，枚举值如下：

        # - RUNNING：运行中
        # - ABNORMAL：异常
        # - OVERDUE：隔离中
        # - DESTROYED：已销毁
        # - CREATING：创建中
        # - MODIFYING：变配中
        # - CREATE_FAILURE：创建失败
        # - MODIFY_FAILURE：变配失败
        # - DELETING：删除中
        # @type InstanceStatus: String
        # @param SkuCode: 实例规格
        # @type SkuCode: String
        # @param PayMode: 计费模式，枚举值如下：

        # - POSTPAID：后付费按量计费
        # - PREPAID：预付费包年包月
        # @type PayMode: String
        # @param ScaledTpsEnabled: 是否开启弹性TPS
        # @type ScaledTpsEnabled: Boolean
        # @param RenewFlag: 预付费集群是否自动续费，枚举值如下：

        # - 0: 不自动续费
        # - 1: 自动续费
        # @type RenewFlag: Integer
        # @param ExpiryTime: 到期时间，**Unix时间戳（毫秒）**
        # @type ExpiryTime: Integer
        # @param RoleNumLimit: 角色数量限制
        # @type RoleNumLimit: Integer
        # @param AclEnabled: 是否开启 ACL
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AclEnabled: Boolean
        # @param TopicNumLowerLimit: topic个数免费额度
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicNumLowerLimit: Integer
        # @param TopicNumUpperLimit: 最大可设置的topic个数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicNumUpperLimit: Integer
        # @param ZoneIds: 所属可用区列表，参考 [DescribeZones](https://cloud.tencent.com/document/product/1596/77929) 接口返回中的 [ZoneInfo](https://cloud.tencent.com/document/api/1596/77932#ZoneInfo) 数据结构。
        # @type ZoneIds: Array
        # @param NodeCount: proxy节点数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeCount: Integer
        # @param ZoneScheduledList: proxy调度详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneScheduledList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceType, :InstanceId, :InstanceName, :TopicNum, :TopicNumLimit, :GroupNum, :GroupNumLimit, :MessageRetention, :RetentionUpperLimit, :RetentionLowerLimit, :TpsLimit, :ScaledTpsLimit, :MaxMessageDelay, :CreatedTime, :SendReceiveRatio, :TagList, :EndpointList, :TopicQueueNumUpperLimit, :TopicQueueNumLowerLimit, :Remark, :InstanceStatus, :SkuCode, :PayMode, :ScaledTpsEnabled, :RenewFlag, :ExpiryTime, :RoleNumLimit, :AclEnabled, :TopicNumLowerLimit, :TopicNumUpperLimit, :ZoneIds, :NodeCount, :ZoneScheduledList, :RequestId

        def initialize(instancetype=nil, instanceid=nil, instancename=nil, topicnum=nil, topicnumlimit=nil, groupnum=nil, groupnumlimit=nil, messageretention=nil, retentionupperlimit=nil, retentionlowerlimit=nil, tpslimit=nil, scaledtpslimit=nil, maxmessagedelay=nil, createdtime=nil, sendreceiveratio=nil, taglist=nil, endpointlist=nil, topicqueuenumupperlimit=nil, topicqueuenumlowerlimit=nil, remark=nil, instancestatus=nil, skucode=nil, paymode=nil, scaledtpsenabled=nil, renewflag=nil, expirytime=nil, rolenumlimit=nil, aclenabled=nil, topicnumlowerlimit=nil, topicnumupperlimit=nil, zoneids=nil, nodecount=nil, zonescheduledlist=nil, requestid=nil)
          @InstanceType = instancetype
          @InstanceId = instanceid
          @InstanceName = instancename
          @TopicNum = topicnum
          @TopicNumLimit = topicnumlimit
          @GroupNum = groupnum
          @GroupNumLimit = groupnumlimit
          @MessageRetention = messageretention
          @RetentionUpperLimit = retentionupperlimit
          @RetentionLowerLimit = retentionlowerlimit
          @TpsLimit = tpslimit
          @ScaledTpsLimit = scaledtpslimit
          @MaxMessageDelay = maxmessagedelay
          @CreatedTime = createdtime
          @SendReceiveRatio = sendreceiveratio
          @TagList = taglist
          @EndpointList = endpointlist
          @TopicQueueNumUpperLimit = topicqueuenumupperlimit
          @TopicQueueNumLowerLimit = topicqueuenumlowerlimit
          @Remark = remark
          @InstanceStatus = instancestatus
          @SkuCode = skucode
          @PayMode = paymode
          @ScaledTpsEnabled = scaledtpsenabled
          @RenewFlag = renewflag
          @ExpiryTime = expirytime
          @RoleNumLimit = rolenumlimit
          @AclEnabled = aclenabled
          @TopicNumLowerLimit = topicnumlowerlimit
          @TopicNumUpperLimit = topicnumupperlimit
          @ZoneIds = zoneids
          @NodeCount = nodecount
          @ZoneScheduledList = zonescheduledlist
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @TopicNum = params['TopicNum']
          @TopicNumLimit = params['TopicNumLimit']
          @GroupNum = params['GroupNum']
          @GroupNumLimit = params['GroupNumLimit']
          @MessageRetention = params['MessageRetention']
          @RetentionUpperLimit = params['RetentionUpperLimit']
          @RetentionLowerLimit = params['RetentionLowerLimit']
          @TpsLimit = params['TpsLimit']
          @ScaledTpsLimit = params['ScaledTpsLimit']
          @MaxMessageDelay = params['MaxMessageDelay']
          @CreatedTime = params['CreatedTime']
          @SendReceiveRatio = params['SendReceiveRatio']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          unless params['EndpointList'].nil?
            @EndpointList = []
            params['EndpointList'].each do |i|
              endpoint_tmp = Endpoint.new
              endpoint_tmp.deserialize(i)
              @EndpointList << endpoint_tmp
            end
          end
          @TopicQueueNumUpperLimit = params['TopicQueueNumUpperLimit']
          @TopicQueueNumLowerLimit = params['TopicQueueNumLowerLimit']
          @Remark = params['Remark']
          @InstanceStatus = params['InstanceStatus']
          @SkuCode = params['SkuCode']
          @PayMode = params['PayMode']
          @ScaledTpsEnabled = params['ScaledTpsEnabled']
          @RenewFlag = params['RenewFlag']
          @ExpiryTime = params['ExpiryTime']
          @RoleNumLimit = params['RoleNumLimit']
          @AclEnabled = params['AclEnabled']
          @TopicNumLowerLimit = params['TopicNumLowerLimit']
          @TopicNumUpperLimit = params['TopicNumUpperLimit']
          @ZoneIds = params['ZoneIds']
          @NodeCount = params['NodeCount']
          unless params['ZoneScheduledList'].nil?
            @ZoneScheduledList = []
            params['ZoneScheduledList'].each do |i|
              zonescheduleditem_tmp = ZoneScheduledItem.new
              zonescheduleditem_tmp.deserialize(i)
              @ZoneScheduledList << zonescheduleditem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMessageList请求参数结构体
      class DescribeMessageListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param StartTime: 要查询消息的开始时间，**Unix时间戳（毫秒）**
        # @type StartTime: Integer
        # @param EndTime: 要查询消息的结束时间，**Unix时间戳（毫秒）**
        # @type EndTime: Integer
        # @param TaskRequestId: 一次查询标识。第一次查询可传空字符串，当查询结果涉及分页，请求下一页数据时该入参的值取上一次请求响应中的出参TaskRequestId 值即可。
        # @type TaskRequestId: String
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param MsgId: 消息 ID，从 [DescribeMessageList](https://cloud.tencent.com/document/api/1493/114593) 接口返回的 [MessageItem](https://cloud.tencent.com/document/api/1493/96031#MessageItem) 或业务日志中获得。
        # @type MsgId: String
        # @param MsgKey: 消息 Key，从 [DescribeMessageList](https://cloud.tencent.com/document/api/1493/114593) 接口返回的 [MessageItem](https://cloud.tencent.com/document/api/1493/96031#MessageItem) 或业务日志中获得。
        # @type MsgKey: String
        # @param RecentMessageNum: 查询最近N条消息 最大不超过1024，默认-1为其他查询条件
        # @type RecentMessageNum: Integer
        # @param QueryDeadLetterMessage: 是否查询死信消息，默认为false
        # @type QueryDeadLetterMessage: Boolean
        # @param Tag: 消息 Tag，从 [DescribeMessageList](https://cloud.tencent.com/document/api/1493/114593) 接口返回的 [MessageItem](https://cloud.tencent.com/document/api/1493/96031#MessageItem) 或业务日志中获得。
        # @type Tag: String
        # @param LiteTopic: 轻量主题
        # @type LiteTopic: String

        attr_accessor :InstanceId, :Topic, :StartTime, :EndTime, :TaskRequestId, :Offset, :Limit, :ConsumerGroup, :MsgId, :MsgKey, :RecentMessageNum, :QueryDeadLetterMessage, :Tag, :LiteTopic

        def initialize(instanceid=nil, topic=nil, starttime=nil, endtime=nil, taskrequestid=nil, offset=nil, limit=nil, consumergroup=nil, msgid=nil, msgkey=nil, recentmessagenum=nil, querydeadlettermessage=nil, tag=nil, litetopic=nil)
          @InstanceId = instanceid
          @Topic = topic
          @StartTime = starttime
          @EndTime = endtime
          @TaskRequestId = taskrequestid
          @Offset = offset
          @Limit = limit
          @ConsumerGroup = consumergroup
          @MsgId = msgid
          @MsgKey = msgkey
          @RecentMessageNum = recentmessagenum
          @QueryDeadLetterMessage = querydeadlettermessage
          @Tag = tag
          @LiteTopic = litetopic
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @StartTime = params['StartTime']
          @EndTime = params['EndTime']
          @TaskRequestId = params['TaskRequestId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ConsumerGroup = params['ConsumerGroup']
          @MsgId = params['MsgId']
          @MsgKey = params['MsgKey']
          @RecentMessageNum = params['RecentMessageNum']
          @QueryDeadLetterMessage = params['QueryDeadLetterMessage']
          @Tag = params['Tag']
          @LiteTopic = params['LiteTopic']
        end
      end

      # DescribeMessageList返回参数结构体
      class DescribeMessageListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 消息记录列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param TaskRequestId: 一次查询ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskRequestId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :TaskRequestId, :RequestId

        def initialize(totalcount=nil, data=nil, taskrequestid=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @TaskRequestId = taskrequestid
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              messageitem_tmp = MessageItem.new
              messageitem_tmp.deserialize(i)
              @Data << messageitem_tmp
            end
          end
          @TaskRequestId = params['TaskRequestId']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMessage请求参数结构体
      class DescribeMessageRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param MsgId: <p>消息 ID，从 <a href="https://cloud.tencent.com/document/api/1493/114593">DescribeMessageList</a> 接口或业务日志中获得。</p>
        # @type MsgId: String
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param QueryDeadLetterMessage: <p>是否是死信消息，默认为false</p>
        # @type QueryDeadLetterMessage: Boolean
        # @param QueryDelayMessage: <p>是否是延时消息，默认为false</p>
        # @type QueryDelayMessage: Boolean

        attr_accessor :InstanceId, :Topic, :MsgId, :Offset, :Limit, :QueryDeadLetterMessage, :QueryDelayMessage

        def initialize(instanceid=nil, topic=nil, msgid=nil, offset=nil, limit=nil, querydeadlettermessage=nil, querydelaymessage=nil)
          @InstanceId = instanceid
          @Topic = topic
          @MsgId = msgid
          @Offset = offset
          @Limit = limit
          @QueryDeadLetterMessage = querydeadlettermessage
          @QueryDelayMessage = querydelaymessage
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @MsgId = params['MsgId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @QueryDeadLetterMessage = params['QueryDeadLetterMessage']
          @QueryDelayMessage = params['QueryDelayMessage']
        end
      end

      # DescribeMessage返回参数结构体
      class DescribeMessageResponse < TencentCloud::Common::AbstractModel
        # @param Body: <p>消息体</p>
        # @type Body: String
        # @param Properties: <p>详情参数</p>
        # @type Properties: String
        # @param ProduceTime: <p>生产时间</p>
        # @type ProduceTime: String
        # @param MessageId: <p>消息ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageId: String
        # @param ProducerAddr: <p>生产者地址</p>
        # @type ProducerAddr: String
        # @param MessageTracks: <p>消息消费情况列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageTracks: Array
        # @param ShowTopicName: <p>主题名称</p>
        # @type ShowTopicName: String
        # @param LiteTopic: <p>轻量主题名称</p>
        # @type LiteTopic: String
        # @param MessageTracksCount: <p>消息消费情况列表总条数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageTracksCount: Integer
        # @param DelayMessageStatus: <p>5.x 时间轮定时消息状态，仅在查询定时消息（命中 RMQ_SYS_WHEEL_TIMER）时返回。枚举值：PENDING（未到期）、DELIVERED（已到期投递）、RECALLED（已撤回）、NOT_FOUND（消息不存在）、UNSUPPORTED（该消息类型不支持状态查询，如 4.x DelayLevel 延迟消息）。</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DelayMessageStatus: String
        # @param DuplicateMessagesCount: <p>同 UniqKey/MsgId 命中的消息总条数，为 0 时表示没有重复消息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DuplicateMessagesCount: Integer
        # @param DuplicateMessages: <p>同 UniqKey/MsgId 命中的其它消息列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DuplicateMessages: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Body, :Properties, :ProduceTime, :MessageId, :ProducerAddr, :MessageTracks, :ShowTopicName, :LiteTopic, :MessageTracksCount, :DelayMessageStatus, :DuplicateMessagesCount, :DuplicateMessages, :RequestId

        def initialize(body=nil, properties=nil, producetime=nil, messageid=nil, produceraddr=nil, messagetracks=nil, showtopicname=nil, litetopic=nil, messagetrackscount=nil, delaymessagestatus=nil, duplicatemessagescount=nil, duplicatemessages=nil, requestid=nil)
          @Body = body
          @Properties = properties
          @ProduceTime = producetime
          @MessageId = messageid
          @ProducerAddr = produceraddr
          @MessageTracks = messagetracks
          @ShowTopicName = showtopicname
          @LiteTopic = litetopic
          @MessageTracksCount = messagetrackscount
          @DelayMessageStatus = delaymessagestatus
          @DuplicateMessagesCount = duplicatemessagescount
          @DuplicateMessages = duplicatemessages
          @RequestId = requestid
        end

        def deserialize(params)
          @Body = params['Body']
          @Properties = params['Properties']
          @ProduceTime = params['ProduceTime']
          @MessageId = params['MessageId']
          @ProducerAddr = params['ProducerAddr']
          unless params['MessageTracks'].nil?
            @MessageTracks = []
            params['MessageTracks'].each do |i|
              messagetrackitem_tmp = MessageTrackItem.new
              messagetrackitem_tmp.deserialize(i)
              @MessageTracks << messagetrackitem_tmp
            end
          end
          @ShowTopicName = params['ShowTopicName']
          @LiteTopic = params['LiteTopic']
          @MessageTracksCount = params['MessageTracksCount']
          @DelayMessageStatus = params['DelayMessageStatus']
          @DuplicateMessagesCount = params['DuplicateMessagesCount']
          unless params['DuplicateMessages'].nil?
            @DuplicateMessages = []
            params['DuplicateMessages'].each do |i|
              duplicatemessageitem_tmp = DuplicateMessageItem.new
              duplicatemessageitem_tmp.deserialize(i)
              @DuplicateMessages << duplicatemessageitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMessageTrace请求参数结构体
      class DescribeMessageTraceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param MsgId: <p>消息 ID，从 <a href="https://cloud.tencent.com/document/api/1493/114593">DescribeMessageList</a> 接口返回的 <a href="https://cloud.tencent.com/document/api/1493/96031#MessageItem">MessageItem</a> 或业务日志中获得。</p>
        # @type MsgId: String
        # @param QueryDeadLetterMessage: <p>是否是死信消息，默认为false</p>
        # @type QueryDeadLetterMessage: Boolean
        # @param QueryDelayMessage: <p>是否是延时消息，默认为false</p>
        # @type QueryDelayMessage: Boolean
        # @param QueryRetryMessage: <p>是否为重试消息</p>
        # @type QueryRetryMessage: Boolean
        # @param GroupId: <p>查询重试消息时，需要指定具体的消费组名称</p>
        # @type GroupId: String

        attr_accessor :InstanceId, :Topic, :MsgId, :QueryDeadLetterMessage, :QueryDelayMessage, :QueryRetryMessage, :GroupId

        def initialize(instanceid=nil, topic=nil, msgid=nil, querydeadlettermessage=nil, querydelaymessage=nil, queryretrymessage=nil, groupid=nil)
          @InstanceId = instanceid
          @Topic = topic
          @MsgId = msgid
          @QueryDeadLetterMessage = querydeadlettermessage
          @QueryDelayMessage = querydelaymessage
          @QueryRetryMessage = queryretrymessage
          @GroupId = groupid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @MsgId = params['MsgId']
          @QueryDeadLetterMessage = params['QueryDeadLetterMessage']
          @QueryDelayMessage = params['QueryDelayMessage']
          @QueryRetryMessage = params['QueryRetryMessage']
          @GroupId = params['GroupId']
        end
      end

      # DescribeMessageTrace返回参数结构体
      class DescribeMessageTraceResponse < TencentCloud::Common::AbstractModel
        # @param ShowTopicName: <p>主题名称</p>
        # @type ShowTopicName: String
        # @param LiteTopic: <p>轻量主题名称</p>
        # @type LiteTopic: String
        # @param Data: <p>轨迹详情</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ShowTopicName, :LiteTopic, :Data, :RequestId

        def initialize(showtopicname=nil, litetopic=nil, data=nil, requestid=nil)
          @ShowTopicName = showtopicname
          @LiteTopic = litetopic
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @ShowTopicName = params['ShowTopicName']
          @LiteTopic = params['LiteTopic']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              messagetraceitem_tmp = MessageTraceItem.new
              messagetraceitem_tmp.deserialize(i)
              @Data << messagetraceitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMigratingGroupStats请求参数结构体
      class DescribeMigratingGroupStatsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param GroupName: 消费组名称，可在[DescribeSourceClusterGroupList](https://cloud.tencent.com/document/api/1493/118006)接口返回的[SourceClusterGroupConfig](https://cloud.tencent.com/document/api/1493/96031#SourceClusterGroupConfig)或控制台中获取。
        # @type GroupName: String
        # @param Namespace: 命名空间，仅迁移至4.x集群有效，可在[DescribeSourceClusterGroupList](https://cloud.tencent.com/document/api/1493/118006)接口返回的[SourceClusterGroupConfig](https://cloud.tencent.com/document/api/1493/96031#SourceClusterGroupConfig)或控制台中获取。
        # @type Namespace: String

        attr_accessor :TaskId, :GroupName, :Namespace

        def initialize(taskid=nil, groupname=nil, namespace=nil)
          @TaskId = taskid
          @GroupName = groupname
          @Namespace = namespace
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @GroupName = params['GroupName']
          @Namespace = params['Namespace']
        end
      end

      # DescribeMigratingGroupStats返回参数结构体
      class DescribeMigratingGroupStatsResponse < TencentCloud::Common::AbstractModel
        # @param SourceConsumeLag: 源集群消费组堆积
        # @type SourceConsumeLag: Integer
        # @param TargetConsumeLag: 目标集群消费组堆积
        # @type TargetConsumeLag: Integer
        # @param SourceConsumerClients: 源集群连接客户端列表
        # @type SourceConsumerClients: Array
        # @param TargetConsumerClients: 目标集群连接客户端列表
        # @type TargetConsumerClients: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SourceConsumeLag, :TargetConsumeLag, :SourceConsumerClients, :TargetConsumerClients, :RequestId

        def initialize(sourceconsumelag=nil, targetconsumelag=nil, sourceconsumerclients=nil, targetconsumerclients=nil, requestid=nil)
          @SourceConsumeLag = sourceconsumelag
          @TargetConsumeLag = targetconsumelag
          @SourceConsumerClients = sourceconsumerclients
          @TargetConsumerClients = targetconsumerclients
          @RequestId = requestid
        end

        def deserialize(params)
          @SourceConsumeLag = params['SourceConsumeLag']
          @TargetConsumeLag = params['TargetConsumeLag']
          unless params['SourceConsumerClients'].nil?
            @SourceConsumerClients = []
            params['SourceConsumerClients'].each do |i|
              consumerclient_tmp = ConsumerClient.new
              consumerclient_tmp.deserialize(i)
              @SourceConsumerClients << consumerclient_tmp
            end
          end
          unless params['TargetConsumerClients'].nil?
            @TargetConsumerClients = []
            params['TargetConsumerClients'].each do |i|
              consumerclient_tmp = ConsumerClient.new
              consumerclient_tmp.deserialize(i)
              @TargetConsumerClients << consumerclient_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMigratingTopicList请求参数结构体
      class DescribeMigratingTopicListRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array

        attr_accessor :TaskId, :Limit, :Offset, :Filters

        def initialize(taskid=nil, limit=nil, offset=nil, filters=nil)
          @TaskId = taskid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @TaskId = params['TaskId']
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

      # DescribeMigratingTopicList返回参数结构体
      class DescribeMigratingTopicListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param MigrateTopics: 主题列表
        # @type MigrateTopics: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :MigrateTopics, :RequestId

        def initialize(totalcount=nil, migratetopics=nil, requestid=nil)
          @TotalCount = totalcount
          @MigrateTopics = migratetopics
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['MigrateTopics'].nil?
            @MigrateTopics = []
            params['MigrateTopics'].each do |i|
              migratingtopic_tmp = MigratingTopic.new
              migratingtopic_tmp.deserialize(i)
              @MigrateTopics << migratingtopic_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeMigratingTopicStats请求参数结构体
      class DescribeMigratingTopicStatsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicName: 主题名称，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicName: String
        # @param Namespace: 命名空间，仅迁移至4.x集群有效，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type Namespace: String

        attr_accessor :TaskId, :TopicName, :Namespace

        def initialize(taskid=nil, topicname=nil, namespace=nil)
          @TaskId = taskid
          @TopicName = topicname
          @Namespace = namespace
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicName = params['TopicName']
          @Namespace = params['Namespace']
        end
      end

      # DescribeMigratingTopicStats返回参数结构体
      class DescribeMigratingTopicStatsResponse < TencentCloud::Common::AbstractModel
        # @param SourceClusterConsumerCount: 源集群的消费者数量
        # @type SourceClusterConsumerCount: Integer
        # @param TargetClusterConsumerCount: 目标集群的消费者数量
        # @type TargetClusterConsumerCount: Integer
        # @param SourceClusterConsumerGroups: 源集群消费组列表
        # @type SourceClusterConsumerGroups: Array
        # @param TargetClusterConsumerGroups: 目标集群消费组列表
        # @type TargetClusterConsumerGroups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :SourceClusterConsumerCount, :TargetClusterConsumerCount, :SourceClusterConsumerGroups, :TargetClusterConsumerGroups, :RequestId

        def initialize(sourceclusterconsumercount=nil, targetclusterconsumercount=nil, sourceclusterconsumergroups=nil, targetclusterconsumergroups=nil, requestid=nil)
          @SourceClusterConsumerCount = sourceclusterconsumercount
          @TargetClusterConsumerCount = targetclusterconsumercount
          @SourceClusterConsumerGroups = sourceclusterconsumergroups
          @TargetClusterConsumerGroups = targetclusterconsumergroups
          @RequestId = requestid
        end

        def deserialize(params)
          @SourceClusterConsumerCount = params['SourceClusterConsumerCount']
          @TargetClusterConsumerCount = params['TargetClusterConsumerCount']
          @SourceClusterConsumerGroups = params['SourceClusterConsumerGroups']
          @TargetClusterConsumerGroups = params['TargetClusterConsumerGroups']
          @RequestId = params['RequestId']
        end
      end

      # DescribeMigrationTaskList请求参数结构体
      class DescribeMigrationTaskListRequest < TencentCloud::Common::AbstractModel
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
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

      # DescribeMigrationTaskList返回参数结构体
      class DescribeMigrationTaskListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Tasks: 迁移任务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tasks: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Tasks, :RequestId

        def initialize(totalcount=nil, tasks=nil, requestid=nil)
          @TotalCount = totalcount
          @Tasks = tasks
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Tasks'].nil?
            @Tasks = []
            params['Tasks'].each do |i|
              migrationtaskitem_tmp = MigrationTaskItem.new
              migrationtaskitem_tmp.deserialize(i)
              @Tasks << migrationtaskitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProducerList请求参数结构体
      class DescribeProducerListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer

        attr_accessor :InstanceId, :Topic, :Filters, :Limit, :Offset

        def initialize(instanceid=nil, topic=nil, filters=nil, limit=nil, offset=nil)
          @InstanceId = instanceid
          @Topic = topic
          @Filters = filters
          @Limit = limit
          @Offset = offset
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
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

      # DescribeProducerList返回参数结构体
      class DescribeProducerListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param ProducerList: 生产者信息列表
        # @type ProducerList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :ProducerList, :RequestId

        def initialize(totalcount=nil, producerlist=nil, requestid=nil)
          @TotalCount = totalcount
          @ProducerList = producerlist
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['ProducerList'].nil?
            @ProducerList = []
            params['ProducerList'].each do |i|
              producerinfo_tmp = ProducerInfo.new
              producerinfo_tmp.deserialize(i)
              @ProducerList << producerinfo_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeProductSKUs请求参数结构体
      class DescribeProductSKUsRequest < TencentCloud::Common::AbstractModel


        def initialize()
        end

        def deserialize(params)
        end
      end

      # DescribeProductSKUs返回参数结构体
      class DescribeProductSKUsResponse < TencentCloud::Common::AbstractModel
        # @param Data: 商品配置信息
        # 注意：此字段可能返回 null，表示取不到有效值。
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
              productsku_tmp = ProductSKU.new
              productsku_tmp.deserialize(i)
              @Data << productsku_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeRoleList请求参数结构体
      class DescribeRoleListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array

        attr_accessor :InstanceId, :Offset, :Limit, :Filters

        def initialize(instanceid=nil, offset=nil, limit=nil, filters=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @Filters = filters
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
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

      # DescribeRoleList返回参数结构体
      class DescribeRoleListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 角色信息列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              roleitem_tmp = RoleItem.new
              roleitem_tmp.deserialize(i)
              @Data << roleitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSmoothMigrationTaskList请求参数结构体
      class DescribeSmoothMigrationTaskListRequest < TencentCloud::Common::AbstractModel
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array

        attr_accessor :Limit, :Offset, :Filters

        def initialize(limit=nil, offset=nil, filters=nil)
          @Limit = limit
          @Offset = offset
          @Filters = filters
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
        end
      end

      # DescribeSmoothMigrationTaskList返回参数结构体
      class DescribeSmoothMigrationTaskListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 任务列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              smoothmigrationtaskitem_tmp = SmoothMigrationTaskItem.new
              smoothmigrationtaskitem_tmp.deserialize(i)
              @Data << smoothmigrationtaskitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeSourceClusterGroupList请求参数结构体
      class DescribeSourceClusterGroupListRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台上获得。
        # @type TaskId: String
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array

        attr_accessor :TaskId, :Limit, :Offset, :Filters

        def initialize(taskid=nil, limit=nil, offset=nil, filters=nil)
          @TaskId = taskid
          @Limit = limit
          @Offset = offset
          @Filters = filters
        end

        def deserialize(params)
          @TaskId = params['TaskId']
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

      # DescribeSourceClusterGroupList返回参数结构体
      class DescribeSourceClusterGroupListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Groups: 消费组配置列表
        # @type Groups: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Groups, :RequestId

        def initialize(totalcount=nil, groups=nil, requestid=nil)
          @TotalCount = totalcount
          @Groups = groups
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Groups'].nil?
            @Groups = []
            params['Groups'].each do |i|
              sourceclustergroupconfig_tmp = SourceClusterGroupConfig.new
              sourceclustergroupconfig_tmp.deserialize(i)
              @Groups << sourceclustergroupconfig_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopicListByGroup请求参数结构体
      class DescribeTopicListByGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array

        attr_accessor :InstanceId, :Offset, :Limit, :ConsumerGroup, :Filters

        def initialize(instanceid=nil, offset=nil, limit=nil, consumergroup=nil, filters=nil)
          @InstanceId = instanceid
          @Offset = offset
          @Limit = limit
          @ConsumerGroup = consumergroup
          @Filters = filters
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Offset = params['Offset']
          @Limit = params['Limit']
          @ConsumerGroup = params['ConsumerGroup']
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

      # DescribeTopicListByGroup返回参数结构体
      class DescribeTopicListByGroupResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 主题列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              subscriptiondata_tmp = SubscriptionData.new
              subscriptiondata_tmp.deserialize(i)
              @Data << subscriptiondata_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopicList请求参数结构体
      class DescribeTopicListRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param TagFilters: 标签过滤器
        # @type TagFilters: Array
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer
        # @param FromGroup: 按照消费组查询订阅的主题
        # @type FromGroup: String

        attr_accessor :InstanceId, :TagFilters, :Filters, :Offset, :Limit, :FromGroup

        def initialize(instanceid=nil, tagfilters=nil, filters=nil, offset=nil, limit=nil, fromgroup=nil)
          @InstanceId = instanceid
          @TagFilters = tagfilters
          @Filters = filters
          @Offset = offset
          @Limit = limit
          @FromGroup = fromgroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['TagFilters'].nil?
            @TagFilters = []
            params['TagFilters'].each do |i|
              tagfilter_tmp = TagFilter.new
              tagfilter_tmp.deserialize(i)
              @TagFilters << tagfilter_tmp
            end
          end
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
          @FromGroup = params['FromGroup']
        end
      end

      # DescribeTopicList返回参数结构体
      class DescribeTopicListResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: 主题列表
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              topicitem_tmp = TopicItem.new
              topicitem_tmp.deserialize(i)
              @Data << topicitem_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopic请求参数结构体
      class DescribeTopicRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param Filters: 过滤查询条件列表，请在引用此参数的API说明中了解使用方法。
        # @type Filters: Array
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer

        attr_accessor :InstanceId, :Topic, :Filters, :Offset, :Limit

        def initialize(instanceid=nil, topic=nil, filters=nil, offset=nil, limit=nil)
          @InstanceId = instanceid
          @Topic = topic
          @Filters = filters
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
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

      # DescribeTopic返回参数结构体
      class DescribeTopicResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Topic: <p>主题名称</p>
        # @type Topic: String
        # @param TopicType: <p>主题类型<br>UNSPECIFIED:未指定,<br>NORMAL:普通消息,<br>FIFO:顺序消息,<br>DELAY:延时消息,<br>TRANSACTION:事务消息</p>
        # @type TopicType: String
        # @param QueueNum: <p>队列数量</p>
        # @type QueueNum: Integer
        # @param Remark: <p>备注</p>
        # @type Remark: String
        # @param CreatedTime: <p>创建时间，<strong>Unix时间戳（毫秒）</strong></p>
        # @type CreatedTime: Integer
        # @param LastUpdateTime: <p>最后写入时间，<strong>Unix时间戳（毫秒）</strong></p>
        # @type LastUpdateTime: Integer
        # @param SubscriptionCount: <p>订阅数量</p>
        # @type SubscriptionCount: Integer
        # @param SubscriptionData: <p>订阅关系列表</p>
        # @type SubscriptionData: Array
        # @param MsgTTL: <p>消息保留时长，单位：小时</p>
        # @type MsgTTL: Integer
        # @param AutoExpireDelete: <p>是否自动删除</p><p>仅适用于轻量主题</p>
        # @type AutoExpireDelete: Boolean
        # @param AutoExpireTime: <p>自动过期时间</p><p>单位：分钟</p><p>仅适用于轻量主题</p>
        # @type AutoExpireTime: Integer
        # @param UpdateTime: <p>主题的更新时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Topic, :TopicType, :QueueNum, :Remark, :CreatedTime, :LastUpdateTime, :SubscriptionCount, :SubscriptionData, :MsgTTL, :AutoExpireDelete, :AutoExpireTime, :UpdateTime, :RequestId

        def initialize(instanceid=nil, topic=nil, topictype=nil, queuenum=nil, remark=nil, createdtime=nil, lastupdatetime=nil, subscriptioncount=nil, subscriptiondata=nil, msgttl=nil, autoexpiredelete=nil, autoexpiretime=nil, updatetime=nil, requestid=nil)
          @InstanceId = instanceid
          @Topic = topic
          @TopicType = topictype
          @QueueNum = queuenum
          @Remark = remark
          @CreatedTime = createdtime
          @LastUpdateTime = lastupdatetime
          @SubscriptionCount = subscriptioncount
          @SubscriptionData = subscriptiondata
          @MsgTTL = msgttl
          @AutoExpireDelete = autoexpiredelete
          @AutoExpireTime = autoexpiretime
          @UpdateTime = updatetime
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @TopicType = params['TopicType']
          @QueueNum = params['QueueNum']
          @Remark = params['Remark']
          @CreatedTime = params['CreatedTime']
          @LastUpdateTime = params['LastUpdateTime']
          @SubscriptionCount = params['SubscriptionCount']
          unless params['SubscriptionData'].nil?
            @SubscriptionData = []
            params['SubscriptionData'].each do |i|
              subscriptiondata_tmp = SubscriptionData.new
              subscriptiondata_tmp.deserialize(i)
              @SubscriptionData << subscriptiondata_tmp
            end
          end
          @MsgTTL = params['MsgTTL']
          @AutoExpireDelete = params['AutoExpireDelete']
          @AutoExpireTime = params['AutoExpireTime']
          @UpdateTime = params['UpdateTime']
          @RequestId = params['RequestId']
        end
      end

      # DescribeTopicStats请求参数结构体
      class DescribeTopicStatsRequest < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param GroupId: <p>消费组ID，可通过DescribeConsumerGroupList接口返回的ConsumerGroup字段或控制台查询</p>
        # @type GroupId: String
        # @param Offset: 查询起始位置，默认为0。
        # @type Offset: Integer
        # @param Limit: 查询结果限制数量，默认20。
        # @type Limit: Integer

        attr_accessor :Topic, :InstanceId, :GroupId, :Offset, :Limit

        def initialize(topic=nil, instanceid=nil, groupid=nil, offset=nil, limit=nil)
          @Topic = topic
          @InstanceId = instanceid
          @GroupId = groupid
          @Offset = offset
          @Limit = limit
        end

        def deserialize(params)
          @Topic = params['Topic']
          @InstanceId = params['InstanceId']
          @GroupId = params['GroupId']
          @Offset = params['Offset']
          @Limit = params['Limit']
        end
      end

      # DescribeTopicStats返回参数结构体
      class DescribeTopicStatsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param Data: <p>队列级别的消费详情</p>
        # @type Data: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :Data, :RequestId

        def initialize(totalcount=nil, data=nil, requestid=nil)
          @TotalCount = totalcount
          @Data = data
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          unless params['Data'].nil?
            @Data = []
            params['Data'].each do |i|
              topicstatsdetail_tmp = TopicStatsDetail.new
              topicstatsdetail_tmp.deserialize(i)
              @Data << topicstatsdetail_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # Topic&Group维度的权限配置
      class DetailedRolePerm < TencentCloud::Common::AbstractModel
        # @param Resource: 权限对应的资源
        # 可以是主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # 可以是消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type Resource: String
        # @param PermWrite: 是否开启生产权限
        # @type PermWrite: Boolean
        # @param PermRead: 是否开启消费权限
        # @type PermRead: Boolean
        # @param ResourceType: 授权资源类型（Topic:主题; Group:消费组）
        # @type ResourceType: String
        # @param Remark: 资源备注
        # @type Remark: String

        attr_accessor :Resource, :PermWrite, :PermRead, :ResourceType, :Remark

        def initialize(resource=nil, permwrite=nil, permread=nil, resourcetype=nil, remark=nil)
          @Resource = resource
          @PermWrite = permwrite
          @PermRead = permread
          @ResourceType = resourcetype
          @Remark = remark
        end

        def deserialize(params)
          @Resource = params['Resource']
          @PermWrite = params['PermWrite']
          @PermRead = params['PermRead']
          @ResourceType = params['ResourceType']
          @Remark = params['Remark']
        end
      end

      # DoHealthCheckOnMigratingTopic请求参数结构体
      class DoHealthCheckOnMigratingTopicRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicName: 主题名称，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicName: String
        # @param IgnoreCheck: 是否忽略当前检查
        # @type IgnoreCheck: Boolean
        # @param Namespace: 命名空间，仅迁移至4.x集群有效，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type Namespace: String

        attr_accessor :TaskId, :TopicName, :IgnoreCheck, :Namespace

        def initialize(taskid=nil, topicname=nil, ignorecheck=nil, namespace=nil)
          @TaskId = taskid
          @TopicName = topicname
          @IgnoreCheck = ignorecheck
          @Namespace = namespace
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicName = params['TopicName']
          @IgnoreCheck = params['IgnoreCheck']
          @Namespace = params['Namespace']
        end
      end

      # DoHealthCheckOnMigratingTopic返回参数结构体
      class DoHealthCheckOnMigratingTopicResponse < TencentCloud::Common::AbstractModel
        # @param Passed: 是否通过
        # @type Passed: Boolean
        # @param Reason: 健康检查返回的错误信息
        # NotChecked 未执行检查，
        # Unknown 未知错误,
        # TopicNotImported 主题未导入,
        # TopicNotExistsInSourceCluster 主题在源集群中不存在,
        # TopicNotExistsInTargetCluster 主题在目标集群中不存在,
        # ConsumerConnectedOnTarget 目标集群上存在消费者连接,
        # SourceTopicHasNewMessagesIn5Minutes 源集群主题前5分钟内有新消息写入,
        # TargetTopicHasNewMessagesIn5Minutes 目标集群主题前5分钟内有新消息写入,
        # SourceTopicHasNoMessagesIn5Minutes 源集群前5分钟内没有新消息写入,
        # TargetTopicHasNoMessagesIn5Minutes 源集群前5分钟内没有新消息写入,
        # ConsumerGroupCountNotMatch 订阅组数量不一致,
        # SourceTopicHasUnconsumedMessages 源集群主题存在未消费消息。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Reason: String
        # @param ReasonList: 健康检查返回的错误信息列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ReasonList: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :Passed, :Reason, :ReasonList, :RequestId

        def initialize(passed=nil, reason=nil, reasonlist=nil, requestid=nil)
          @Passed = passed
          @Reason = reason
          @ReasonList = reasonlist
          @RequestId = requestid
        end

        def deserialize(params)
          @Passed = params['Passed']
          @Reason = params['Reason']
          @ReasonList = params['ReasonList']
          @RequestId = params['RequestId']
        end
      end

      # 同 UniqKey/MsgId 命中的其它消息项
      class DuplicateMessageItem < TencentCloud::Common::AbstractModel
        # @param Body: 消息体
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Body: String
        # @param Properties: 详情参数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Properties: String
        # @param ProduceTime: 生产时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProduceTime: String
        # @param MessageId: 消息ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageId: String
        # @param ProducerAddr: 生产者地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProducerAddr: String

        attr_accessor :Body, :Properties, :ProduceTime, :MessageId, :ProducerAddr

        def initialize(body=nil, properties=nil, producetime=nil, messageid=nil, produceraddr=nil)
          @Body = body
          @Properties = properties
          @ProduceTime = producetime
          @MessageId = messageid
          @ProducerAddr = produceraddr
        end

        def deserialize(params)
          @Body = params['Body']
          @Properties = params['Properties']
          @ProduceTime = params['ProduceTime']
          @MessageId = params['MessageId']
          @ProducerAddr = params['ProducerAddr']
        end
      end

      # 接入点信息
      class Endpoint < TencentCloud::Common::AbstractModel
        # @param Type: 接入点类型，枚举值如下：

        # - VPC：VPC 网络

        # - PUBLIC：公网

        # - INTERNAL：支撑网
        # @type Type: String
        # @param Status: 状态，
        # OPEN 开启，
        # CLOSE 关闭，
        # PROCESSING 操作中，
        # @type Status: String
        # @param PayMode: 付费类型，仅公网
        # PREPAID 包年包月
        # POSTPAID 按量付费
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PayMode: String
        # @param EndpointUrl: 接入点地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EndpointUrl: String
        # @param VpcId: VPC ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VpcId: String
        # @param SubnetId: 子网ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubnetId: String
        # @param Bandwidth: 公网带宽，Mbps为单位
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Bandwidth: Integer
        # @param IpRules: 公网放通规则
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IpRules: Array
        # @param BillingFlow: 公网是否按流量计费
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BillingFlow: Boolean

        attr_accessor :Type, :Status, :PayMode, :EndpointUrl, :VpcId, :SubnetId, :Bandwidth, :IpRules, :BillingFlow

        def initialize(type=nil, status=nil, paymode=nil, endpointurl=nil, vpcid=nil, subnetid=nil, bandwidth=nil, iprules=nil, billingflow=nil)
          @Type = type
          @Status = status
          @PayMode = paymode
          @EndpointUrl = endpointurl
          @VpcId = vpcid
          @SubnetId = subnetid
          @Bandwidth = bandwidth
          @IpRules = iprules
          @BillingFlow = billingflow
        end

        def deserialize(params)
          @Type = params['Type']
          @Status = params['Status']
          @PayMode = params['PayMode']
          @EndpointUrl = params['EndpointUrl']
          @VpcId = params['VpcId']
          @SubnetId = params['SubnetId']
          @Bandwidth = params['Bandwidth']
          unless params['IpRules'].nil?
            @IpRules = []
            params['IpRules'].each do |i|
              iprule_tmp = IpRule.new
              iprule_tmp.deserialize(i)
              @IpRules << iprule_tmp
            end
          end
          @BillingFlow = params['BillingFlow']
        end
      end

      # 错误信息
      class ErrorInfo < TencentCloud::Common::AbstractModel
        # @param Code: <p>错误码</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Code: String
        # @param Message: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # 查询过滤器
      class Filter < TencentCloud::Common::AbstractModel
        # @param Name: 过滤条件参数名
        # @type Name: String
        # @param Values: 过滤条件的值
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

      # 实例列表页中的实例信息
      class FusionInstanceItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param Version: 实例版本
        # @type Version: String
        # @param InstanceType: 实例类型，
        # EXPERIMENT，体验版
        # BASIC，基础版
        # PRO，专业版
        # PLATINUM，铂金版
        # @type InstanceType: String
        # @param InstanceStatus: 实例状态，
        # RUNNING, 运行中
        # MAINTAINING，维护中
        # ABNORMAL，异常
        # OVERDUE，欠费
        # DESTROYED，已删除
        # CREATING，创建中
        # MODIFYING，变配中
        # CREATE_FAILURE，创建失败
        # MODIFY_FAILURE，变配失败
        # DELETING，删除中
        # @type InstanceStatus: String
        # @param TopicNumLimit: 实例主题数上限
        # @type TopicNumLimit: Integer
        # @param GroupNumLimit: 实例消费组数量上限
        # @type GroupNumLimit: Integer
        # @param PayMode: 计费模式，枚举值如下：

        # - POSTPAID：按量计费

        # - PREPAID：包年包月
        # @type PayMode: String
        # @param ExpiryTime: 到期时间，**Unix时间戳（毫秒）**
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiryTime: Integer
        # @param Remark: 备注信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param TopicNum: 主题数量
        # @type TopicNum: Integer
        # @param GroupNum: 消费组数量
        # @type GroupNum: Integer
        # @param TagList: 标签列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param SkuCode: 商品规格
        # @type SkuCode: String
        # @param TpsLimit: TPS限流值
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TpsLimit: Integer
        # @param ScaledTpsLimit: 弹性TPS限流值
        # @type ScaledTpsLimit: Integer
        # @param MessageRetention: 消息保留时间，小时为单位
        # @type MessageRetention: Integer
        # @param MaxMessageDelay: 延迟消息最大时长，小时为单位
        # @type MaxMessageDelay: Integer
        # @param RenewFlag: 预付费集群是否自动续费，枚举值如下：

        # - 0: 不自动续费
        # - 1: 自动续费
        # @type RenewFlag: Integer
        # @param InstanceItemExtraInfo: 4.x独有数据
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceItemExtraInfo: :class:`Tencentcloud::Trocket.v20230308.models.InstanceItemExtraInfo`
        # @param DestroyTime: 预销毁时间，**Unix时间戳（毫秒）**
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DestroyTime: Integer
        # @param ZoneIds: 所属可用区列表，参考 [DescribeZones](https://cloud.tencent.com/document/product/1596/77929) 接口返回中的 [ZoneInfo](https://cloud.tencent.com/document/api/1596/77932#ZoneInfo) 数据结构。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ZoneIds: Array
        # @param EnableDeletionProtection: 是否开启删除保护
        # @type EnableDeletionProtection: Boolean
        # @param CreateTime: 实例创建时间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param ScaledTpsEnabled: 弹性TPS开关
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ScaledTpsEnabled: Boolean

        attr_accessor :InstanceId, :InstanceName, :Version, :InstanceType, :InstanceStatus, :TopicNumLimit, :GroupNumLimit, :PayMode, :ExpiryTime, :Remark, :TopicNum, :GroupNum, :TagList, :SkuCode, :TpsLimit, :ScaledTpsLimit, :MessageRetention, :MaxMessageDelay, :RenewFlag, :InstanceItemExtraInfo, :DestroyTime, :ZoneIds, :EnableDeletionProtection, :CreateTime, :ScaledTpsEnabled

        def initialize(instanceid=nil, instancename=nil, version=nil, instancetype=nil, instancestatus=nil, topicnumlimit=nil, groupnumlimit=nil, paymode=nil, expirytime=nil, remark=nil, topicnum=nil, groupnum=nil, taglist=nil, skucode=nil, tpslimit=nil, scaledtpslimit=nil, messageretention=nil, maxmessagedelay=nil, renewflag=nil, instanceitemextrainfo=nil, destroytime=nil, zoneids=nil, enabledeletionprotection=nil, createtime=nil, scaledtpsenabled=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Version = version
          @InstanceType = instancetype
          @InstanceStatus = instancestatus
          @TopicNumLimit = topicnumlimit
          @GroupNumLimit = groupnumlimit
          @PayMode = paymode
          @ExpiryTime = expirytime
          @Remark = remark
          @TopicNum = topicnum
          @GroupNum = groupnum
          @TagList = taglist
          @SkuCode = skucode
          @TpsLimit = tpslimit
          @ScaledTpsLimit = scaledtpslimit
          @MessageRetention = messageretention
          @MaxMessageDelay = maxmessagedelay
          @RenewFlag = renewflag
          @InstanceItemExtraInfo = instanceitemextrainfo
          @DestroyTime = destroytime
          @ZoneIds = zoneids
          @EnableDeletionProtection = enabledeletionprotection
          @CreateTime = createtime
          @ScaledTpsEnabled = scaledtpsenabled
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Version = params['Version']
          @InstanceType = params['InstanceType']
          @InstanceStatus = params['InstanceStatus']
          @TopicNumLimit = params['TopicNumLimit']
          @GroupNumLimit = params['GroupNumLimit']
          @PayMode = params['PayMode']
          @ExpiryTime = params['ExpiryTime']
          @Remark = params['Remark']
          @TopicNum = params['TopicNum']
          @GroupNum = params['GroupNum']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          @SkuCode = params['SkuCode']
          @TpsLimit = params['TpsLimit']
          @ScaledTpsLimit = params['ScaledTpsLimit']
          @MessageRetention = params['MessageRetention']
          @MaxMessageDelay = params['MaxMessageDelay']
          @RenewFlag = params['RenewFlag']
          unless params['InstanceItemExtraInfo'].nil?
            @InstanceItemExtraInfo = InstanceItemExtraInfo.new
            @InstanceItemExtraInfo.deserialize(params['InstanceItemExtraInfo'])
          end
          @DestroyTime = params['DestroyTime']
          @ZoneIds = params['ZoneIds']
          @EnableDeletionProtection = params['EnableDeletionProtection']
          @CreateTime = params['CreateTime']
          @ScaledTpsEnabled = params['ScaledTpsEnabled']
        end
      end

      # ImportSourceClusterConsumerGroups请求参数结构体
      class ImportSourceClusterConsumerGroupsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param GroupList: 待导入的消费组列表
        # @type GroupList: Array

        attr_accessor :TaskId, :GroupList

        def initialize(taskid=nil, grouplist=nil)
          @TaskId = taskid
          @GroupList = grouplist
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          unless params['GroupList'].nil?
            @GroupList = []
            params['GroupList'].each do |i|
              sourceclustergroupconfig_tmp = SourceClusterGroupConfig.new
              sourceclustergroupconfig_tmp.deserialize(i)
              @GroupList << sourceclustergroupconfig_tmp
            end
          end
        end
      end

      # ImportSourceClusterConsumerGroups返回参数结构体
      class ImportSourceClusterConsumerGroupsResponse < TencentCloud::Common::AbstractModel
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

      # ImportSourceClusterTopics请求参数结构体
      class ImportSourceClusterTopicsRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicList: 待导入的主题列表
        # @type TopicList: Array

        attr_accessor :TaskId, :TopicList

        def initialize(taskid=nil, topiclist=nil)
          @TaskId = taskid
          @TopicList = topiclist
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          unless params['TopicList'].nil?
            @TopicList = []
            params['TopicList'].each do |i|
              sourceclustertopicconfig_tmp = SourceClusterTopicConfig.new
              sourceclustertopicconfig_tmp.deserialize(i)
              @TopicList << sourceclustertopicconfig_tmp
            end
          end
        end
      end

      # ImportSourceClusterTopics返回参数结构体
      class ImportSourceClusterTopicsResponse < TencentCloud::Common::AbstractModel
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

      # 实例列表页中的实例信息
      class InstanceItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param InstanceName: 实例名称
        # @type InstanceName: String
        # @param Version: 实例版本
        # @type Version: String
        # @param InstanceType: 实例类型，
        # EXPERIMENT，体验版
        # BASIC，基础版
        # PRO，专业版
        # PLATINUM，铂金版
        # @type InstanceType: String
        # @param InstanceStatus: 实例状态，
        # RUNNING, 运行中
        # MAINTAINING，维护中
        # ABNORMAL，异常
        # OVERDUE，欠费
        # DESTROYED，已删除
        # CREATING，创建中
        # MODIFYING，变配中
        # CREATE_FAILURE，创建失败
        # MODIFY_FAILURE，变配失败
        # DELETING，删除中
        # @type InstanceStatus: String
        # @param TopicNumLimit: 实例主题数上限
        # @type TopicNumLimit: Integer
        # @param GroupNumLimit: 实例消费组数量上限
        # @type GroupNumLimit: Integer
        # @param PayMode: 计费模式，枚举值如下：

        # - POSTPAID：按量计费

        # - PREPAID：包年包月
        # @type PayMode: String
        # @param ExpiryTime: 到期时间戳，**Unix时间戳（毫秒）**
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpiryTime: Integer
        # @param Remark: 备注信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param TopicNum: 主题数量
        # @type TopicNum: Integer
        # @param GroupNum: 消费组数量
        # @type GroupNum: Integer
        # @param TagList: 标签列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagList: Array
        # @param SkuCode: 商品规格
        # @type SkuCode: String
        # @param TpsLimit: TPS限流值
        # @type TpsLimit: Integer
        # @param ScaledTpsLimit: 弹性TPS限流值
        # @type ScaledTpsLimit: Integer
        # @param MessageRetention: 消息保留时间，小时为单位
        # @type MessageRetention: Integer
        # @param MaxMessageDelay: 延迟消息最大时长，小时为单位
        # @type MaxMessageDelay: Integer
        # @param RenewFlag: 是否自动续费，仅针对预付费集群（0: 不自动续费；1:自动续费）
        # @type RenewFlag: Integer

        attr_accessor :InstanceId, :InstanceName, :Version, :InstanceType, :InstanceStatus, :TopicNumLimit, :GroupNumLimit, :PayMode, :ExpiryTime, :Remark, :TopicNum, :GroupNum, :TagList, :SkuCode, :TpsLimit, :ScaledTpsLimit, :MessageRetention, :MaxMessageDelay, :RenewFlag

        def initialize(instanceid=nil, instancename=nil, version=nil, instancetype=nil, instancestatus=nil, topicnumlimit=nil, groupnumlimit=nil, paymode=nil, expirytime=nil, remark=nil, topicnum=nil, groupnum=nil, taglist=nil, skucode=nil, tpslimit=nil, scaledtpslimit=nil, messageretention=nil, maxmessagedelay=nil, renewflag=nil)
          @InstanceId = instanceid
          @InstanceName = instancename
          @Version = version
          @InstanceType = instancetype
          @InstanceStatus = instancestatus
          @TopicNumLimit = topicnumlimit
          @GroupNumLimit = groupnumlimit
          @PayMode = paymode
          @ExpiryTime = expirytime
          @Remark = remark
          @TopicNum = topicnum
          @GroupNum = groupnum
          @TagList = taglist
          @SkuCode = skucode
          @TpsLimit = tpslimit
          @ScaledTpsLimit = scaledtpslimit
          @MessageRetention = messageretention
          @MaxMessageDelay = maxmessagedelay
          @RenewFlag = renewflag
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @InstanceName = params['InstanceName']
          @Version = params['Version']
          @InstanceType = params['InstanceType']
          @InstanceStatus = params['InstanceStatus']
          @TopicNumLimit = params['TopicNumLimit']
          @GroupNumLimit = params['GroupNumLimit']
          @PayMode = params['PayMode']
          @ExpiryTime = params['ExpiryTime']
          @Remark = params['Remark']
          @TopicNum = params['TopicNum']
          @GroupNum = params['GroupNum']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          @SkuCode = params['SkuCode']
          @TpsLimit = params['TpsLimit']
          @ScaledTpsLimit = params['ScaledTpsLimit']
          @MessageRetention = params['MessageRetention']
          @MaxMessageDelay = params['MaxMessageDelay']
          @RenewFlag = params['RenewFlag']
        end
      end

      # 4.x集群和5.0集群列表统一显示 4.x特殊数据承载接口
      class InstanceItemExtraInfo < TencentCloud::Common::AbstractModel
        # @param IsVip: 是否vip
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsVip: Boolean
        # @param VipInstanceStatus: 4.x专享集群状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type VipInstanceStatus: Integer
        # @param MaxBandWidth: 专享集群峰值带宽
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxBandWidth: Integer
        # @param SpecName: 专享集群规格
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SpecName: String
        # @param NodeCount: 专享集群节点数量
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NodeCount: Integer
        # @param MaxStorage: 专享集群最大存储
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxStorage: Integer
        # @param MaxRetention: 专享集群最大保留时间，单位：小时
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxRetention: Integer
        # @param MinRetention: 专项集群最大保留时间，单位：小时
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MinRetention: Integer
        # @param InstanceStatus: 4.0共享集群状态
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceStatus: Integer
        # @param IsFrozen: 是否已冻结
        # @type IsFrozen: Boolean

        attr_accessor :IsVip, :VipInstanceStatus, :MaxBandWidth, :SpecName, :NodeCount, :MaxStorage, :MaxRetention, :MinRetention, :InstanceStatus, :IsFrozen

        def initialize(isvip=nil, vipinstancestatus=nil, maxbandwidth=nil, specname=nil, nodecount=nil, maxstorage=nil, maxretention=nil, minretention=nil, instancestatus=nil, isfrozen=nil)
          @IsVip = isvip
          @VipInstanceStatus = vipinstancestatus
          @MaxBandWidth = maxbandwidth
          @SpecName = specname
          @NodeCount = nodecount
          @MaxStorage = maxstorage
          @MaxRetention = maxretention
          @MinRetention = minretention
          @InstanceStatus = instancestatus
          @IsFrozen = isfrozen
        end

        def deserialize(params)
          @IsVip = params['IsVip']
          @VipInstanceStatus = params['VipInstanceStatus']
          @MaxBandWidth = params['MaxBandWidth']
          @SpecName = params['SpecName']
          @NodeCount = params['NodeCount']
          @MaxStorage = params['MaxStorage']
          @MaxRetention = params['MaxRetention']
          @MinRetention = params['MinRetention']
          @InstanceStatus = params['InstanceStatus']
          @IsFrozen = params['IsFrozen']
        end
      end

      # IP规则
      class IpRule < TencentCloud::Common::AbstractModel
        # @param Ip: IP地址
        # @type Ip: String
        # @param Allow: 是否允许放行，默认为false表示拒绝
        # @type Allow: Boolean
        # @param Remark: 备注信息
        # @type Remark: String

        attr_accessor :Ip, :Allow, :Remark

        def initialize(ip=nil, allow=nil, remark=nil)
          @Ip = ip
          @Allow = allow
          @Remark = remark
        end

        def deserialize(params)
          @Ip = params['Ip']
          @Allow = params['Allow']
          @Remark = params['Remark']
        end
      end

      # 消息记录
      class MessageItem < TencentCloud::Common::AbstractModel
        # @param MsgId: <p>消息ID</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MsgId: String
        # @param Tags: <p>消息tag</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Tags: String
        # @param Keys: <p>消息key</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Keys: String
        # @param ProducerAddr: <p>客户端地址</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProducerAddr: String
        # @param ProduceTime: <p>消息发送时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ProduceTime: String
        # @param DeadLetterResendTimes: <p>死信重发次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeadLetterResendTimes: Integer
        # @param DeadLetterResendSuccessTimes: <p>死信重发成功次数</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DeadLetterResendSuccessTimes: Integer
        # @param EnterDeadLetterTime: <p>消息进入死信队列的时间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type EnterDeadLetterTime: String

        attr_accessor :MsgId, :Tags, :Keys, :ProducerAddr, :ProduceTime, :DeadLetterResendTimes, :DeadLetterResendSuccessTimes, :EnterDeadLetterTime

        def initialize(msgid=nil, tags=nil, keys=nil, produceraddr=nil, producetime=nil, deadletterresendtimes=nil, deadletterresendsuccesstimes=nil, enterdeadlettertime=nil)
          @MsgId = msgid
          @Tags = tags
          @Keys = keys
          @ProducerAddr = produceraddr
          @ProduceTime = producetime
          @DeadLetterResendTimes = deadletterresendtimes
          @DeadLetterResendSuccessTimes = deadletterresendsuccesstimes
          @EnterDeadLetterTime = enterdeadlettertime
        end

        def deserialize(params)
          @MsgId = params['MsgId']
          @Tags = params['Tags']
          @Keys = params['Keys']
          @ProducerAddr = params['ProducerAddr']
          @ProduceTime = params['ProduceTime']
          @DeadLetterResendTimes = params['DeadLetterResendTimes']
          @DeadLetterResendSuccessTimes = params['DeadLetterResendSuccessTimes']
          @EnterDeadLetterTime = params['EnterDeadLetterTime']
        end
      end

      # 消息轨迹
      class MessageTraceItem < TencentCloud::Common::AbstractModel
        # @param Stage: 消息处理阶段，枚举值如下：

        # - produce：消息生产

        # - persist：消息存储

        # - consume：消息消费
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Stage: String
        # @param Data: 轨迹详情
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Data: String

        attr_accessor :Stage, :Data

        def initialize(stage=nil, data=nil)
          @Stage = stage
          @Data = data
        end

        def deserialize(params)
          @Stage = params['Stage']
          @Data = params['Data']
        end
      end

      # MessageTrack
      class MessageTrackItem < TencentCloud::Common::AbstractModel
        # @param ConsumerGroup: 消费组名称
        # @type ConsumerGroup: String
        # @param ConsumeStatus: 消费状态, CONSUMED: 已消费 CONSUMED_BUT_FILTERED: 已过滤 NOT_CONSUME: 未消费 ENTER_RETRY: 进入重试队列 ENTER_DLQ: 进入死信队列 UNKNOWN: 查询不到消费状态
        # @type ConsumeStatus: String
        # @param TrackType: track类型
        # @type TrackType: String
        # @param ExceptionDesc: 异常信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExceptionDesc: String
        # @param ConsumeStatusSource: 消费状态来源，枚举值如下：

        # - DIFF_OFFSET：通过服务端offset计算
        # - TRACE_REPORT：通过上报的轨迹判断
        # @type ConsumeStatusSource: String

        attr_accessor :ConsumerGroup, :ConsumeStatus, :TrackType, :ExceptionDesc, :ConsumeStatusSource

        def initialize(consumergroup=nil, consumestatus=nil, tracktype=nil, exceptiondesc=nil, consumestatussource=nil)
          @ConsumerGroup = consumergroup
          @ConsumeStatus = consumestatus
          @TrackType = tracktype
          @ExceptionDesc = exceptiondesc
          @ConsumeStatusSource = consumestatussource
        end

        def deserialize(params)
          @ConsumerGroup = params['ConsumerGroup']
          @ConsumeStatus = params['ConsumeStatus']
          @TrackType = params['TrackType']
          @ExceptionDesc = params['ExceptionDesc']
          @ConsumeStatusSource = params['ConsumeStatusSource']
        end
      end

      # 迁移中的主题
      class MigratingTopic < TencentCloud::Common::AbstractModel
        # @param TopicName: 主题名称
        # @type TopicName: String
        # @param MigrationStatus: 迁移状态
        # S_RW_D_NA 源集群读写，
        # S_RW_D_R 源集群读写目标集群读，
        # S_RW_D_RW 源集群读写目标集群读写，
        # S_R_D_RW 源集群读目标集群读写，
        # S_NA_D_RW 目标集群读写
        # @type MigrationStatus: String
        # @param HealthCheckPassed: 是否完成健康检查
        # @type HealthCheckPassed: Boolean
        # @param HealthCheckError: 上次健康检查返回的错误信息，仅在HealthCheckPassed为false时有效。 NotChecked 未执行检查， Unknown 未知错误, TopicNotImported 主题未导入, TopicNotExistsInSourceCluster 主题在源集群中不存在, TopicNotExistsInTargetCluster 主题在目标集群中不存在, ConsumerConnectedOnTarget 目标集群上存在消费者连接, SourceTopicHasNewMessagesIn5Minutes 源集群主题前5分钟内有新消息写入, TargetTopicHasNewMessagesIn5Minutes 目标集群主题前5分钟内有新消息写入, SourceTopicHasNoMessagesIn5Minutes 源集群前5分钟内没有新消息写入, TargetTopicHasNoMessagesIn5Minutes 源集群前5分钟内没有新消息写入, ConsumerGroupCountNotMatch 订阅组数量不一致, SourceTopicHasUnconsumedMessages 源集群主题存在未消费消息,
        # @type HealthCheckError: String
        # @param Namespace: 命名空间，仅4.x集群有效
        # @type Namespace: String
        # @param NamespaceV4: 4.x的命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceV4: String
        # @param TopicNameV4: 4.x的主题名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicNameV4: String
        # @param FullNamespaceV4: 4.x的完整命名空间
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullNamespaceV4: String
        # @param HealthCheckErrorList: 上次健康检查返回的错误列表
        # @type HealthCheckErrorList: Array

        attr_accessor :TopicName, :MigrationStatus, :HealthCheckPassed, :HealthCheckError, :Namespace, :NamespaceV4, :TopicNameV4, :FullNamespaceV4, :HealthCheckErrorList

        def initialize(topicname=nil, migrationstatus=nil, healthcheckpassed=nil, healthcheckerror=nil, namespace=nil, namespacev4=nil, topicnamev4=nil, fullnamespacev4=nil, healthcheckerrorlist=nil)
          @TopicName = topicname
          @MigrationStatus = migrationstatus
          @HealthCheckPassed = healthcheckpassed
          @HealthCheckError = healthcheckerror
          @Namespace = namespace
          @NamespaceV4 = namespacev4
          @TopicNameV4 = topicnamev4
          @FullNamespaceV4 = fullnamespacev4
          @HealthCheckErrorList = healthcheckerrorlist
        end

        def deserialize(params)
          @TopicName = params['TopicName']
          @MigrationStatus = params['MigrationStatus']
          @HealthCheckPassed = params['HealthCheckPassed']
          @HealthCheckError = params['HealthCheckError']
          @Namespace = params['Namespace']
          @NamespaceV4 = params['NamespaceV4']
          @TopicNameV4 = params['TopicNameV4']
          @FullNamespaceV4 = params['FullNamespaceV4']
          @HealthCheckErrorList = params['HealthCheckErrorList']
        end
      end

      # 迁移任务信息
      class MigrationTaskItem < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # @type TaskId: String
        # @param InstanceId: 实例ID
        # @type InstanceId: String
        # @param Type: 0 - 未指定（存量）
        # 1 - 元数据导入
        # @type Type: Integer
        # @param TopicNum: 主题总数
        # @type TopicNum: Integer
        # @param GroupNum: 消费组总数
        # @type GroupNum: Integer
        # @param Status: 任务状态： 0，迁移中 1，迁移成功 2，迁移完成，只有部分数据完成迁移
        # @type Status: Integer
        # @param CreateTime: 创建时间
        # @type CreateTime: Integer

        attr_accessor :TaskId, :InstanceId, :Type, :TopicNum, :GroupNum, :Status, :CreateTime

        def initialize(taskid=nil, instanceid=nil, type=nil, topicnum=nil, groupnum=nil, status=nil, createtime=nil)
          @TaskId = taskid
          @InstanceId = instanceid
          @Type = type
          @TopicNum = topicnum
          @GroupNum = groupnum
          @Status = status
          @CreateTime = createtime
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @InstanceId = params['InstanceId']
          @Type = params['Type']
          @TopicNum = params['TopicNum']
          @GroupNum = params['GroupNum']
          @Status = params['Status']
          @CreateTime = params['CreateTime']
        end
      end

      # ModifyConsumerGroup请求参数结构体
      class ModifyConsumerGroupRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param ConsumeEnable: <p>是否开启消费</p>
        # @type ConsumeEnable: Boolean
        # @param ConsumeMessageOrderly: <p>顺序投递：true<br>并发投递：false</p>
        # @type ConsumeMessageOrderly: Boolean
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String
        # @param MaxRetryTimes: <p>最大重试次数，取值范围0～1000</p>
        # @type MaxRetryTimes: Integer
        # @param Remark: <p>备注信息，最多 128 个字符</p>
        # @type Remark: String
        # @param RetryPolicy: <p>重试策略</p>
        # @type RetryPolicy: :class:`Tencentcloud::Trocket.v20230308.models.RetryPolicy`
        # @param DeadLetterTargetTopic: <p>自定义死信Topic</p>
        # @type DeadLetterTargetTopic: String

        attr_accessor :InstanceId, :ConsumeEnable, :ConsumeMessageOrderly, :ConsumerGroup, :MaxRetryTimes, :Remark, :RetryPolicy, :DeadLetterTargetTopic

        def initialize(instanceid=nil, consumeenable=nil, consumemessageorderly=nil, consumergroup=nil, maxretrytimes=nil, remark=nil, retrypolicy=nil, deadlettertargettopic=nil)
          @InstanceId = instanceid
          @ConsumeEnable = consumeenable
          @ConsumeMessageOrderly = consumemessageorderly
          @ConsumerGroup = consumergroup
          @MaxRetryTimes = maxretrytimes
          @Remark = remark
          @RetryPolicy = retrypolicy
          @DeadLetterTargetTopic = deadlettertargettopic
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @ConsumeEnable = params['ConsumeEnable']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
          @ConsumerGroup = params['ConsumerGroup']
          @MaxRetryTimes = params['MaxRetryTimes']
          @Remark = params['Remark']
          unless params['RetryPolicy'].nil?
            @RetryPolicy = RetryPolicy.new
            @RetryPolicy.deserialize(params['RetryPolicy'])
          end
          @DeadLetterTargetTopic = params['DeadLetterTargetTopic']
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

      # ModifyInstanceEndpoint请求参数结构体
      class ModifyInstanceEndpointRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Type: 接入点类型，
        # PUBLIC 公网
        # @type Type: String
        # @param Bandwidth: 公网带宽，Mbps为单位
        # @type Bandwidth: Integer
        # @param IpRules: 公网安全组信息
        # @type IpRules: Array
        # @param BillingFlow: 公网是否按流量计费
        # @type BillingFlow: Boolean

        attr_accessor :InstanceId, :Type, :Bandwidth, :IpRules, :BillingFlow

        def initialize(instanceid=nil, type=nil, bandwidth=nil, iprules=nil, billingflow=nil)
          @InstanceId = instanceid
          @Type = type
          @Bandwidth = bandwidth
          @IpRules = iprules
          @BillingFlow = billingflow
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Type = params['Type']
          @Bandwidth = params['Bandwidth']
          unless params['IpRules'].nil?
            @IpRules = []
            params['IpRules'].each do |i|
              iprule_tmp = IpRule.new
              iprule_tmp.deserialize(i)
              @IpRules << iprule_tmp
            end
          end
          @BillingFlow = params['BillingFlow']
        end
      end

      # ModifyInstanceEndpoint返回参数结构体
      class ModifyInstanceEndpointResponse < TencentCloud::Common::AbstractModel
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

      # ModifyInstance请求参数结构体
      class ModifyInstanceRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Name: 实例名称，不能为空, 3-64个字符，只能包含数字、字母、“-”和“_”
        # @type Name: String
        # @param Remark: 备注信息，最多 128 个字符
        # @type Remark: String
        # @param SendReceiveRatio: 消息发送和接收的比例
        # @type SendReceiveRatio: Float
        # @param SkuCode: 商品规格，从 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参获得。
        # @type SkuCode: String
        # @param MessageRetention: 消息保留时长（单位：小时），取值范围参考 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参：

        # - 默认值：DefaultRetention 参数
        # - 最小值：RetentionLowerLimit 参数
        # - 最大值：RetentionUpperLimit 参数
        # @type MessageRetention: Integer
        # @param ScaledTpsEnabled: 是否开启弹性TPS
        # @type ScaledTpsEnabled: Boolean
        # @param AclEnabled: 是否开启ACL
        # @type AclEnabled: Boolean
        # @param MaxTopicNum: 最大可创建主题数，取值范围参考 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参：

        # - 最小值和默认值：TopicNumLimit 参数
        # - 最大值：TopicNumUpperLimit 参数
        # @type MaxTopicNum: Integer
        # @param ExtraTopicNum: 免费额度之外的主题个数，免费额度参考 [DescribeProductSKUs](https://cloud.tencent.com/document/api/1493/107676) 接口中的 [ProductSKU](https://cloud.tencent.com/document/api/1493/96031#ProductSKU) 出参中的 TopicNumLimit 参数。
        # @type ExtraTopicNum: String
        # @param EnableDeletionProtection: 是否开启删除保护
        # @type EnableDeletionProtection: Boolean
        # @param ZoneIds: 部署可用区列表
        # @type ZoneIds: Array

        attr_accessor :InstanceId, :Name, :Remark, :SendReceiveRatio, :SkuCode, :MessageRetention, :ScaledTpsEnabled, :AclEnabled, :MaxTopicNum, :ExtraTopicNum, :EnableDeletionProtection, :ZoneIds

        def initialize(instanceid=nil, name=nil, remark=nil, sendreceiveratio=nil, skucode=nil, messageretention=nil, scaledtpsenabled=nil, aclenabled=nil, maxtopicnum=nil, extratopicnum=nil, enabledeletionprotection=nil, zoneids=nil)
          @InstanceId = instanceid
          @Name = name
          @Remark = remark
          @SendReceiveRatio = sendreceiveratio
          @SkuCode = skucode
          @MessageRetention = messageretention
          @ScaledTpsEnabled = scaledtpsenabled
          @AclEnabled = aclenabled
          @MaxTopicNum = maxtopicnum
          @ExtraTopicNum = extratopicnum
          @EnableDeletionProtection = enabledeletionprotection
          @ZoneIds = zoneids
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Name = params['Name']
          @Remark = params['Remark']
          @SendReceiveRatio = params['SendReceiveRatio']
          @SkuCode = params['SkuCode']
          @MessageRetention = params['MessageRetention']
          @ScaledTpsEnabled = params['ScaledTpsEnabled']
          @AclEnabled = params['AclEnabled']
          @MaxTopicNum = params['MaxTopicNum']
          @ExtraTopicNum = params['ExtraTopicNum']
          @EnableDeletionProtection = params['EnableDeletionProtection']
          @ZoneIds = params['ZoneIds']
        end
      end

      # ModifyInstance返回参数结构体
      class ModifyInstanceResponse < TencentCloud::Common::AbstractModel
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

      # ModifyRole请求参数结构体
      class ModifyRoleRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Role: 角色名称，从 [DescribeRoleList](https://cloud.tencent.com/document/api/1493/98862) 接口中返回的 [RoleItem](https://cloud.tencent.com/document/api/1493/96031#RoleItem) 或控制台获得。
        # @type Role: String
        # @param PermRead: 是否开启消费
        # @type PermRead: Boolean
        # @param PermWrite: 是否开启生产
        # @type PermWrite: Boolean
        # @param PermType: 权限类型，默认按集群授权（Cluster：集群维度；TopicAndGroup：主题和消费组维度）
        # @type PermType: String
        # @param Remark: 备注
        # @type Remark: String
        # @param DetailedPerms: Topic&Group维度权限配置，权限类型为 TopicAndGroup 时必填
        # @type DetailedPerms: Array

        attr_accessor :InstanceId, :Role, :PermRead, :PermWrite, :PermType, :Remark, :DetailedPerms

        def initialize(instanceid=nil, role=nil, permread=nil, permwrite=nil, permtype=nil, remark=nil, detailedperms=nil)
          @InstanceId = instanceid
          @Role = role
          @PermRead = permread
          @PermWrite = permwrite
          @PermType = permtype
          @Remark = remark
          @DetailedPerms = detailedperms
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Role = params['Role']
          @PermRead = params['PermRead']
          @PermWrite = params['PermWrite']
          @PermType = params['PermType']
          @Remark = params['Remark']
          unless params['DetailedPerms'].nil?
            @DetailedPerms = []
            params['DetailedPerms'].each do |i|
              detailedroleperm_tmp = DetailedRolePerm.new
              detailedroleperm_tmp.deserialize(i)
              @DetailedPerms << detailedroleperm_tmp
            end
          end
        end
      end

      # ModifyRole返回参数结构体
      class ModifyRoleResponse < TencentCloud::Common::AbstractModel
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
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param QueueNum: <p>队列数量，取值范围3～16</p>
        # @type QueueNum: Integer
        # @param Remark: <p>备注信息，最多 128 个字符</p>
        # @type Remark: String
        # @param MsgTTL: <p>消息保留时长（单位：小时）</p>
        # @type MsgTTL: Integer
        # @param AutoExpireDelete: <p>是否过期自动删除（仅针对轻量主题类型）</p>
        # @type AutoExpireDelete: Boolean
        # @param AutoExpireTime: <p>过期时间（仅针对轻量主题类型）</p><p>取值范围：[30, 720]</p><p>单位：分钟</p>
        # @type AutoExpireTime: Integer

        attr_accessor :InstanceId, :Topic, :QueueNum, :Remark, :MsgTTL, :AutoExpireDelete, :AutoExpireTime

        def initialize(instanceid=nil, topic=nil, queuenum=nil, remark=nil, msgttl=nil, autoexpiredelete=nil, autoexpiretime=nil)
          @InstanceId = instanceid
          @Topic = topic
          @QueueNum = queuenum
          @Remark = remark
          @MsgTTL = msgttl
          @AutoExpireDelete = autoexpiredelete
          @AutoExpireTime = autoexpiretime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @QueueNum = params['QueueNum']
          @Remark = params['Remark']
          @MsgTTL = params['MsgTTL']
          @AutoExpireDelete = params['AutoExpireDelete']
          @AutoExpireTime = params['AutoExpireTime']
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

      # 价格标签信息，一个完整的价格标签包含计价类别和计费项标签。
      class PriceTag < TencentCloud::Common::AbstractModel
        # @param Name: 计价名称（枚举值：tps：TPS基础价；stepTps：TPS步长）
        # @type Name: String
        # @param Step: 计费项对应的步长数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Step: Integer

        attr_accessor :Name, :Step

        def initialize(name=nil, step=nil)
          @Name = name
          @Step = step
        end

        def deserialize(params)
          @Name = params['Name']
          @Step = params['Step']
        end
      end

      # 生产者信息
      class ProducerInfo < TencentCloud::Common::AbstractModel
        # @param ClientId: 客户端ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientId: String
        # @param ClientIp: 客户端IP
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientIp: String
        # @param Language: 客户端语言
        # - JAVA((byte) 0)
        # - CPP((byte) 1)
        # - DOTNET((byte) 2)
        # - PYTHON((byte) 3)
        # - DELPHI((byte) 4)
        # - ERLANG((byte) 5)
        # - RUBY((byte) 6)
        # - OTHER((byte) 7)
        # - HTTP((byte) 8)
        # - GO((byte) 9)
        # - PHP((byte) 10)
        # - OMS((byte) 11)
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Language: String
        # @param Version: 客户端版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Version: String
        # @param LastUpdateTimestamp: 最后生产时间，**Unix时间戳（秒）**
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastUpdateTimestamp: Integer
        # @param ChannelProtocol: 生产者客户端协议类型，枚举如下：

        # - grpc：GRpc协议
        # - remoting：Remoting协议
        # - http：HTTP协议
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ChannelProtocol: String

        attr_accessor :ClientId, :ClientIp, :Language, :Version, :LastUpdateTimestamp, :ChannelProtocol

        def initialize(clientid=nil, clientip=nil, language=nil, version=nil, lastupdatetimestamp=nil, channelprotocol=nil)
          @ClientId = clientid
          @ClientIp = clientip
          @Language = language
          @Version = version
          @LastUpdateTimestamp = lastupdatetimestamp
          @ChannelProtocol = channelprotocol
        end

        def deserialize(params)
          @ClientId = params['ClientId']
          @ClientIp = params['ClientIp']
          @Language = params['Language']
          @Version = params['Version']
          @LastUpdateTimestamp = params['LastUpdateTimestamp']
          @ChannelProtocol = params['ChannelProtocol']
        end
      end

      # 商品售卖信息
      class ProductSKU < TencentCloud::Common::AbstractModel
        # @param InstanceType: 产品类型，
        # EXPERIMENT，体验版
        # BASIC，基础版
        # PRO，专业版
        # PLATINUM，铂金版
        # @type InstanceType: String
        # @param SkuCode: 规格代码
        # @type SkuCode: String
        # @param TpsLimit: TPS上限
        # @type TpsLimit: Integer
        # @param ScaledTpsLimit: 弹性TPS上限
        # @type ScaledTpsLimit: Integer
        # @param TopicNumLimit: 主题数量上限默认值
        # @type TopicNumLimit: Integer
        # @param GroupNumLimit: 消费组数量上限
        # @type GroupNumLimit: Integer
        # @param DefaultRetention: 默认消息保留时间，小时为单位
        # @type DefaultRetention: Integer
        # @param RetentionUpperLimit: 可调整消息保留时间上限，小时为单位
        # @type RetentionUpperLimit: Integer
        # @param RetentionLowerLimit: 可调整消息保留时间下限，小时为单位
        # @type RetentionLowerLimit: Integer
        # @param MaxMessageDelay: 延时消息最大时长，小时为单位
        # @type MaxMessageDelay: Integer
        # @param OnSale: 是否可购买
        # @type OnSale: Boolean
        # @param PriceTags: 计费项信息
        # @type PriceTags: Array
        # @param TopicNumUpperLimit: 主题数量上限默认最大值
        # @type TopicNumUpperLimit: Integer

        attr_accessor :InstanceType, :SkuCode, :TpsLimit, :ScaledTpsLimit, :TopicNumLimit, :GroupNumLimit, :DefaultRetention, :RetentionUpperLimit, :RetentionLowerLimit, :MaxMessageDelay, :OnSale, :PriceTags, :TopicNumUpperLimit

        def initialize(instancetype=nil, skucode=nil, tpslimit=nil, scaledtpslimit=nil, topicnumlimit=nil, groupnumlimit=nil, defaultretention=nil, retentionupperlimit=nil, retentionlowerlimit=nil, maxmessagedelay=nil, onsale=nil, pricetags=nil, topicnumupperlimit=nil)
          @InstanceType = instancetype
          @SkuCode = skucode
          @TpsLimit = tpslimit
          @ScaledTpsLimit = scaledtpslimit
          @TopicNumLimit = topicnumlimit
          @GroupNumLimit = groupnumlimit
          @DefaultRetention = defaultretention
          @RetentionUpperLimit = retentionupperlimit
          @RetentionLowerLimit = retentionlowerlimit
          @MaxMessageDelay = maxmessagedelay
          @OnSale = onsale
          @PriceTags = pricetags
          @TopicNumUpperLimit = topicnumupperlimit
        end

        def deserialize(params)
          @InstanceType = params['InstanceType']
          @SkuCode = params['SkuCode']
          @TpsLimit = params['TpsLimit']
          @ScaledTpsLimit = params['ScaledTpsLimit']
          @TopicNumLimit = params['TopicNumLimit']
          @GroupNumLimit = params['GroupNumLimit']
          @DefaultRetention = params['DefaultRetention']
          @RetentionUpperLimit = params['RetentionUpperLimit']
          @RetentionLowerLimit = params['RetentionLowerLimit']
          @MaxMessageDelay = params['MaxMessageDelay']
          @OnSale = params['OnSale']
          unless params['PriceTags'].nil?
            @PriceTags = []
            params['PriceTags'].each do |i|
              pricetag_tmp = PriceTag.new
              pricetag_tmp.deserialize(i)
              @PriceTags << pricetag_tmp
            end
          end
          @TopicNumUpperLimit = params['TopicNumUpperLimit']
        end
      end

      # 批量写入路由配置的单条失败项
      class PutConsumerRouteConfigFailure < TencentCloud::Common::AbstractModel
        # @param Key: <p>失败项标识</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Key: :class:`Tencentcloud::Trocket.v20230308.models.ConsumerRouteKey`
        # @param Error: <p>错误信息</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Error: :class:`Tencentcloud::Trocket.v20230308.models.ErrorInfo`

        attr_accessor :Key, :Error

        def initialize(key=nil, error=nil)
          @Key = key
          @Error = error
        end

        def deserialize(params)
          unless params['Key'].nil?
            @Key = ConsumerRouteKey.new
            @Key.deserialize(params['Key'])
          end
          unless params['Error'].nil?
            @Error = ErrorInfo.new
            @Error.deserialize(params['Error'])
          end
        end
      end

      # 批量写入路由配置的单个配置项
      class PutConsumerRouteConfigItem < TencentCloud::Common::AbstractModel
        # @param Topic: <p>Topic 名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param Group: <p>消费组名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Group: String
        # @param Rules: <p>路由规则列表</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Rules: Array

        attr_accessor :Topic, :Group, :Rules

        def initialize(topic=nil, group=nil, rules=nil)
          @Topic = topic
          @Group = group
          @Rules = rules
        end

        def deserialize(params)
          @Topic = params['Topic']
          @Group = params['Group']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              routerule_tmp = RouteRule.new
              routerule_tmp.deserialize(i)
              @Rules << routerule_tmp
            end
          end
        end
      end

      # PutConsumerRouteConfig请求参数结构体
      class PutConsumerRouteConfigRequest < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Rules: <p>路由规则</p><p>覆盖式写入</p>
        # @type Rules: Array

        attr_accessor :Topic, :InstanceId, :Group, :Rules

        def initialize(topic=nil, instanceid=nil, group=nil, rules=nil)
          @Topic = topic
          @InstanceId = instanceid
          @Group = group
          @Rules = rules
        end

        def deserialize(params)
          @Topic = params['Topic']
          @InstanceId = params['InstanceId']
          @Group = params['Group']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              routerule_tmp = RouteRule.new
              routerule_tmp.deserialize(i)
              @Rules << routerule_tmp
            end
          end
        end
      end

      # PutConsumerRouteConfig返回参数结构体
      class PutConsumerRouteConfigResponse < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例 ID</p>
        # @type InstanceId: String
        # @param Topic: <p>主题</p>
        # @type Topic: String
        # @param Group: <p>消费组</p>
        # @type Group: String
        # @param Version: <p>版本号</p>
        # @type Version: Integer
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :InstanceId, :Topic, :Group, :Version, :RequestId

        def initialize(instanceid=nil, topic=nil, group=nil, version=nil, requestid=nil)
          @InstanceId = instanceid
          @Topic = topic
          @Group = group
          @Version = version
          @RequestId = requestid
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @Group = params['Group']
          @Version = params['Version']
          @RequestId = params['RequestId']
        end
      end

      # PutConsumerRouteConfigs请求参数结构体
      class PutConsumerRouteConfigsRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Configs: <p>批量写入的消费者路由配置列表</p><p>入参限制：批量上限为 32 条</p><p>覆盖式写入</p>
        # @type Configs: Array

        attr_accessor :InstanceId, :Configs

        def initialize(instanceid=nil, configs=nil)
          @InstanceId = instanceid
          @Configs = configs
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          unless params['Configs'].nil?
            @Configs = []
            params['Configs'].each do |i|
              putconsumerrouteconfigitem_tmp = PutConsumerRouteConfigItem.new
              putconsumerrouteconfigitem_tmp.deserialize(i)
              @Configs << putconsumerrouteconfigitem_tmp
            end
          end
        end
      end

      # PutConsumerRouteConfigs返回参数结构体
      class PutConsumerRouteConfigsResponse < TencentCloud::Common::AbstractModel
        # @param TotalCount: 查询总数
        # @type TotalCount: Integer
        # @param FailedCount: <p>失败数量</p>
        # @type FailedCount: Integer
        # @param Failures: <p>写入失败的消费者路由配置列表</p>
        # @type Failures: Array
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :TotalCount, :FailedCount, :Failures, :RequestId

        def initialize(totalcount=nil, failedcount=nil, failures=nil, requestid=nil)
          @TotalCount = totalcount
          @FailedCount = failedcount
          @Failures = failures
          @RequestId = requestid
        end

        def deserialize(params)
          @TotalCount = params['TotalCount']
          @FailedCount = params['FailedCount']
          unless params['Failures'].nil?
            @Failures = []
            params['Failures'].each do |i|
              putconsumerrouteconfigfailure_tmp = PutConsumerRouteConfigFailure.new
              putconsumerrouteconfigfailure_tmp.deserialize(i)
              @Failures << putconsumerrouteconfigfailure_tmp
            end
          end
          @RequestId = params['RequestId']
        end
      end

      # RemoveMigratingTopic请求参数结构体
      class RemoveMigratingTopicRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicName: 主题名称，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicName: String
        # @param Namespace: 命名空间，仅迁移至4.x集群有效，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type Namespace: String

        attr_accessor :TaskId, :TopicName, :Namespace

        def initialize(taskid=nil, topicname=nil, namespace=nil)
          @TaskId = taskid
          @TopicName = topicname
          @Namespace = namespace
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicName = params['TopicName']
          @Namespace = params['Namespace']
        end
      end

      # RemoveMigratingTopic返回参数结构体
      class RemoveMigratingTopicResponse < TencentCloud::Common::AbstractModel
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

      # ResendDeadLetterMessage请求参数结构体
      class ResendDeadLetterMessageRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param MessageIds: 死信消息ID列表
        # @type MessageIds: Array
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :MessageIds, :ConsumerGroup

        def initialize(instanceid=nil, messageids=nil, consumergroup=nil)
          @InstanceId = instanceid
          @MessageIds = messageids
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @MessageIds = params['MessageIds']
          @ConsumerGroup = params['ConsumerGroup']
        end
      end

      # ResendDeadLetterMessage返回参数结构体
      class ResendDeadLetterMessageResponse < TencentCloud::Common::AbstractModel
        # @param ResendResult: 重发消息结果
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ResendResult: Boolean
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :ResendResult, :RequestId

        def initialize(resendresult=nil, requestid=nil)
          @ResendResult = resendresult
          @RequestId = requestid
        end

        def deserialize(params)
          @ResendResult = params['ResendResult']
          @RequestId = params['RequestId']
        end
      end

      # ResetConsumerGroupOffset请求参数结构体
      class ResetConsumerGroupOffsetRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param ResetTimestamp: 重置位点的时间戳（单位：毫秒），指定为 -1 时表示重置到最新位点
        # @type ResetTimestamp: Integer
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :Topic, :ResetTimestamp, :ConsumerGroup

        def initialize(instanceid=nil, topic=nil, resettimestamp=nil, consumergroup=nil)
          @InstanceId = instanceid
          @Topic = topic
          @ResetTimestamp = resettimestamp
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @ResetTimestamp = params['ResetTimestamp']
          @ConsumerGroup = params['ConsumerGroup']
        end
      end

      # ResetConsumerGroupOffset返回参数结构体
      class ResetConsumerGroupOffsetResponse < TencentCloud::Common::AbstractModel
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

      # Topic&Group粒度鉴权下，权限明细
      class ResourcePermVo < TencentCloud::Common::AbstractModel
        # @param PermRead: <p>是否有消息的读权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PermRead: Boolean
        # @param PermWrite: <p>是否有消息的写权限</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type PermWrite: Boolean

        attr_accessor :PermRead, :PermWrite

        def initialize(permread=nil, permwrite=nil)
          @PermRead = permread
          @PermWrite = permwrite
        end

        def deserialize(params)
          @PermRead = params['PermRead']
          @PermWrite = params['PermWrite']
        end
      end

      # 重试策略
      class RetryPolicy < TencentCloud::Common::AbstractModel
        # @param PolicyType: 重试策略类型，枚举值如下：

        # - EXPONENTIAL：固定间隔
        # - CUSTOMIZED：阶梯退避
        # @type PolicyType: String
        # @param RetryInterval: 固定重试间隔，仅在重试策略为固定间隔时生效
        # @type RetryInterval: Integer

        attr_accessor :PolicyType, :RetryInterval

        def initialize(policytype=nil, retryinterval=nil)
          @PolicyType = policytype
          @RetryInterval = retryinterval
        end

        def deserialize(params)
          @PolicyType = params['PolicyType']
          @RetryInterval = params['RetryInterval']
        end
      end

      # 角色信息
      class RoleItem < TencentCloud::Common::AbstractModel
        # @param RoleName: <p>角色名称</p>
        # @type RoleName: String
        # @param PermRead: <p>是否开启消费</p>
        # @type PermRead: Boolean
        # @param PermWrite: <p>是否开启生产</p>
        # @type PermWrite: Boolean
        # @param AccessKey: <p>Access Key</p>
        # @type AccessKey: String
        # @param SecretKey: <p>Secret Key</p>
        # @type SecretKey: String
        # @param Remark: <p>备注信息</p>
        # @type Remark: String
        # @param CreatedTime: <p>角色的创建时间，<strong>Unix时间戳（毫秒）</strong></p>
        # @type CreatedTime: Integer
        # @param ModifiedTime: <p>角色的更新时间，<strong>Unix时间戳（毫秒）</strong></p>
        # @type ModifiedTime: Integer
        # @param PermType: <p>权限类型，默认按集群授权（Cluster：集群级别；TopicAndGroup：主题&amp;消费组级别）</p>
        # @type PermType: String
        # @param DetailedRolePerms: <p>Topic和Group维度权限配置</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type DetailedRolePerms: Array
        # @param TopicPerm: <p>此角色对相关Topic的权限明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicPerm: :class:`Tencentcloud::Trocket.v20230308.models.ResourcePermVo`
        # @param GroupPerm: <p>此角色对相关ConsumeGroup的权限明细</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupPerm: :class:`Tencentcloud::Trocket.v20230308.models.ResourcePermVo`

        attr_accessor :RoleName, :PermRead, :PermWrite, :AccessKey, :SecretKey, :Remark, :CreatedTime, :ModifiedTime, :PermType, :DetailedRolePerms, :TopicPerm, :GroupPerm

        def initialize(rolename=nil, permread=nil, permwrite=nil, accesskey=nil, secretkey=nil, remark=nil, createdtime=nil, modifiedtime=nil, permtype=nil, detailedroleperms=nil, topicperm=nil, groupperm=nil)
          @RoleName = rolename
          @PermRead = permread
          @PermWrite = permwrite
          @AccessKey = accesskey
          @SecretKey = secretkey
          @Remark = remark
          @CreatedTime = createdtime
          @ModifiedTime = modifiedtime
          @PermType = permtype
          @DetailedRolePerms = detailedroleperms
          @TopicPerm = topicperm
          @GroupPerm = groupperm
        end

        def deserialize(params)
          @RoleName = params['RoleName']
          @PermRead = params['PermRead']
          @PermWrite = params['PermWrite']
          @AccessKey = params['AccessKey']
          @SecretKey = params['SecretKey']
          @Remark = params['Remark']
          @CreatedTime = params['CreatedTime']
          @ModifiedTime = params['ModifiedTime']
          @PermType = params['PermType']
          unless params['DetailedRolePerms'].nil?
            @DetailedRolePerms = []
            params['DetailedRolePerms'].each do |i|
              detailedroleperm_tmp = DetailedRolePerm.new
              detailedroleperm_tmp.deserialize(i)
              @DetailedRolePerms << detailedroleperm_tmp
            end
          end
          unless params['TopicPerm'].nil?
            @TopicPerm = ResourcePermVo.new
            @TopicPerm.deserialize(params['TopicPerm'])
          end
          unless params['GroupPerm'].nil?
            @GroupPerm = ResourcePermVo.new
            @GroupPerm.deserialize(params['GroupPerm'])
          end
        end
      end

      # RollbackMigratingTopicStage请求参数结构体
      class RollbackMigratingTopicStageRequest < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID，可在[DescribeSmoothMigrationTaskList](https://cloud.tencent.com/document/api/1493/119997)接口返回的[SmoothMigrationTaskItem](https://cloud.tencent.com/document/api/1493/96031#SmoothMigrationTaskItem)或控制台中获得。
        # @type TaskId: String
        # @param TopicName: 主题名称，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicName: String
        # @param Namespace: 命名空间，仅迁移至4.x集群有效，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type Namespace: String

        attr_accessor :TaskId, :TopicName, :Namespace

        def initialize(taskid=nil, topicname=nil, namespace=nil)
          @TaskId = taskid
          @TopicName = topicname
          @Namespace = namespace
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TopicName = params['TopicName']
          @Namespace = params['Namespace']
        end
      end

      # RollbackMigratingTopicStage返回参数结构体
      class RollbackMigratingTopicStageResponse < TencentCloud::Common::AbstractModel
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

      # 消费组路由规格
      class RouteRule < TencentCloud::Common::AbstractModel
        # @param MatchCondition: <p>路由匹配条件</p>
        # @type MatchCondition: String
        # @param TargetConsumerLabel: <p>标签</p>
        # @type TargetConsumerLabel: String

        attr_accessor :MatchCondition, :TargetConsumerLabel

        def initialize(matchcondition=nil, targetconsumerlabel=nil)
          @MatchCondition = matchcondition
          @TargetConsumerLabel = targetconsumerlabel
        end

        def deserialize(params)
          @MatchCondition = params['MatchCondition']
          @TargetConsumerLabel = params['TargetConsumerLabel']
        end
      end

      # 路由规则版本
      class RouteRuleVersion < TencentCloud::Common::AbstractModel
        # @param Version: <p>版本号</p>
        # @type Version: Integer
        # @param CutTimestamp: <p>切流时间戳</p><p>单位：毫秒（ms）</p>
        # @type CutTimestamp: Integer
        # @param UpdatedAt: <p>更新时间戳</p><p>单位：毫秒（ms）</p>
        # @type UpdatedAt: Integer
        # @param Rules: <p>路由规则列表</p>
        # @type Rules: Array

        attr_accessor :Version, :CutTimestamp, :UpdatedAt, :Rules

        def initialize(version=nil, cuttimestamp=nil, updatedat=nil, rules=nil)
          @Version = version
          @CutTimestamp = cuttimestamp
          @UpdatedAt = updatedat
          @Rules = rules
        end

        def deserialize(params)
          @Version = params['Version']
          @CutTimestamp = params['CutTimestamp']
          @UpdatedAt = params['UpdatedAt']
          unless params['Rules'].nil?
            @Rules = []
            params['Rules'].each do |i|
              routerule_tmp = RouteRule.new
              routerule_tmp.deserialize(i)
              @Rules << routerule_tmp
            end
          end
        end
      end

      # SendMessage请求参数结构体
      class SendMessageRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param MsgBody: <p>消息内容</p>
        # @type MsgBody: String
        # @param MsgKey: <p>消息Key</p>
        # @type MsgKey: String
        # @param MsgTag: <p>消息Tag</p>
        # @type MsgTag: String
        # @param LiteTopic: <p>轻量主题</p>
        # @type LiteTopic: String
        # @param Priority: <p>指定队列优先级</p>
        # @type Priority: Integer

        attr_accessor :InstanceId, :Topic, :MsgBody, :MsgKey, :MsgTag, :LiteTopic, :Priority

        def initialize(instanceid=nil, topic=nil, msgbody=nil, msgkey=nil, msgtag=nil, litetopic=nil, priority=nil)
          @InstanceId = instanceid
          @Topic = topic
          @MsgBody = msgbody
          @MsgKey = msgkey
          @MsgTag = msgtag
          @LiteTopic = litetopic
          @Priority = priority
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @MsgBody = params['MsgBody']
          @MsgKey = params['MsgKey']
          @MsgTag = params['MsgTag']
          @LiteTopic = params['LiteTopic']
          @Priority = params['Priority']
        end
      end

      # SendMessage返回参数结构体
      class SendMessageResponse < TencentCloud::Common::AbstractModel
        # @param MsgId: <p>消息ID</p>
        # @type MsgId: String
        # @param RequestId: 唯一请求 ID，由服务端生成，每次请求都会返回（若请求因其他原因未能抵达服务端，则该次请求不会获得 RequestId）。定位问题时需要提供该次请求的 RequestId。
        # @type RequestId: String

        attr_accessor :MsgId, :RequestId

        def initialize(msgid=nil, requestid=nil)
          @MsgId = msgid
          @RequestId = requestid
        end

        def deserialize(params)
          @MsgId = params['MsgId']
          @RequestId = params['RequestId']
        end
      end

      # 平滑迁移任务
      class SmoothMigrationTaskItem < TencentCloud::Common::AbstractModel
        # @param TaskId: 任务ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskId: String
        # @param TaskName: 任务名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskName: String
        # @param SourceClusterName: 源集群名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceClusterName: String
        # @param InstanceId: 目标集群实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param ConnectionType: 网络连接类型，
        # PUBLIC 公网
        # VPC 私有网络
        # OTHER 其他
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConnectionType: String
        # @param SourceNameServer: 源集群NameServer地址
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SourceNameServer: String
        # @param TaskStatus: 任务状态:
        # Configuration 迁移配置,
        # SourceConnecting 连接源集群中,
        #  MetaDataImport 元数据导入,
        # EndpointSetup 切换接入点,
        # ServiceMigration 切流中,
        # Completed 已完成,
        # Cancelled 已取消
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TaskStatus: String
        # @param InstanceVersion: 目标集群实例版本，
        # 4 表示4.x版本
        # 5 表示5.x版本
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceVersion: String

        attr_accessor :TaskId, :TaskName, :SourceClusterName, :InstanceId, :ConnectionType, :SourceNameServer, :TaskStatus, :InstanceVersion

        def initialize(taskid=nil, taskname=nil, sourceclustername=nil, instanceid=nil, connectiontype=nil, sourcenameserver=nil, taskstatus=nil, instanceversion=nil)
          @TaskId = taskid
          @TaskName = taskname
          @SourceClusterName = sourceclustername
          @InstanceId = instanceid
          @ConnectionType = connectiontype
          @SourceNameServer = sourcenameserver
          @TaskStatus = taskstatus
          @InstanceVersion = instanceversion
        end

        def deserialize(params)
          @TaskId = params['TaskId']
          @TaskName = params['TaskName']
          @SourceClusterName = params['SourceClusterName']
          @InstanceId = params['InstanceId']
          @ConnectionType = params['ConnectionType']
          @SourceNameServer = params['SourceNameServer']
          @TaskStatus = params['TaskStatus']
          @InstanceVersion = params['InstanceVersion']
        end
      end

      # 消费组配置信息
      class SourceClusterGroupConfig < TencentCloud::Common::AbstractModel
        # @param GroupName: 消费组名称，可在[DescribeSourceClusterGroupList](https://cloud.tencent.com/document/api/1493/118006)接口返回的[SourceClusterGroupConfig](https://cloud.tencent.com/document/api/1493/96031#SourceClusterGroupConfig)数据中获取。
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupName: String
        # @param Remark: 备注信息
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Remark: String
        # @param Imported: 是否已导入，作为入参时无效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Imported: Boolean
        # @param Namespace: 命名空间，仅4.x集群有效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Namespace: String
        # @param ImportStatus: 导入状态
        # Unknown 未知
        # Success 成功
        # Failure 失败
        # AlreadyExists 已存在

        # 仅作为出参时使用
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ImportStatus: String
        # @param NamespaceV4: 4.x的命名空间，出参使用
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceV4: String
        # @param GroupNameV4: 4.x的消费组名，出参使用
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type GroupNameV4: String
        # @param FullNamespaceV4: 4.x的完整命名空间，出参使用
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullNamespaceV4: String
        # @param ConsumeMessageOrderly: 是否为顺序投递，5.0有效
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumeMessageOrderly: Boolean

        attr_accessor :GroupName, :Remark, :Imported, :Namespace, :ImportStatus, :NamespaceV4, :GroupNameV4, :FullNamespaceV4, :ConsumeMessageOrderly

        def initialize(groupname=nil, remark=nil, imported=nil, namespace=nil, importstatus=nil, namespacev4=nil, groupnamev4=nil, fullnamespacev4=nil, consumemessageorderly=nil)
          @GroupName = groupname
          @Remark = remark
          @Imported = imported
          @Namespace = namespace
          @ImportStatus = importstatus
          @NamespaceV4 = namespacev4
          @GroupNameV4 = groupnamev4
          @FullNamespaceV4 = fullnamespacev4
          @ConsumeMessageOrderly = consumemessageorderly
        end

        def deserialize(params)
          @GroupName = params['GroupName']
          @Remark = params['Remark']
          @Imported = params['Imported']
          @Namespace = params['Namespace']
          @ImportStatus = params['ImportStatus']
          @NamespaceV4 = params['NamespaceV4']
          @GroupNameV4 = params['GroupNameV4']
          @FullNamespaceV4 = params['FullNamespaceV4']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
        end
      end

      # 源集群主题配置
      class SourceClusterTopicConfig < TencentCloud::Common::AbstractModel
        # @param TopicName: 主题名称，可在[DescribeMigratingTopicList](https://cloud.tencent.com/document/api/1493/118007)接口返回的[MigratingTopic](https://cloud.tencent.com/document/api/1493/96031#MigratingTopic)数据结构中获得。
        # @type TopicName: String
        # @param TopicType: 主题类型，
        # 5.x版本
        # UNSPECIFIED 未指定
        # NORMAL 普通消息
        # FIFO 顺序消息
        # DELAY 延迟消息
        # TRANSACTION 事务消息

        # 4.x版本
        # Normal 普通消息
        # PartitionedOrder 分区顺序消息
        # Transaction 事务消息
        # DelayScheduled 延时消息
        # @type TopicType: String
        # @param QueueNum: 队列数
        # @type QueueNum: Integer
        # @param Remark: 备注信息
        # @type Remark: String
        # @param Imported: 是否已导入，作为入参时无效
        # @type Imported: Boolean
        # @param Namespace: 命名空间，仅4.x集群有效
        # @type Namespace: String
        # @param ImportStatus: 导入状态，
        # Unknown 未知，
        # AlreadyExists 已存在，
        # Success 成功，
        # Failure 失败

        # 仅作为出参可用
        # @type ImportStatus: String
        # @param NamespaceV4: 4.x的命名空间，出参使用
        # @type NamespaceV4: String
        # @param TopicNameV4: 4.x的主题名，出参使用
        # @type TopicNameV4: String
        # @param FullNamespaceV4: 4.x的完整命名空间，出参使用
        # @type FullNamespaceV4: String

        attr_accessor :TopicName, :TopicType, :QueueNum, :Remark, :Imported, :Namespace, :ImportStatus, :NamespaceV4, :TopicNameV4, :FullNamespaceV4

        def initialize(topicname=nil, topictype=nil, queuenum=nil, remark=nil, imported=nil, namespace=nil, importstatus=nil, namespacev4=nil, topicnamev4=nil, fullnamespacev4=nil)
          @TopicName = topicname
          @TopicType = topictype
          @QueueNum = queuenum
          @Remark = remark
          @Imported = imported
          @Namespace = namespace
          @ImportStatus = importstatus
          @NamespaceV4 = namespacev4
          @TopicNameV4 = topicnamev4
          @FullNamespaceV4 = fullnamespacev4
        end

        def deserialize(params)
          @TopicName = params['TopicName']
          @TopicType = params['TopicType']
          @QueueNum = params['QueueNum']
          @Remark = params['Remark']
          @Imported = params['Imported']
          @Namespace = params['Namespace']
          @ImportStatus = params['ImportStatus']
          @NamespaceV4 = params['NamespaceV4']
          @TopicNameV4 = params['TopicNameV4']
          @FullNamespaceV4 = params['FullNamespaceV4']
        end
      end

      # 主题与消费组的订阅关系数据
      class SubscriptionData < TencentCloud::Common::AbstractModel
        # @param InstanceId: 实例ID
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type InstanceId: String
        # @param Topic: 主题名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Topic: String
        # @param TopicType: 主题类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicType: String
        # @param TopicQueueNum: 单个节点上主题队列数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicQueueNum: Integer
        # @param ConsumerGroup: 消费组名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerGroup: String
        # @param IsOnline: 是否在线
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type IsOnline: Boolean
        # @param ConsumeType: 消费类型，枚举值如下：

        # - PULL：PULL 消费类型
        # - PUSH：PUSH 消费类型
        # - POP：POP 消费类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumeType: String
        # @param SubString: 订阅规则
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type SubString: String
        # @param ExpressionType: 过滤类型
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ExpressionType: String
        # @param Consistency: 订阅一致性，枚举如下：

        # - 0: 订阅一致
        # - 1: 订阅不一致
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type Consistency: Integer
        # @param ConsumerLag: 消费堆积
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumerLag: Integer
        # @param LastUpdateTime: 最后消费进度更新时间，**Unix时间戳（毫秒）**
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastUpdateTime: Integer
        # @param MaxRetryTimes: 最大重试次数
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MaxRetryTimes: Integer
        # @param ConsumeMessageOrderly: 是否顺序消费
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ConsumeMessageOrderly: Boolean
        # @param MessageModel: 消费模式:
        # BROADCASTING 广播模式;
        # CLUSTERING 集群模式;
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageModel: String
        # @param ClientSubscriptionInfos: 订阅不一致的客户端列表
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClientSubscriptionInfos: Array

        attr_accessor :InstanceId, :Topic, :TopicType, :TopicQueueNum, :ConsumerGroup, :IsOnline, :ConsumeType, :SubString, :ExpressionType, :Consistency, :ConsumerLag, :LastUpdateTime, :MaxRetryTimes, :ConsumeMessageOrderly, :MessageModel, :ClientSubscriptionInfos

        def initialize(instanceid=nil, topic=nil, topictype=nil, topicqueuenum=nil, consumergroup=nil, isonline=nil, consumetype=nil, substring=nil, expressiontype=nil, consistency=nil, consumerlag=nil, lastupdatetime=nil, maxretrytimes=nil, consumemessageorderly=nil, messagemodel=nil, clientsubscriptioninfos=nil)
          @InstanceId = instanceid
          @Topic = topic
          @TopicType = topictype
          @TopicQueueNum = topicqueuenum
          @ConsumerGroup = consumergroup
          @IsOnline = isonline
          @ConsumeType = consumetype
          @SubString = substring
          @ExpressionType = expressiontype
          @Consistency = consistency
          @ConsumerLag = consumerlag
          @LastUpdateTime = lastupdatetime
          @MaxRetryTimes = maxretrytimes
          @ConsumeMessageOrderly = consumemessageorderly
          @MessageModel = messagemodel
          @ClientSubscriptionInfos = clientsubscriptioninfos
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @TopicType = params['TopicType']
          @TopicQueueNum = params['TopicQueueNum']
          @ConsumerGroup = params['ConsumerGroup']
          @IsOnline = params['IsOnline']
          @ConsumeType = params['ConsumeType']
          @SubString = params['SubString']
          @ExpressionType = params['ExpressionType']
          @Consistency = params['Consistency']
          @ConsumerLag = params['ConsumerLag']
          @LastUpdateTime = params['LastUpdateTime']
          @MaxRetryTimes = params['MaxRetryTimes']
          @ConsumeMessageOrderly = params['ConsumeMessageOrderly']
          @MessageModel = params['MessageModel']
          unless params['ClientSubscriptionInfos'].nil?
            @ClientSubscriptionInfos = []
            params['ClientSubscriptionInfos'].each do |i|
              clientsubscriptioninfo_tmp = ClientSubscriptionInfo.new
              clientsubscriptioninfo_tmp.deserialize(i)
              @ClientSubscriptionInfos << clientsubscriptioninfo_tmp
            end
          end
        end
      end

      # 标签数据
      class Tag < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签名称
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TagKey: String
        # @param TagValue: 标签值
        # 注意：此字段可能返回 null，表示取不到有效值。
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

      # 标签过滤器
      class TagFilter < TencentCloud::Common::AbstractModel
        # @param TagKey: 标签键名称
        # @type TagKey: String
        # @param TagValues: 标签值列表
        # @type TagValues: Array

        attr_accessor :TagKey, :TagValues

        def initialize(tagkey=nil, tagvalues=nil)
          @TagKey = tagkey
          @TagValues = tagvalues
        end

        def deserialize(params)
          @TagKey = params['TagKey']
          @TagValues = params['TagValues']
        end
      end

      # 主题消费进度
      class TopicConsumeStats < TencentCloud::Common::AbstractModel
        # @param Topic: 主题名称
        # @type Topic: String
        # @param TopicType: 主题类型，枚举值如下：

        # - UNSPECIFIED：未指定
        # - NORMAL：普通消息
        # - FIFO：顺序消息
        # - DELAY：延时消息
        # - TRANSACTION：事务消息
        # @type TopicType: String
        # @param QueueNum: 单节点主题队列数量
        # @type QueueNum: Integer
        # @param ConsumerLag: 消费堆积
        # @type ConsumerLag: Integer
        # @param SubString: 订阅规则，`*`表示订阅全部TAG
        # @type SubString: String
        # @param LastUpdateTime: 最后消费进度更新时间，**Unix时间戳（毫秒）**
        # @type LastUpdateTime: Integer

        attr_accessor :Topic, :TopicType, :QueueNum, :ConsumerLag, :SubString, :LastUpdateTime

        def initialize(topic=nil, topictype=nil, queuenum=nil, consumerlag=nil, substring=nil, lastupdatetime=nil)
          @Topic = topic
          @TopicType = topictype
          @QueueNum = queuenum
          @ConsumerLag = consumerlag
          @SubString = substring
          @LastUpdateTime = lastupdatetime
        end

        def deserialize(params)
          @Topic = params['Topic']
          @TopicType = params['TopicType']
          @QueueNum = params['QueueNum']
          @ConsumerLag = params['ConsumerLag']
          @SubString = params['SubString']
          @LastUpdateTime = params['LastUpdateTime']
        end
      end

      # 列表上的主题信息
      class TopicItem < TencentCloud::Common::AbstractModel
        # @param InstanceId: <p>实例ID</p>
        # @type InstanceId: String
        # @param Topic: <p>主题名称</p>
        # @type Topic: String
        # @param TopicType: <p>主题类型<br>NORMAL:普通消息,<br>FIFO:顺序消息,<br>DELAY:延时消息,<br>TRANSACTION:事务消息</p>
        # @type TopicType: String
        # @param QueueNum: <p>队列数量</p>
        # @type QueueNum: Integer
        # @param Remark: <p>备注信息</p>
        # @type Remark: String
        # @param ClusterIdV4: <p>4.x的集群id</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type ClusterIdV4: String
        # @param NamespaceV4: <p>4.x的命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type NamespaceV4: String
        # @param TopicV4: <p>4.x的主题名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type TopicV4: String
        # @param FullNamespaceV4: <p>4.x的完整命名空间</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type FullNamespaceV4: String
        # @param MsgTTL: <p>消息保留时长</p>
        # @type MsgTTL: Integer
        # @param TagList: <p>绑定的标签列表</p>
        # @type TagList: Array
        # @param AutoExpireDelete: <p>LITE 类型 Topic 专用：是否开启自动过期删除</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoExpireDelete: Boolean
        # @param AutoExpireTime: <p>LITE 类型 Topic 专用：自动过期时间</p><p>单位：分钟</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type AutoExpireTime: Integer
        # @param CreateTime: <p>主题创建时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CreateTime: Integer
        # @param UpdateTime: <p>主题更新时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type UpdateTime: Integer

        attr_accessor :InstanceId, :Topic, :TopicType, :QueueNum, :Remark, :ClusterIdV4, :NamespaceV4, :TopicV4, :FullNamespaceV4, :MsgTTL, :TagList, :AutoExpireDelete, :AutoExpireTime, :CreateTime, :UpdateTime

        def initialize(instanceid=nil, topic=nil, topictype=nil, queuenum=nil, remark=nil, clusteridv4=nil, namespacev4=nil, topicv4=nil, fullnamespacev4=nil, msgttl=nil, taglist=nil, autoexpiredelete=nil, autoexpiretime=nil, createtime=nil, updatetime=nil)
          @InstanceId = instanceid
          @Topic = topic
          @TopicType = topictype
          @QueueNum = queuenum
          @Remark = remark
          @ClusterIdV4 = clusteridv4
          @NamespaceV4 = namespacev4
          @TopicV4 = topicv4
          @FullNamespaceV4 = fullnamespacev4
          @MsgTTL = msgttl
          @TagList = taglist
          @AutoExpireDelete = autoexpiredelete
          @AutoExpireTime = autoexpiretime
          @CreateTime = createtime
          @UpdateTime = updatetime
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @TopicType = params['TopicType']
          @QueueNum = params['QueueNum']
          @Remark = params['Remark']
          @ClusterIdV4 = params['ClusterIdV4']
          @NamespaceV4 = params['NamespaceV4']
          @TopicV4 = params['TopicV4']
          @FullNamespaceV4 = params['FullNamespaceV4']
          @MsgTTL = params['MsgTTL']
          unless params['TagList'].nil?
            @TagList = []
            params['TagList'].each do |i|
              tag_tmp = Tag.new
              tag_tmp.deserialize(i)
              @TagList << tag_tmp
            end
          end
          @AutoExpireDelete = params['AutoExpireDelete']
          @AutoExpireTime = params['AutoExpireTime']
          @CreateTime = params['CreateTime']
          @UpdateTime = params['UpdateTime']
        end
      end

      # 迁移主题修改状态后的结果
      class TopicStageChangeResult < TencentCloud::Common::AbstractModel
        # @param TopicName: 主题名称
        # @type TopicName: String
        # @param Success: 是否成功
        # @type Success: Boolean
        # @param Namespace: 命名空间，仅4.x有效
        # @type Namespace: String

        attr_accessor :TopicName, :Success, :Namespace

        def initialize(topicname=nil, success=nil, namespace=nil)
          @TopicName = topicname
          @Success = success
          @Namespace = namespace
        end

        def deserialize(params)
          @TopicName = params['TopicName']
          @Success = params['Success']
          @Namespace = params['Namespace']
        end
      end

      # 主题队列级别的消费详情
      class TopicStatsDetail < TencentCloud::Common::AbstractModel
        # @param BrokerName: <p>Broker节点名称</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BrokerName: String
        # @param QueueId: <p>队列编号</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type QueueId: Integer
        # @param BrokerOffset: <p>生产消息位点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type BrokerOffset: Integer
        # @param CommitOffset: <p>最新消费位点</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type CommitOffset: Integer
        # @param MessageCount: <p>堆积总数</p><p>单位：条</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type MessageCount: Integer
        # @param LastUpdateTimestamp: <p>最后消费时间</p><p>单位：毫秒</p>
        # 注意：此字段可能返回 null，表示取不到有效值。
        # @type LastUpdateTimestamp: Integer

        attr_accessor :BrokerName, :QueueId, :BrokerOffset, :CommitOffset, :MessageCount, :LastUpdateTimestamp

        def initialize(brokername=nil, queueid=nil, brokeroffset=nil, commitoffset=nil, messagecount=nil, lastupdatetimestamp=nil)
          @BrokerName = brokername
          @QueueId = queueid
          @BrokerOffset = brokeroffset
          @CommitOffset = commitoffset
          @MessageCount = messagecount
          @LastUpdateTimestamp = lastupdatetimestamp
        end

        def deserialize(params)
          @BrokerName = params['BrokerName']
          @QueueId = params['QueueId']
          @BrokerOffset = params['BrokerOffset']
          @CommitOffset = params['CommitOffset']
          @MessageCount = params['MessageCount']
          @LastUpdateTimestamp = params['LastUpdateTimestamp']
        end
      end

      # VerifyMessageConsumption请求参数结构体
      class VerifyMessageConsumptionRequest < TencentCloud::Common::AbstractModel
        # @param InstanceId: 腾讯云 RocketMQ 实例 ID，从 [DescribeFusionInstanceList](https://cloud.tencent.com/document/api/1493/106745) 接口或控制台获得。
        # @type InstanceId: String
        # @param Topic: 主题名称，从 [DescribeTopicList](https://cloud.tencent.com/document/api/1493/96030) 接口返回的 [TopicItem](https://cloud.tencent.com/document/api/1493/96031#TopicItem) 或控制台获得。
        # @type Topic: String
        # @param MsgId: 消息ID
        # @type MsgId: String
        # @param ClientId: 客户端 ID，不指定该参数时消息将被发送到对应消费组内任意客户端
        # @type ClientId: String
        # @param ConsumerGroup: 消费组名称，从 [DescribeConsumerGroupList](https://cloud.tencent.com/document/api/1493/101535) 接口返回的 [ConsumeGroupItem](https://cloud.tencent.com/document/api/1493/96031#ConsumeGroupItem) 或控制台获得。
        # @type ConsumerGroup: String

        attr_accessor :InstanceId, :Topic, :MsgId, :ClientId, :ConsumerGroup

        def initialize(instanceid=nil, topic=nil, msgid=nil, clientid=nil, consumergroup=nil)
          @InstanceId = instanceid
          @Topic = topic
          @MsgId = msgid
          @ClientId = clientid
          @ConsumerGroup = consumergroup
        end

        def deserialize(params)
          @InstanceId = params['InstanceId']
          @Topic = params['Topic']
          @MsgId = params['MsgId']
          @ClientId = params['ClientId']
          @ConsumerGroup = params['ConsumerGroup']
        end
      end

      # VerifyMessageConsumption返回参数结构体
      class VerifyMessageConsumptionResponse < TencentCloud::Common::AbstractModel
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

      # VPC信息
      class VpcInfo < TencentCloud::Common::AbstractModel
        # @param VpcId: VPC ID
        # @type VpcId: String
        # @param SubnetId: 子网ID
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

      # proxy调度时各个可用区有无调度任务
      class ZoneScheduledItem < TencentCloud::Common::AbstractModel
        # @param ZoneId: 可用区ID
        # @type ZoneId: String
        # @param NodePermWipeFlag: 有剔除的调度任务且没有切回的可用区时，该值为true，反之为false
        # @type NodePermWipeFlag: Boolean

        attr_accessor :ZoneId, :NodePermWipeFlag

        def initialize(zoneid=nil, nodepermwipeflag=nil)
          @ZoneId = zoneid
          @NodePermWipeFlag = nodepermwipeflag
        end

        def deserialize(params)
          @ZoneId = params['ZoneId']
          @NodePermWipeFlag = params['NodePermWipeFlag']
        end
      end

    end
  end
end

